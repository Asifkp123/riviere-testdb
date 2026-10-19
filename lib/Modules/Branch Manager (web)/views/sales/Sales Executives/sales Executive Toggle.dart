import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart'; // Ensure provider is imported
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Executives/Widgets/salesExecutiveLeaveList.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../Branch Controller/branchProvider.dart';
import '../Provider/branchManager_sales_provider.dart';
import 'Widgets/salesExecutiveActiveLists.dart';
import 'Widgets/salesExecutiveVacationList.dart';
import 'Widgets/salesExecutiveInactiveList.dart';

class SalesExecutiveToggle extends StatelessWidget {
  const SalesExecutiveToggle({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    BranchManagerSalesProvider bmSalesProvider = Provider.of<BranchManagerSalesProvider>(
        context, listen: false);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 12),
              child: Container(
                width: width,
                height: height,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: CupertinoColors.inactiveGray.withOpacity(0.34),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                height: 55,
                                decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: CupertinoColors.inactiveGray
                                            .withOpacity(0.34))),
                                child: Center(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: _buildToggleButton(
                                          context,
                                          0,
                                          'Active',
                                          count: 50,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: _buildToggleButton(
                                          context,
                                          1,
                                          'Vacation',
                                          count: 50,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: _buildToggleButton(
                                          context,
                                          2,
                                          'Inactive',
                                          count: 50,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Container(
                                height: height / 15,
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: Color(0xFF9B9B9B).withOpacity(0.20),
                                  ),
                                ),
                                child: TextField(
                                  onChanged: (text){


                                    bmSalesProvider.searchBranchWiseExecutives(text);
                                  },
                                  decoration: InputDecoration(
                                    prefixIcon: Icon(Icons.search,
                                        color: grey9B9B, size: 20),
                                    hintText: "Search Name, EMP ID",
                                    hintStyle: TextStyle(
                                        color: grey9B9B, fontSize: 14),
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 0, horizontal: 16),
                                    alignLabelWithHint: true,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(30),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT12,
                        Text(
                          "Sales Executives",
                          style: GoogleFonts.poppins(
                            fontSize: font14,
                            fontWeight: wt500,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Consumer<BranchProvider>(
                          builder: (context, branchController, _) {
                            final selectedIndex =
                                branchController.selectedSalesIndex;
                            if (selectedIndex == 0) {
                              return salesExecutiveBuildActiveGrid(context);
                            } else if (selectedIndex == 1) {
                              return salesExecutiveBuildVacationGrid(context);
                            } else if (selectedIndex == 2) {
                              return salesExecutiveBuildInactiveGrid(context);
                            }
                            // else if (selectedIndex == 2) {
                            //   return salesExecutiveBuildLeaveGrid(context);
                            // }
                            return const SizedBox();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleButton(BuildContext context, int index, String text,
      {int? count}) {
    final branchController = Provider.of<BranchProvider>(context);
    BranchManagerSalesProvider bmSalesProvider = Provider.of<BranchManagerSalesProvider>(
        context, listen: false);

    final isSelected = branchController.selectedSalesIndex == index;

    return GestureDetector(
      onTap: () {
        branchController.updateSelectedSalesIndex(index);
        bmSalesProvider.getRegionWiseExcecutives(_getStatusFromText(text));
      },
      child: Container(
        height: 37,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF3F51B5) : Colors.grey[100],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 14),
            ),

              const SizedBox(width: 8),
              Consumer<BranchManagerSalesProvider>(
                builder: (context2,value,child) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.white.withOpacity(0.2)
                          : Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      (value.salesExecutiveCountBranchWiseMap[_getStatusFromText(text)] ?? 0).toString(),
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }
              ),
          ],
        ),
      ),
    );
  }
}
class SalesExecutiveToggleGM extends StatelessWidget {
  const SalesExecutiveToggleGM({super.key});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    BranchManagerSalesProvider bmSalesProvider = Provider.of<BranchManagerSalesProvider>(context, listen: false);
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
                    margin: EdgeInsets.symmetric(horizontal: 30),
                    alignment: Alignment.center,
                    child: CircularProgressIndicator(),
                  );
                }

                if (regionProvider.regions.isEmpty) {
                  return Text("no region");
                }

                return Consumer<BranchManagerSalesProvider>(
                    builder: (context, bmSalesProvider, child) {
                    return Container(
                      height: 50,
                      margin: EdgeInsets.symmetric(horizontal: 17),
                      width: double.infinity,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: Wrap(
                          spacing: 10.0,
                          runSpacing: 8.0,
                          alignment: WrapAlignment.start,
                          children: regionProvider.regions.map((region) {
                            final isSelected = bmSalesProvider.selectedRegionNameForExecutive == region["name"];

                            return InkWell(
                              onTap: () async {
                                final branchController = Provider.of<BranchProvider>(context, listen: false);
                                String currentStatus = branchController.selectedSalesIndex == 0
                                    ? 'ACTIVE'
                                    : (branchController.selectedSalesIndex == 1 ? 'VACATION' : 'INACTIVE');

                                bmSalesProvider.selectRegionForExecutive(
                                    region["name"]!,
                                    region["id"]!,
                                    currentStatus
                                );
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                    decoration: BoxDecoration(
                                      color: isSelected ? blue3F9D : whiteFFFF,
                                      borderRadius: BorderRadius.circular(14),
                                      border: Border.all(
                                        color: isSelected ? blue3F9D : grey5454.withOpacity(0.3),
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Text(
                                      region["name"]!,
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: isSelected ? whiteFFFF : grey5454,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8),
                                    child: Image.asset(
                                      "assets/images/location.png",
                                      color: isSelected ? blue3F9D : black1111,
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
                  }
                );
              },
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 12),
              child: Container(
                width: width,
                height: height,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: CupertinoColors.inactiveGray.withOpacity(0.34),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                height: 55,
                                decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: CupertinoColors.inactiveGray
                                            .withOpacity(0.34))),
                                child: Center(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: _buildToggleButton(
                                          context,
                                          0,
                                          'Active',
                                          count: 50,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: _buildToggleButton(
                                          context,
                                          1,
                                          'Vacation',
                                          count: 50,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: _buildToggleButton(
                                          context,
                                          2,
                                          'Inactive',
                                          count: 50,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Container(
                                height: height / 15,
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: Color(0xFF9B9B9B).withOpacity(0.20),
                                  ),
                                ),
                                child: TextField(
                                  controller: bmSalesProvider.searchController,
                                  onChanged: (text) {
                                    if (text.isEmpty) {
                                      final branchController = Provider.of<BranchProvider>(context, listen: false);
                                      String currentStatus = branchController.selectedSalesIndex == 0
                                          ? 'ACTIVE'
                                          : (branchController.selectedSalesIndex == 1 ? 'VACATION' : 'INACTIVE');
                                      bmSalesProvider.getRegionWiseExcecutivesGM(currentStatus);
                                    } else {
                                      bmSalesProvider.searchBranchWiseExecutivesGM(text);
                                    }
                                  },
                                  decoration: InputDecoration(
                                    prefixIcon: Icon(Icons.search,
                                        color: grey9B9B, size: 20),
                                    hintText: "Search Name, EMP ID",
                                    hintStyle: TextStyle(
                                        color: grey9B9B, fontSize: 14),
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 0, horizontal: 16),
                                    alignLabelWithHint: true,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(30),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT12,
                        Text(
                          "Sales Executives",
                          style: GoogleFonts.poppins(
                            fontSize: font14,
                            fontWeight: wt500,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Consumer<BranchProvider>(
                          builder: (context, branchController, _) {
                            final selectedIndex =
                                branchController.selectedSalesIndex;
                            if (selectedIndex == 0) {
                              return salesExecutiveBuildActiveGridGM(context);
                            } else if (selectedIndex == 1) {
                              return salesExecutiveBuildVacationGrid(context);
                            } else if (selectedIndex == 2) {
                              return salesExecutiveBuildInactiveGridGM(context);
                            }
                            return const SizedBox();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleButton(BuildContext context, int index, String text,
      {int? count}) {
    final branchController = Provider.of<BranchProvider>(context);
    BranchManagerSalesProvider bmSalesProvider = Provider.of<BranchManagerSalesProvider>(
        context, listen: false);

    final isSelected = branchController.selectedSalesIndex == index;

    return GestureDetector(
      onTap: () {
        bmSalesProvider.searchQueryNew = '';
        bmSalesProvider.searchController.clear();
        print('search query reset in GM toggle'+bmSalesProvider.searchQueryNew);
        branchController.updateSelectedSalesIndex(index);
        bmSalesProvider.getRegionWiseExcecutivesGM(_getStatusFromText(text));
      },
      child: Container(
        height: 37,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF3F51B5) : Colors.grey[100],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 14),
            ),

              const SizedBox(width: 8),
              Consumer<BranchManagerSalesProvider>(
                builder: (context2,value,child) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.white.withOpacity(0.2)
                          : Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      (value.salesExecutiveCountBranchWiseMap[_getStatusFromText(text)] ?? 0).toString(),
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }
              ),
          ],
        ),
      ),
    );
  }
}
String _getStatusFromText(String text) {
  switch (text) {
    case 'Active':
      return 'ACTIVE';
    case 'Vacation':
      return 'VACATION';
    case 'Inactive':
      return 'INACTIVE';
    default:
      return 'ACTIVE';
  }
}
