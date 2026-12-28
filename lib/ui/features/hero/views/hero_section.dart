import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../config/event_config.dart';
import '../../../core/theme/app_theme.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({
    super.key,
    required this.onAttend,
    required this.onGoToComments,
  });

  final VoidCallback onAttend;
  final VoidCallback onGoToComments;

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late Timer _countdownTimer;
  Duration _remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);
    _updateRemaining();
    _countdownTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _updateRemaining(),
    );
  }

  void _updateRemaining() {
    final diff = EventConfig.eventDate.difference(DateTime.now());
    if (!mounted) return;
    setState(() {
      _remaining = diff.isNegative ? Duration.zero : diff;
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _countdownTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 760;

    return Column(
      children: [
        const SizedBox(height: 18),
        // Badge superior festivo
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.santaRed.withOpacity(0.18),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: AppColors.santaRed.withOpacity(0.55)),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('☀️', style: TextStyle(fontSize: 14)),
              SizedBox(width: 8),
              Text(
                'INVITACIÓN OFICIAL · VERANO Y BIRRA',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                  color: AppColors.white,
                ),
              ),
              SizedBox(width: 8),
              Text('🍺', style: TextStyle(fontSize: 14)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        // Título principal animado
        AnimatedBuilder(
          animation: _pulseController,
          builder: (context, _) {
            final glow = 0.25 + _pulseController.value * 0.35;
            return ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFFFFFFF),
                  AppColors.frostCyan,
                  AppColors.beerGold,
                ],
              ).createShader(bounds),
              child: Text(
                '${EventConfig.age} Años',
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  fontSize: isWide ? 82 : 58,
                  fontWeight: FontWeight.w900,
                  height: 0.96,
                  letterSpacing: -2.0,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: AppColors.beerAmber.withOpacity(glow),
                      blurRadius: 36,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 6),
        Text(
          EventConfig.honoreeName,
          textAlign: TextAlign.center,
          style: GoogleFonts.outfit(
            fontSize: isWide ? 42 : 30,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
            letterSpacing: -0.6,
          ),
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: const Text(
            EventConfig.subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
        ),
        const SizedBox(height: 26),
        // Botones CTA principales
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: widget.onAttend,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF25D366),
                foregroundColor: const Color(0xFF062810),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.check_circle_rounded, size: 20),
              label: const Text(
                'Asistir por WhatsApp',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
              ),
            ),
            OutlinedButton.icon(
              onPressed: widget.onGoToComments,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.white,
                side: BorderSide(color: AppColors.frostCyan.withOpacity(0.5)),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.chat_bubble_outline_rounded, size: 19),
              label: const Text(
                'Dejar saludo',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
              ),
            ),
          ],
        ),
        const SizedBox(height: 46),
        _SummerCheersCard(animation: _pulseController),
        const SizedBox(height: 24),
        // Cuenta regresiva en vivo
        _CountdownBar(remaining: _remaining),
      ],
    );
  }
}

class _SummerCheersCard extends StatelessWidget {
  const _SummerCheersCard({required this.animation});

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(
            colors: [Color(0xFF17243A), Color(0xFF0B1220)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(color: AppColors.beerGold.withOpacity(0.34)),
        ),
        child: AnimatedBuilder(
          animation: animation,
          builder: (context, _) => Column(
            children: [
              Transform.translate(
                offset: Offset(0, -3 * animation.value),
                child: const Text('🍺  🥂  🍺', style: TextStyle(fontSize: 42)),
              ),
              const SizedBox(height: 8),
              const Text(
                '¡Algo bien frío para este calor!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CountdownBar extends StatelessWidget {
  const _CountdownBar({required this.remaining});

  final Duration remaining;

  @override
  Widget build(BuildContext context) {
    final days = remaining.inDays;
    final hours = remaining.inHours.remainder(24);
    final minutes = remaining.inMinutes.remainder(60);
    final seconds = remaining.inSeconds.remainder(60);

    final items = [
      (label: 'DÍAS', value: days.toString().padLeft(2, '0')),
      (label: 'HORAS', value: hours.toString().padLeft(2, '0')),
      (label: 'MIN', value: minutes.toString().padLeft(2, '0')),
      (label: 'SEG', value: seconds.toString().padLeft(2, '0')),
    ];

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final item in items)
          Container(
            width: 82,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFF0C1423),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.cardBorder),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x55000000),
                  blurRadius: 14,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              children: [
                Text(
                  item.value,
                  style: GoogleFonts.outfit(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: AppColors.beerGold,
                  ),
                ),
                Text(
                  item.label,
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.4,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
