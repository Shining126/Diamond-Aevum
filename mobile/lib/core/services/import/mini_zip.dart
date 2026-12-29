import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

/// Minimal pure-Dart ZIP encoder/decoder (STORE + raw DEFLATE via `dart:io`)
/// used to read and write spreadsheets with strict size bounds.
class MiniZip {
  static const int _maxEntries = 1024;
  static const int _maxTotalUncompressedBytes = 128 * 1024 * 1024;
  static final List<int> _crcTable = _makeCrcTable();

  static List<int> _makeCrcTable() {
    final List<int> table = List<int>.filled(256, 0);
    for (int n = 0; n < 256; n++) {
      int c = n;
      for (int k = 0; k < 8; k++) {
        c = (c & 1) != 0 ? (0xEDB88320 ^ (c >>> 1)) : (c >>> 1);
      }
      table[n] = c;
    }
    return table;
  }

  static int _crc32(Uint8List data) {
    int c = 0xFFFFFFFF;
    for (int i = 0; i < data.length; i++) {
      c = _crcTable[(c ^ data[i]) & 0xFF] ^ (c >>> 8);
    }
    return (c ^ 0xFFFFFFFF) & 0xFFFFFFFF;
  }

  static Uint8List encode(Map<String, Uint8List> files) {
    final BytesBuilder out = BytesBuilder();
    final BytesBuilder central = BytesBuilder();
    int entryCount = 0;

    for (final MapEntry<String, Uint8List> entry in files.entries) {
      final List<int> nameBytes = utf8.encode(entry.key);
      final Uint8List raw = entry.value;
      final Uint8List compressed =
          Uint8List.fromList(ZLibEncoder(raw: true).convert(raw));
      final int crc = _crc32(raw);
      final int localOffset = out.length;

      // Local file header
      final ByteData lh = ByteData(30);
      lh.setUint32(0, 0x04034B50, Endian.little);
      lh.setUint16(4, 20, Endian.little);
      lh.setUint16(6, 0, Endian.little);
      lh.setUint16(8, 8, Endian.little); // DEFLATE
      lh.setUint16(10, 0, Endian.little);
      lh.setUint16(12, 0, Endian.little);
      lh.setUint32(14, crc, Endian.little);
      lh.setUint32(18, compressed.length, Endian.little);
      lh.setUint32(22, raw.length, Endian.little);
      lh.setUint16(26, nameBytes.length, Endian.little);
      lh.setUint16(28, 0, Endian.little);
      out.add(lh.buffer.asUint8List());
      out.add(nameBytes);
      out.add(compressed);

      // Central directory header
      final ByteData ch = ByteData(46);
      ch.setUint32(0, 0x02014B50, Endian.little);
      ch.setUint16(4, 20, Endian.little);
      ch.setUint16(6, 20, Endian.little);
      ch.setUint16(8, 0, Endian.little);
      ch.setUint16(10, 8, Endian.little);
      ch.setUint16(12, 0, Endian.little);
      ch.setUint16(14, 0, Endian.little);
      ch.setUint32(16, crc, Endian.little);
      ch.setUint32(20, compressed.length, Endian.little);
      ch.setUint32(24, raw.length, Endian.little);
      ch.setUint16(28, nameBytes.length, Endian.little);
      ch.setUint16(30, 0, Endian.little);
      ch.setUint16(32, 0, Endian.little);
      ch.setUint16(34, 0, Endian.little);
      ch.setUint16(36, 0, Endian.little);
      ch.setUint32(38, 0, Endian.little);
      ch.setUint32(42, localOffset, Endian.little);
      central.add(ch.buffer.asUint8List());
      central.add(nameBytes);
      entryCount++;
    }

    final int cdOffset = out.length;
    final Uint8List cdBytes = central.toBytes();
    out.add(cdBytes);

    final ByteData eocd = ByteData(22);
    eocd.setUint32(0, 0x06054B50, Endian.little);
    eocd.setUint16(4, 0, Endian.little);
    eocd.setUint16(6, 0, Endian.little);
    eocd.setUint16(8, entryCount, Endian.little);
    eocd.setUint16(10, entryCount, Endian.little);
    eocd.setUint32(12, cdBytes.length, Endian.little);
    eocd.setUint32(16, cdOffset, Endian.little);
    eocd.setUint16(20, 0, Endian.little);
    out.add(eocd.buffer.asUint8List());

    return out.toBytes();
  }

  static Map<String, Uint8List> decode(Uint8List zipBytes) {
    final Map<String, Uint8List> result = <String, Uint8List>{};
    if (zipBytes.length < 22) return result;
    final ByteData bd = ByteData.sublistView(zipBytes);

    // Locate End of Central Directory signature (0x06054B50).
    int eocdPos = -1;
    final int minPos =
        zipBytes.length - 65557 > 0 ? zipBytes.length - 65557 : 0;
    for (int i = zipBytes.length - 22; i >= minPos; i--) {
      if (bd.getUint32(i, Endian.little) == 0x06054B50) {
        eocdPos = i;
        break;
      }
    }
    if (eocdPos < 0) return result;

    final int totalEntries = bd.getUint16(eocdPos + 10, Endian.little);
    if (totalEntries > _maxEntries) return result;
    int offset = bd.getUint32(eocdPos + 16, Endian.little);
    int totalUncompressed = 0;

    for (int e = 0; e < totalEntries; e++) {
      if (offset + 46 > zipBytes.length) break;
      if (bd.getUint32(offset, Endian.little) != 0x02014B50) break;

      final int method = bd.getUint16(offset + 10, Endian.little);
      final int compSize = bd.getUint32(offset + 20, Endian.little);
      final int uncompSize = bd.getUint32(offset + 24, Endian.little);
      final int nameLen = bd.getUint16(offset + 28, Endian.little);
      final int extraLen = bd.getUint16(offset + 30, Endian.little);
      final int commentLen = bd.getUint16(offset + 32, Endian.little);
      final int localOffset = bd.getUint32(offset + 42, Endian.little);
      if (offset + 46 + nameLen > zipBytes.length) break;

      final String name = utf8.decode(
        zipBytes.sublist(offset + 46, offset + 46 + nameLen),
        allowMalformed: true,
      );
      offset += 46 + nameLen + extraLen + commentLen;

      // Ignore unsafe archive entry paths and oversized declared entries.
      if (name.contains('..') || name.startsWith('/') || name.startsWith('\\')) {
        continue;
      }
      if (uncompSize > _maxTotalUncompressedBytes) {
        return <String, Uint8List>{};
      }

      if (localOffset + 30 > zipBytes.length) continue;
      final int lNameLen = bd.getUint16(localOffset + 26, Endian.little);
      final int lExtraLen = bd.getUint16(localOffset + 28, Endian.little);
      final int dataStart = localOffset + 30 + lNameLen + lExtraLen;
      if (dataStart + compSize > zipBytes.length) continue;

      final Uint8List compBytes =
          zipBytes.sublist(dataStart, dataStart + compSize);
      if (method == 0) {
        totalUncompressed += compBytes.length;
        if (totalUncompressed > _maxTotalUncompressedBytes) {
          return <String, Uint8List>{};
        }
        result[name] = compBytes;
      } else if (method == 8) {
        try {
          final _LimitedSink inflated = _LimitedSink(
            _maxTotalUncompressedBytes - totalUncompressed,
          );
          ZLibDecoder(raw: true).startChunkedConversion(inflated)
            ..add(compBytes)
            ..close();
          totalUncompressed += inflated.bytes.length;
          result[name] = inflated.bytes.takeBytes();
        } on _TooLarge {
          return <String, Uint8List>{};
        } catch (_) {}
      }
    }
    return result;
  }
}

class _TooLarge implements Exception {}

/// Stops as soon as the limit is passed, whatever size the archive declares.
class _LimitedSink implements Sink<List<int>> {
  _LimitedSink(this.limit);

  final int limit;
  final BytesBuilder bytes = BytesBuilder(copy: false);

  @override
  void add(List<int> data) {
    if (bytes.length + data.length > limit) throw _TooLarge();
    bytes.add(data);
  }

  @override
  void close() {}
}
