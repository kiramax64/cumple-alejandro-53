import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../config/event_config.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/event_card.dart';

class EventDetailsSection extends StatelessWidget {
  const EventDetailsSection({super.key});

  Future<void> _openMaps() async {
    final uri = Uri.parse(EventConfig.mapsUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Detalles del Festejo',
          style: GoogleFonts.outfit(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Todo lo que necesitás saber para llegar con sed y ganas de brindar.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary, fontSize: 15),
        ),
        const SizedBox(height: 28),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 700;
            final cards = [
              _DetailCard(
                seed: 1,
                icon: Icons.calendar_month_rounded,
                iconColor: AppColors.frostCyan,
                title: 'Cuándo',
                primary: EventConfig.dateLabel,
                secondary: EventConfig.timeLabel,
              ),
              _DetailCard(
                seed: 2,
                icon: Icons.location_on_rounded,
                iconColor: AppColors.santaRed,
                title: 'Dónde',
                primary: EventConfig.venueName,
                secondary: EventConfig.venueAddress,
                actionLabel: 'Ver en el mapa',
                onAction: _openMaps,
              ),
              const _DetailCard(
                seed: 3,
                icon: Icons.sports_bar_rounded,
                iconColor: AppColors.beerGold,
                title: 'La Heladera',
                primary: EventConfig.bringNote,
                secondary: EventConfig.dressCode,
              ),
            ];

            if (isWide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (int i = 0; i < cards.length; i++) ...[
                    Expanded(child: cards[i]),
                    if (i != cards.length - 1) const SizedBox(width: 18),
                  ],
                ],
              );
            }

            return Column(
              children: [
                for (int i = 0; i < cards.length; i++) ...[
                  cards[i],
                  if (i != cards.length - 1) const SizedBox(height: 20),
                ],
              ],
            );
          },
        ),
      ],
    );
  }
}

class _DetailCard extends StatelessWidget {
  const _DetailCard({
    required this.seed,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.primary,
    required this.secondary,
    this.actionLabel,
    this.onAction,
  });

  final int seed;
  final IconData icon;
  final Color iconColor;
  final String title;
  final String primary;
  final String secondary;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return EventCard(
      seed: seed,
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.14),
              borderRadius: BorderRadius.circular(13),
              border: Border.all(color: iconColor.withOpacity(0.35)),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(height: 16),
          Text(
            title.toUpperCase(),
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.3,
              color: iconColor,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            primary,
            style: GoogleFonts.outfit(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            secondary,
            style: const TextStyle(
              fontSize: 13.5,
              color: AppColors.textSecondary,
              height: 1.45,
            ),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 14),
            TextButton.icon(
              onPressed: onAction,
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                foregroundColor: AppColors.frostCyan,
              ),
              icon: const Icon(Icons.open_in_new_rounded, size: 16),
              label: Text(
                actionLabel!,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
