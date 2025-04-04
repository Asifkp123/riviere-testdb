import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/backup.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/customerServiceAgrementScreen/views/cancel_customer_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/customerServiceAgrementScreen/views/extra_customer_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/customerServiceAgrementScreen/views/lost_customer_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/customerServiceAgrementScreen/views/new_customer_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/customerServiceAgrementScreen/views/return_customer_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/cancel_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/extra_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/lost_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/new_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/return_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/widgets/serviceAgrementScreenTabBar.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CustomerServiceAgremenScreen extends StatelessWidget {
  final String? customerId;
  const CustomerServiceAgremenScreen({super.key, this.customerId});

  @override
  Widget build(BuildContext context) {
    final paginationProvider = Provider.of<PaginationScreenProvider>(context);
    final categoryModel = Provider.of<HomeScreenProvider>(context);
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.all(45.0),
        child: Column(
          children: [
            Container(
              height: 85,
              decoration: BoxDecoration(
                  color: whiteFFFF, borderRadius: BorderRadius.circular(30)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  sizedBoxWT40,
                  IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.keyboard_arrow_left)),
                  sizedBoxWT20,
                  const Text_Widget(
                      text: "Service Agreement",
                      fontSize: 14,
                      fontweight: FontWeight.w600)
                ],
              ),
            ),
            sizedBoxHT16,
            Consumer<CustomerCareWebProvider>(
                builder: (context, provider, child) {
              return ServiceAgreementScreenTabBar(
                tabNames: const ["New", "Extra", "Return", "Lost", "Cancel"],
                onCategorySelected: (selectedCategory) {
                  // Ensure data is fetched when Extra tab is selected
                  if (selectedCategory == "Extra") {
                    provider.fetchData(); // This will fetch extra agreements
                  }
                  categoryModel.selectCategory(selectedCategory);
                },
              );
            }),
            const SizedBox(height: 32),
            Expanded(
              child: Builder(
                builder: (context) {
                  switch (categoryModel.selectedCategory) {
                    case "New":
                      return const CustomerNewServiceAgreementScreen();
                    case "Extra":
                      return CustomerExtraServiceAgreementScreen(
                          customerId: customerId);
                    case "Return":
                      return const CustomerReturnServiceAgreementScreen();
                    case "Lost":
                      return const CustomerLostServiceAgreementScreen();
                    case "Cancel":
                      return const CustomerCancelServiceAgreementScreen();
                    default:
                      return const CustomerNewServiceAgreementScreen();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
