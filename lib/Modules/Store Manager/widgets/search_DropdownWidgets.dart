import 'package:dropdown_search/dropdown_search.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/myColors.dart';
import 'package:flutter/material.dart';
class SearchableRouteDropdown extends StatelessWidget {
  final List<String> routes;
  final ValueChanged<String?> onRouteSelected;
  final String selectedRoute;

  const SearchableRouteDropdown({
    Key? key,
    required this.routes,
    required this.onRouteSelected,
    this.selectedRoute = 'Select Route',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownSearch<String>(

        popupProps: PopupProps.menu(
          showSearchBox: true,
          searchFieldProps: TextFieldProps(
            decoration: InputDecoration(
              contentPadding: EdgeInsets.fromLTRB(12, 12, 8, 0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: blue3F9D),
              ),
              hintText: 'Search Routes',
              hintStyle: TextStyle(fontSize: font12),
              prefixIcon: Icon(Icons.search, color: grey5454),
            ),
          ),
          searchDelay: Duration(milliseconds: 300), // Add a slight delay

          menuProps: MenuProps(
            backgroundColor: whiteFFFF,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        dropdownDecoratorProps: DropDownDecoratorProps(
          baseStyle: TextStyle(
            color: black1111,
            fontSize: font14,
            fontWeight: FontWeight.w500,
          ),
          textAlignVertical: TextAlignVertical.center,
          dropdownSearchDecoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            labelText: 'Select Route',
            labelStyle: TextStyle(color: blue3F9D, fontSize: font14),
            prefixIcon: const Icon(Icons.search, color: grey5454),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
            fillColor: whiteFFFF,
            filled: true,
          ),
        ),
        items: [...routes],
        selectedItem: selectedRoute,
        onChanged: onRouteSelected,
        filterFn: (route, filter) =>
            route.toLowerCase().contains(filter.toLowerCase()),
      ),
    );
  }
  static List<String> generateRoutes() {
    return List.generate(
      55,
          (index) => 'Route-${101 + index}',
    );
  }
}









