import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart'; // Ensure provider is imported
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import 'Widget/RegionWidget.dart';
import 'Widget/salesExecutiveLeaveGrid_GM.dart';
import 'Widget/salesExicutiveActiveGrid_GM.dart';
import 'Widget/salesExicutiveVacationGrid_GM.dart';

class SalesExecutiveToggleGm extends StatelessWidget {
  const SalesExecutiveToggleGm({super.key});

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
              padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 12),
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
                  padding: EdgeInsets.all(8.0),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        LayoutBuilder(builder: (context, constraints) {
                          int crossAxisCount = constraints.maxWidth > 900
                              ? 6
                              : constraints.maxWidth > 400
                                  ? 3
                                  : 2;
                          return GridView(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: crossAxisCount,
                              crossAxisSpacing: 8.0,
                              mainAxisSpacing: 8.0,
                              mainAxisExtent: 50,
                            ),
                            children: [
                              RegionSelection("All", 0),
                              RegionSelection("Dubai", 1),
                              RegionSelection("Abu Dhabi", 2),
                              RegionSelection("Al Ain", 3),
                              RegionSelection("Sharjah", 4),
                              RegionSelection("Ajman", 5),
                            ],
                          );
                        }),
                        SizedBox(
                          height: 29,
                        ),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            int crossAxisCount =
                                (constraints.maxWidth > 800) ? 2 : 1;
                            return GridView(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: crossAxisCount,
                                crossAxisSpacing: 8.0,
                                mainAxisSpacing: 8.0,
                                mainAxisExtent: 50,
                              ),
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  height: 55,
                                  decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: CupertinoColors.inactiveGray
                                          .withOpacity(0.34),
                                    ),
                                  ),
                                  child: Center(
                                    child: Row(
                                      children: [
                                        Expanded(
                                            child: _buildToggleButton(
                                                context, 0, 'Active',
                                                count: 50)),
                                        SizedBox(width: 8),
                                        Expanded(
                                            child: _buildToggleButton(
                                                context, 1, 'Vacation',
                                                count: 50)),
                                        SizedBox(width: 8),
                                        Expanded(
                                            child: _buildToggleButton(
                                                context, 2, 'Leave',
                                                count: 50)),
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  height: height / 15,
                                  decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color:
                                          Color(0xFF9B9B9B).withOpacity(0.20),
                                    ),
                                  ),
                                  child: TextField(
                                    decoration: InputDecoration(
                                      prefixIcon: Icon(Icons.search,
                                          color: grey9B9B, size: 20),
                                      hintText: "Search Name, EMP ID",
                                      hintStyle: TextStyle(
                                          color: grey9B9B, fontSize: 14),
                                      filled: true,
                                      fillColor: Colors.transparent,
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                              vertical: 0, horizontal: 16),
                                      alignLabelWithHint: true,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(30),
                                        borderSide: BorderSide.none,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        sizedBoxHT15,
                        Text(
                          "Sales Executives",
                          style: GoogleFonts.poppins(
                            fontSize: font13,
                            fontWeight: wt400,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Consumer<GeneralController>(
                          builder: (context, gmValue, _) {
                            final selectedIndex = gmValue.selectedSalesIndex;
                            if (selectedIndex == 0) {
                              return salesExecutiveBuildActiveGrid_GM(context);
                            } else if (selectedIndex == 1) {
                              return salesExecutiveBuildVacationGridd_GM(
                                  context);
                            } else if (selectedIndex == 2) {
                              return salesExecutiveBuildLeaveGrid_GM(context);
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
    final geneController = Provider.of<GeneralController>(context);
    final isSelected = geneController.selectedSalesIndex == index;

    return GestureDetector(
      onTap: () {
        geneController.updateSelectedSalesIndex(index);
      },
      child: Container(
        height: 37,
        // width: 150,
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
            if (count != null) ...[
              const SizedBox(width: 8),
              Container(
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
                  count.toString(),
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
