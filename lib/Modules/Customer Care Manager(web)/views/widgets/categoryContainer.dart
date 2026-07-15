import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CategoryContainer extends StatelessWidget {
  const CategoryContainer({
    super.key,
    required this.iconBgColor,
    required this.iconImg,
    required this.categoryTitle,
    this.totalCount,
    this.deliveredCount,
    this.pendingCount,
    this.cancelledCount,
    required this.deleverdVisibility,
    required this.totalVisibility,
    required this.cancelledVisibility,
    required this.pendingVisibility,
    this.scale,
    required this.iconColor,
    required this.completedVisibility,
    this.completedLabel,
    this.rescheduledCount,
    this.rescheduledVisibility = false,
    this.attendingCount,
    this.attendingVisibility = false,
  });

  final Color iconColor;
  final Color iconBgColor;
  final String iconImg;
  final String categoryTitle;
  final int? totalCount;
  final int? deliveredCount;
  final int? pendingCount;
  final bool deleverdVisibility;
  final bool totalVisibility;
  final double? scale;
  final bool completedVisibility;
  final bool cancelledVisibility;
  final bool pendingVisibility;
  final int? cancelledCount;
  final String? completedLabel; // Optional custom label for completed/resolved
  final int? rescheduledCount;
  final bool rescheduledVisibility;
  final int? attendingCount;
  final bool attendingVisibility;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Adjust padding and spacing based on the available width
        double horizontalPadding = constraints.maxWidth * 0.05;
        double avatarRadius = math.min(
            constraints.maxWidth * 0.08, 36); // Max avatar radius is 36
        double iconSpacing = constraints.maxWidth * 0.07;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5.0),
          child: Container(
            padding: EdgeInsets.symmetric(
              vertical: 20,
              horizontal: horizontalPadding,
            ),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  'assets/icons/FrameBg1.png',
                ),
                fit: BoxFit.fill,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: Offset(0, 1),
                ),
              ],
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(27),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: avatarRadius,
                  backgroundColor: iconBgColor,
                  child: Image.asset(
                    iconImg,
                    scale: scale ?? 1,
                    color: iconColor,
                  ),
                ),
                SizedBox(width: iconSpacing),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: categoryTitle,
                        fontSize: math.min(constraints.maxWidth * 0.04, 14),
                        fontweight: FontWeight.w400,
                        color: grey5454,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          if (totalVisibility)
                            buildStatColumn(
                              'Total',
                              totalCount?.toString() ?? '0',
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFF0596FD),
                                  Color(0xFF007FE6),
                                  Color(0xFF0075E1),
                                ],
                              ),
                              constraints: constraints,
                            ),
                          if (deleverdVisibility)
                            buildStatColumn(
                              'Delivered',
                              deliveredCount?.toString() ?? '0',
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFF00CF75),
                                  Color(0xFF00BC5E),
                                  Color(0xFF009E2D),
                                ],
                              ),
                              constraints: constraints,
                            ),
                          if (completedVisibility)
                            buildStatColumn(
                              completedLabel ?? 'Completed',
                              deliveredCount?.toString() ?? '0',
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFF00CF75),
                                  Color(0xFF00BC5E),
                                  Color(0xFF009E2D),
                                ],
                              ),
                              constraints: constraints,
                            ),
                          if (pendingVisibility)
                            buildStatColumn(
                              'Pending',
                              pendingCount?.toString() ?? '0',
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFFF8BA00),
                                  Color(0xFFF6A900),
                                  Color(0xFFF29200),
                                ],
                              ),
                              constraints: constraints,
                            ),
                          if (attendingVisibility)
                            buildStatColumn(
                              'Attending',
                              attendingCount?.toString() ?? '0',
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFFF59E0B),
                                  Color(0xFFD97706),
                                  Color(0xFFB45309),
                                ],
                              ),
                              constraints: constraints,
                            ),
                          if (cancelledVisibility)
                            buildStatColumn(
                              'Cancelled',
                              cancelledCount?.toString() ?? '0',
                              gradient: LinearGradient(
                                colors: [Colors.red, Colors.red, Colors.red],
                              ),
                              constraints: constraints,
                            ),
                          if (rescheduledVisibility)
                            buildStatColumn(
                              'Rescheduled',
                              rescheduledCount?.toString() ?? '0',
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFFA855F7),
                                  Color(0xFF8B5CF6),
                                  Color(0xFF7C3AED),
                                ],
                              ),
                              constraints: constraints,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_right,
                  color: grey5454,
                  size: constraints.maxWidth * 0.034,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildStatColumn(String label, String value,
      {required Gradient gradient, required BoxConstraints constraints}) {
    double fontSize = math.min(constraints.maxWidth * 0.08, 32);
    double labelFontSize = math.min(constraints.maxWidth * 0.035, 14);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Column(
        children: [
          ShaderMask(
            shaderCallback: (bounds) => gradient.createShader(bounds),
            child: Text_Widget(
              text: value,
              fontSize: fontSize,
              fontweight: FontWeight.w700,
              color: whiteFFFF,
            ),
          ),
          ShaderMask(
            shaderCallback: (bounds) => gradient.createShader(bounds),
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: labelFontSize,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
