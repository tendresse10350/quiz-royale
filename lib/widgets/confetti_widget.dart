import 'dart:math';
import 'package:flutter/material.dart';
import 'package:quiz_royale/config/theme.dart';

class ConfettiWidget extends StatefulWidget {
  final bool play;
  final int particleCount;
  final List<Color> colors;
  final double gravity;
  final double maxWidth;
  final double maxHeight;

  const ConfettiWidget({
    super.key,
    required this.play,
    this.particleCount = 40,
    this.colors = const [QuizRoyaleTheme.royalGold, QuizRoyaleTheme.royalPurple, Colors.green, Colors.red, Colors.blue, Colors.orange, Colors.pink],
    this.gravity = 0.04,
    this.maxWidth = double.infinity,
    this.maxHeight = double.infinity,
  });

  @override
  State<ConfettiWidget> createState() => _ConfettiWidgetState();
}

class _ConfettiWidgetState extends State<ConfettiWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  List<_ConfettiParticle> _particles = [];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 3));
    _controller.addListener(_updateParticles);
  }

  @override
  void didUpdateWidget(ConfettiWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.play && !oldWidget.play) {
      _resetParticles();
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _resetParticles() {
    final random = Random();
    _particles = List.generate(widget.particleCount, (i) => _ConfettiParticle(
      x: random.nextDouble(),
      y: -random.nextDouble() * 0.5,
      vx: (random.nextDouble() - 0.5) * 0.02,
      vy: random.nextDouble() * 0.03 + 0.01,
      rotation: random.nextDouble() * 6.28,
      rotationSpeed: (random.nextDouble() - 0.5) * 0.1,
      size: random.nextDouble() * 10 + 5,
      color: widget.colors[random.nextInt(widget.colors.length)],
    ));
  }

  void _updateParticles() {
    if (!widget.play) return;
    setState(() {
      for (final p in _particles) {
        p.x += p.vx;
        p.y += p.vy;
        p.vy += widget.gravity;
        p.rotation += p.rotationSpeed;
        p.vy *= 0.99;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.play || _particles.isEmpty) return const SizedBox();
    return IgnorePointer(
      child: CustomPaint(
        size: Size(widget.maxWidth, widget.maxHeight),
        painter: _ConfettiPainter(_particles),
      ),
    );
  }
}

class _ConfettiParticle {
  double x, y, vx, vy, rotation, rotationSpeed, size;
  Color color;
  _ConfettiParticle({required this.x, required this.y, required this.vx, required this.vy, required this.rotation, required this.rotationSpeed, required this.size, required this.color});
}

class _ConfettiPainter extends CustomPainter {
  final List<_ConfettiParticle> particles;
  _ConfettiPainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      if (p.y > 1.2) continue;
      canvas.save();
      canvas.translate(p.x * size.width, p.y * size.height);
      canvas.rotate(p.rotation);
      final paint = Paint()..color = p.color.withValues(alpha: 1.0 - p.y * 0.5);
      canvas.drawRect(Rect.fromCenter(width: p.size, height: p.size * 0.6, center: Offset.zero), paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) => true;
}
