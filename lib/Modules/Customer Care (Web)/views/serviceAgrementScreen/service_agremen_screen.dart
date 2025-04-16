import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/backup.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/cancel_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/extra_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/lost_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/new_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/return_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/widgets/serviceAgrementScreenTabBar.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ServiceAgremenScreen extends StatelessWidget {
  const ServiceAgremenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final paginationProvider = Provider.of<PaginationScreenProvider>(context);
    final categoryModel = Provider.of<HomeScreenProvider>(context);
    final carePro = Provider.of<CustomerCareWebMainProvider>(context);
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
              builder: (context,extraProvider,child) {
                return ServiceAgreementScreenTabBar(
                  tabNames: const ["New", "Extra", "Return", "Lost", "Cancel"],
                  onCategorySelected: (selectedCategory) {
                    categoryModel.selectCategory(selectedCategory);
                    if (selectedCategory == "New") {
                      extraProvider.fetchActivityRegions();
                      extraProvider.fetchNewAgreements();
                    }
                    if (selectedCategory == "Extra") {
                      extraProvider.fetchActivityRegions();
                      extraProvider.fetchExtraAgreements();
                    }
                  if (selectedCategory == "Return") {
                    extraProvider.fetchActivityRegions();
                  extraProvider.fetchReturnAgreements();
                  //   extraProvider.fetchInitialService("RETURN");
                  }
                    if (selectedCategory == "Lost") {
                      extraProvider.fetchActivityRegions();
                      extraProvider.fetchLostAgreements();
                    }

                  },

                );
              }
            ),
            const SizedBox(
              height: 32,
            ),
            Expanded(
              child: Builder(
                builder: (context) {
                  switch (categoryModel.selectedCategory) {
                    case "New":
                      return const NewServiceAgreementScreen();
                    case "Extra":
                      return const ExtraServiceAgreementScreen();
                    case "Return":
                      return const ReturnServiceAgreementScreen();
                    case "Lost":
                      return const LostServiceAgreementScreen();
                    case "Cancel":
                      return const CancelServiceAgreementScreen();
                    default:
                      return const NewServiceAgreementScreen();
                  }
                },
              ),
            ),
          ],
        ),
      ),

      //  body: Center(
      //   child: Text(
      //     "Page ${paginationProvider.currentPage} of ${paginationProvider.totalPages}",
      //     style: TextStyle(fontSize: 24),
      //   ),
      // ),
      // bottomNavigationBar: Container(
      //   padding: EdgeInsets.symmetric(vertical: 8.0),
      //   color: Colors.blueGrey[50],
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     children: [
          
      //       IconButton(
      //         onPressed: paginationProvider.currentPage > 1
      //             ? () => paginationProvider.previousPage()
      //             : null,
      //         icon: Icon(Icons.keyboard_arrow_left),
      //       ),

      //       // Current Page Indicator
      //       Text(
      //         "Page ${paginationProvider.currentPage} / ${paginationProvider.totalPages}",
      //         style: TextStyle(fontSize: 16),
      //       ),

      //       // Next Page Button
      //       IconButton(
      //         onPressed:
      //             paginationProvider.currentPage < paginationProvider.totalPages
      //                 ? () => paginationProvider.nextPage()
      //                 : null,
      //         icon: Icon(Icons.keyboard_arrow_right),
      //       ),

          
      //     ],
      //   ),
      // ),
    );
  }
}
