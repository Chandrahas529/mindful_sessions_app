import 'package:flutter/material.dart';
import '../models/session_model.dart';

class SessionProvider extends ChangeNotifier {

  SessionModel? _session;
  bool _isActive = false;

  /// Get current session
  SessionModel? get session => _session;

  /// Session state
  bool get isActive => _isActive;

  /// Start session
  void startSession(SessionModel session) {
    _session = session;
    _isActive = true;
    notifyListeners();
  }

  /// End session
  void endSession() {
    _session = null;
    _isActive = false;
    notifyListeners();
  }
}