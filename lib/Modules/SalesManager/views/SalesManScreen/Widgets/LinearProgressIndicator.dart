import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';

class ProgressBarListWidget extends StatelessWidget {
  final double width;
  final Color whiteFFFF;
  final Color blue2C3F;
  final Color greenC759;
  final Color red3B30;
  final Color blue32AD;
  final Color grey5454;
  final Color blueDBF3;
  final Color black1111;

  const ProgressBarListWidget({
    Key? key,
    required this.width,
    required this.whiteFFFF,
    required this.blue2C3F,
    required this.greenC759,
    required this.red3B30,
    required this.blue32AD,
    required this.grey5454,
    required this.blueDBF3,
    required this.black1111,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesmanController_SalesManager>(
      builder: (context, provider, _) {
        return ListView.separated(
          separatorBuilder: (BuildContext context, int index) {
            return const SizedBox(height: 10);
          },
          itemCount: 4, // Only 4 items
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final progressBarItem = provider.progressBars[index];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: width,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Column(
                          children: [
                            Image.asset(
                              _getImageForIndex(index),
                              scale: 4,
                              color: index == 0 ? blue2C3F : null,
                            ),
                            Text(
                              _getLabelForIndex(index),
                              style: GoogleFonts.inter(
                                color: grey5454,
                                fontWeight: FontWeight.w500,
                                fontSize: 9.5,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Expanded(
                        flex: 3,
                        child: _buildProgressBar(progressBarItem),
                      ),
                      const SizedBox(width: 5),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color: Color(0xffDBF3FF),
                          // color: blueDBF3,
                        ),
                        child: Text(
                          "180",
                          style: GoogleFonts.inter(
                            color: black1111,
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildProgressBar(ProgressBarItem progressBarItem) {
    return Stack(
      children: [
        Container(
          width: width / 1.5,
          height: 22,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: Colors.grey[300],
          ),
        ),
        Row(
          children: [
            // First Section
            Expanded(
              flex: progressBarItem.percentage1.toInt(),
              child: Container(
                height: 22,
                decoration: BoxDecoration(
                  color: greenC759,
                  borderRadius: BorderRadius.horizontal(
                    left: const Radius.circular(4),
                    right: Radius.circular(
                      (progressBarItem.percentage2 == 0 &&
                              progressBarItem.percentage3 == 0)
                          ? 4
                          : 0,
                    ),
                  ),
                ),
                child: _buildPercentageLabel(
                  progressBarItem.percentage1,
                  whiteFFFF,
                ),
              ),
            ),
            // Second Section
            Expanded(
              flex: progressBarItem.percentage2.toInt(),
              child: Container(
                height: 22,
                color: red3B30,
                child: _buildPercentageLabel(
                  progressBarItem.percentage2,
                  whiteFFFF,
                ),
              ),
            ),
            // Third Section
            Expanded(
              flex: progressBarItem.percentage3.toInt(),
              child: Container(
                height: 22,
                decoration: BoxDecoration(
                  color: blue32AD,
                  borderRadius: BorderRadius.horizontal(
                    right: const Radius.circular(4),
                    left: Radius.circular(
                      (progressBarItem.percentage1 == 0 &&
                              progressBarItem.percentage2 == 0)
                          ? 4
                          : 0,
                    ),
                  ),
                ),
                child: _buildPercentageLabel(
                  progressBarItem.percentage3,
                  whiteFFFF,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPercentageLabel(double percentage, Color textColor) {
    if (percentage == 0) return const SizedBox();
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 3),
        child: Text(
          "${percentage.toStringAsFixed(0)}%",
          style: GoogleFonts.inter(
            color: textColor,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  String _getImageForIndex(int index) {
    switch (index) {
      case 0:
        return "assets/couponicon1.png";
      // return "assets/buildings.png";
      case 1:
        return "assets/customers.png";
      case 2:
        return "assets/bottlesnew.png";
      case 3:
        return "assets/orders.png";
      default:
        return "assets/default.png";
    }
  }

  String _getLabelForIndex(int index) {
    switch (index) {
      case 0:
        return "Buildings";
      case 1:
        return "Customers";
      case 2:
        return "Bottles";
      case 3:
        return "Phone Orders";
      default:
        return "Unknown";
    }
  }
}
