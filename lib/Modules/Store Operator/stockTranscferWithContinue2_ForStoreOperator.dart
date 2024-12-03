import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Store%20Operator/stockTransfer3_ForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'package:riviere/Providers/storeOperatorProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/containerWidgets/fileed_emptyGallonBottlesWithBox_Widget.dart';
import 'package:riviere/Widgets/containerWidgets/petbottlesDropdownContainer.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Providers/storeManagerProvider.dart';
import '../../Providers/storeOperatorProvider.dart';


class stockTranscferWithContinue2_ForStoreOperator extends StatelessWidget {
  const stockTranscferWithContinue2_ForStoreOperator({super.key});

  @override
  Widget build(BuildContext context) {
    final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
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

            sizedBoxHT18,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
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
                    color:
                       black1111,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor:
                     greenFFBA
                    ,
                data1: '200',
                data2: 'filledGallonBottleNew.png',
                data3: '200',
                smallContainerColour:
                     greenFFD9
                    ,
                imageicon_1: 'package-sent.png',
              ),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor:
                     greenFFBA
                    ,
                data1: '200',
                data2: 'emptyGallonBottleNew.png',
                data3: '30',
                smallContainerColour: greenFFD9
                   ,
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
                    color:
                         black1111
                        ,
                  ),
                  InkWell(
                    onTap: storeManagerProvider.toggleDropdown,
                    child: CircleAvatar(
                      backgroundColor: whiteFFFF,
                      radius: 15,
                      child: Center(
                        child: Icon(
                          storeManagerProvider.isDropdownVisible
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
            if ( storeManagerProvider.isDropdownVisible)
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
                    color:
                         black1111
                        ,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor:
                redD0CA ,
                data1: '200',
                data2: 'filledGallonBottleNew.png',
                data3: '200',
                smallContainerColour:
                redDFDB ,
                imageicon_1: 'package-received.png',
              ),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor:
                 redD0CA,
                data1: '30',
                data2: 'emptyGallonBottleNew.png',
                data3: '30',
                smallContainerColour:
               redDFDB,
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
                    color:
                         black1111
                        ,
                  ),
                  InkWell(
                    onTap:
                        storeManagerProvider.toggleDropdown2
                       ,
                    child: CircleAvatar(
                      backgroundColor: whiteFFFF,
                      radius: 15,
                      child: Center(
                        child: Icon(
                          storeManagerProvider.isDropdownVisible2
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
            if (storeManagerProvider.isDropdownVisible2)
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
                onPressed:
                     () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          stockTransfer3_ForStoreOperator(),
                    ),
                  );
                }
                   , // Disabled when no route is selected
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                       blue3F9D // Bright color when enabled
                      , // Disabled color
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
