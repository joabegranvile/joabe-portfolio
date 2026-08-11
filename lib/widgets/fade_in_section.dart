import 'package:flutter/material.dart';

/// Fades and slides its child in when it becomes visible on screen.
/// Listens to the page [ScrollController] to trigger the animation.
class FadeInSection extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Offset offset;
  final ScrollController? scrollController;

  const FadeInSection({
    super.key,
    required this.child,
    required this.scrollController,
    this.duration = const Duration(milliseconds: 700),
    this.offset = const Offset(0, 0.05),
  });

  @override
  State<FadeInSection> createState() => _FadeInSectionState();
}

class _FadeInSectionState extends State<FadeInSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: widget.offset, end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    widget.scrollController?.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
  }

  @override
  void dispose() {
    widget.scrollController?.removeListener(_onScroll);
    _controller.dispose();
    super.dispose();
  }

  void _onScroll() => _checkVisibility();

  void _checkVisibility() {
    if (!mounted || _controller.isAnimating || _controller.isCompleted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null) return;
    final size = MediaQuery.of(context).size;
    final position = box.localToGlobal(Offset.zero);
    if (position.dy < size.height * 0.92) {
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _slide,
        child: widget.child,
      ),
    );
  }
}
