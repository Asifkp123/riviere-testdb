import 'dart:async';

import 'package:ant_design_flutter/ant_design_flutter.dart';

class LogInController extends ChangeNotifier {
  int remainingTime = 25;
  final StreamController<int> _timerStreamController = StreamController<int>.broadcast();

  Stream<int> get timerStream => _timerStreamController.stream;

  void startTimer() {
    Timer.periodic(Duration(seconds: 1), (timer) {
      if (remainingTime > 23) {
        remainingTime--;
        _timerStreamController.add(remainingTime); // Update the stream with the new value
      } else {
        timer.cancel(); // Stop the timer when it reaches 23
        _timerStreamController.add(23); // Ensure the value stays at 23
        _timerStreamController.close();
      }
    });
  }
}
