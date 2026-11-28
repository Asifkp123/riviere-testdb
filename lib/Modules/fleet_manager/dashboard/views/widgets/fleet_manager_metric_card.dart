import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

/// Reusable KPI / Metric card for the Fleet Manager dashboard.
/// Displays an icon badge, title label, and big count number.
class FleetManagerMetricCard extends StatelessWidget {
  final String? svgAsset;
  final IconData? icon;
  final Color? iconColor;
  final Color iconBgColor;
  final String title;
  final String count;

  const FleetManagerMetricCard({
    super.key,
    this.svgAsset,
    this.icon,
    this.iconColor,
    required this.iconBgColor,
    required this.title,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFFE5E7EB),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: black0000.withValues(alpha: 0.02),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  height: 34,
                  width: 34,
                  decoration: BoxDecoration(
                    color: iconBgColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: svgAsset != null
                      ? SvgPicture.asset(
                          svgAsset!,
                          width: 18,
                          height: 18,
                        )
                      : Icon(
                          icon,
                          color: iconColor,
                          size: 18,
                        ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text_Widget(
                    text: title,
                    fontSize: font11,
                    fontweight: wt400,
                    color: grey7070,
                    maxLine: 2,
                    textOverflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text_Widget(
              text: count,
              fontSize: font27,
              fontweight: wt700,
              color: black1111,
            ),
          ],
        ),
      ),
    );
  }
}

