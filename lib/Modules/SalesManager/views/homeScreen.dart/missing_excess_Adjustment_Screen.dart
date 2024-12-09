import 'package:flutter/material.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';

class MissingExcessAdjustmentScreen extends StatelessWidget {
  const MissingExcessAdjustmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: Appbar_Widget(
          title: "Missing / Excess Adjustments",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
        body: Column(
          children: [

          ],
        ));
  }
}
