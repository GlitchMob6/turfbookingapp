import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../theme/byt_theme.dart';

/// Shared asset path for the Bookyourplace (BYP) lime logo mark.
const String kBypLogoAsset = 'assets/brand/byp_logo.png';

/// Compact dark-navy badge displaying the BYP electric-lime logo mark.
class BypLogoBadge extends StatelessWidget {
  const BypLogoBadge({
    this.width = 48,
    this.height = 30,
    this.borderRadius = 8,
    super.key,
  });

  final double width;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.14,
        vertical: height * 0.18,
      ),
      decoration: BoxDecoration(
        color: BytColors.navy900,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Image.asset(
        kBypLogoAsset,
        fit: BoxFit.contain,
        semanticLabel: 'BYP',
      ),
    );
  }
}

/// Android-only cold-launch splash overlay with a left-to-right sliding BYP logo.
///
/// Renders over [child] on Android only (no-op on web/desktop/iOS unless [enabled]
/// is overridden in tests). Exits smoothly once both [minDisplayDuration] has
/// elapsed and [isHydrating] becomes `false`, then unmounts completely.
class BypSplashGate extends StatefulWidget {
  const BypSplashGate({
    required this.child,
    this.isHydrating = false,
    this.enabled,
    this.minDisplayDuration = const Duration(milliseconds: 950),
    super.key,
  });

  final Widget child;
  final bool isHydrating;
  final bool? enabled;
  final Duration minDisplayDuration;

  @override
  State<BypSplashGate> createState() => _BypSplashGateState();
}

class _BypSplashGateState extends State<BypSplashGate>
    with TickerProviderStateMixin {
  late final bool _isActive;
  late final AnimationController _slideController;
  late final AnimationController _exitController;
  late final Animation<Offset> _logoSlide;
  late final Animation<double> _logoFade;
  late final Animation<Offset> _wordmarkSlide;
  late final Animation<double> _wordmarkFade;
  late final Animation<double> _sweepProgress;
  late final Animation<double> _exitOpacity;

  Timer? _minTimer;
  bool _minElapsed = false;
  bool _dismissing = false;
  bool _dismissed = false;

  @override
  void initState() {
    super.initState();
    _isActive =
        widget.enabled ??
        (!kIsWeb && defaultTargetPlatform == TargetPlatform.android);

    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _exitController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );

    _logoSlide = Tween<Offset>(begin: const Offset(-1.25, 0), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _slideController,
            curve: const Interval(0.0, 0.68, curve: Curves.easeOutCubic),
          ),
        );
    _logoFade = CurvedAnimation(
      parent: _slideController,
      curve: const Interval(0.0, 0.45, curve: Curves.easeOut),
    );
    _wordmarkSlide =
        Tween<Offset>(begin: const Offset(0, 0.35), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _slideController,
            curve: const Interval(0.32, 0.85, curve: Curves.easeOutCubic),
          ),
        );
    _wordmarkFade = CurvedAnimation(
      parent: _slideController,
      curve: const Interval(0.32, 0.82, curve: Curves.easeOut),
    );
    _sweepProgress = CurvedAnimation(
      parent: _slideController,
      curve: const Interval(0.10, 0.96, curve: Curves.easeInOutCubic),
    );
    _exitOpacity = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _exitController, curve: Curves.easeOut));

    if (_isActive) {
      _minTimer = Timer(widget.minDisplayDuration, () {
        _minElapsed = true;
        _tryDismiss();
      });
    } else {
      _dismissed = true;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isActive || _dismissed) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _slideController.value = 1.0;
    } else if (_slideController.status == AnimationStatus.dismissed) {
      _slideController.forward();
    }
  }

  @override
  void didUpdateWidget(covariant BypSplashGate oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isHydrating && !widget.isHydrating) {
      _tryDismiss();
    }
  }

  void _tryDismiss() {
    if (!mounted || !_isActive || _dismissing || _dismissed) return;
    if (!_minElapsed || widget.isHydrating) return;

    _dismissing = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      setState(() => _dismissed = true);
      return;
    }
    _exitController.forward().whenComplete(() {
      if (mounted) {
        setState(() => _dismissed = true);
      }
    });
  }

  @override
  void dispose() {
    _minTimer?.cancel();
    _slideController.dispose();
    _exitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isActive || _dismissed) return widget.child;

    return Stack(
      children: [
        widget.child,
        Positioned.fill(
          child: FadeTransition(
            opacity: _exitOpacity,
            child: ColoredBox(
              color: BytColors.navy900,
              child: SafeArea(
                child: Semantics(
                  label: 'BookYourPlay loading',
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ClipRect(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 8,
                            ),
                            child: SlideTransition(
                              position: _logoSlide,
                              child: FadeTransition(
                                opacity: _logoFade,
                                child: Image.asset(
                                  kBypLogoAsset,
                                  width: 176,
                                  fit: BoxFit.contain,
                                  semanticLabel: 'BYP',
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        SlideTransition(
                          position: _wordmarkSlide,
                          child: FadeTransition(
                            opacity: _wordmarkFade,
                            child: const Text(
                              'BookYourPlay',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.4,
                                color: Colors.white,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),
                        SizedBox(
                          width: 140,
                          height: 3.5,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(999),
                            child: ColoredBox(
                              color: Colors.white.withValues(alpha: 0.14),
                              child: AnimatedBuilder(
                                animation: _sweepProgress,
                                builder: (context, _) {
                                  return Align(
                                    alignment: Alignment.centerLeft,
                                    child: FractionallySizedBox(
                                      widthFactor: _sweepProgress.value.clamp(
                                        0.0,
                                        1.0,
                                      ),
                                      child: const ColoredBox(
                                        color: BytColors.lime400,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
