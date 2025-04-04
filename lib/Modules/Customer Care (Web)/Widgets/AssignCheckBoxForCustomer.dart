import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';

import 'package:flutter/material.dart';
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
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        if (provider.isLoadingJobRoles) {
          return const Center(child: CircularProgressIndicator());
        }
        if (provider.hasError) {
          return Center(child: Text('Error: ${provider.errorMessage}'));
        }
        if (provider.jobRollsList.isEmpty) {
          return const Center(child: Text('No job roles available'));
        }

        return Column(
          children: [
            for (int i = 0; i < provider.jobRollsList.length; i += 4) // Changed to 5 items per row
              Row(
                children: [
                  for (int j = 0; j < 4 && (i + j) < provider.jobRollsList.length; j++) ...[
                    _buildCheckbox(context, provider, i + j),
                    if (j < 4 && (i + j + 1) < provider.jobRollsList.length) sizedBoxWT25, // Adjusted condition for spacing
                  ],
                ],
              ),
          ],
        );
      },
    );
  }

  Widget _buildCheckbox(BuildContext context, CustomerCareWebMainProvider provider, int index) {
    return Row(
      children: [
        Transform.scale(
          scale: 0.99,
          child: Checkbox(
            value: provider.jobRollsList[index].isJobRollSelected,
            activeColor: blue8ED0,
            onChanged: (bool? newValue) {
              // if (newValue != null) {
              //   provider.toggleRole(index);
              // }
              provider.toggleRole(index);
            },
          ),
        ),
        Text_Widget(
          text: provider.jobRollsList[index].jobRollName,
          fontSize: font11,
          fontweight: wt500,
          color: black1111,
        ),
      ],
    );
  }
}