import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Manager/views/Inventory/widgets/inventorywidgets.dart';

class TransferStoreweb extends StatelessWidget {
   TransferStoreweb({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
          (index) => 'Route-${101 + index}',
    );
  }

  List<Map<String, String>> petBottlesData = [
    {
      'data1': '0',
      'icon': 'assets/icons/package-sent.png',
      'productName': '330 ml'
    },
    {
      'data1': '30',
      'icon': 'assets/icons/package-sent.png',
      'productName': '500 ml'
    },
    {
      'data1': '50',
      'icon': 'assets/icons/package-sent.png',
      'productName': '1.5 Ltr'
    },
  ];
  List<Map<String, String>> accessoriesData = [
    {
      'data1': '0',
      'icon': 'assets/icons/package-sent.png',
      'productName': 'Hot & Cool Dispenser'
    },
    {
      'data1': '30',
      'icon': 'assets/icons/package-sent.png',
      'productName': 'Mini Water Dispenser'
    },
    {
      'data1': '30',
      'icon': 'assets/icons/package-sent.png',
      'productName': 'Manual Pump'
    },
    {
      'data1': '50',
      'icon': 'assets/icons/package-sent.png',
      'productName': 'Bottle Rak'
    },
  ];


  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: height,
                width: width,
                padding: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                decoration: BoxDecoration(
                  border: Border.all(color: greyEBEB)
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          border: Border.all(color: greyEBEB)
                      ),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: (){
                              back(context);
                            },
                            child: Container(
                              height: 30,
                              width: 30,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: whiteFFFF,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0x14000000), // Equivalent to #00000014 (8% opacity)
                                      offset: Offset(0, 0), // No offset
                                      blurRadius: 16, // Blur radius
                                      spreadRadius: 0, // Spread radius
                                    ),
                                  ],
                                  border: Border.all(color: greyEBEB)
                              ),
                              child: Row(mainAxisAlignment:MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.chevron_left,),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: width/50,),
                          Text_Widget(
                            text: "Transfer Status",
                            fontSize: 18,
                            fontweight: FontWeight.w500,
                            color: black1111,
                          ),
        
        
        
                        ],
                      ),
                    ),
                    SizedBox(height: 20,),
                    Text_Widget(
                      text: "Select Route",
                      fontSize: font12,
                      fontweight: wt500,
                      color: black1111,
                    ),
                    Container(
                      width: width/2,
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
                    sizedBoxHT10,

                    
                  ],
                ),
              ),

        
        
        
            ],
          ),
        ),
      ),
    );
  }
}
