import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../config/event_config.dart';
import '../../../../data/repositories/invitation_repository.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/beer_confetti.dart';
import '../../comments/view_models/comments_view_model.dart';
import '../../comments/views/comments_section.dart';
import '../../details/views/event_details_section.dart';
import '../../hero/views/hero_section.dart';
import '../../rsvp/view_models/rsvp_view_model.dart';
import '../../rsvp/views/rsvp_section.dart';

class InvitationPage extends StatefulWidget {
  const InvitationPage({super.key, required this.repository});

  final InvitationRepository repository;

  @override
  State<InvitationPage> createState() => _InvitationPageState();
}

class _InvitationPageState extends State<InvitationPage> {
  final _scrollController = ScrollController();
  final _rsvpKey = GlobalKey();
  final _commentsKey = GlobalKey();
  final _detailsKey = GlobalKey();

  late final RsvpViewModel _rsvpViewModel;
  late final CommentsViewModel _commentsViewModel;
  late final BeerConfettiController _confettiController;

  Future<void> _openWhatsApp() async {
    final uri = Uri.https('wa.me', '/5493804126375', {
      'text': 'Hola Alejandro, confirmo mi asistencia a tu cumpleaños.',
    });
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  void initState() {
    super.initState();
    _rsvpViewModel = RsvpViewModel(repository: widget.repository);
    _commentsViewModel = CommentsViewModel(repository: widget.repository);
    _confettiController = BeerConfettiController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _rsvpViewModel.dispose();
    _commentsViewModel.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeInOutCubic,
      alignment: 0.06,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgMidnight,
      body: Stack(
        children: [
          // Fondo de verano al anochecer con reflejo cálido.
          Positioned.fill(
            child: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(-0.7, -0.85),
                  radius: 1.35,
                  colors: [
                    Color(0xFF2C1B1B),
                    Color(0xFF15121B),
                    AppColors.bgMidnight,
                  ],
                ),
              ),
              child: const SizedBox.expand(),
            ),
          ),
          // Contenido scrolleable centrado
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverToBoxAdapter(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1020),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 88, 20, 64),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          HeroSection(
                            onAttend: _openWhatsApp,
                            onGoToComments: () => _scrollTo(_commentsKey),
                          ),
                          const SizedBox(height: 68),
                          Container(
                            key: _detailsKey,
                            child: const EventDetailsSection(),
                          ),
                          const SizedBox(height: 76),
                          Container(
                            key: _rsvpKey,
                            child: RsvpSection(
                              viewModel: _rsvpViewModel,
                              onCelebrate: _confettiController.celebrate,
                            ),
                          ),
                          const SizedBox(height: 76),
                          Container(
                            key: _commentsKey,
                            child: CommentsSection(
                              viewModel: _commentsViewModel,
                              onCelebrate: _confettiController.celebrate,
                            ),
                          ),
                          const SizedBox(height: 72),
                          // Footer festivo
                          Column(
                            children: [
                              Container(
                                width: 120,
                                height: 1.2,
                                color: AppColors.cardBorder,
                              ),
                              const SizedBox(height: 20),
                              const Text(
                                EventConfig.footerTagline,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.textMuted,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextButton.icon(
                                onPressed: _confettiController.celebrate,
                                icon: const Text('🍻'),
                                label: const Text(
                                  '¡Tirar espuma por los 53!',
                                  style: TextStyle(
                                    color: AppColors.beerGold,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Barra superior flotante con efecto vidrio + luces
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _TopNavBar(
              onDetails: () => _scrollTo(_detailsKey),
              onRsvp: _openWhatsApp,
              onComments: () => _scrollTo(_commentsKey),
            ),
          ),
          // Ráfaga de espuma dorada / brindis
          BeerConfettiOverlay(controller: _confettiController),
        ],
      ),
    );
  }
}

class _TopNavBar extends StatelessWidget {
  const _TopNavBar({
    required this.onDetails,
    required this.onRsvp,
    required this.onComments,
  });

  final VoidCallback onDetails;
  final VoidCallback onRsvp;
  final VoidCallback onComments;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 600;
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: const Color(0xBB060B14),
        border: Border(
          bottom: BorderSide(color: AppColors.lightBlue.withOpacity(0.14)),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1020),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.santaRed.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.santaRed.withOpacity(0.6),
                  ),
                ),
                child: Text(
                  '53°',
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w900,
                    color: AppColors.beerGold,
                    fontSize: 15,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  isWide ? 'Alejandro Morales · Los 53' : 'Ale · 53',
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              if (isWide)
                TextButton(
                  onPressed: onDetails,
                  child: const Text(
                    'Detalles',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ),
              TextButton(
                onPressed: onComments,
                child: const Text(
                  'Saludos',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ),
              const SizedBox(width: 6),
              FilledButton(
                onPressed: onRsvp,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF25D366),
                  foregroundColor: const Color(0xFF062810),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Asistir',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
