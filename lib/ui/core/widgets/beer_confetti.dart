import 'dart:math' as math;

import 'package:flutter/material.dart';

class _BurstParticle {
  _BurstParticle({
    required this.angle,
    required this.speed,
    required this.size,
    required this.color,
    required this.isFoam,
    required this.spin,
  });

  final double angle;
  final double speed;
  final double size;
  final Color color;
  final bool isFoam;
  final double spin;
}

/// Controlador sencillo para disparar ráfagas de espuma dorada,
/// chispas de brindis y copos al confirmar asistencia o comentar.
class BeerConfettiController extends ChangeNotifier {
  int _burstCount = 0;
  int get burstCount => _burstCount;

  void celebrate() {
    _burstCount++;
    notifyListeners();
  }
}

class BeerConfettiOverlay extends StatefulWidget {
  const BeerConfettiOverlay({super.key, required this.controller});

  final BeerConfettiController controller;

  @override
  State<BeerConfettiOverlay> createState() => _BeerConfettiOverlayState();
}

class _BeerConfettiOverlayState extends State<BeerConfettiOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim;
  List<_BurstParticle> _particles = const [];
  final math.Random _rng = math.Random();
  int _lastSeenBurst = 0;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1900),
    );
    _lastSeenBurst = widget.controller.burstCount;
    widget.controller.addListener(_onBurst);
  }

  void _onBurst() {
    if (widget.controller.burstCount == _lastSeenBurst) return;
    _lastSeenBurst = widget.controller.burstCount;

    const palette = [
      Color(0xFFFFD166),
      Color(0xFFF5B041),
      Color(0xFFFFF8E7),
      Color(0xFF7DD3FC),
      Color(0xFFEF4444),
      Color(0xFFFFFFFF),
    ];

    _particles = List.generate(28, (i) {
      return _BurstParticle(
        angle: -math.pi + _rng.nextDouble() * math.pi,
        speed: 190 + _rng.nextDouble() * 440,
        size: 4 + _rng.nextDouble() * 8,
        color: palette[i % palette.length],
        isFoam: i % 3 == 0,
        spin: (_rng.nextDouble() - 0.5) * 10,
      );
    });

    _anim.forward(from: 0);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onBurst);
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _anim,
        builder: (context, _) {
          if (_anim.value == 0 || _anim.value == 1 || _particles.isEmpty) {
            return const SizedBox.shrink();
          }
          return CustomPaint(
            painter: _ConfettiPainter(
              particles: _particles,
              progress: _anim.value,
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  const _ConfettiPainter({required this.particles, required this.progress});

  final List<_BurstParticle> particles;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final origin = Offset(size.width * 0.5, size.height * 0.42);
    final t = progress;
    final fade = (1.0 - Curves.easeIn.transform(t)).clamp(0.0, 1.0);
    final gravity = 520.0 * t * t;

    for (final p in particles) {
      final dx = math.cos(p.angle) * p.speed * t * 0.9;
      final dy = math.sin(p.angle) * p.speed * t * 0.85 + gravity;
      final pos = origin + Offset(dx, dy);

      final paint = Paint()..color = p.color.withOpacity(fade);
      if (p.isFoam) {
        canvas.drawCircle(pos, p.size * 0.65, paint);
      } else {
        canvas.save();
        canvas.translate(pos.dx, pos.dy);
        canvas.rotate(p.spin * t);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset.zero,
              width: p.size * 1.4,
              height: p.size * 0.65,
            ),
            const Radius.circular(2),
          ),
          paint,
        );
        canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
