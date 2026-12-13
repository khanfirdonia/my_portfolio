import 'package:material_ui/material_ui.dart';

class TwinkleStar extends StatefulWidget {
  final double size;
  final Color color;
  final Duration duration;

  const TwinkleStar({
    super.key,
    required this.size,
    required this.color,
    this.duration = const Duration(milliseconds: 1500),
  });

  @override
  State<TwinkleStar> createState() => _TwinkleStarState();
}

class _TwinkleStarState extends State<TwinkleStar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat(reverse: true);
    _opacity = Tween<double>(begin: 0.2, end: 1.0)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: Icon(Icons.auto_awesome, size: widget.size, color: widget.color),
    );
  }
}