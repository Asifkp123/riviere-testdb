import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/serviceAgreementController.dart';

class SubserviceScreenTabbar extends StatelessWidget {
  final Function(String) onCategorySelected;

  SubserviceScreenTabbar({
    super.key,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ServiceAgreementProviderForSalesMan>(
      builder: (context, provider, child) {
        return Container(
          height: 45,
          decoration: BoxDecoration(
            border: Border.all(color: whiteE6E6),
            borderRadius: BorderRadius.circular(10.91),
            color: whiteFFFF,
          ),
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(child: buildTab("Extra", provider)),
                const SizedBox(width: 5),
                Expanded(child: buildTab("Return", provider)),
                const SizedBox(width: 5),
                Expanded(child: buildTab("Lost", provider)),
                const SizedBox(width: 5),
                Expanded(child: buildTab("Cancel", provider)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildTab(String category, ServiceAgreementProviderForSalesMan provider) {
    return InkWell(
      onTap: () {
        provider.onCategorySelected(category);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: 10), // Reduced horizontal padding
        height: 27,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          color: provider.serviceAgreementCategory == category ? blue3F9D : greyF3F3,
        ),
        child: Center(
          child: Text_Widget(
            text: category,
            fontSize: 12,
            fontweight: FontWeight.w400,
            color: provider.serviceAgreementCategory == category
                ? Colors.white
                : Colors.black,
          ),
        ),
      ),
    );
  }
}
