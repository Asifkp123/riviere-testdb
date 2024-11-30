import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../Widgets/containerWidgets/fileed_emptyGallonBottles_Widget.dart';
import '../../Widgets/containerWidgets/petbottlesDropdownContainerTransfer.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import 'TransferPreviewScreen.dart';

class Transfer extends StatefulWidget {
  const Transfer({super.key});

  @override
  State<Transfer> createState() => _TransferState();
}

class _TransferState extends State<Transfer> {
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
      appBar: Appbar_Widget(
        title: 'Transfer',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            sizedBoxHT15,
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15, bottom: 5),
                  child: Text_Widget(
                    text: 'Transfer to',
                    fontSize: font12,
                    fontweight: wt400,
                    color: grey5454,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: blue8ED0,
                    textStyle: GoogleFonts.poppins(
                        color: whiteFFFF, fontSize: font14, fontWeight: wt600),
                    fixedSize: Size(width / 2.3, height / 25),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image.asset(
                        "assets/icons/route-03.png",
                        color: whiteFFFF,
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: 'Route',
                        fontSize: font14,
                        fontweight: wt600,
                        color: whiteFFFF,
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: whiteFFFF,
                    textStyle: GoogleFonts.poppins(
                        color: grey5454, fontSize: font14, fontWeight: wt400),
                    fixedSize: Size(width / 2.3, height / 25),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image.asset(
                        "assets/icons/warehouse.png",
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: 'Warehouse',
                        fontSize: font14,
                        fontweight: wt400,
                        color: grey5454,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            sizedBoxHT18,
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
                    text: 'Transfer To : Route 102',
                    fontSize: font22,
                    fontweight: wt500,
                    color: isRouteSelected ? black1111 : greyF3F3,
                  ),
                ),
              ],
            ),
            fileed_emptyGallonBottles_Widget(
              backgroundColor: isRouteSelected ? greenFFBA : greyF3F3,
              data1: '20',
              data2: 'filledGallonBottle.png',
            ),
            sizedBoxHT10,
            fileed_emptyGallonBottles_Widget(
                backgroundColor: isRouteSelected ? greenFFBA : greyF3F3,
                data1: '0',
                data2: 'emptyGallonBottle.png'),
            Padding(
              padding: const EdgeInsets.only(right: 20, left: 20, top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: "Pet Bottles",
                    fontSize: font16,
                    fontweight: wt400,
                    color: black1111,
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
              petbottlesDropdownContainerTransfer(
                data1: '2',
                imageicon_1: 'package-sent.png',
              ),
            sizedBoxHT25,
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15, bottom: 15),
                  child: Text_Widget(
                    text: 'Transfer From : Route 102',
                    fontSize: font22,
                    fontweight: wt500,
                    color: isRouteSelected ? black1111 : greyF3F3,
                  ),
                ),
              ],
            ),
            fileed_emptyGallonBottles_Widget(
              backgroundColor: isRouteSelected ? redD0CA : greyF3F3,
              data1: '0',
              data2: 'filledGallonBottle.png',
            ),
            sizedBoxHT10,
            fileed_emptyGallonBottles_Widget(
                backgroundColor: isRouteSelected ? redD0CA : greyF3F3,
                data1: '20',
                data2: 'emptyGallonBottle.png'),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: "Pet Bottles",
                    fontSize: font16,
                    fontweight: wt400,
                    color: black1111,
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
              petbottlesDropdownContainerTransfer(
                  data1: '2', imageicon_1: 'package-sent.png'),
            sizedBoxHT10,
            SizedBox(
              height: height / 15,
              width: width / 1.1,
              child: ElevatedButton(
                onPressed: isRouteSelected
                    ? () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TransferPreviewScreen(),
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
            sizedBoxHT110,
          ],
        ),
      ),
    );
  }
}
