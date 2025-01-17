import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Sales%20Main/staticViewList.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Controllers/salesControllerGM.dart';
import 'normalViewList.dart';

class NormalAndStaticScreenGM extends StatelessWidget {
  NormalAndStaticScreenGM({super.key});

  List<String> allDays = [
    'Route',
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday'
  ];

  List<List<String>> allRows = [
    ['01', '125', '89', '90', '80', '90', '80', '89'],
    ['02', '60', '50', '20', '50', '80', '90', '89'],
    ['03', '40', '60', '85', '50', '40', '80', '89'],
    ['04', '89', '89', '89', '89', '89', '89', '89'],
    ['05', '89', '89', '89', '89', '89', '89', '89'],
    ['06', '89', '89', '89', '89', '89', '89', '89'],
    ['07', '89', '89', '89', '89', '89', '89', '89'],
    ['08', '89', '89', '89', '89', '89', '89', '89'],
    ['09', '89', '89', '89', '89', '89', '89', '89'],
    ['10', '89', '89', '89', '89', '89', '89', '89'],
    ['11', '89', '89', '89', '89', '89', '89', '89'],
    ['12', '89', '89', '89', '89', '89', '89', '89'],
  ];

  String selectedCategory = 'Normal View';

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesControllerGM>(builder: (context, salesValue, child) {
      return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 17, vertical: 12),
                  child: Container(
                    width: width,
                    height: height,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color:
                              CupertinoColors.inactiveGray.withOpacity(0.34)),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            sizedBoxHT20,
                            SalesRouteButtons(),
                            sizedBoxHT35,
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Container(
                                        padding: EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(17),
                                          border: Border.all(
                                              color: Color(0xFF9B9B9B)
                                                  .withOpacity(0.23)),
                                        ),
                                        child: CustomToggleMissingExcess(
                                          categories: const [
                                            'Normal View',
                                            'Static View'
                                          ],
                                          selectedCategory: selectedCategory,
                                          selectedContainerColor:
                                              blueECFF, // Your color constant
                                          onCategorySelected: (category) {
                                            salesValue
                                                .setSelectedCategoryForNormalAndExcess(
                                                    category);
                                          },
                                          onToggleIndexChanged: (index) {
                                            // Handle index change if needed
                                            salesValue
                                                .setPageIndexForNormalExcess(
                                                    index);
                                          },
                                        )),
                                  ),
                                  sizedBoxWT32,
                                  Expanded(
                                    child: Container(
                                      height: 52,
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(17),
                                        border: Border.all(
                                            color: Color(0xFF9B9B9B)
                                                .withOpacity(0.23)),
                                      ),
                                      child: TextField(
                                        decoration: InputDecoration(
                                          prefixIcon: Icon(Icons.search,
                                              color: grey9B9B, size: 20),
                                          hintText: "Search Route",
                                          hintStyle: TextStyle(
                                              color: grey9B9B,
                                              fontSize: 16,
                                              fontWeight: wt400),
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  vertical: 0, horizontal: 16),
                                          alignLabelWithHint: true,
                                          border: OutlineInputBorder(
                                            // borderRadius:
                                            //     BorderRadius.circular(30),
                                            borderSide: BorderSide.none,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            sizedBoxHT15,
                            salesValue.selectedCategoryForNormalExcess ==
                                    "Normal View"
                                ? normalViewListGM(context, salesValue)
                                : staticListGM(context, allRows, allDays),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ));
    });
  }
}

class CustomToggleMissingExcess extends StatefulWidget {
  final List<String> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final Function(int) onToggleIndexChanged;
  final Color selectedContainerColor;

  const CustomToggleMissingExcess({
    Key? key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onToggleIndexChanged,
    this.selectedContainerColor = const Color(0xFF0095E5),
  }) : super(key: key);

  @override
  State<CustomToggleMissingExcess> createState() =>
      _CustomToggleMissingExcessState();
}

class _CustomToggleMissingExcessState extends State<CustomToggleMissingExcess> {
  late String _selectedCategory;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.selectedCategory;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      //padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
      height: 45,
      decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.14),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: CupertinoColors.inactiveGray.withOpacity(0.45),
              width: 0.20)),
      child: Row(
        children: widget.categories.asMap().entries.map((entry) {
          final index = entry.key;
          final category = entry.value;
          final isSelected = _selectedCategory == category;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedCategory = category;
                });
                widget.onCategorySelected(category);
                widget.onToggleIndexChanged(index);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected
                      ? widget.selectedContainerColor
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(
                  category,
                  style: TextStyle(
                    color: isSelected ? Colors.black : grey5454,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class SalesRouteButtons extends StatelessWidget {
  SalesRouteButtons({
    Key? key,
  }) : super(key: key);

  final List<String> locations = [
    'All',
    'Dubai',
    'Abu Dhabi',
    'Al Ain',
    'Sharjah',
    'Ajman',
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        var width = constraints.maxWidth;

        return Consumer<SalesControllerGM>(
          builder: (context, value, child) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: GridView.builder(
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: width > 900 ? 6 : 3,
                  mainAxisExtent: 45,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: locations.length,
                itemBuilder: (context, index) {
                  final location = locations[index];
                  final isSelected = value?.currentSalesRouteTab == location;
                  return GestureDetector(
                    onTap: () {
                      value?.updateSalesRouteTab(location);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 1,
                            offset: Offset(0, 0),
                          )
                        ],
                        borderRadius: BorderRadius.circular(30),
                        color: isSelected ? blue8ED0 : Colors.white,
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/icons/location.png',
                              height: 17,
                              color: isSelected ? whiteFFFF : grey5454,
                            ),
                            SizedBox(width: width / 192),
                            Text_Widget(
                              text: location,
                              fontSize: 14,
                              color: isSelected ? whiteFFFF : grey5454,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
