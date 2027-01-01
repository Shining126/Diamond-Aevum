import 'dart:convert';
import 'dart:io';

import 'package:diamond_aevum/core/models/receipt_engine.dart';
import 'package:diamond_aevum/core/services/ai_http.dart';
import 'package:diamond_aevum/core/services/chatgpt_receipt_service.dart';
import 'package:diamond_aevum/core/services/claude_receipt_service.dart';
import 'package:diamond_aevum/core/services/gemini_receipt_service.dart';
import 'package:diamond_aevum/core/services/local_receipt_service.dart';
import 'package:diamond_aevum/core/services/native_security_service.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/features/settings/widgets/api_key_setup_screen.dart';
import 'package:diamond_aevum/features/settings/widgets/local_model_setup_screen.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _receipt = '{"importo": 16.6, "valuta": "EUR", '
    '"data": "2026-12-20", "ora": "18:42", "posto": "Bar Centrale"}';

AiHttpResponse _http(int status, Object body) =>
    (status: status, body: jsonEncode(body), retryAfter: null);

AiHttpResponse _claude(String stop, [List<Object> content = const <Object>[]]) =>
    _http(200, <String, Object>{
      'model': ClaudeReceiptService.model,
      'stop_reason': stop,
      'content': content,
    });

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const MethodChannel security = MethodChannel('diamond_aevum/security');
  final Map<String, String> secrets = <String, String>{};
  late Directory dir;
  late String photo;

  setUp(() async {
    secrets.clear();
    NativeSecurityService.secureStorageEnabledInTests = true;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(security, (MethodCall call) async {
      final Map<Object?, Object?> args =
          call.arguments as Map<Object?, Object?>? ?? <Object?, Object?>{};
      final String key = args['key'] as String? ?? '';
      switch (call.method) {
        case 'writeSecureValue':
          secrets[key] = args['value']! as String;
          return true;
        case 'readSecureValue':
          return secrets[key];
        case 'deleteSecureValue':
          secrets.remove(key);
          return true;
      }
      return null;
    });
    SharedPreferences.setMockInitialValues(<String, Object>{});
    dir = Directory.systemTemp.createTempSync('receipt_providers');
    photo = '${dir.path}/photo.jpg';
    File(photo).writeAsBytesSync(<int>[0xFF, 0xD8, 0xFF, 1, 2, 3]);
  });
  tearDown(() {
    NativeSecurityService.secureStorageEnabledInTests = false;
    ClaudeReceiptService.sendOverride = null;
    ChatGptReceiptService.sendOverride = null;
    ClaudeReceiptService.verifyKeyOverride = null;
    LocalReceiptService.sendOverride = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(security, null);
    dir.deleteSync(recursive: true);
  });

  group('Claude', () {
    late List<Map<String, Object>> sent;
    void answers(List<AiHttpResponse> list) {
      sent = <Map<String, Object>>[];
      ClaudeReceiptService.sendOverride = (Map<String, Object> body) async {
        sent.add(body);
        return list[sent.length - 1];
      };
    }

    Future<ReceiptScanResult> scan() => ClaudeReceiptService.analyzeReceiptImage(
          imagePath: photo,
          apiKey: 'chiave',
        );

    test('reads the receipt after the other blocks', () async {
      answers(<AiHttpResponse>[
        _claude('end_turn', <Object>[
          <String, String>{'type': 'thinking', 'thinking': ''},
          <String, String>{'type': 'text', 'text': _receipt},
        ]),
      ]);
      final ReceiptScanResult r = await scan();
      expect(r.errorCode, isNull);
      expect(r.data?.amount, 16.6);
      expect(r.data?.merchant, 'Bar Centrale');
      expect(sent.single['model'], 'claude-opus-5-6');
      expect(sent.single.keys, isNot(contains('temperature')));
      expect(jsonEncode(sent.single), isNot(contains('chiave')));
    });

    test('asks again when the schema was not respected, only once', () async {
      answers(<AiHttpResponse>[
        _claude('schema_enforcement_failed'),
        _claude('end_turn', <Object>[
          <String, String>{'type': 'text', 'text': _receipt},
        ]),
      ]);
      expect((await scan()).data?.amount, 16.6);
      answers(List<AiHttpResponse>.filled(
        3,
        _claude('schema_enforcement_failed'),
      ));
      expect((await scan()).errorCode, 'parse_error');
      expect(sent.length, 2);
    });

    test('errors', () async {
      for (final (AiHttpResponse res, String code) in <(AiHttpResponse, String)>[
        (_claude('refusal'), 'safety'),
        (_claude('max_tokens'), 'parse_error'),
        (_http(401, <String, Object>{}), 'invalid_key'),
        (_http(402, <String, Object>{}), 'no_credit'),
        (_http(429, <String, Object>{}), 'quota'),
        (_http(529, <String, Object>{}), 'server_overload'),
        ((status: -1, body: '', retryAfter: null), 'network'),
      ]) {
        answers(List<AiHttpResponse>.filled(3, res));
        expect((await scan()).errorCode, code);
      }
    });
  });

  group('local model', () {
    test('addresses', () {
      String? uri(String raw) =>
          LocalReceiptService.parseAddress(raw).uri?.toString();
      String? error(String raw) => LocalReceiptService.parseAddress(raw).errorCode;

      expect(uri('192.168.1.10:11434'), 'http://192.168.1.10:11434/v1');
      expect(uri(' http://localhost:1234/v1/ '), 'http://localhost:1234/v1');
      expect(uri('pc.local:8080'), 'http://pc.local:8080/v1');
      expect(uri('https://ai.example.com/api/v1/chat/completions'),
          'https://ai.example.com/api/v1');
      expect(uri('ai.example.com'), 'https://ai.example.com/v1');
      expect(uri('100.100.1.2:11434'), 'http://100.100.1.2:11434/v1');
      expect(error('http://ai.example.com'), 'address_needs_https');
      expect(error('http://8.8.8.8:11434'), 'address_needs_https');
      expect(error('http://192.168.1.10.example.com'), 'address_needs_https');
      for (final String bad in <String>[
        '',
        'due parole',
        'ftp://192.168.1.2',
        'http://utente:pw@192.168.1.2',
      ]) {
        expect(error(bad), 'address_invalid', reason: bad);
      }
    });

    test('with a real server on the network', () async {
      await HttpOverrides.runWithHttpOverrides(() async {
        final HttpServer server =
            await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
        final List<Map<String, dynamic>> asked = <Map<String, dynamic>>[];
        server.listen((HttpRequest req) async {
          final String body = await utf8.decodeStream(req);
          final HttpResponse res = req.response;
          Object answer = <String, Object>{};
          if (req.headers.value('authorization') != 'Bearer segreto') {
            res.statusCode = 401;
          } else if (req.uri.path == '/v1/models') {
            answer = <String, Object>{
              'data': <Object>[
                <String, String>{'id': 'qwen-vl'},
                <String, String>{'id': 'nomic-embed-text'},
                <String, String>{'id': 'gemma-vision'},
              ],
            };
          } else {
            final Map<String, dynamic> q =
                jsonDecode(body) as Map<String, dynamic>;
            asked.add(q);
            if (q['model'] == 'solo-testo') {
              res.statusCode = 500;
              answer = <String, Object>{
                'error': <String, String>{
                  'message': 'image input is not supported',
                },
              };
            } else if (q.containsKey('response_format')) {
              res.statusCode = 400;
            } else {
              answer = <String, Object>{
                'choices': <Object>[
                  <String, Object>{
                    'message': <String, String>{
                      'content': 'Ecco:\n```json\n$_receipt\n```',
                    },
                  },
                ],
              };
            }
          }
          res.write(jsonEncode(answer));
          await res.close();
        });
        final int port = server.port;
        LocalModelConfig config(String model, [String key = 'segreto']) =>
            LocalModelConfig(
              address: '127.0.0.1:$port',
              model: model,
              apiKey: key,
            );

        expect((await LocalReceiptService.listModels(config(''))).models,
            <String>['gemma-vision', 'qwen-vl']);
        expect((await LocalReceiptService.listModels(config('', ''))).errorCode,
            'invalid_key');
        expect((await LocalReceiptService.verify(config('qwen-vl'))).errorCode,
            isNull);
        expect(
          (await LocalReceiptService.verify(config('solo-testo'))).errorCode,
          'no_vision',
        );
        asked.clear();
        final ReceiptScanResult r =
            await LocalReceiptService.analyzeReceiptImage(
          imagePath: photo,
          config: config('qwen-vl'),
        );
        expect(r.data?.amount, 16.6);
        expect(asked.length, 2, reason: 'again without the schema');
        await server.close(force: true);
        expect((await LocalReceiptService.verify(config('qwen-vl'))).errorCode,
            'network');
      }, _RealNetwork());
    });
  });

  group('ChatGPT', () {
    late List<Map<String, Object>> sent;
    void answers(List<AiHttpResponse> list) {
      sent = <Map<String, Object>>[];
      ChatGptReceiptService.sendOverride = (Map<String, Object> body) async {
        sent.add(body);
        return list[sent.length - 1];
      };
    }

    AiHttpResponse message(Map<String, String> part) =>
        _http(200, <String, Object>{
          'model': ChatGptReceiptService.model,
          'status': 'completed',
          'output': <Object>[
            <String, Object>{'type': 'reasoning', 'summary': <Object>[]},
            <String, Object>{
              'type': 'message',
              'role': 'assistant',
              'content': <Object>[part],
            },
          ],
        });
    AiHttpResponse incomplete(String reason) => _http(200, <String, Object>{
          'status': 'incomplete',
          'incomplete_details': <String, String>{'reason': reason},
          'output': <Object>[],
        });
    AiHttpResponse refused(int status, String type, String code) =>
        _http(status, <String, Object>{
          'error': <String, String>{
            'message': 'x',
            'type': type,
            'code': code,
          },
        });

    Future<ReceiptScanResult> scan() =>
        ChatGptReceiptService.analyzeReceiptImage(
          imagePath: photo,
          apiKey: 'chiave',
        );

    test('reads the receipt and asks not to save it', () async {
      answers(<AiHttpResponse>[
        message(<String, String>{'type': 'output_text', 'text': _receipt}),
      ]);
      final ReceiptScanResult r = await scan();
      expect(r.errorCode, isNull);
      expect(r.data?.amount, 16.6);
      expect(r.data?.merchant, 'Bar Centrale');
      expect(sent.single['store'], isFalse);
      expect(jsonEncode(sent.single), contains('data:image/jpeg;base64,'));
      expect(jsonEncode(sent.single), isNot(contains('chiave')));
    });

    test('errors: an empty balance is not asked again', () async {
      for (final (AiHttpResponse res, String code, int times)
          in <(AiHttpResponse, String, int)>[
        (message(<String, String>{'type': 'refusal', 'refusal': 'no'}),
            'safety', 1),
        (incomplete('content_filter'), 'safety', 1),
        (incomplete('max_output_tokens'), 'parse_error', 1),
        (refused(401, 'invalid_request_error', 'invalid_api_key'),
            'invalid_key', 1),
        (refused(429, 'insufficient_quota', 'credit_balance_exhausted'),
            'no_credit', 1),
        (refused(429, 'x', 'project_spend_limit_exceeded'), 'no_credit', 1),
        (refused(429, 'requests', 'rate_limit_exceeded'), 'quota', 3),
        (_http(503, <String, Object>{}), 'server_overload', 3),
        ((status: -1, body: '', retryAfter: null), 'network', 3),
      ]) {
        answers(List<AiHttpResponse>.filled(3, res));
        expect((await scan()).errorCode, code);
        expect(sent, hasLength(times), reason: code);
      }
    });
  });

  test('who reads: choice, disabled engines, update from 0.4.6, erase',
      () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'receipt_preferred_engine_v1': 'ai',
      'receipt_ocr_enabled_v1': true,
    });
    AppSettingsController s = AppSettingsController();
    await s.load();
    await s.setGeminiApiKey('g');
    await s.acceptGeminiPrivacyConsent();
    expect(s.effectiveReceiptEngine, ReceiptScanEngine.gemini,
        reason: "'ai' of 0.4.6 was Gemini");

    await s.setClaudeApiKey('c');
    expect(s.readyReceiptEngines, isNot(contains(ReceiptScanEngine.claude)),
        reason: 'no consent yet');
    await s.acceptClaudePrivacyConsent();
    await s.setChatGptApiKey('o');
    expect(s.readyReceiptEngines, isNot(contains(ReceiptScanEngine.chatgpt)));
    await s.acceptChatGptPrivacyConsent();
    await s.setLocalModel(const LocalModelConfig(
      address: '192.168.1.2:11434',
      model: 'qwen-vl',
      apiKey: 'l',
    ));
    expect(s.readyReceiptEngines, ReceiptScanEngine.values);
    await s.setPreferredReceiptEngine(ReceiptScanEngine.local);

    s = AppSettingsController();
    await s.load();
    expect(s.effectiveReceiptEngine, ReceiptScanEngine.local);
    expect(s.localModel?.apiKey, 'l');
    expect(secrets.values, containsAll(<String>['g', 'c', 'o', 'l']));
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    for (final String key in prefs.getKeys()) {
      expect(<String>['g', 'c', 'o', 'l'], isNot(contains(prefs.get(key))));
    }

    await s.setLocalModelEnabled(false);
    expect(s.effectiveReceiptEngine, isNot(ReceiptScanEngine.local));
    await s.eraseAllData();
    expect(secrets, isEmpty);
    expect(s.readyReceiptEngines, isEmpty);
  });

  Future<AppSettingsController> show(
    WidgetTester tester,
    Widget Function(AppSettingsController s) screen,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final AppSettingsController s = AppSettingsController();
    await s.load();
    await s.acceptClaudePrivacyConsent();
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: screen(s),
      ),
    );
    await tester.pumpAndSettle();
    return s;
  }

  testWidgets('a Claude key without credit is saved, and says so', (
    WidgetTester tester,
  ) async {
    ClaudeReceiptService.verifyKeyOverride =
        (_) async => (errorCode: 'no_credit', detail: 'Credit too low');
    final AppSettingsController s = await show(
      tester,
      (AppSettingsController s) =>
          ApiKeySetupScreen(settings: s, provider: ApiKeyProvider.claude),
    );
    await tester.enterText(find.byType(TextField), 'chiave');
    await tester.pump();
    await tester.tap(find.text('Salva'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(s.claudeApiKey, 'chiave');
    expect(find.textContaining('credito'), findsWidgets);
  });

  testWidgets('the local model is found, tried and saved', (
    WidgetTester tester,
  ) async {
    bool vision = false;
    LocalReceiptService.sendOverride =
        (Uri uri, Map<String, Object>? body) async => body == null
            ? _http(200, <String, Object>{
                'data': <Object>[
                  <String, String>{'id': 'qwen-vl'},
                ],
              })
            : vision
                ? _http(200, <String, Object>{})
                : _http(400, <String, String>{'error': 'no vision support'});
    final AppSettingsController s = await show(
      tester,
      (AppSettingsController s) => LocalModelSetupScreen(settings: s),
    );
    final AppLocalizations l10n = lookupAppLocalizations(const Locale('it'));
    final Finder address = find.byKey(const ValueKey<String>('local-address'));

    await tester.enterText(address, 'http://ai.example.com');
    await tester.pump();
    await tester.ensureVisible(find.text(l10n.localModelFindAction));
    await tester.tap(find.text(l10n.localModelFindAction));
    await tester.pumpAndSettle();
    expect(find.text(l10n.localModelAddressHttps), findsOneWidget);

    await tester.enterText(address, '192.168.1.10:11434');
    await tester.pump();
    await tester.ensureVisible(find.text(l10n.localModelFindAction));
    await tester.tap(find.text(l10n.localModelFindAction));
    await tester.pumpAndSettle();
    expect(find.text('qwen-vl'), findsWidgets);

    Future<void> save() async {
      await tester.tap(find.text('Salva'));
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
    }

    await save();
    expect(find.text(l10n.localModelNoVision), findsOneWidget);
    expect(s.localModel, isNull);
    await tester.tap(find.text(l10n.localModelFixAction));
    await tester.pumpAndSettle();
    vision = true;
    await save();
    expect(find.text(l10n.localModelWorkingTitle), findsOneWidget);
    expect(s.localModel?.model, 'qwen-vl');
    expect(s.effectiveReceiptEngine, ReceiptScanEngine.local);
  });
}

/// The test binding blocks the network: this brings it back.
class _RealNetwork extends HttpOverrides {}
