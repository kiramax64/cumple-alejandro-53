import '../../domain/models/comment_entry.dart';
import '../../domain/models/rsvp_entry.dart';
import '../services/invitation_storage_service.dart';

class InvitationRepository {
  InvitationRepository({required InvitationStorageService storageService})
    : _storageService = storageService;

  final InvitationStorageService _storageService;

  bool get isCloudConnected => _storageService.useFirestore;

  Stream<List<RsvpEntry>> watchRsvps() => _storageService.watchRsvps();

  Stream<List<CommentEntry>> watchComments() => _storageService.watchComments();

  Future<void> submitRsvp({
    required String name,
    required bool attending,
    required int guests,
    required String beverage,
    required String note,
  }) async {
    final cleanName = name.trim();
    final cleanNote = note.trim();
    final cleanBeverage = beverage.trim();
    final entry = RsvpEntry(
      id: '',
      name: cleanName.length > 80 ? cleanName.substring(0, 80) : cleanName,
      attending: attending,
      guests: attending ? guests.clamp(1, 10) : 1,
      beverage: cleanBeverage.isEmpty ? 'Birra rubia' : cleanBeverage,
      note: cleanNote.length > 300 ? cleanNote.substring(0, 300) : cleanNote,
      createdAt: DateTime.now(),
    );
    await _storageService.addRsvp(entry);
  }

  Future<void> submitComment({
    required String author,
    required String message,
    required String emoji,
  }) async {
    final cleanAuthor = author.trim();
    final cleanMessage = message.trim();
    final entry = CommentEntry(
      id: '',
      author: cleanAuthor.length > 80
          ? cleanAuthor.substring(0, 80)
          : cleanAuthor,
      message: cleanMessage.length > 500
          ? cleanMessage.substring(0, 500)
          : cleanMessage,
      emoji: emoji.isEmpty ? '🍺' : emoji,
      likes: 0,
      createdAt: DateTime.now(),
    );
    await _storageService.addComment(entry);
  }

  Future<void> likeComment(String commentId) =>
      _storageService.likeComment(commentId);

  void dispose() => _storageService.dispose();
}
