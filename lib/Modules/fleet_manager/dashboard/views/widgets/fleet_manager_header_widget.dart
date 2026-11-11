import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

/// Header widget for the Fleet Manager Dashboard.
/// Displays the main title and the descriptive subtitle:
/// "View all routes and track their checklist progress."
class FleetManagerHeaderWidget extends StatelessWidget {
  final String title;
  final String subtitle;

  const FleetManagerHeaderWidget({
    super.key,
    this.title = "Dashboard",
    this.subtitle = "View all routes and track their checklist progress.",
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
      ],
    );
  }
}

