import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';

class Modesection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final modeModel = Provider.of<Salesmanhomescreencontroller>(context);

    return Row(
      children: [
        InkWell(
          onTap: () {
            modeModel.toggleMode(); // Toggle the mode when tapped
          },
          child: Container(
              decoration: BoxDecoration(
                  color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              child: modeModel.selectedMode == "Expand"
                  ? Image.asset(
                      'assets/icons/compactModeIcon.png',
                      scale: 2.5,
                      color: grey5454,
                    )
                  : Image.asset(
                      'assets/icons/ExpandModeIcon.png',
                      scale: 2.5,
                      color: grey5454,
                    )),
        )
      ],
    );
  }
}
