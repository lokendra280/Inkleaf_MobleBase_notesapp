import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/inkleaf_logo.dart';
import '../../../../core/widgets/common.dart';
import '../cubit/onboarding_cubit.dart';
import '../../../settings/presentation/widgets/language_sheet.dart';
import '../widgets/onboarding_heroes.dart';
import '../../../../l10n/l10n.dart';

class _Slide {
  const _Slide({required this.eyebrow, required this.title, required this.body, required this.hero});

  final String eyebrow;
  final String title;
  final String body;
  final Widget Function(double delta) hero;
}

const _slideCount = 4;

List<_Slide> _slidesFor(AppLocalizations l) => [
      _Slide(
        eyebrow: l.onbCaptureEyebrow,
        title: l.onbCaptureTitle,
        body: l.onbCaptureBody,
        hero: OnboardingHeroes.capture,
      ),
      _Slide(
        eyebrow: l.onbOrganiseEyebrow,
        title: l.onbOrganiseTitle,
        body: l.onbOrganiseBody,
        hero: OnboardingHeroes.organise,
      ),
      _Slide(
        eyebrow: l.onbRemindEyebrow,
        title: l.onbRemindTitle,
        body: l.onbRemindBody,
        hero: OnboardingHeroes.remind,
      ),
      _Slide(
        eyebrow: l.onbPrivateEyebrow,
        title: l.onbPrivateTitle,
        body: l.onbPrivateBody,
        hero: OnboardingHeroes.private,
      ),
    ];

/// First-run tour. Swipe or tap Next through four pages; "Get started" or
/// "Skip" calls [onFinished].
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, required this.onFinished});

  final VoidCallback onFinished;

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => OnboardingCubit(pageCount: _slideCount),
        child: _OnboardingView(onFinished: onFinished),
      );
}

class _OnboardingView extends StatefulWidget {
  const _OnboardingView({required this.onFinished});

  final VoidCallback onFinished;

  @override
  State<_OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<_OnboardingView> {
  final _pages = PageController();

  static const _turn = Duration(milliseconds: 420);

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _next() {
    final cubit = context.read<OnboardingCubit>();
    if (cubit.isLast) {
      widget.onFinished();
    } else {
      _pages.nextPage(duration: _turn, curve: Curves.easeOutCubic);
    }
  }

  /// Fractional page position, for the parallax.
  double get _position => _pages.hasClients && _pages.position.haveDimensions
      ? _pages.page ?? 0
      : context.read<OnboardingCubit>().state.toDouble();

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final page = context.watch<OnboardingCubit>().state;
    final slides = _slidesFor(context.l10n);
    final isLast = page == slides.length - 1;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return PopScope(
      // Back steps through the tour before leaving the app.
      canPop: page == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _pages.previousPage(duration: _turn, curve: Curves.easeOutCubic);
      },
      child: Scaffold(
        backgroundColor: ink.paper,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              // ── Top bar: brand + Skip ──
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 12, 0),
                child: Row(
                  children: [
                    const InkleafLogo(size: 30),
                    const SizedBox(width: 10),
                    // Gives way to the language and Skip buttons on narrow screens.
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text('Inkleaf', style: AppTheme.serif(size: 20, color: ink.ink)),
                        ),
                      ),
                    ),
                    const _LanguagePill(),
                    AnimatedOpacity(
                      opacity: isLast ? 0 : 1,
                      duration: const Duration(milliseconds: 200),
                      child: IgnorePointer(
                        ignoring: isLast,
                        child: TextButton(
                          onPressed: widget.onFinished,
                          style: TextButton.styleFrom(foregroundColor: ink.inkMuted),
                          child: Text(context.l10n.skip),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Pages ──
              Expanded(
                child: PageView.builder(
                  controller: _pages,
                  itemCount: slides.length,
                  onPageChanged: context.read<OnboardingCubit>().pageChanged,
                  itemBuilder: (context, i) => AnimatedBuilder(
                    animation: _pages,
                    builder: (context, _) => _SlideView(slide: slides[i], delta: (i - _position).clamp(-1.0, 1.0)),
                  ),
                ),
              ),

              // ── Footer: progress + action ──
              Padding(
                padding: EdgeInsets.fromLTRB(28, 8, 24, bottomInset > 0 ? bottomInset + 8 : 24),
                child: Row(
                  children: [
                    _Dots(count: slides.length, current: page),
                    const Spacer(),
                    BrandButton(
                      onPressed: _next,
                      height: 56,
                      child: AnimatedSize(
                        duration: const Duration(milliseconds: 260),
                        curve: Curves.easeOutCubic,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: isLast
                              ? Text(context.l10n.getStarted, key: const ValueKey('start'))
                              : Row(
                                  key: const ValueKey('next'),
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(context.l10n.next),
                                    const SizedBox(width: 8),
                                    const Icon(Icons.arrow_forward_rounded, size: 20)
                                  ],
                                ),

                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SlideView extends StatelessWidget {
  const _SlideView({required this.slide, required this.delta});

  final _Slide slide;

  /// -1…1: how far this page is from the centre of the screen.
  final double delta;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final text = Theme.of(context).textTheme;
    final fade = (1 - delta.abs() * 1.6).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              // Square art that grows with the room, up to a comfortable size.
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 360, maxHeight: 360),
                  child: AspectRatio(
                    aspectRatio: 1,
                    // Soft brand-tinted stage behind the art, like the design's
                    // welcome hero.
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(36),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: context.isDark
                              ? const [Color(0xFF1A2050), Color(0xFF2A1C55)]
                              : const [Color(0xFFE1EEFF), Color(0xFFEEF0FF), Color(0xFFECE8FF)],
                        ),
                      ),
                      child: Padding(padding: const EdgeInsets.all(12), child: slide.hero(delta)),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Copy trails the swipe slightly so it settles after the art.
          Opacity(
            opacity: fade,
            child: Transform.translate(
              offset: Offset(delta * 40, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    slide.eyebrow.toUpperCase(),
                    style:
                        text.labelMedium?.copyWith(color: ink.accent, fontWeight: FontWeight.w700, letterSpacing: 1.6),
                  ),
                  const SizedBox(height: 10),
                  Text(slide.title, style: AppTheme.serif(size: 32, color: ink.ink, height: 1.15)),
                  const SizedBox(height: 14),
                  Text(slide.body, style: text.bodyLarge?.copyWith(fontSize: 15, color: ink.inkMuted, height: 1.5)),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Semantics(
      label: context.l10n.pageOf('${current + 1}', '$count'),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < count; i++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              width: i == current ? 22 : 6,
              height: 6,
              margin: const EdgeInsets.only(right: 6),
              decoration: BoxDecoration(
                color: i == current ? ink.accent : ink.accent.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
        ],
      ),
    );
  }
}

/// Language switch in the tour's top bar, so people can read the tour in
/// their own language before anything else.
class _LanguagePill extends StatelessWidget {
  const _LanguagePill();

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    // Name the language actually on screen, even when following the device.
    final shown = L10n.byCode(Localizations.localeOf(context).languageCode)?.nativeName ?? currentLanguageName(context);
    return TextButton.icon(
      onPressed: () => showLanguageSheet(context),
      style: TextButton.styleFrom(foregroundColor: ink.inkMuted, padding: const EdgeInsets.symmetric(horizontal: 10)),
      icon: const Icon(Icons.translate_rounded, size: 16),
      label: Text(shown),
    );
  }
}
