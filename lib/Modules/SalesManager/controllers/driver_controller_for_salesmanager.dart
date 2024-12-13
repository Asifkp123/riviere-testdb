import 'dart:io';

import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';

class DriverProviderForSalesManager with ChangeNotifier {
  String _selectedPhoneOrderCategory = "Pending";
  String get selectedPhoneOrderCategory => _selectedPhoneOrderCategory;

  int _selectedPhoneOrderCategoryPageIndex = 0;
  int get selectedPhoneOrderCategoryIndex =>
      _selectedPhoneOrderCategoryPageIndex;

  void setPhoneOrderCategory(String category) {
    _selectedPhoneOrderCategory = category;
    notifyListeners();
  }

  void setPageIndex(int index) {
    _selectedPhoneOrderCategoryPageIndex = index;
    notifyListeners();
  }

  File? _selectedImage;

  File? get selectedImage => _selectedImage;

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      _selectedImage = File(image.path);
      notifyListeners(); // Notify listeners to update the UI
    }
  }
}
