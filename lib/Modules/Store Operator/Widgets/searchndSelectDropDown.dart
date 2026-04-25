import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';

class searchndSelectDropDown extends StatefulWidget {
  const searchndSelectDropDown({super.key});

  @override
  State<searchndSelectDropDown> createState() => _searchndSelectDropDownState();
}

class _searchndSelectDropDownState extends State<searchndSelectDropDown> {
  final List<String> routes = [for (int i = 105; i <= 118; i++) 'Route-$i'];
  String? selectedRoute; // Stores the selected value
  bool isRouteSelected = false;
  List<String> filteredRoutes = []; // To store filtered routes for searching
  TextEditingController searchController = TextEditingController();
  @override
  void initState() {
    super.initState();
    // filteredRoutes = routes;
    filteredRoutes = List.from(routes);
    searchController.addListener(_filterRoutes); // Initialize with all routes
  }

// Method to filter routes based on the search query
  void _filterRoutes() {
    setState(() {
      filteredRoutes = routes
          .where((route) =>
              route.toLowerCase().contains(searchController.text.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      height: MediaQuery.of(context).size.height / 18,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(15)),
        color: whiteFFFF,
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
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
        items: ['All', ...routes],
        selectedItem: selectedRoute,
        onChanged: (String? newValue) {
          setState(() {
            selectedRoute = newValue;
            isRouteSelected = true; // Enable other sections
          });
        },
        filterFn: (route, filter) =>
            route.toLowerCase().contains(filter.toLowerCase()),
      ),
    );
  }
}




// Container(
//               margin: const EdgeInsets.symmetric(horizontal: 10),
//               height: MediaQuery.of(context).size.height / 8.8,
//               width: MediaQuery.of(context).size.width,
//               decoration: BoxDecoration(
//                 borderRadius: const BorderRadius.all(Radius.circular(15)),
//                 color: whiteFFFF,
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 20,
//                 ),
//                 child: Column(
//                   children: [
//                     // Search bar for filtering routes
//                     Container(
//                       height: height / 25,
//                       child: TextField(
//                         controller: searchController,
//                         decoration: const InputDecoration(
//                           hintText: 'Search a Route',
//                           border: InputBorder.none,
//                         ),
//                       ),
//                     ),
//                     Divider(),
//                     Container(
//                       child: DropdownButton<String>(
//                         isExpanded: true,
//                         value: selectedRoute,
//                         underline: const SizedBox(),
//                         items: filteredRoutes.map((route) {
//                           return DropdownMenuItem<String>(
//                             value: route,
//                             child: Text(
//                               route,
//                               style: const TextStyle(fontSize: 14),
//                             ),
//                           );
//                         }).toList(),
//                         onChanged: (String? newValue) {
//                           setState(() {
//                             selectedRoute = newValue;
//                             isRouteSelected = true; // Enable other sections
//                           });
//                         },
//                         dropdownColor: Colors.white,
//                         icon: const Icon(Icons.arrow_drop_down),
//                         hint: const Text("Select a Route"),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
