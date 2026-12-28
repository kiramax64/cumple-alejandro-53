import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Tarjeta oscura para el festejo de verano.
class EventCard extends StatelessWidget {
  const EventCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.showSantaHat = false,
    this.borderRadius = 22,
    this.glowColor,
    this.seed = 1,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool showSantaHat;
  final double borderRadius;
  final Color? glowColor;
  final int seed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF111B2A), Color(0xFF090F1A)],
        ),
        border: Border.all(
          color: glowColor?.withOpacity(0.32) ?? AppColors.cardBorder,
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: (glowColor ?? AppColors.beerGold).withOpacity(0.07),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}
