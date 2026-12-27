import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

/// Livello icone **PixiiUI** per Diamond-Aevum.
///
/// Centralizza tutte le icone a tratto geometrico pulito (regular / fill)
/// combinando `CupertinoIcons` (stile Apple HIG) e icone vettoriali arrotondate
/// per categorie finanziarie e controlli UI.
class PixiiIcons {
  PixiiIcons._();

  // Navigazione principale (5 tab con Home al centro)
  static IconData get finance => CupertinoIcons.graph_square;
  static IconData get financeFill => CupertinoIcons.graph_square_fill;

  static IconData get budget => CupertinoIcons.chart_pie;
  static IconData get budgetFill => CupertinoIcons.chart_pie_fill;

  static IconData get home => CupertinoIcons.house;
  static IconData get homeFill => CupertinoIcons.house_fill;

  static IconData get calendar => CupertinoIcons.calendar;
  static IconData get calendarFill => CupertinoIcons.calendar_today;

  static IconData get settings => CupertinoIcons.slider_horizontal_3;
  static IconData get settingsFill => CupertinoIcons.slider_horizontal_3;

  // Azioni e controlli UI
  static IconData get add => CupertinoIcons.plus;
  static IconData get edit => CupertinoIcons.pencil;
  static IconData get delete => CupertinoIcons.trash;
  static IconData get check => CupertinoIcons.check_mark;
  static IconData get checkCircle => CupertinoIcons.check_mark_circled_solid;
  static IconData get circle => CupertinoIcons.circle;
  static IconData get chevronLeft => CupertinoIcons.chevron_left;
  static IconData get chevronRight => CupertinoIcons.chevron_right;
  static IconData get chevronDown => CupertinoIcons.chevron_down;
  static IconData get chevronUp => CupertinoIcons.chevron_up;
  static IconData get arrowUpRight => CupertinoIcons.arrow_up_right;
  static IconData get arrowDownLeft => CupertinoIcons.arrow_down_left;
  static IconData get arrowRight => CupertinoIcons.arrow_right;
  static IconData get arrowLeft => CupertinoIcons.arrow_left;
  static IconData get close => CupertinoIcons.xmark;
  static IconData get search => CupertinoIcons.search;
  static IconData get sparkles => CupertinoIcons.sparkles;
  static IconData get sparklesFill => CupertinoIcons.sparkles;
  static IconData get globe => CupertinoIcons.globe;
  static IconData get palette => CupertinoIcons.paintbrush;
  static IconData get sun => CupertinoIcons.sun_max;
  static IconData get moon => CupertinoIcons.moon;
  static IconData get autoTheme => CupertinoIcons.circle_lefthalf_fill;
  static IconData get user => CupertinoIcons.person;
  static IconData get mail => CupertinoIcons.mail;
  static IconData get cake => CupertinoIcons.gift;
  static IconData get wallet => CupertinoIcons.creditcard;
  static IconData get clock => CupertinoIcons.clock;
  static IconData get tag => CupertinoIcons.tag;
  static IconData get repeat => CupertinoIcons.arrow_2_circlepath;
  static IconData get info => CupertinoIcons.info_circle;
  static IconData get payday => CupertinoIcons.star_fill;
  static IconData get bell => CupertinoIcons.bell;
  static IconData get bellFill => CupertinoIcons.bell_fill;
  static IconData get download => CupertinoIcons.arrow_down_circle;
  static IconData get cloud => CupertinoIcons.cloud;
  static IconData get link => CupertinoIcons.link;
  static IconData get camera => CupertinoIcons.camera;
  static IconData get gallery => CupertinoIcons.photo;
  static IconData get author => CupertinoIcons.person_crop_circle;
  static IconData get license => CupertinoIcons.doc_text;
  static IconData get server => CupertinoIcons.desktopcomputer;
  static IconData get receiptScan => CupertinoIcons.doc_text_viewfinder;
  static IconData get ocrScan => CupertinoIcons.doc_text_search;
  static IconData get imageEnhance => CupertinoIcons.wand_stars;
  static IconData get budgetGoal => CupertinoIcons.gauge;
  static IconData get lock => CupertinoIcons.lock;
  static IconData get lockShield => CupertinoIcons.lock_shield;
  static IconData get biometric => Icons.fingerprint_rounded;
  static IconData get eye => CupertinoIcons.eye;
  static IconData get eyeSlash => CupertinoIcons.eye_slash;
  static IconData get backspace => CupertinoIcons.delete_left;
  static IconData get exportFile => CupertinoIcons.share;
  static IconData get importFile => CupertinoIcons.arrow_down_doc;

  /// Catalogo icone selezionabili dall'utente per le categorie Entrate / Uscite.
  static final Map<String, IconData> categoryIcons = <String, IconData>{
    'salary': CupertinoIcons.money_euro_circle,
    'gift': CupertinoIcons.gift,
    'coins': Icons.savings_rounded,
    'loan': Icons.account_balance_rounded,
    'baby': Icons.child_friendly_rounded,
    'shield': CupertinoIcons.shield_lefthalf_fill,
    'other': CupertinoIcons.ellipsis_circle,
    'leisure': CupertinoIcons.game_controller,
    'health': CupertinoIcons.heart,
    'shopping': CupertinoIcons.bag,
    'transport': CupertinoIcons.tram_fill,
    'study': CupertinoIcons.book,
    'beauty': CupertinoIcons.sparkles,
    'work': CupertinoIcons.briefcase,
    'fuel': Icons.local_gas_station_rounded,
    'home': CupertinoIcons.house,
    'food': Icons.restaurant_rounded,
    'coffee': Icons.coffee_rounded,
    'travel': CupertinoIcons.airplane,
    'fitness': Icons.fitness_center_rounded,
    'music': CupertinoIcons.headphones,
    'pet': Icons.pets_rounded,
    'tech': CupertinoIcons.device_laptop,
    'receipt': CupertinoIcons.doc_text,
  };

  static IconData resolveCategory(String key) {
    return categoryIcons[key] ?? CupertinoIcons.tag;
  }
}
