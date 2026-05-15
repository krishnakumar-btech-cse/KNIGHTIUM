import 'package:flutter/material.dart';

class EmergencyProvider extends ChangeNotifier {
  bool isEmergencyActive = false;
  String? currentStatus; // e.g., "Contacting emergency services..."
  int countdown = 5;

  void startEmergency() {
    isEmergencyActive = true;
    countdown = 5;
    notifyListeners();
  }

  void updateCountdown(int value) {
    countdown = value;
    notifyListeners();
  }

  void cancelEmergency() {
    isEmergencyActive = false;
    currentStatus = null;
    notifyListeners();
  }

  void setStatus(String status) {
    currentStatus = status;
    notifyListeners();
  }
}
