import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/models/comment_entry.dart';
import '../../domain/models/rsvp_entry.dart';

/// Persistencia compartida en Firestore. Sin Firebase configurado, las listas
/// quedan vacías y las escrituras fallan en vez de guardarse en el dispositivo.
class InvitationStorageService {
  InvitationStorageService({
    required this.useFirestore,
    FirebaseFirestore? firestore,
  }) : _firestore = firestore;

  final bool useFirestore;
  final FirebaseFirestore? _firestore;

  static const String _rsvpsCollection = 'rsvps';
  static const String _commentsCollection = 'comments';

  bool get _isAvailable => useFirestore && _firestore != null;

  Stream<List<RsvpEntry>> watchRsvps() {
    if (!_isAvailable) return Stream.value(const []);
    return _firestore!
        .collection(_rsvpsCollection)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snap) => snap.docs
              .map((doc) => RsvpEntry.fromFirestore(doc.id, doc.data()))
              .toList(),
        );
  }

  Stream<List<CommentEntry>> watchComments() {
    if (!_isAvailable) return Stream.value(const []);
    return _firestore!
        .collection(_commentsCollection)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snap) => snap.docs
              .map((doc) => CommentEntry.fromFirestore(doc.id, doc.data()))
              .toList(),
        );
  }

  Future<void> addRsvp(RsvpEntry entry) async {
    if (!_isAvailable) throw StateError('Firebase no está configurado.');
    await _firestore!.collection(_rsvpsCollection).add(entry.toFirestore());
  }

  Future<void> addComment(CommentEntry entry) async {
    if (!_isAvailable) throw StateError('Firebase no está configurado.');
    await _firestore!.collection(_commentsCollection).add(entry.toFirestore());
  }

  Future<void> likeComment(String commentId) async {
    if (!_isAvailable) throw StateError('Firebase no está configurado.');
    await _firestore!
        .collection(_commentsCollection)
        .doc(commentId)
        .update({'likes': FieldValue.increment(1)});
  }

  void dispose() {}
}
