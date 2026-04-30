import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// =====================
/// GLOBAL UTIL CLASS
/// =====================
class AppUtils {
  static OverlayEntry? _toastEntry;
  /// 🔹 Show Loader
  static void showLoader(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.4),
      builder: (_) => const Center(child: _LoaderContent()),
    );
  }

  /// 🔹 Hide Loader
  static void hideLoader(BuildContext context) {
    if (Navigator.of(context, rootNavigator: true).canPop()) {
      Navigator.of(context, rootNavigator: true).pop();
    }
  }


      static void showTopToast(
    BuildContext context, {
    required String message,
    Color bgColor = Colors.black87,
    Color textColor = Colors.white,
    IconData icon = Icons.info_outline,
    Duration duration = const Duration(seconds: 2),
  }) {
    /// Remove existing toast if any
    _toastEntry?.remove();

    final overlay = Overlay.of(context);

    _toastEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
          top: 60,
          left: 20,
          right: 20,
          child: _AnimatedToast(
            message: message,
            bgColor: bgColor,
            textColor: textColor,
            icon: icon,
          ),
        );
      },
    );

    overlay.insert(_toastEntry!);

    /// Auto remove
    Future.delayed(duration, () {
      _toastEntry?.remove();
      _toastEntry = null;
    });
  }
}

/// =====================
/// LOADER UI
/// =====================
class _LoaderContent extends StatelessWidget {
  const _LoaderContent();

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            SizedBox(
              height: 30,
              width: 30,
              child: CircularProgressIndicator(strokeWidth: 3),
            ),
            SizedBox(height: 12),
            Text(
              "Please wait...",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }


}




class _AnimatedToast extends StatefulWidget {
  final String message;
  final Color bgColor;
  final Color textColor;
  final IconData icon;

  const _AnimatedToast({
    required this.message,
    required this.bgColor,
    required this.textColor,
    required this.icon,
  });

  @override
  State<_AnimatedToast> createState() => _AnimatedToastState();
}

class _AnimatedToastState extends State<_AnimatedToast>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slide;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, -1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _fade = Tween<double>(begin: 0, end: 1).animate(_controller);

    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slide,
      child: FadeTransition(
        opacity: _fade,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: widget.bgColor.withOpacity(0.95),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Row(
              children: [
                Icon(widget.icon, color: widget.textColor),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    widget.message,
                    style: TextStyle(
                      color: widget.textColor,
                      fontFamily: "MavenPro",
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
    }

/// =====================
/// 🔥 SLIDE ANIMATION
/// =====================
class SlideInOutAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Curve curve;
  final Offset beginOffset;
  final Offset endOffset;

  const SlideInOutAnimation({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 600),
    this.curve = Curves.easeInOut,
    required this.beginOffset,
    this.endOffset = Offset.zero,
  });

  @override
  State<SlideInOutAnimation> createState() => _SlideInOutAnimationState();
}

class _SlideInOutAnimationState extends State<SlideInOutAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    _animation = Tween<Offset>(
      begin: widget.beginOffset,
      end: widget.endOffset,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: widget.curve,
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _animation,
      child: widget.child,
    );
  }
}

/// =====================
/// 🔥 GLOBAL THEME PROVIDER
/// =====================
final themeProvider = StateProvider<ThemeMode>((ref) {
  return ThemeMode.light;
});