import 'package:material_ui/material_ui.dart';
import 'planet.dart';

class FloatingPlanet extends StatefulWidget {
  final double size;
  final Color color;
  final bool hasRing;
  final Duration duration;  // durée d'un aller (montée ou descente)
  final double distance;    // amplitude du mouvement en pixels

  const FloatingPlanet({
    super.key,
    required this.size,
    required this.color,
    this.hasRing = true,
    this.duration = const Duration(seconds: 3),
    this.distance = 10,
  });

  @override
  State<FloatingPlanet> createState() => _FloatingPlanetState();
}

class _FloatingPlanetState extends State<FloatingPlanet>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _offset;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat(reverse: true);

    _offset = Tween<double>(begin: -widget.distance, end: widget.distance)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _offset,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _offset.value),
          child: child,
        );
      },
      child: Planet(
        size: widget.size,
        color: widget.color,
        hasRing: widget.hasRing,
      ),
    );
  }
}