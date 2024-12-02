import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Driver/TransferPreviewScreen.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/StoreOperator_provider.dart';
import 'package:riviere/Modules/Store%20Operator/stockTransfer3_ForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/containerWidgets/fileed_emptyGallonBottlesWithBox_Widget.dart';
import 'package:riviere/Widgets/containerWidgets/fileed_emptyGallonBottles_Widget.dart';
import 'package:riviere/Widgets/containerWidgets/petbottlesDropdownContainer.dart';
import 'package:riviere/Widgets/containerWidgets/petbottlesDropdownContainerTransfer.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class stockTranscferWithContinue2_ForStoreOperator extends StatelessWidget {
  const stockTranscferWithContinue2_ForStoreOperator({super.key});

  @override
  Widget build(BuildContext context) {
    final StoreOperatorProvider = Provider.of<StoreOperator_provider>(context);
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
                    StoreOperatorProvider.setSelectedRoute(selection);
                    StoreOperatorProvider.setRouteSelection(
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
                    text: 'Loading',
                    fontSize: font22,
                    fontweight: wt500,
                    color: StoreOperatorProvider.isRouteSelected
                        ? black1111
                        : greyF3F3,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: StoreOperatorProvider.isRouteSelected
                    ? greenFFBA
                    : greyF3F3,
                data1: '200',
                data2: 'filledGallonBottleNew.png',
                data3: '200',
                smallContainerColour: StoreOperatorProvider.isRouteSelected
                    ? greenFFD9
                    : whiteFFFF,
                imageicon_1: 'package-sent.png',
              ),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: StoreOperatorProvider.isRouteSelected
                    ? greenFFBA
                    : greyF3F3,
                data1: '200',
                data2: 'emptyGallonBottleNew.png',
                data3: '30',
                smallContainerColour: StoreOperatorProvider.isRouteSelected
                    ? greenFFD9
                    : whiteFFFF,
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
                    color: StoreOperatorProvider.isRouteSelected
                        ? black1111
                        : greyF3F3,
                  ),
                  InkWell(
                    onTap: StoreOperatorProvider.isRouteSelected
                        ? StoreOperatorProvider.toggleDropdown
                        : null,
                    child: CircleAvatar(
                      backgroundColor: whiteFFFF,
                      radius: 15,
                      child: Center(
                        child: Icon(
                          StoreOperatorProvider.isDropdownVisible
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
            if (StoreOperatorProvider.isDropdownVisible)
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
                    color: StoreOperatorProvider.isRouteSelected
                        ? black1111
                        : greyF3F3,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor:
                    StoreOperatorProvider.isRouteSelected ? redD0CA : greyF3F3,
                data1: '200',
                data2: 'filledGallonBottleNew.png',
                data3: '200',
                smallContainerColour:
                    StoreOperatorProvider.isRouteSelected ? redDFDB : whiteFFFF,
                imageicon_1: 'package-received.png',
              ),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor:
                    StoreOperatorProvider.isRouteSelected ? redD0CA : greyF3F3,
                data1: '30',
                data2: 'emptyGallonBottleNew.png',
                data3: '30',
                smallContainerColour:
                    StoreOperatorProvider.isRouteSelected ? redDFDB : whiteFFFF,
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
                    color: StoreOperatorProvider.isRouteSelected
                        ? black1111
                        : greyF3F3,
                  ),
                  InkWell(
                    onTap: StoreOperatorProvider.isRouteSelected
                        ? StoreOperatorProvider.toggleDropdown2
                        : null,
                    child: CircleAvatar(
                      backgroundColor: whiteFFFF,
                      radius: 15,
                      child: Center(
                        child: Icon(
                          StoreOperatorProvider.isDropdownVisible2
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
            if (StoreOperatorProvider.isDropdownVisible2)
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
                onPressed: StoreOperatorProvider.isRouteSelected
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
                  backgroundColor: StoreOperatorProvider.isRouteSelected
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
