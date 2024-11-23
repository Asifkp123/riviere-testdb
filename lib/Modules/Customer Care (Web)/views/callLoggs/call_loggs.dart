import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/callLoggs/incoming_callLoggs_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/callLoggs/outgoing_callLoggs_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/callLoggs/widgets/callLoggsTabBar.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/cancel_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/extra_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/lost_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/new_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/return_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/widgets/serviceAgrementScreenTabBar.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CallLoggs extends StatelessWidget {
  const CallLoggs({super.key});

  @override
  Widget build(BuildContext context) {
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
                      text: "Call Loggs",
                      fontSize: 14,
                      fontweight: FontWeight.w600)
                ],
              ),
            ),
            sizedBoxHT16,
            CallLoggTabBar(
              tabNames: [
                "Incoming",
                "Outgoing",
              ],
              onCategorySelected: (selectedCategory) {
                categoryModel.selectCallLoggTabCategory(selectedCategory);
              },
            ),
            SizedBox(
              height: 32,
            ),
            Expanded(
              child: Builder(
                builder: (context) {
                  switch (categoryModel.selectedCallLoggTabCategory) {
                    case "Incoming":
                      return IncomingCallLoggsScreen(); // Replace with your actual widget
                    case "Outgoing":
                      return OutgoingCallLoggsScreen(); // Replace with your actual widget
                    // Replace with your actual widget
                    default:
                      return NewServiceAgreementScreen(); // Fallback widget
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
