import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ServiceTechProvider with ChangeNotifier{
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();

  final TextEditingController selectedDateController = TextEditingController();
  final TextEditingController selectedTimeController = TextEditingController();


  DateTime get selectedDate => _selectedDate;

  void updateDate(DateTime date) {
    _selectedDate = date;
    selectedDateController.text = _formatDate(_selectedDate); // Update text
    notifyListeners();
  }

  String _formatDate(DateTime date) {
    // Format the date as needed, e.g., "dd/MM/yyyy"
    return "${date.day}/${date.month}/${date.year}";
  }

  void updateTime(TimeOfDay time) {
    _selectedTime = time;
    selectedTimeController.text = _formatTime(_selectedTime); // Update time text
    notifyListeners();
  }
  String _formatTime(TimeOfDay time) {
    final hours = time.hour.toString().padLeft(2, '0');
    final minutes = time.minute.toString().padLeft(2, '0');
    return "$hours:$minutes";
  }

  List<bool> _isExpandedList = List.filled(5, false); // Assuming 5 items

  bool isExpanded(int index) => _isExpandedList[index];
  void toggle(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }

  String _selectedCategoryForServiceTech = "Facility";
  String get selectedCategoryForServiceTech => _selectedCategoryForServiceTech;

  final int _selectedCategoryForServiceTechPageIndex = 0;
  int get selectedCategoryForServiceTechPageIndex => _selectedCategoryForServiceTechPageIndex;

  void setCategoryForServiceTechCategory(String category) {
    _selectedCategoryForServiceTech = category;
    notifyListeners();
  }


}