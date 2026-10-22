import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Provider/branchManager_sales_provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Route/staticViewList.dart';
import '../../../../../Providers/MainProvider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import 'normalViewList.dart';

class NormalAndStatic extends StatelessWidget {
  final String regionId;
  NormalAndStatic({super.key, required this.regionId});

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
    return Consumer<BranchProvider>(builder: (context, branchValue, child) {
      return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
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
                      padding: EdgeInsets.all(16.0),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Flexible(
                                //   child: SizedBox(
                                //       child: CustomToggleMissingExcess(
                                //     categories: const [
                                //       'Normal View',
                                //       'Static View'
                                //     ],
                                //     selectedCategory: selectedCategory,
                                //     selectedContainerColor:
                                //         blueECFF, // Your color constant
                                //     onCategorySelected: (category) {
                                //       branchValue
                                //           .setSelectedCategoryForNormalAndExcess(
                                //               category);
                                //     },
                                //     onToggleIndexChanged: (index) {
                                //       // Handle index change if needed
                                //       branchValue
                                //           .setPageIndexForNormalExcess(index);
                                //     },
                                //   )),
                                // ),
                                sizedBoxWT30,
                                Flexible(
                                  child: Consumer<BranchManagerSalesProvider>(
                                    builder: (context,data,child) {
                                      return Container(
                                        height: 48,
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(17),
                                          border: Border.all(
                                              color: Color(0xFF9B9B9B)
                                                  .withOpacity(0.23)),
                                        ),
                                        child: TextField(
                                          onChanged: (txt){
                                            data.searchBranchRoutes(txt);
                                          },
                                          decoration: InputDecoration(
                                            prefixIcon: Icon(Icons.search,
                                                color: grey9B9B, size: 20),
                                            hintText: "Search Route",
                                            hintStyle: TextStyle(
                                                color: grey9B9B, fontSize: 16),
                                            filled: true,
                                            fillColor: Colors.transparent,
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                    vertical: 0, horizontal: 16),
                                            alignLabelWithHint: true,
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              borderSide: BorderSide.none,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT15,
                            normalViewList(context, branchValue, regionId)
                            // branchValue.selectedCategoryForNormalExcess ==
                            //         "Normal View"
                            //     ? normalViewList(context, branchValue)
                            //     : staticList(context, allRows, allDays),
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



class NormalAndStaticGM extends StatelessWidget {

  NormalAndStaticGM({super.key,});
  String selectedCategory = 'Normal View';

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<BranchProvider>(builder: (context, branchValue, child) {
      return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),
                Consumer<MainProvider>(
                  builder: (context, regionProvider, child) {
                    if (regionProvider.isLoadingRegions) {
                      return Container(
                        height: 50,
                        margin: const EdgeInsets.symmetric(horizontal: 30),
                        alignment: Alignment.center,
                        child: const CircularProgressIndicator(),
                      );
                    }

                    if (regionProvider.regions.isEmpty) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (!regionProvider.isLoadingRegions &&
                            regionProvider.regions.isEmpty) {
                          regionProvider.fetchRegionsForGM();
                        }
                      });
                      return const SizedBox(
                        height: 50,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    return Consumer<BranchManagerSalesProvider>(
                      builder: (context, routePro, child) {
                        return Container(
                          height: 50,
                          margin: const EdgeInsets.symmetric(horizontal: 17),
                          width: double.infinity,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            physics: const AlwaysScrollableScrollPhysics(),
                            child: Wrap(
                              spacing: 10.0,
                              runSpacing: 8.0,
                              alignment: WrapAlignment.start,
                              children: regionProvider.regions.map((region) {
                                final isSelected =
                                    routePro.selectedRegionNameForRoute ==
                                        region["name"];

                                return InkWell(
                                  hoverColor: Colors.transparent,
                                  splashColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  onTap: () async {
                                    routePro.selectRegionForRouteGM(
                                      region["name"]!,
                                      region["id"]!,
                                    );
                                  },
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 20, vertical: 10),
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? blue3F9D
                                              : whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          border: Border.all(
                                            color: isSelected
                                                ? blue3F9D
                                                : grey5454.withOpacity(0.3),
                                            width: 1.5,
                                          ),
                                        ),
                                        child: Text(
                                          region["name"]!,
                                          style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: isSelected
                                                ? whiteFFFF
                                                : grey5454,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 8),
                                        child: Image.asset(
                                          "assets/images/location.png",
                                          color: isSelected
                                              ? blue3F9D
                                              : black1111,
                                          height: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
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
                      padding: EdgeInsets.all(16.0),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Flexible(
                                //   child: SizedBox(
                                //       child: CustomToggleMissingExcess(
                                //     categories: const [
                                //       'Normal View',
                                //       'Static View'
                                //     ],
                                //     selectedCategory: selectedCategory,
                                //     selectedContainerColor:
                                //         blueECFF, // Your color constant
                                //     onCategorySelected: (category) {
                                //       branchValue
                                //           .setSelectedCategoryForNormalAndExcess(
                                //               category);
                                //     },
                                //     onToggleIndexChanged: (index) {
                                //       // Handle index change if needed
                                //       branchValue
                                //           .setPageIndexForNormalExcess(index);
                                //     },
                                //   )),
                                // ),
                                sizedBoxWT30,
                                Flexible(
                                  child: Consumer<BranchManagerSalesProvider>(
                                    builder: (context,data,child) {
                                      return Container(
                                        height: 48,
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(17),
                                          border: Border.all(
                                              color: Color(0xFF9B9B9B)
                                                  .withOpacity(0.23)),
                                        ),
                                        child: TextField(
                                          onChanged: (txt){
                                            data.searchBranchRoutesGM(txt);
                                          },
                                          decoration: InputDecoration(
                                            prefixIcon: Icon(Icons.search,
                                                color: grey9B9B, size: 20),
                                            hintText: "Search Route",
                                            hintStyle: TextStyle(
                                                color: grey9B9B, fontSize: 16),
                                            filled: true,
                                            fillColor: Colors.transparent,
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                    vertical: 0, horizontal: 16),
                                            alignLabelWithHint: true,
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              borderSide: BorderSide.none,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT15,
                            normalViewListGM(context, branchValue,)
                            // branchValue.selectedCategoryForNormalExcess ==
                            //         "Normal View"
                            //     ? normalViewList(context, branchValue)
                            //     : staticList(context, allRows, allDays),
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
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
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
