import 'dart:async';

import 'package:flutter/material.dart';

class LoginScreenController with ChangeNotifier {
  int _remainingSeconds = 225; // 3 minutes and 45 seconds
  String _mobileNumber = "+971-8765432";
  Timer? _timer;

  // Getters
  int get remainingSeconds => _remainingSeconds;
  String get mobileNumber => _mobileNumber;

  String get formattedTime {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  // Start the OTP validity timer
  void startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_remainingSeconds == 0) {
        timer.cancel();
      } else {
        _remainingSeconds--;
        notifyListeners();
      }
    });
  }

  // Update the mobile number
  void updateMobileNumber(String value) {
    _mobileNumber = value;
    notifyListeners();
  }

  // Reset the OTP timer
  void resetTimer() {
    _remainingSeconds = 225;
    _timer?.cancel();
    startTimer();
  }

  // Dispose of resources
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }











}
