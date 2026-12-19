import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/inkleaf_logo.dart';
import '../../../../l10n/l10n.dart';

/// Animated launch screen: the leaf grows on its tile, then the wordmark and
/// tagline rise in. Calls [onFinished] once, when the animation has played.
///
/// The native launch screen uses the same paper colour, so the hand-off from
/// the OS to Flutter has no white flash.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key, required this.onFinished});

  final VoidCallback onFinished;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1700));

  late final Animation<double> _logoIn =
      CurvedAnimation(parent: _c, curve: const Interval(0, 0.35, curve: Curves.easeOut));
  late final Animation<double> _word =
      CurvedAnimation(parent: _c, curve: const Interval(0.35, 0.7, curve: Curves.easeOutCubic));
  late final Animation<double> _tag =
      CurvedAnimation(parent: _c, curve: const Interval(0.5, 0.85, curve: Curves.easeOutCubic));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_c.isAnimating || _c.isCompleted) return;
    // With reduced motion, show the finished frame briefly instead.
    if (MediaQuery.of(context).disableAnimations) {
      _c.value = 1;
      Future<void>.delayed(const Duration(milliseconds: 600), _finish);
    } else {
      _c.forward().whenComplete(() => Future<void>.delayed(const Duration(milliseconds: 250), _finish));
    }
  }

  void _finish() {
    if (mounted) widget.onFinished();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Scaffold(
      backgroundColor: ink.paper,
      body: Center(
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Opacity(
                opacity: _logoIn.value,
                child: Transform.scale(
                  scale: 0.82 + 0.18 * _logoIn.value,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(26),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF4A4CF2).withValues(alpha: 0.35 * _logoIn.value),
                          blurRadius: 32,
                          offset: const Offset(0, 14),
                        ),
                      ],
                    ),
                    child: InkleafLogo(size: 104, reveal: _c.value),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              _Rise(
                t: _word.value,
                child: Text('Inkleaf', style: AppTheme.serif(size: 42, color: ink.ink, height: 1)),
              ),
              const SizedBox(height: 10),
              _Rise(
                t: _tag.value,
                child: Text(
                  context.l10n.tagline,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: ink.inkMuted, letterSpacing: 0.2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Fades in while sliding up a few pixels.
class _Rise extends StatelessWidget {
  const _Rise({required this.t, required this.child});

  final double t;
  final Widget child;

  @override
  Widget build(BuildContext context) => Opacity(
        opacity: t,
        child: Transform.translate(offset: Offset(0, 14 * (1 - t)), child: child),
      );
}
