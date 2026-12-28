import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../../data/repositories/invitation_repository.dart';
import '../../../../domain/models/comment_entry.dart';

class CommentsViewModel extends ChangeNotifier {
  CommentsViewModel({required InvitationRepository repository})
      : _repository = repository {
    _listen();
  }

  final InvitationRepository _repository;
  bool get isCloudConnected => _repository.isCloudConnected;
  StreamSubscription<List<CommentEntry>>? _subscription;

  List<CommentEntry> _comments = const [];
  List<CommentEntry> get comments => _comments;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  bool _isSubmitting = false;
  bool get isSubmitting => _isSubmitting;

  String? _error;
  String? get error => _error;

  String? _successMessage;
  String? get successMessage => _successMessage;

  void _listen() {
    _subscription = _repository.watchComments().listen(
      (data) {
        _comments = data;
        _isLoading = false;
        _error = null;
        notifyListeners();
      },
      onError: (_) {
        _isLoading = false;
        _error = 'No pudimos cargar los saludos por ahora.';
        notifyListeners();
      },
    );
  }

  Future<bool> submit({
    required String author,
    required String message,
    required String emoji,
  }) async {
    if (author.trim().isEmpty || message.trim().isEmpty) {
      _error = 'Escribí tu nombre y un mensaje para Alejandro.';
      _successMessage = null;
      notifyListeners();
      return false;
    }
    if (!isCloudConnected) {
      _error = 'Firebase todavía no está configurado. El saludo no se guardó.';
      _successMessage = null;
      notifyListeners();
      return false;
    }

    _isSubmitting = true;
    _error = null;
    _successMessage = null;
    notifyListeners();

    try {
      await _repository.submitComment(
        author: author,
        message: message,
        emoji: emoji,
      );
      _successMessage = '¡Tu saludo ya quedó publicado para todos!';
      return true;
    } catch (_) {
      _error = 'No pudimos publicar el saludo. Probá de nuevo.';
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  Future<void> toastComment(String id) async {
    try {
      await _repository.likeComment(id);
    } catch (_) {
      // Silencioso si hay error momentáneo de red.
    }
  }

  void clearBanner() {
    if (_error != null || _successMessage != null) {
      _error = null;
      _successMessage = null;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
