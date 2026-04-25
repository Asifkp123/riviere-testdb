import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../Branch Controller/branchProvider.dart';
import '../Provider/branchManager_sales_provider.dart';
import 'Widgets/salesManActiveList.dart';
import 'Widgets/salesManLeaveList.dart';
import 'Widgets/salesManVacationList.dart';

class SalesMenToggle extends StatelessWidget {
  SalesMenToggle({super.key});

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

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
                                      // const SizedBox(width: 8),
                                      // Expanded(
                                      //   child: _buildToggleButton(
                                      //     context,
                                      //     2,
                                      //     'Leave',
                                      //     count: 50,
                                      //   ),
                                      // ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Consumer<BranchManagerSalesProvider>(
                                builder: (context,value,child) {
                                  return Container(
                                    height: height / 15,
                                    decoration: BoxDecoration(
                                      color: Colors.transparent,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: Color(0xFF9B9B9B).withOpacity(0.20),
                                      ),
                                    ),
                                    child: TextField(
                                      onChanged: (txt){
                                        value.searchBranchSalesMan(txt);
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
                                  );
                                }
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT12,
                        Text(
                          "Salesmen",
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
                              branchController.selectedSalesmenBmIndex;
                          if (selectedIndex == 0) {
                            return SalesMenBuildActiveGrid(context);
                          } else if (selectedIndex == 1) {
                            return SalesMenBuildActiveGrid(context);
                            // return SalesMenbuildVacationGrid(context);
                          } else if (selectedIndex == 2) {
                            // return SalesMenbuildLeaveGrid(context);
                          }
                          return const SizedBox();
                        }),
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
    final isSelected = branchController.selectedSalesmenBmIndex == index;
    BranchManagerSalesProvider bmSalesProvider = Provider.of<BranchManagerSalesProvider>(
        context, listen: false);
    return GestureDetector(
      onTap: () {
        branchController.updateSelectedSalesmenBmIndex(index);
        String status=_getStatusFromText(text);
        bmSalesProvider.fetchBranchWiseSalesMan(status);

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
                builder: (context,value,child) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.white.withOpacity(0.2)
                          : Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      value.countMap[_getStatusFromText(text)].toString(),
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
class SalesMenToggleGM extends StatelessWidget {
  SalesMenToggleGM({super.key});

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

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
                                      // const SizedBox(width: 8),
                                      // Expanded(
                                      //   child: _buildToggleButton(
                                      //     context,
                                      //     2,
                                      //     'Leave',
                                      //     count: 50,
                                      //   ),
                                      // ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Consumer<BranchManagerSalesProvider>(
                                builder: (context,value,child) {
                                  return Container(
                                    height: height / 15,
                                    decoration: BoxDecoration(
                                      color: Colors.transparent,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: Color(0xFF9B9B9B).withOpacity(0.20),
                                      ),
                                    ),
                                    child: TextField(
                                      controller: value.salesManSearchController,
                                      onChanged: (txt){
                                        value.searchBranchSalesManGM(txt);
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
                                  );
                                }
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT12,
                        Text(
                          "Salesmen",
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
                              branchController.selectedSalesmenBmIndex;
                          if (selectedIndex == 0) {
                            return SalesMenBuildActiveGridgm(context);
                          } else if (selectedIndex == 1) {
                            return SalesMenBuildActiveGridgm(context);
                            // return SalesMenbuildVacationGrid(context);
                          } else if (selectedIndex == 2) {
                            // return SalesMenbuildLeaveGrid(context);
                          }
                          return const SizedBox();
                        }),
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
    final isSelected = branchController.selectedSalesmenBmIndex == index;
    BranchManagerSalesProvider bmSalesProvider = Provider.of<BranchManagerSalesProvider>(
        context, listen: false);
    return GestureDetector(
      onTap: () {
        bmSalesProvider.salesManSearchController.clear();
        branchController.updateSelectedSalesmenBmIndex(index);
        String status=_getStatusFromText(text);
        bmSalesProvider.fetchBranchWiseSalesManGM(status);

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
                builder: (context,value,child) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.white.withOpacity(0.2)
                          : Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      value.countMap[_getStatusFromText(text)].toString(),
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
    default:
      return 'ACTIVE';
  }
}
