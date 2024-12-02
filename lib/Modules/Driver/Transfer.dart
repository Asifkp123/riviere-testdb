import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Driver/TransferPreviewScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/containerWidgets/fileed_emptyGallonBottles_Widget.dart';
import 'package:riviere/Widgets/containerWidgets/petbottlesDropdownContainerTransfer.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class Transfer extends StatelessWidget {
  const Transfer({super.key});

  @override
  Widget build(BuildContext context) {
    final DriverProvider = Provider.of<Driver_provider>(context);
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    List<String> generateRoutes() {
      return List.generate(
        55,
        (index) => 'Route-${101 + index}',
      );
    }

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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Container(
                color: whiteFFFF,
                child: Autocomplete<String>(
                  optionsBuilder: (TextEditingValue textEditingValue) {
                    return generateRoutes()
                        .where((String route) => route
                            .toLowerCase()
                            .contains(textEditingValue.text.toLowerCase()))
                        .toList();
                  },
                  displayStringForOption: (String option) => option,
                  fieldViewBuilder: (BuildContext context,
                      TextEditingController fieldTextEditingController,
                      FocusNode fieldFocusNode,
                      VoidCallback onFieldSubmitted) {
                    return TextField(
                      textAlign: TextAlign.left,
                      focusNode: fieldFocusNode,
                      controller: fieldTextEditingController,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          borderSide: BorderSide(
                              width: 0.5, color: Color(0xFF545454)), // grey5454
                        ),
                        focusedBorder: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          borderSide: BorderSide(
                              width: 0.5, color: Color(0xFF545454)), // grey5454
                        ),
                        enabledBorder: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          borderSide: BorderSide(
                              width: 0.5, color: Color(0xFF545454)), // grey5454
                        ),
                        hintText: "Select Routes",
                        hintStyle: TextStyle(
                          color: grey5454,
                          fontSize: 14,
                          fontFamily: 'Poppins',
                          fontWeight: wt500,
                          height: 0,
                        ),
                        suffixIcon: GestureDetector(
                          onTap: () {
                            fieldFocusNode.requestFocus();
                          },
                          child: const Icon(Icons.keyboard_arrow_down,
                              color: grey5454),
                        ),
                      ),
                      style: TextStyle(fontWeight: wt400, fontSize: 14),
                    );
                  },
                  onSelected: (String selection) {
                    print("Selected route: $selection");
                    DriverProvider.setSelectedRoute(selection);
                    DriverProvider.setRouteSelection(
                        true); // Enable other components
                  },
                  optionsViewBuilder: (BuildContext context,
                      AutocompleteOnSelected<String> onSelected,
                      Iterable<String> options) {
                    return Align(
                      alignment: Alignment.topLeft,
                      child: Material(
                        child: Container(
                          width: width - 30,
                          height: 200,
                          color: Colors.white,
                          child: ListView.builder(
                            padding: const EdgeInsets.all(10.0),
                            itemCount: options.length,
                            itemBuilder: (BuildContext context, int index) {
                              final String option = options.elementAt(index);

                              return GestureDetector(
                                onTap: () {
                                  onSelected(option);
                                },
                                child: Container(
                                  color: Colors.white,
                                  height: 50,
                                  width: width - 30,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(option,
                                          style: TextStyle(
                                              fontWeight: wt500,
                                              color: grey5454)),
                                      const SizedBox(height: 10),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    );
                  },
                ),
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
                    color: black1111,
                  ),
                ),
              ],
            ),
            fileed_emptyGallonBottles_Widget(
              backgroundColor:
                  DriverProvider.isRouteSelected ? greenFFBA : greyF3F3,
              data1: '20',
              data2: 'filledGallonBottle.png',
            ),
            sizedBoxHT10,
            fileed_emptyGallonBottles_Widget(
                backgroundColor:
                    DriverProvider.isRouteSelected ? greenFFBA : greyF3F3,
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
                    onTap: DriverProvider.isRouteSelected
                        ? DriverProvider.toggleDropdown
                        : null,
                    child: CircleAvatar(
                      backgroundColor: whiteFFFF,
                      radius: 15,
                      child: Center(
                        child: Icon(
                          DriverProvider.isDropdownVisible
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
            if (DriverProvider.isDropdownVisible)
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
                    color:
                        DriverProvider.isRouteSelected ? black1111 : greyF3F3,
                  ),
                ),
              ],
            ),
            fileed_emptyGallonBottles_Widget(
              backgroundColor:
                  DriverProvider.isRouteSelected ? redD0CA : greyF3F3,
              data1: '0',
              data2: 'filledGallonBottle.png',
            ),
            sizedBoxHT10,
            fileed_emptyGallonBottles_Widget(
                backgroundColor:
                    DriverProvider.isRouteSelected ? redD0CA : greyF3F3,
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
                    onTap: DriverProvider.isRouteSelected
                        ? DriverProvider.toggleDropdown2
                        : null,
                    child: CircleAvatar(
                      backgroundColor: whiteFFFF,
                      radius: 15,
                      child: Center(
                        child: Icon(
                          DriverProvider.isDropdownVisible2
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
            if (DriverProvider.isDropdownVisible2)
              petbottlesDropdownContainerTransfer(
                  data1: '2', imageicon_1: 'package-sent.png'),
            sizedBoxHT10,
            SizedBox(
              height: height / 15,
              width: width / 1.1,
              child: ElevatedButton(
                onPressed: DriverProvider.isRouteSelected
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
                  backgroundColor: blue3F9D,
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
