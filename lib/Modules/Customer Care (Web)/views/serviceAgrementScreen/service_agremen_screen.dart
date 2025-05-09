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

import '../../../../Providers/ServiceAgrementProvider.dart';

class ServiceAgremenScreen extends StatelessWidget {
  String fromWhere;
   ServiceAgremenScreen({super.key,required this.fromWhere});

  @override
  Widget build(BuildContext context) {
    final servicePro = Provider.of<ServiceAgreementProvider>(context);

    final paginationProvider = Provider.of<PaginationScreenProvider>(context);
    final homePro = Provider.of<HomeScreenProvider>(context);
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
              builder: (context555,extraProvider,child) {


                return ServiceAgreementScreenTabBar(
                  tabNames: const ["New", "Extra", "Return", "Lost", "Cancel"],
                  onCategorySelected: (selectedCategory) {
                    homePro.selectCategory(selectedCategory);
                    if (selectedCategory == "New") {
                      servicePro.fetchActivityRegions();

                      print("Tap on the new btn");
                      // extraProvider.fetchNewAgreements();
                      // extraProvider.fetchNewAgreements();
                      // extraProvider.fetchActivityRegions();

                      servicePro.fetchInitalPendingTasks("NEW",fromWhere,context);

                    }
                    if (selectedCategory == "Extra") {
                      servicePro.fetchActivityRegions();

                      servicePro.fetchInitalPendingTasks("EXTRA",fromWhere,context);
                      // extraProvider.fetchExtraAgreements();
                    }
                  if (selectedCategory == "Return") {
                    servicePro.fetchActivityRegions();

                    servicePro.fetchInitalPendingTasks("RETURN",fromWhere,context);

                    // extraProvider.fetchReturnAgreements();
                  }
                    if (selectedCategory == "Lost") {
                      servicePro.fetchActivityRegions();

                      // extraProvider.fetchLostAgreements();
                      servicePro.fetchInitalPendingTasks("LOST",fromWhere,context);

                    }

                if (selectedCategory == "Cancel") {
                  servicePro.fetchActivityRegions();

                  servicePro.fetchInitalPendingTasks("CANCEL",fromWhere,context);

                  // extraProvider.fetchCancelAgreements();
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
                  switch (homePro.selectedCategory) {
                    case "New":
                      return  NewServiceAgreementScreen(fromWhere: fromWhere,);
                    case "Extra":
                      return  ExtraServiceAgreementScreen(fromWhere:fromWhere ,);
                    case "Return":
                      return  ReturnServiceAgreementScreen(fromWhere: fromWhere);
                    case "Lost":
                      return  LostServiceAgreementScreen(fromWhere: fromWhere);
                    case "Cancel":
                      return  CancelServiceAgreementScreen(fromWhere: fromWhere);
                    default:
                      return  NewServiceAgreementScreen(fromWhere: fromWhere);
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
