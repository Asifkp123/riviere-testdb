import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Store%20Manager/widgets/search_DropdownWidgets.dart';
import 'package:riviere/Modules/Store%20Operator/Widgets/searchndSelectDropDown.dart';
import 'package:riviere/Modules/Store%20Operator/stockTransfer1_ForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/stockTransfer3_ForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../Widgets/containerWidgets/fileed_emptyGallonBottlesWithBox_Widget.dart';
import '../../Widgets/containerWidgets/fileed_emptyGallonBottles_Widget.dart';
import '../../Widgets/containerWidgets/petbottlesDropdownContainer.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

class stockTranscferWithContinue2_ForStoreOperator extends StatefulWidget {
  const stockTranscferWithContinue2_ForStoreOperator({super.key});

  @override
  State<stockTranscferWithContinue2_ForStoreOperator> createState() =>
      _stockTranscferWithContinue2_ForStoreOperatorState();
}

class _stockTranscferWithContinue2_ForStoreOperatorState
    extends State<stockTranscferWithContinue2_ForStoreOperator> {
  // List of routes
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

  // Default selected route
  // String selectedRoute = 'Route-105';
  bool _isDropdownVisible = false;

  void _toggleDropdown() {
    setState(() {
      _isDropdownVisible = !_isDropdownVisible;
    });
  }

  bool _isDropdownVisible2 = false;

  void _toggleDropdown1() {
    setState(() {
      _isDropdownVisible2 = !_isDropdownVisible2;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      // appBar:Appbar_Widget(title: 'Stock Transfer',height: height/12.7,),
      appBar: Appbar_Widget(
        title: 'Stock Transfer',
        onBackPressed: () {
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (_) => NavBar_storeOparator()));
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            sizedBoxHT8,
            Container(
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
                  searchDelay:
                      Duration(milliseconds: 300), // Add a slight delay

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
                    labelStyle: TextStyle(color: black1111, fontSize: font14),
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
                onChanged: (String? newValue) {
                  setState(() {
                    selectedRoute = newValue;
                    isRouteSelected = true; // Enable other sections
                  });
                },
                filterFn: (route, filter) =>
                    route.toLowerCase().contains(filter.toLowerCase()),
              ),
            ),
            sizedBoxHT15,
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15, bottom: 15),
                  child: Text_Widget(
                    text: 'Loading',
                    fontSize: font22,
                    fontweight: wt500,
                    color: isRouteSelected ? black1111 : greyF3F3,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: isRouteSelected ? greenFFBA : greyF3F3,
                data1: '200',
                data2: 'filledGallonBottleNew.png',
                data3: '200',
                smallContainerColour: isRouteSelected ? greenFFD9 : whiteFFFF,
                imageicon_1: 'package-sent.png',
              ),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: isRouteSelected ? greenFFBA : greyF3F3,
                data1: '200',
                data2: 'emptyGallonBottleNew.png',
                data3: '30',
                smallContainerColour: isRouteSelected ? greenFFD9 : whiteFFFF,
                imageicon_1: 'package-sent.png',
              ),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.only(right: 20, left: 20, top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: "Pet Bottles",
                    fontSize: font16,
                    fontweight: wt400,
                    color: isRouteSelected ? black1111 : greyF3F3,
                  ),
                  InkWell(
                    onTap: isRouteSelected ? _toggleDropdown : null,
                    child: CircleAvatar(
                      backgroundColor: whiteFFFF,
                      radius: 15,
                      child: Center(
                        child: Icon(
                          _isDropdownVisible
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: black1111,
                          weight: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (_isDropdownVisible)
              petbottlesDropdownContainer(
                imageBox: 'package-sent.png',
                backgroundColor: greenFFBA,
                icon: Icons.arrow_upward,
              ),
            sizedBoxHT15,
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15, bottom: 15),
                  child: Text_Widget(
                    text: 'Unloading',
                    fontSize: font22,
                    fontweight: wt500,
                    color: isRouteSelected ? black1111 : greyF3F3,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: isRouteSelected ? redD0CA : greyF3F3,
                data1: '200',
                data2: 'filledGallonBottleNew.png',
                data3: '200',
                smallContainerColour: isRouteSelected ? redDFDB : whiteFFFF,
                imageicon_1: 'package-received.png',
              ),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: isRouteSelected ? redD0CA : greyF3F3,
                data1: '30',
                data2: 'emptyGallonBottleNew.png',
                data3: '30',
                smallContainerColour: isRouteSelected ? redDFDB : whiteFFFF,
                imageicon_1: 'package-received.png',
              ),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.only(right: 20, left: 20, top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: "Pet Bottles",
                    fontSize: font16,
                    fontweight: wt400,
                    color: isRouteSelected ? black1111 : greyF3F3,
                  ),
                  InkWell(
                    onTap: isRouteSelected ? _toggleDropdown1 : null,
                    child: CircleAvatar(
                      backgroundColor: whiteFFFF,
                      radius: 15,
                      child: Center(
                        child: Icon(
                          _isDropdownVisible2
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: black1111,
                          weight: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (_isDropdownVisible2)
              petbottlesDropdownContainer(
                imageBox: 'package-received.png',
                backgroundColor: redD0CA,
                icon: Icons.arrow_downward,
              ),
            sizedBoxHT25,
            SizedBox(
              height: height / 15,
              width: width / 1.1,
              child: ElevatedButton(
                onPressed: isRouteSelected
                    ? () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                stockTransfer3_ForStoreOperator(),
                          ),
                        );
                      }
                    : null, // Disabled when no route is selected
                style: ElevatedButton.styleFrom(
                  backgroundColor: isRouteSelected
                      ? blue3F9D // Bright color when enabled
                      : greyF3F3, // Disabled color
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: Text_Widget(
                  text: "Continue",
                  fontSize: font14,
                  fontweight: wt600,
                  color: whiteFFFF,
                ),
              ),
            ),
            sizedBoxWT40,
          ],
        ),
      ),
    );
  }
}
