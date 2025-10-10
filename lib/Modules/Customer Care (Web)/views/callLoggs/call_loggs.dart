import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/callLoggs/incoming_callLoggs_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/callLoggs/outgoing_callLoggs_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/callLoggs/widgets/callLoggsTabBar.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/new_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Widgets/appbarWidget/navigation_row_widget.dart';

class CallLoggs extends StatelessWidget {
  String fromWhere;
   CallLoggs({super.key,required this.fromWhere});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    final categoryModel = Provider.of<HomeScreenProvider>(context);
    return  WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: Scaffold(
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
                          back(context);
                        },
                        icon: Icon(Icons.keyboard_arrow_left)),
                    sizedBoxWT20,
                    Text_Widget(
                        text: "Call Logs",
                        fontSize: 14,
                        fontweight: FontWeight.w600),

                    Spacer(),
                    SizedBox(
                      width: width * 0.8,
                      height: 60,
                      child: NavigationRowWidget(
                        backgroundColor: Colors.transparent,
                        selectedItemColor: Colors.white,
                        unselectedItemColor: Colors.white70,
                        textColor: Colors.white,
                        brandName: "Rivière",
                        selectedPage: "Call Logs",
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                        brandSpacing: 50,
                        from: "Table",
                      ),
                    ),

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
                        return NewServiceAgreementScreen(fromWhere: fromWhere,); // Fallback widget
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
