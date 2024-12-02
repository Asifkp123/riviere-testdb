import 'package:flutter/widgets.dart';

class CustomerStatusScreenController with ChangeNotifier{
   bool _showSpecialOrderSection = false;

  bool get showSpecialOrderSection => _showSpecialOrderSection;

  void toggleSpecialOrderSection() {
    _showSpecialOrderSection = !_showSpecialOrderSection;
    notifyListeners();
  }

  void showSection() {
    _showSpecialOrderSection = true;
    notifyListeners();
  }

  void hideSection() {
    _showSpecialOrderSection = false;
    notifyListeners();
  }



    bool _showShortageOrderSection = false;

  bool get showShortageOrderSection => _showShortageOrderSection;

  void showShortageSection() {
    _showShortageOrderSection = true;
    notifyListeners();
  }

  void hideShortageSection() {
    _showShortageOrderSection = false;
    notifyListeners();
  }
}