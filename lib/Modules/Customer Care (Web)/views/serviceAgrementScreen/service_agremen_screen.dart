import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/cancel_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/extra_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/lost_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/new_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/return_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/widgets/serviceAgrementScreenTabBar.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Modules/Salesman/views/notificationScreen.dart/views/cancelAgreementScreen/cancelAgreement.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ServiceAgremenScreen extends StatelessWidget {
  const ServiceAgremenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final paginationProvider = Provider.of<PaginationScreenController>(context);
    final categoryModel = Provider.of<HomeScreenController>(context);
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
                      onPressed: () {}, icon: Icon(Icons.keyboard_arrow_left)),
                  sizedBoxWT20,
                  Text_Widget(
                      text: "Service Agreement",
                      fontSize: 14,
                      fontweight: FontWeight.w600)
                ],
              ),
            ),
            sizedBoxHT16,
            ServiceAgreementScreenTabBar(
              tabNames: ["New", "Extra", "Return", "Lost", "Cancel"],
              onCategorySelected: (selectedCategory) {
                categoryModel.selectCategory(selectedCategory);
              },
            ),
            SizedBox(
              height: 32,
            ),
            Expanded(
              child: Builder(
                builder: (context) {
                  switch (categoryModel.selectedCategory) {
                    case "New":
                      return NewServiceAgreementScreen(); // Replace with your actual widget
                    case "Extra":
                      return ExtraServiceAgreementScreen(); // Replace with your actual widget
                    case "Return":
                      return ReturnServiceAgreementScreen(); // Replace with your actual widget
                    case "Lost":
                      return LostServiceAgreementScreen(); // Replace with your actual widget
                    case "Cancel":
                      return CancelServiceAgreementScreen(); // Replace with your actual widget
                    default:
                      return NewServiceAgreementScreen(); // Fallback widget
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
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(vertical: 8.0),
        color: Colors.blueGrey[50],
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // First Page Button
            // ElevatedButton(
            //   onPressed: paginationProvider.currentPage > 1
            //       ? () => paginationProvider.firstPage()
            //       : null,
            //   child: Text("First"),
            // ),

            // Previous Page Button
            IconButton(
              onPressed: paginationProvider.currentPage > 1
                  ? () => paginationProvider.previousPage()
                  : null,
              icon: Icon(Icons.keyboard_arrow_left),
            ),

            // Current Page Indicator
            Text(
              "Page ${paginationProvider.currentPage} / ${paginationProvider.totalPages}",
              style: TextStyle(fontSize: 16),
            ),

            // Next Page Button
            IconButton(
              onPressed:
                  paginationProvider.currentPage < paginationProvider.totalPages
                      ? () => paginationProvider.nextPage()
                      : null,
              icon: Icon(Icons.keyboard_arrow_right),
            ),

            // Last Page Button
            // ElevatedButton(
            //   onPressed:
            //       paginationProvider.currentPage < paginationProvider.totalPages
            //           ? () => paginationProvider.lastPage()
            //           : null,
            //   child: Text("Last"),
            // ),
          ],
        ),
      ),
    );
  }
}
