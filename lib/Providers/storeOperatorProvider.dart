import 'package:flutter/material.dart';

class StoreOperatorProvider with ChangeNotifier {
  final List<String> routes = [for (int i = 105; i <= 118; i++) 'Route-$i'];

  String? selectedRoute;
  bool isRouteSelected = false;
  List<String> filteredRoutes = [];
  TextEditingController searchController = TextEditingController();

  bool _isDropdownVisible = false;
  bool _isDropdownVisible2 = false;

  // Initialize filtered routes and add listener for search
  void initState() {
    filteredRoutes = List.from(routes);
    searchController.addListener(_filterRoutes);
  }

  void _filterRoutes() {
    filteredRoutes = routes
        .where((route) =>
            route.toLowerCase().contains(searchController.text.toLowerCase()))
        .toList();
    notifyListeners();
  }

  // Method to toggle visibility of the first dropdown (route selection)
  void toggleDropdown() {
    _isDropdownVisible = !_isDropdownVisible;
    notifyListeners(); // Notify listeners when dropdown visibility changes
  }

  // Method to toggle visibility of the second dropdown (stock transfer)
  void toggleDropdown2() {
    _isDropdownVisible2 = !_isDropdownVisible2;
    notifyListeners(); // Notify listeners when dropdown visibility changes
  }

  // Getter methods for dropdown visibility
  bool get isDropdownVisible => _isDropdownVisible;
  bool get isDropdownVisible2 => _isDropdownVisible2;

  // Getter for filtered routes
  List<String> get getFilteredRoutes => filteredRoutes;

  // Getter for the selected route
  String? get getSelectedRoute => selectedRoute;

  // Setter for selected route
  set setSelectedRoute(String? route) {
    selectedRoute = route;
    isRouteSelected = route != null;
    notifyListeners(); // Notify listeners when route selection changes
  }

  // Dispose method to clean up the controller when it's no longer needed
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
