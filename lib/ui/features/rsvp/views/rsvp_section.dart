import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/event_card.dart';
import '../view_models/rsvp_view_model.dart';

class RsvpSection extends StatefulWidget {
  const RsvpSection({
    super.key,
    required this.viewModel,
    required this.onCelebrate,
  });

  final RsvpViewModel viewModel;
  final VoidCallback onCelebrate;

  @override
  State<RsvpSection> createState() => _RsvpSectionState();
}

class _RsvpSectionState extends State<RsvpSection> {
  final _nameController = TextEditingController();
  final _noteController = TextEditingController();
  bool _attending = true;
  int _guests = 1;

  @override
  void dispose() {
    _nameController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    final ok = await widget.viewModel.submit(
      name: _nameController.text,
      attending: _attending,
      guests: _guests,
      beverage: 'Cerveza fría',
      note: _noteController.text,
    );
    if (ok && mounted) {
      _nameController.clear();
      _noteController.clear();
      setState(() {
        _guests = 1;
      });
      if (_attending) {
        widget.onCelebrate();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final vm = widget.viewModel;
        return Column(
          children: [
            Text(
              'Confirmá tu Asistencia',
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: 32,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Así sabemos cuántas cervezas meter en la heladera.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 15),
            ),
            const SizedBox(height: 22),
            // Métricas en vivo
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                _StatPill(
                  icon: Icons.groups_rounded,
                  color: AppColors.beerGold,
                  label: '${vm.confirmedPeople} invitados confirmados',
                ),
                _StatPill(
                  icon: Icons.check_circle_rounded,
                  color: AppColors.success,
                  label: '${vm.confirmedResponses} grupos van',
                ),
                _StatPill(
                  icon: vm.isCloudConnected
                      ? Icons.cloud_done_rounded
                      : Icons.storage_rounded,
                  color: vm.isCloudConnected
                      ? AppColors.frostCyan
                      : AppColors.textSecondary,
                  label: vm.isCloudConnected
                      ? 'Firebase en vivo'
                      : 'Firebase sin configurar · no se guardarán datos',
                ),
              ],
            ),
            const SizedBox(height: 28),
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 820;
                final form = _buildForm(vm);
                final list = _buildGuestList(vm);

                if (isWide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 11, child: form),
                      const SizedBox(width: 22),
                      Expanded(flex: 9, child: list),
                    ],
                  );
                }
                return Column(
                  children: [form, const SizedBox(height: 26), list],
                );
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildForm(RsvpViewModel vm) {
    return EventCard(
      seed: 10,
      showSantaHat: true,
      glowColor: AppColors.beerAmber,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Sumate al brindis',
            style: GoogleFonts.outfit(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          // Selector ¿Vas?
          Row(
            children: [
              Expanded(
                child: _ChoiceButton(
                  label: '¡Voy seguro! 🎉',
                  selected: _attending,
                  accent: AppColors.success,
                  onTap: () => setState(() => _attending = true),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ChoiceButton(
                  label: 'No llego esta vez',
                  selected: !_attending,
                  accent: AppColors.danger,
                  onTap: () => setState(() => _attending = false),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _nameController,
            onChanged: (_) => vm.clearBanner(),
            decoration: const InputDecoration(
              labelText: 'Tu nombre o familia',
              hintText: 'Ej: Lucas Pérez / Familia Gómez',
              prefixIcon: Icon(Icons.person_outline_rounded),
            ),
          ),
          if (_attending) ...[
            const SizedBox(height: 16),
            // Cantidad de personas
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF080D17),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '¿Cuántos vienen en total?',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton.outlined(
                        onPressed: _guests > 1
                            ? () => setState(() => _guests--)
                            : null,
                        icon: const Icon(Icons.remove_rounded, size: 18),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Text(
                          '$_guests',
                          style: GoogleFonts.outfit(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: AppColors.beerGold,
                          ),
                        ),
                      ),
                      IconButton.outlined(
                        onPressed: _guests < 10
                            ? () => setState(() => _guests++)
                            : null,
                        icon: const Icon(Icons.add_rounded, size: 18),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          TextField(
            controller: _noteController,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'Nota opcional',
              hintText: 'Ej: Llevo hielo, llego a las 21:30...',
              prefixIcon: Icon(Icons.edit_note_rounded),
            ),
          ),
          if (vm.error != null) ...[
            const SizedBox(height: 12),
            _StatusBanner(text: vm.error!, isError: true),
          ],
          if (vm.successMessage != null) ...[
            const SizedBox(height: 12),
            _StatusBanner(text: vm.successMessage!, isError: false),
          ],
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: vm.isSubmitting ? null : _handleSubmit,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.beerAmber,
              foregroundColor: AppColors.bgMidnight,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            icon: vm.isSubmitting
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sports_bar_rounded),
            label: Text(
              vm.isSubmitting
                  ? 'Guardando...'
                  : (_attending
                      ? 'Confirmar y enfriar mi birra'
                      : 'Enviar respuesta'),
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuestList(RsvpViewModel vm) {
    return EventCard(
      seed: 14,
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.checklist_rounded,
                color: AppColors.frostCyan,
                size: 22,
              ),
              const SizedBox(width: 8),
              Text(
                'Quiénes ya confirmaron',
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (vm.isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 28),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (vm.entries.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Text(
                '¡Sé el primero en confirmar asistencia!',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            )
          else
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 370),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: vm.entries.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final entry = vm.entries[index];
                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF080E18),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: entry.attending
                            ? AppColors.success.withOpacity(0.25)
                            : AppColors.cardBorder,
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: entry.attending
                              ? AppColors.beerAmber.withOpacity(0.18)
                              : AppColors.danger.withOpacity(0.15),
                          child: Text(
                            entry.attending ? '🍺' : '❄️',
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      entry.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: entry.attending
                                          ? AppColors.success.withOpacity(0.14)
                                          : AppColors.danger.withOpacity(0.14),
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      entry.attending
                                          ? '${entry.guests} pers.'
                                          : 'No asiste',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        color: entry.attending
                                            ? AppColors.success
                                            : AppColors.danger,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              if (entry.note.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(top: 3),
                                  child: Text(
                                    entry.note,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _ChoiceButton extends StatelessWidget {
  const _ChoiceButton({
    required this.label,
    required this.selected,
    required this.accent,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? accent.withOpacity(0.18) : const Color(0xFF080D17),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? accent : AppColors.cardBorder,
              width: selected ? 1.6 : 1.0,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: selected ? accent : AppColors.textSecondary,
              fontSize: 13.5,
            ),
          ),
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    required this.icon,
    required this.color,
    required this.label,
  });

  final IconData icon;
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withOpacity(0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 7),
          Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({required this.text, required this.isError});

  final String text;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final color = isError ? AppColors.danger : AppColors.success;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.13),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.45)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
      ),
    );
  }
}
