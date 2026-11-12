import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';


class FleetManagerHeaderWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool showDivider;

  const FleetManagerHeaderWidget({
    super.key,
    this.title = "Dashboard",
    this.subtitle = "View all routes and track their checklist progress.",
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text_Widget(
          text: title,
          fontSize: font22,
          fontweight: wt700,
          color: black1111,
        ),
        const SizedBox(height: 4),
        Text_Widget(
          text: subtitle,
          fontSize: font13,
          fontweight: wt400,
          color: grey7070,
        ),
        if (showDivider) ...[
          const SizedBox(height: 18),
          const Divider(
            height: 1,
            thickness: 1,
            color: Color(0xFFE5E7EB),
          ),
        ],
      ],
    );
  }
}
