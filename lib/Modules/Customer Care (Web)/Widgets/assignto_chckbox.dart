import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';

class AssignToCheckbox extends StatelessWidget {
  const AssignToCheckbox({super.key});

  @override
  Widget build(BuildContext context) {

    return Consumer<CustomerCareWebMainProvider>(
      builder: (context,provider,child) {
        return Column(
          children: [
            Row(
              children: [
                _buildCheckbox( "Salesman", provider.isSalesmanSelected, provider.toggleSalesman),
                sizedBoxWT25,
                _buildCheckbox( "Sales Manager", provider.isSalesManagerSelected, provider.toggleSalesManager),
                sizedBoxWT25,
                _buildCheckbox( "Sales Executive", provider.isSalesExecutiveSelected, provider.toggleSalesExecutive),
              ],
            ),
            Row(
              children: [
                _buildCheckbox("Branch Manager", provider.isBranchManagerSelected, provider.toggleBranchManager),
                sizedBoxWT25,
                _buildCheckbox( "Call Center Team", provider.isCallCenterSelected, provider.toggleCallCenter),
              ],
            ),
          ],
        );
      }
    );
  }

  Widget _buildCheckbox( String label, bool value, Function(bool) onChanged) {
    return Row(
      children: [
        Transform.scale(
          scale: 0.99,
          child: Checkbox(
            value: value,
            activeColor: blue8ED0,
            onChanged: (bool? newValue) {
              if (newValue != null) {
                onChanged(newValue);
              }
            },
          ),
        ),
        Text_Widget(
          text: label,
          fontSize: font11,
          fontweight: wt500,
          color: black1111,
        ),
      ],
    );
  }
}
