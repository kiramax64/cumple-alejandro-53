import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../../data/repositories/invitation_repository.dart';
import '../../../../domain/models/rsvp_entry.dart';

class RsvpViewModel extends ChangeNotifier {
  RsvpViewModel({required InvitationRepository repository})
      : _repository = repository {
    _listen();
  }

  final InvitationRepository _repository;
  StreamSubscription<List<RsvpEntry>>? _subscription;

  List<RsvpEntry> _entries = const [];
  List<RsvpEntry> get entries => _entries;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  bool _isSubmitting = false;
  bool get isSubmitting => _isSubmitting;

  String? _error;
  String? get error => _error;

  String? _successMessage;
  String? get successMessage => _successMessage;

  bool get isCloudConnected => _repository.isCloudConnected;

  int get confirmedPeople => _entries
      .where((e) => e.attending)
      .fold<int>(0, (sum, e) => sum + e.guests);

  int get confirmedResponses => _entries.where((e) => e.attending).length;

  int get declinedResponses => _entries.where((e) => !e.attending).length;

  void _listen() {
    _subscription = _repository.watchRsvps().listen(
      (data) {
        _entries = data;
        _isLoading = false;
        _error = null;
        notifyListeners();
      },
      onError: (Object err) {
        _isLoading = false;
        _error = 'No pudimos cargar las confirmaciones todavía.';
        notifyListeners();
      },
    );
  }

  Future<bool> submit({
    required String name,
    required bool attending,
    required int guests,
    required String beverage,
    required String note,
  }) async {
    if (name.trim().isEmpty) {
      _error = 'Ingresá tu nombre para registrar la asistencia.';
      _successMessage = null;
      notifyListeners();
      return false;
    }
    if (!isCloudConnected) {
      _error =
          'Firebase todavía no está configurado. La confirmación no se guardó.';
      _successMessage = null;
      notifyListeners();
      return false;
    }

    _isSubmitting = true;
    _error = null;
    _successMessage = null;
    notifyListeners();

    try {
      await _repository.submitRsvp(
        name: name,
        attending: attending,
        guests: guests,
        beverage: beverage,
        note: note,
      );
      _successMessage = attending
          ? '¡Genial, ${name.trim()}! Ya enfriamos tu birra en la heladera.'
          : '¡Gracias por avisar, ${name.trim()}! Te vamos a extrañar.';
      return true;
    } catch (_) {
      _error = 'Hubo un problema al guardar tu confirmación. Reintentá.';
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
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
