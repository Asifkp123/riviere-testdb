import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Salesman/views/notificationScreen.dart/widgets/notificationCompletedOrderList.dart';
import 'package:riviere/Modules/Salesman/views/notificationScreen.dart/widgets/notificationPendingOrderList.dart';
import 'package:riviere/Modules/Salesman/views/notificationScreen.dart/widgets/notificationTabBar.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../SalesManager/controllers/notificationScreenController.dart';
import 'notification_completed_for_executive.dart';
import 'notification_pending_for_executive.dart';

class NotificationforSalesExecutive extends StatelessWidget {
  const NotificationforSalesExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        centerTitle: true,
        scrolledUnderElevation: 0,
        title: Text_Widget(
          text: 'Notifications',
          fontSize: font16,
          fontweight: wt600,
          color: black0000,
        ),
        backgroundColor: whiteFFFF,
        elevation: 0,
      ),
      body: SafeArea(
        child: Consumer<SalesExecutiveProvider>(
          builder: (context32,saleExPro,child) {
            return saleExPro.isLoadingNotification?
            Image.asset('assets/loading.gif', scale: 4.5,):
              saleExPro.notificationsList.isEmpty?
            Container(
              height: height/1.7,
              alignment: Alignment.center,
              child: Text_Widget(
                text: "No notifications  found",
                fontSize: font14,
                fontweight: wt500,
                color: Colors.black,
              ),
            ):
            ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: saleExPro.notificationsList.length,
              itemBuilder: (context89, index) {
                var item=saleExPro.notificationsList[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: item.title,
                        fontSize: font14,
                        fontweight: wt600,
                        color: black0000,
                      ),
                      sizedBoxHT10,
                      Text_Widget(
                        text: item.description,
                        fontSize: font14,
                        color: grey5454,
                      ),
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: Text_Widget(
                              text:outputDateTimeFormat.format(item.addedDate),
                              fontSize: 10,
                              fontweight: wt500,
                              color: grey8585,
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: Text_Widget(
                              text:item.addedBy,
                              fontSize: 10,
                              fontweight: wt500,
                              color: blue4E9E,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          }
        ),
      ),
    );
  }
}





//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: whiteF7F7,
//       appBar: const Appbar_Widget(
//         title: "Notification",
//         height: 66,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(15.0),
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               Consumer<NotificationScreenController>(
//                 builder: (context, controller, child) {
//                   return NotificationTabBar(
//                     onCategorySelected: (category) {
//                       controller.setCategory(category);
//                     },
//                   );
//                 },
//               ),
//               sizedBoxHT10,
//               Consumer<NotificationScreenController>(
//                 builder: (context, controller, child) {
//                   return getContentForSelectedCategory(
//                       controller.selectedCategory);
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget getContentForSelectedCategory(String category) {
//     switch (category) {
//       case "Pending":
//         return NotificationPendingForExecutive();
//       case "Completed":
//         return NotificationCompletedForExecutive();
//       default:
//         return const Center(child: Text("No Orders Available"));
//     }
//   }
// }
