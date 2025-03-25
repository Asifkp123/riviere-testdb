import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';

class Assigncheckboxforcustomer extends StatelessWidget {
  const Assigncheckboxforcustomer({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CustomerCareWebMainProvider>(context);

    return Column(
      children: [
        for (int i = 0; i < provider.roles.length; i += 3)
          Row(
            children: [
              for (int j = 0; j < 3 && (i + j) < provider.roles.length; j++) ...[
                _buildCheckbox(context, provider, i + j),
                if (j < 2 && (i + j + 1) < provider.roles.length) sizedBoxWT25,
              ],
            ],
          ),
      ],
    );
  }

  Widget _buildCheckbox(BuildContext context, CustomerCareWebMainProvider provider, int index) {
    return Row(
      children: [
        Transform.scale(
          scale: 0.99,
          child: Checkbox(
            value: provider.roles[index]['selected'],
            activeColor: blue8ED0,
            onChanged: (bool? newValue) {
              if (newValue != null) {
                provider.toggleRole(index);
              }
            },
          ),
        ),
        Text_Widget(
          text: provider.roles[index]['label'],
          fontSize: font11,
          fontweight: wt500,
          color: black1111,
        ),
      ],
    );
  }
}
