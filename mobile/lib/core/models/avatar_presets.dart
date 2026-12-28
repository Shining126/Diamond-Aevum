import 'package:material_ui/material_ui.dart';

/// Procedural avatar background preset compiled from the 46 original SVG designs
/// (`mesh-styles` + `theme-palettes`) and rendered natively on the GPU at 120fps.
class AvatarMeshPreset {
  const AvatarMeshPreset({
    required this.id,
    required this.group,
    required this.label,
    required this.rotationDeg,
    required this.baseColor,
    required this.deepColor,
    required this.midColor,
    required this.auraColor,
    required this.lightCornerColor,
  });

  final String id;
  final String group;
  final String label;
  final double rotationDeg;
  final Color baseColor;
  final Color deepColor;
  final Color midColor;
  final Color auraColor;
  final Color lightCornerColor;
}

const List<AvatarMeshPreset> kAvatarMeshPresets = <AvatarMeshPreset>[
  AvatarMeshPreset(id: 'mesh_01_midnight_violet_amethyst_orchid', group: 'mesh', label: 'Midnight Violet / Royal Amethyst / Orchid Radiance', rotationDeg: -8, baseColor: Color(0xFFDA70D6), deepColor: Color(0xFF2E0854), midColor: Color(0xFF4B0563), auraColor: Color(0xFF800080), lightCornerColor: Color(0xFFDA70D6)),
  AvatarMeshPreset(id: 'mesh_02_deep_woodland_verdant_neon_lime', group: 'mesh', label: 'Deep Woodland / Verdant Surge / Neon Lime Pulse', rotationDeg: 10, baseColor: Color(0xFF39FF14), deepColor: Color(0xFF002200), midColor: Color(0xFF004300), auraColor: Color(0xFF008000), lightCornerColor: Color(0xFF39FF14)),
  AvatarMeshPreset(id: 'mesh_03_onyx_magenta_yellow', group: 'mesh', label: 'Onyx / Magenta / Yellow', rotationDeg: -12, baseColor: Color(0xFFFFFF00), deepColor: Color(0xFF0A0A0A), midColor: Color(0xFF600660), auraColor: Color(0xFFFF00FF), lightCornerColor: Color(0xFFFFFF00)),
  AvatarMeshPreset(id: 'mesh_04_espresso_burnt_peach_apricot', group: 'mesh', label: 'Espresso / Burnt Peach / Soft Apricot', rotationDeg: 6, baseColor: Color(0xFFFFDAB9), deepColor: Color(0xFF4E2C23), midColor: Color(0xFF824437), auraColor: Color(0xFFE2725B), lightCornerColor: Color(0xFFFFDAB9)),
  AvatarMeshPreset(id: 'mesh_05_midnight_violet_blue_violet_lavender', group: 'mesh', label: 'Midnight Violet / Blue Violet / Lavender', rotationDeg: -6, baseColor: Color(0xFFE6E6FA), deepColor: Color(0xFF240A24), midColor: Color(0xFF4D185F), auraColor: Color(0xFF9932CC), lightCornerColor: Color(0xFFE6E6FA)),
  AvatarMeshPreset(id: 'mesh_06_onyx_blue_slate_alabaster', group: 'mesh', label: 'Onyx / Blue Slate / Alabaster Grey', rotationDeg: 8, baseColor: Color(0xFFE5E4E2), deepColor: Color(0xFF0A0A0A), midColor: Color(0xFF242B30), auraColor: Color(0xFF536878), lightCornerColor: Color(0xFFE5E4E2)),
  AvatarMeshPreset(id: 'mesh_07_inferno_periwinkle_bright_snow', group: 'mesh', label: 'Inferno / Periwinkle / Bright Snow', rotationDeg: -10, baseColor: Color(0xFFFAFBFD), deepColor: Color(0xFFAA0003), midColor: Color(0xFFB13F4F), auraColor: Color(0xFFBFB4DC), lightCornerColor: Color(0xFFFAFBFD)),
  AvatarMeshPreset(id: 'mesh_08_magenta_flame_cotton_candy_lilac', group: 'mesh', label: 'Magenta Flame / Cotton Candy / Lilac Whisper', rotationDeg: 12, baseColor: Color(0xFFFFF0F5), deepColor: Color(0xFFC71585), midColor: Color(0xFFDB4D9A), auraColor: Color(0xFFFFB6C1), lightCornerColor: Color(0xFFFFF0F5)),
  AvatarMeshPreset(id: 'mesh_09_dark_wine_ash_grey_linen', group: 'mesh', label: 'Dark Wine / Ash Grey / Linen', rotationDeg: -5, baseColor: Color(0xFFF0E5DE), deepColor: Color(0xFF6F1D1B), midColor: Color(0xFF85554D), auraColor: Color(0xFFADBDAB), lightCornerColor: Color(0xFFF0E5DE)),
  AvatarMeshPreset(id: 'mesh_10_onyx_indigo_blue_violet', group: 'mesh', label: 'Onyx / Indigo / Blue Violet', rotationDeg: 9, baseColor: Color(0xFF8A2BE2), deepColor: Color(0xFF0B0B0D), midColor: Color(0xFF210736), auraColor: Color(0xFF4B0082), lightCornerColor: Color(0xFF8A2BE2)),
  AvatarMeshPreset(id: 'mesh_11_indigo_ink_crimson_green_yellow', group: 'mesh', label: 'Indigo Ink / Classic Crimson / Green Yellow', rotationDeg: -14, baseColor: Color(0xFFADFF30), deepColor: Color(0xFF240060), midColor: Color(0xFF640653), auraColor: Color(0xFFDB123C), lightCornerColor: Color(0xFFADFF30)),
];

const List<AvatarMeshPreset> kAvatarPalettePresets = <AvatarMeshPreset>[
  AvatarMeshPreset(id: 'palette_custom_01_EF4444', group: 'palette', label: 'Palette Custom 01 (#EF4444)', rotationDeg: -10, baseColor: Color(0xFFFFB99B), deepColor: Color(0xFF560F0F), midColor: Color(0xFF8C2222), auraColor: Color(0xFFEF4444), lightCornerColor: Color(0xFFFFB99B)),
  AvatarMeshPreset(id: 'palette_custom_02_DC2626', group: 'palette', label: 'Palette Custom 02 (#DC2626)', rotationDeg: -10, baseColor: Color(0xFFFFAE8B), deepColor: Color(0xFF4F0404), midColor: Color(0xFF801010), auraColor: Color(0xFFDC2626), lightCornerColor: Color(0xFFFFAE8B)),
  AvatarMeshPreset(id: 'palette_custom_03_F43F5E', group: 'palette', label: 'Palette Custom 03 (#F43F5E)', rotationDeg: -10, baseColor: Color(0xFFFFA497), deepColor: Color(0xFF580D1A), midColor: Color(0xFF8F1E32), auraColor: Color(0xFFF43F5E), lightCornerColor: Color(0xFFFFA497)),
  AvatarMeshPreset(id: 'palette_custom_04_EC4899', group: 'palette', label: 'Palette Custom 04 (#EC4899)', rotationDeg: -10, baseColor: Color(0xFFFF9EB0), deepColor: Color(0xFF551133), midColor: Color(0xFF8A2457), auraColor: Color(0xFFEC4899), lightCornerColor: Color(0xFFFF9EB0)),
  AvatarMeshPreset(id: 'palette_custom_05_D946EF', group: 'palette', label: 'Palette Custom 05 (#D946EF)', rotationDeg: -10, baseColor: Color(0xFFFF9CEE), deepColor: Color(0xFF4D1056), midColor: Color(0xFF7E238C), auraColor: Color(0xFFD946EF), lightCornerColor: Color(0xFFFF9CEE)),
  AvatarMeshPreset(id: 'palette_custom_06_A855F7', group: 'palette', label: 'Palette Custom 06 (#A855F7)', rotationDeg: -10, baseColor: Color(0xFFEEA3FF), deepColor: Color(0xFF381659), midColor: Color(0xFF5F2C90), auraColor: Color(0xFFA855F7), lightCornerColor: Color(0xFFEEA3FF)),
  AvatarMeshPreset(id: 'palette_custom_07_8B5CF6', group: 'palette', label: 'Palette Custom 07 (#8B5CF6)', rotationDeg: -10, baseColor: Color(0xFFDCA7FF), deepColor: Color(0xFF2C1959), midColor: Color(0xFF4D3090), auraColor: Color(0xFF8B5CF6), lightCornerColor: Color(0xFFDCA7FF)),
  AvatarMeshPreset(id: 'palette_custom_08_6366F1', group: 'palette', label: 'Palette Custom 08 (#6366F1)', rotationDeg: -10, baseColor: Color(0xFFC3ACFF), deepColor: Color(0xFF1C1D57), midColor: Color(0xFF35378D), auraColor: Color(0xFF6366F1), lightCornerColor: Color(0xFFC3ACFF)),
  AvatarMeshPreset(id: 'palette_custom_09_3B82F6', group: 'palette', label: 'Palette Custom 09 (#3B82F6)', rotationDeg: -10, baseColor: Color(0xFF949DFF), deepColor: Color(0xFF0B2959), midColor: Color(0xFF1C4890), auraColor: Color(0xFF3B82F6), lightCornerColor: Color(0xFF949DFF)),
  AvatarMeshPreset(id: 'palette_custom_10_2563EB', group: 'palette', label: 'Palette Custom 10 (#2563EB)', rotationDeg: -10, baseColor: Color(0xFF898AFF), deepColor: Color(0xFF031C55), midColor: Color(0xFF0F358A), auraColor: Color(0xFF2563EB), lightCornerColor: Color(0xFF898AFF)),
  AvatarMeshPreset(id: 'palette_custom_11_0EA5E9', group: 'palette', label: 'Palette Custom 11 (#0EA5E9)', rotationDeg: -10, baseColor: Color(0xFF7BAFFF), deepColor: Color(0xFF003A54), midColor: Color(0xFF055F88), auraColor: Color(0xFF0EA5E9), lightCornerColor: Color(0xFF7BAFFF)),
  AvatarMeshPreset(id: 'palette_custom_12_06B6D4', group: 'palette', label: 'Palette Custom 12 (#06B6D4)', rotationDeg: -10, baseColor: Color(0xFF77C2FF), deepColor: Color(0xFF00414C), midColor: Color(0xFF026A7C), auraColor: Color(0xFF06B6D4), lightCornerColor: Color(0xFF77C2FF)),
  AvatarMeshPreset(id: 'palette_custom_13_14B8A6', group: 'palette', label: 'Palette Custom 13 (#14B8A6)', rotationDeg: -10, baseColor: Color(0xFF82E7FF), deepColor: Color(0xFF00423B), midColor: Color(0xFF076B60), auraColor: Color(0xFF14B8A6), lightCornerColor: Color(0xFF82E7FF)),
  AvatarMeshPreset(id: 'palette_custom_14_10B981', group: 'palette', label: 'Palette Custom 14 (#10B981)', rotationDeg: -10, baseColor: Color(0xFF7FFFFB), deepColor: Color(0xFF00432D), midColor: Color(0xFF066C4A), auraColor: Color(0xFF10B981), lightCornerColor: Color(0xFF7FFFFB)),
  AvatarMeshPreset(id: 'palette_custom_15_22C55E', group: 'palette', label: 'Palette Custom 15 (#22C55E)', rotationDeg: -10, baseColor: Color(0xFF8BFFD8), deepColor: Color(0xFF03471C), midColor: Color(0xFF0E7333), auraColor: Color(0xFF22C55E), lightCornerColor: Color(0xFF8BFFD8)),
  AvatarMeshPreset(id: 'palette_custom_16_84CC16', group: 'palette', label: 'Palette Custom 16 (#84CC16)', rotationDeg: -10, baseColor: Color(0xFFA8FF82), deepColor: Color(0xFF2C4900), midColor: Color(0xFF4B7708), auraColor: Color(0xFF84CC16), lightCornerColor: Color(0xFFA8FF82)),
  AvatarMeshPreset(id: 'palette_custom_17_EAB308', group: 'palette', label: 'Palette Custom 17 (#EAB308)', rotationDeg: -10, baseColor: Color(0xFFF7FF78), deepColor: Color(0xFF544000), midColor: Color(0xFF886803), auraColor: Color(0xFFEAB308), lightCornerColor: Color(0xFFF7FF78)),
  AvatarMeshPreset(id: 'palette_custom_18_F59E0B', group: 'palette', label: 'Palette Custom 18 (#F59E0B)', rotationDeg: -10, baseColor: Color(0xFFFFF579), deepColor: Color(0xFF583700), midColor: Color(0xFF8F5B04), auraColor: Color(0xFFF59E0B), lightCornerColor: Color(0xFFFFF579)),
  AvatarMeshPreset(id: 'palette_custom_19_F97316', group: 'palette', label: 'Palette Custom 19 (#F97316)', rotationDeg: -10, baseColor: Color(0xFFFFDA7F), deepColor: Color(0xFF5A2500), midColor: Color(0xFF924008), auraColor: Color(0xFFF97316), lightCornerColor: Color(0xFFFFDA7F)),
  AvatarMeshPreset(id: 'palette_custom_20_EA580C', group: 'palette', label: 'Palette Custom 20 (#EA580C)', rotationDeg: -10, baseColor: Color(0xFFFFCF7A), deepColor: Color(0xFF541D00), midColor: Color(0xFF883204), auraColor: Color(0xFFEA580C), lightCornerColor: Color(0xFFFFCF7A)),
  AvatarMeshPreset(id: 'palette_custom_21_FB7185', group: 'palette', label: 'Palette Custom 21 (#FB7185)', rotationDeg: -10, baseColor: Color(0xFFFFBEB2), deepColor: Color(0xFF5A212A), midColor: Color(0xFF923D4A), auraColor: Color(0xFFFB7185), lightCornerColor: Color(0xFFFFBEB2)),
  AvatarMeshPreset(id: 'palette_custom_22_C084FC', group: 'palette', label: 'Palette Custom 22 (#C084FC)', rotationDeg: -10, baseColor: Color(0xFFF2BCFF), deepColor: Color(0xFF42295B), midColor: Color(0xFF6E4993), auraColor: Color(0xFFC084FC), lightCornerColor: Color(0xFFF2BCFF)),
  AvatarMeshPreset(id: 'palette_custom_23_38BDF8', group: 'palette', label: 'Palette Custom 23 (#38BDF8)', rotationDeg: -10, baseColor: Color(0xFF92BDFF), deepColor: Color(0xFF0A4159), midColor: Color(0xFF1A6C91), auraColor: Color(0xFF38BDF8), lightCornerColor: Color(0xFF92BDFF)),
  AvatarMeshPreset(id: 'palette_custom_24_2DD4BF', group: 'palette', label: 'Palette Custom 24 (#2DD4BF)', rotationDeg: -10, baseColor: Color(0xFF91ECFF), deepColor: Color(0xFF074C44), midColor: Color(0xFF147C6F), auraColor: Color(0xFF2DD4BF), lightCornerColor: Color(0xFF91ECFF)),
  AvatarMeshPreset(id: 'palette_custom_25_4ADE80', group: 'palette', label: 'Palette Custom 25 (#4ADE80)', rotationDeg: -10, baseColor: Color(0xFFA2FFE0), deepColor: Color(0xFF135029), midColor: Color(0xFF268247), auraColor: Color(0xFF4ADE80), lightCornerColor: Color(0xFFA2FFE0)),
  AvatarMeshPreset(id: 'palette_custom_26_FACC15', group: 'palette', label: 'Palette Custom 26 (#FACC15)', rotationDeg: -10, baseColor: Color(0xFFF2FF7F), deepColor: Color(0xFF5A4800), midColor: Color(0xFF927607), auraColor: Color(0xFFFACC15), lightCornerColor: Color(0xFFF2FF7F)),
  AvatarMeshPreset(id: 'palette_custom_27_FB923C', group: 'palette', label: 'Palette Custom 27 (#FB923C)', rotationDeg: -10, baseColor: Color(0xFFFFE494), deepColor: Color(0xFF5A2F0B), midColor: Color(0xFF92521C), auraColor: Color(0xFFFB923C), lightCornerColor: Color(0xFFFFE494)),
  AvatarMeshPreset(id: 'palette_custom_28_B45309', group: 'palette', label: 'Palette Custom 28 (#B45309)', rotationDeg: -10, baseColor: Color(0xFFFFDB7A), deepColor: Color(0xFF411C00), midColor: Color(0xFF692F03), auraColor: Color(0xFFB45309), lightCornerColor: Color(0xFFFFDB7A)),
  AvatarMeshPreset(id: 'palette_custom_29_A16207', group: 'palette', label: 'Palette Custom 29 (#A16207)', rotationDeg: -10, baseColor: Color(0xFFFFF079), deepColor: Color(0xFF3A2200), midColor: Color(0xFF5E3802), auraColor: Color(0xFFA16207), lightCornerColor: Color(0xFFFFF079)),
  AvatarMeshPreset(id: 'palette_custom_30_64748B', group: 'palette', label: 'Palette Custom 30 (#64748B)', rotationDeg: -10, baseColor: Color(0xFFBCC1E6), deepColor: Color(0xFF222932), midColor: Color(0xFF394351), auraColor: Color(0xFF64748B), lightCornerColor: Color(0xFFBCC1E6)),
  AvatarMeshPreset(id: 'palette_theme_01_dark_blue_4EA8DE', group: 'palette', label: 'Tema Dark (Blu) (#4EA8DE)', rotationDeg: -10, baseColor: Color(0xFFA4C2FF), deepColor: Color(0xFF143A50), midColor: Color(0xFF286082), auraColor: Color(0xFF4EA8DE), lightCornerColor: Color(0xFFA4C2FF)),
  AvatarMeshPreset(id: 'palette_theme_02_light_blue_1A73E8', group: 'palette', label: 'Tema Light (Blu) (#1A73E8)', rotationDeg: -10, baseColor: Color(0xFF8293FF), deepColor: Color(0xFF002454), midColor: Color(0xFF094088), auraColor: Color(0xFF1A73E8), lightCornerColor: Color(0xFF8293FF)),
  AvatarMeshPreset(id: 'palette_theme_03_purple_9C6BFF', group: 'palette', label: 'Tema Viola (#9C6BFF)', rotationDeg: -10, baseColor: Color(0xFFE1AEFF), deepColor: Color(0xFF331F5C), midColor: Color(0xFF583A95), auraColor: Color(0xFF9C6BFF), lightCornerColor: Color(0xFFE1AEFF)),
  AvatarMeshPreset(id: 'palette_theme_04_orange_F97316', group: 'palette', label: 'Tema Arancione (#F97316)', rotationDeg: -10, baseColor: Color(0xFFFFDA7F), deepColor: Color(0xFF5A2500), midColor: Color(0xFF924008), auraColor: Color(0xFFF97316), lightCornerColor: Color(0xFFFFDA7F)),
  AvatarMeshPreset(id: 'palette_theme_05_celestial_38BDF8', group: 'palette', label: 'Tema Celeste (#38BDF8)', rotationDeg: -10, baseColor: Color(0xFF92BDFF), deepColor: Color(0xFF0A4159), midColor: Color(0xFF1A6C91), auraColor: Color(0xFF38BDF8), lightCornerColor: Color(0xFF92BDFF)),
];

AvatarMeshPreset? findAvatarPresetById(String? id) {
  if (id == null || id.isEmpty) return null;
  for (final AvatarMeshPreset p in kAvatarMeshPresets) {
    if (p.id == id) return p;
  }
  for (final AvatarMeshPreset p in kAvatarPalettePresets) {
    if (p.id == id) return p;
  }
  return null;
}
