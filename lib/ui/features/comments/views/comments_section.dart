import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/event_card.dart';
import '../view_models/comments_view_model.dart';

class CommentsSection extends StatefulWidget {
  const CommentsSection({
    super.key,
    required this.viewModel,
    required this.onCelebrate,
  });

  final CommentsViewModel viewModel;
  final VoidCallback onCelebrate;

  @override
  State<CommentsSection> createState() => _CommentsSectionState();
}

class _CommentsSectionState extends State<CommentsSection> {
  final _authorController = TextEditingController();
  final _messageController = TextEditingController();
  String _selectedEmoji = '🍺';

  static const List<String> _emojis = ['🍺', '🎉', '❄️', '🎅', '🥂', '🎂'];

  @override
  void dispose() {
    _authorController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final ok = await widget.viewModel.submit(
      author: _authorController.text,
      message: _messageController.text,
      emoji: _selectedEmoji,
    );
    if (ok && mounted) {
      _authorController.clear();
      _messageController.clear();
      widget.onCelebrate();
    }
  }

  String _formatRelative(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return 'Hace instantes';
    if (diff.inMinutes < 60) return 'Hace ${diff.inMinutes} min';
    if (diff.inHours < 24) return 'Hace ${diff.inHours} h';
    return 'Hace ${diff.inDays} d';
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
              'Muro de Saludos y Brindis',
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: 32,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Dejale un mensaje o un buen deseo para los 53 de Alejandro.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 15),
            ),
            const SizedBox(height: 28),
            EventCard(
              seed: 21,
              glowColor: AppColors.frostCyan,
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _authorController,
                    onChanged: (_) => vm.clearBanner(),
                    decoration: const InputDecoration(
                      labelText: 'Tu nombre',
                      hintText: 'Ej: Carlos y Mónica',
                      prefixIcon: Icon(Icons.face_rounded),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _messageController,
                    maxLines: 3,
                    onChanged: (_) => vm.clearBanner(),
                    decoration: const InputDecoration(
                      labelText: 'Tu mensaje para Alejandro',
                      hintText:
                          '¡Feliz cumple Ale! Que nunca falte birra fría...',
                      prefixIcon: Icon(Icons.chat_bubble_outline_rounded),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      Wrap(
                        spacing: 8,
                        children: [
                          for (final emoji in _emojis)
                            GestureDetector(
                              onTap: () =>
                                  setState(() => _selectedEmoji = emoji),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 180),
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: _selectedEmoji == emoji
                                      ? AppColors.beerAmber.withOpacity(0.24)
                                      : const Color(0xFF080D17),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: _selectedEmoji == emoji
                                        ? AppColors.beerGold
                                        : AppColors.cardBorder,
                                  ),
                                ),
                                child: Text(
                                  emoji,
                                  style: const TextStyle(fontSize: 18),
                                ),
                              ),
                            ),
                        ],
                      ),
                      FilledButton.icon(
                        onPressed: vm.isSubmitting ? null : _submit,
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.frostCyan,
                          foregroundColor: AppColors.bgMidnight,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 22,
                            vertical: 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.send_rounded, size: 18),
                        label: Text(
                          vm.isSubmitting ? 'Publicando...' : 'Publicar saludo',
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                    ],
                  ),
                  if (vm.error != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      vm.error!,
                      style: const TextStyle(
                        color: AppColors.danger,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  if (vm.successMessage != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      vm.successMessage!,
                      style: const TextStyle(
                        color: AppColors.success,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),
            if (vm.isLoading)
              const Padding(
                padding: EdgeInsets.all(24),
                child: CircularProgressIndicator(),
              )
            else if (vm.comments.isEmpty)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Todavía no hay saludos. ¡Arrancá vos el brindis!',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              )
            else
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxis = constraints.maxWidth >= 700 ? 2 : 1;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxis,
                      crossAxisSpacing: 18,
                      mainAxisSpacing: 22,
                      mainAxisExtent: 178,
                    ),
                    itemCount: vm.comments.length,
                    itemBuilder: (context, index) {
                      final comment = vm.comments[index];
                      return EventCard(
                        seed: index + 30,
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  comment.emoji,
                                  style: const TextStyle(fontSize: 22),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        comment.author,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                      Text(
                                        _formatRelative(comment.createdAt),
                                        style: const TextStyle(
                                          fontSize: 11.5,
                                          color: AppColors.textMuted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                InkWell(
                                  onTap: () => vm.toastComment(comment.id),
                                  borderRadius: BorderRadius.circular(999),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.beerAmber.withOpacity(
                                        0.14,
                                      ),
                                      borderRadius: BorderRadius.circular(999),
                                      border: Border.all(
                                        color: AppColors.beerAmber.withOpacity(
                                          0.4,
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Text(
                                          '🍻',
                                          style: TextStyle(fontSize: 13),
                                        ),
                                        const SizedBox(width: 5),
                                        Text(
                                          '${comment.likes}',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.beerGold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Expanded(
                              child: Text(
                                comment.message,
                                maxLines: 4,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textSecondary,
                                  height: 1.45,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
          ],
        );
      },
    );
  }
}
