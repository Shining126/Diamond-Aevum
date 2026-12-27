import 'dart:async';
import 'dart:ui' show lerpDouble;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/ai_provider_icons.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';

/// Carosello automatico del Wizard (ogni 3 secondi):
/// - Striscia orizzontale continua con le **icone ufficiali grandi e centrate**
///   di **Google Gemini**, **ChatGPT** e **Claude** (con scala/opacità morbida
///   sui lati e scorrimento automatico fluido ogni 3 secondi).
/// - Scheda esplicativa sincronizzata sotto, auto-adattiva all'altezza del testo.
class AiReceiptCarousel extends StatefulWidget {
  const AiReceiptCarousel({super.key});

  @override
  State<AiReceiptCarousel> createState() => _AiReceiptCarouselState();
}

class _AiReceiptCarouselState extends State<AiReceiptCarousel> {
  static const int _initialPage = 300; // multiplo di 3 → parte sempre da Gemini

  late final PageController _pageCtrl;
  Timer? _autoTimer;
  double _currentPage = _initialPage.toDouble();
  int _activeIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageCtrl = PageController(
      initialPage: _initialPage,
      viewportFraction: 0.42,
    )..addListener(_onScroll);
    _startAutoScroll();
  }

  void _onScroll() {
    if (!_pageCtrl.hasClients) return;
    final double? page = _pageCtrl.page;
    if (page == null) return;
    setState(() {
      _currentPage = page;
    });
  }

  void _startAutoScroll() {
    _autoTimer?.cancel();
    _autoTimer = Timer.periodic(
      const Duration(seconds: 3),
      (_) {
        if (!mounted || !_pageCtrl.hasClients) return;
        _pageCtrl.nextPage(
          duration: const Duration(milliseconds: 560),
          curve: Curves.easeOutCubic,
        );
      },
    );
  }

  void _jumpToRelative(int targetMod) {
    if (!_pageCtrl.hasClients) return;
    final int cur = _currentPage.round();
    int diff = (targetMod - (cur % 3)) % 3;
    if (diff == 2) diff = -1;
    if (diff == 0) return;
    HapticFeedback.selectionClick();
    _pageCtrl.animateToPage(
      cur + diff,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
    );
    _startAutoScroll();
  }

  @override
  void dispose() {
    _autoTimer?.cancel();
    _pageCtrl
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    final List<({
      AiProviderKind provider,
      String badge,
      String title,
      String body,
    })> slides = <({
      AiProviderKind provider,
      String badge,
      String title,
      String body,
    })>[
      (
        provider: AiProviderKind.gemini,
        badge: 'Google Gemini',
        title: l10n.wizardAiSlide1Title,
        body: l10n.wizardAiSlide1Body,
      ),
      (
        provider: AiProviderKind.chatgpt,
        badge: 'ChatGPT',
        title: l10n.wizardAiSlide2Title,
        body: l10n.wizardAiSlide2Body,
      ),
      (
        provider: AiProviderKind.claude,
        badge: 'Claude',
        title: l10n.wizardAiSlide3Title,
        body: l10n.wizardAiSlide3Body,
      ),
    ];

    final ({
      AiProviderKind provider,
      String badge,
      String title,
      String body,
    }) activeSlide = slides[_activeIndex];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        // Icone ufficiali grandi e centrate che scorrono continuamente ogni 3s
        SizedBox(
          height: 128,
          child: PageView.builder(
            controller: _pageCtrl,
            onPageChanged: (int page) {
              setState(() => _activeIndex = page % slides.length);
              _startAutoScroll();
            },
            itemBuilder: (BuildContext _, int pageIndex) {
              final int mod = pageIndex % slides.length;
              final AiProviderKind provider = slides[mod].provider;
              final double dist = (_currentPage - pageIndex).abs().clamp(0.0, 1.0);
              final double scale = lerpDouble(1.0, 0.72, dist) ?? 1.0;
              final double opacity = lerpDouble(1.0, 0.34, dist) ?? 1.0;

              return Center(
                child: GestureDetector(
                  onTap: () {
                    if (dist > 0.1) {
                      HapticFeedback.selectionClick();
                      _pageCtrl.animateToPage(
                        pageIndex,
                        duration: const Duration(milliseconds: 420),
                        curve: Curves.easeOutCubic,
                      );
                      _startAutoScroll();
                    }
                  },
                  child: Opacity(
                    opacity: opacity,
                    child: Transform.scale(
                      scale: scale,
                      child: Container(
                        width: 108,
                        height: 108,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: scheme.surfaceContainerLowest,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: dist < 0.35
                                ? scheme.primary.withValues(alpha: 0.35)
                                : scheme.outlineVariant,
                            width: dist < 0.35 ? 1.2 : 0.9,
                          ),
                          boxShadow: <BoxShadow>[
                            if (dist < 0.5)
                              BoxShadow(
                                color: Colors.black
                                    .withValues(alpha: 0.10 * (1.0 - dist)),
                                blurRadius: 22,
                                offset: const Offset(0, 8),
                              ),
                          ],
                        ),
                        child: AiProviderIcon(
                          provider: provider,
                          size: 64,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),

        // Scheda esplicativa sincronizzata sotto (auto-adattiva, zero overflow)
        GestureDetector(
          onHorizontalDragEnd: (DragEndDetails details) {
            final double v = details.primaryVelocity ?? 0;
            if (v < -250) {
              HapticFeedback.selectionClick();
              _pageCtrl.nextPage(
                duration: const Duration(milliseconds: 420),
                curve: Curves.easeOutCubic,
              );
              _startAutoScroll();
            } else if (v > 250) {
              HapticFeedback.selectionClick();
              _pageCtrl.previousPage(
                duration: const Duration(milliseconds: 420),
                curve: Curves.easeOutCubic,
              );
              _startAutoScroll();
            }
          },
          child: AppleGroupedCard(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
            child: AnimatedSize(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 320),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                transitionBuilder: (Widget child, Animation<double> anim) {
                  return FadeTransition(
                    opacity: anim,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0.06, 0),
                        end: Offset.zero,
                      ).animate(anim),
                      child: child,
                    ),
                  );
                },
                child: Column(
                  key: ValueKey<int>(_activeIndex),
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    EditorialEyebrow(activeSlide.badge),
                    const SizedBox(height: 6),
                    Text(
                      activeSlide.title,
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.35,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      activeSlide.body,
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                        height: 1.44,
                        fontSize: 13.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),

        // Indicatori a pillola centrati (toccabili)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List<Widget>.generate(slides.length, (int i) {
            final bool active = i == _activeIndex;
            return GestureDetector(
              onTap: () => _jumpToRelative(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 240),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: active ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: active
                      ? scheme.primary
                      : scheme.onSurfaceVariant.withValues(alpha: 0.28),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
