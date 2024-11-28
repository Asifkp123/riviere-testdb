import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AssignToCheckbox extends StatefulWidget {
  const AssignToCheckbox({super.key});

  @override
  State<AssignToCheckbox> createState() => _AssignToCheckboxState();
}

class _AssignToCheckboxState extends State<AssignToCheckbox> {
  // Checkbox values
  bool isSalesmanSelected = false;
  bool isSalesManagerSelected = false;
  bool isSalesExecutiveSelected = false;
  bool isBranchManagerSelected = false;
  bool isCallCenterSelected = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Row(
              children: [
                Transform.scale(
                  scale: 0.8, // Reduce checkbox size
                  child: Checkbox(
                    value: isSalesmanSelected,
                    activeColor: blue8ED0,
                    onChanged: (bool? value) {
                      setState(() {
                        isSalesmanSelected = value!;
                      });
                    },
                  ),
                ),
                Text_Widget(
                  text: "Salesman",
                  fontSize: font10,
                  fontweight: wt500,
                  color: black1111,
                ),
              ],
            ),
            sizedBoxWT25,
            // Bank Transfer Checkbox
            Row(
              children: [
                Transform.scale(
                  scale: 0.8, // Reduce checkbox size
                  child: Checkbox(
                    value: isSalesManagerSelected,
                    activeColor: blue8ED0,
                    onChanged: (bool? value) {
                      setState(() {
                        isSalesManagerSelected = value!;
                      });
                    },
                  ),
                ),
                Text_Widget(
                  text: "Sales Manager",
                  fontSize: font10,
                  fontweight: wt500,
                  color: black1111,
                ),
              ],
            ),
            sizedBoxWT25,
            // Bank Transfer Checkbox
            Row(
              children: [
                Transform.scale(
                  scale: 0.8, // Reduce checkbox size
                  child: Checkbox(
                    value: isSalesExecutiveSelected,
                    activeColor: blue8ED0,
                    onChanged: (bool? value) {
                      setState(() {
                        isSalesExecutiveSelected = value!;
                      });
                    },
                  ),
                ),
                Text_Widget(
                  text: "Sales Executive",
                  fontSize: font10,
                  fontweight: wt500,
                  color: black1111,
                ),
              ],
            ),
          ],
        ),
        Row(
          children: [
            Row(
              children: [
                Transform.scale(
                  scale: 0.8, // Reduce checkbox size
                  child: Checkbox(
                    value: isBranchManagerSelected,
                    activeColor: blue8ED0,
                    onChanged: (bool? value) {
                      setState(() {
                        isBranchManagerSelected = value!;
                      });
                    },
                  ),
                ),
                Text_Widget(
                  text: "Branch Manager",
                  fontSize: font10,
                  fontweight: wt500,
                  color: black1111,
                ),
              ],
            ),
            sizedBoxWT25,
            // Bank Transfer Checkbox
            Row(
              children: [
                Transform.scale(
                  scale: 0.8, // Reduce checkbox size
                  child: Checkbox(
                    value: isCallCenterSelected,
                    activeColor: blue8ED0,
                    onChanged: (bool? value) {
                      setState(() {
                        isCallCenterSelected = value!;
                      });
                    },
                  ),
                ),
                Text_Widget(
                  text: "Call Center Team",
                  fontSize: font10,
                  fontweight: wt500,
                  color: black1111,
                ),
              ],
            ),
          ],
        ),

        // Display selected values
        // if (isCouponSelected || isBankTransferSelected)
        //   Text(
        //     'Selected: ${isCouponSelected ? 'Coupon ' : ''}${isBankTransferSelected ? 'Bank Transfer' : ''}',
        //     style: TextStyle(
        //         fontSize: font8, fontWeight: FontWeight.bold, color: black1111),
        //   ),
      ],
    );
  }
}
