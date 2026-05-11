import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../../../Constants/my_functions.dart';
import '../../../../../../Customer Controller/CustomerApp Controller.dart';

class NotificationScreenCA extends StatefulWidget {
  const NotificationScreenCA({super.key});

  @override
  State<NotificationScreenCA> createState() => _NotificationScreenCAState();
}

class _NotificationScreenCAState extends State<NotificationScreenCA> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CustomerProvider>(context, listen: false).fetchNotificationForCustomer();
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            back(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios,
            size: 18,
            color: black0000,
          ),
        ),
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
        child: Consumer<CustomerProvider>(
          builder: (context32, custPro, child) {
            return custPro.isLoadingNotification
                ? Center(
                    child: Image.asset(
                      'assets/loading.gif',
                      scale: 4.5,
                    ),
                  )
                : custPro.notificationsList.isEmpty
                    ? Container(
                        height: height / 1.7,
                        alignment: Alignment.center,
                        child: Text_Widget(
                          text: "No notifications found",
                          fontSize: font14,
                          fontweight: wt500,
                          color: Colors.black,
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: custPro.notificationsList.length,
                        itemBuilder: (context89, index) {
                          var item = custPro.notificationsList[index];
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
                                        text: outputDateTimeFormat.format(item.addedDate),
                                        fontSize: 10,
                                        fontweight: wt500,
                                        color: grey8585,
                                      ),
                                    ),
                                    Align(
                                      alignment: Alignment.bottomRight,
                                      child: Text_Widget(
                                        text: item.addedBy,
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
          },
        ),
      ),
    );
  }
}


// class NotificationScreenCA extends StatelessWidget {
//   NotificationScreenCA({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             AppBar(
//               scrolledUnderElevation: 0,
//               leading: IconButton(
//                 onPressed: () {
//                   back(context);
//                 },
//                 icon: Icon(
//                   Icons.arrow_back_ios,
//                   size: 18,
//                 ),
//               ),
//               centerTitle: true,
//               title: Text(
//                 'Notification',
//                 style: GoogleFonts.poppins(
//                   color: Colors.black,
//                   fontWeight: wt500,
//                   fontSize: 18,
//                 ),
//               ),
//               backgroundColor: Colors.grey.withOpacity(0.10),
//             ),
//             Expanded(
//               child: Consumer<MainProvider>(
//                 builder: (context, value, child) {
//                   return Container(
//                     color: whiteFFFF,
//                     child: Column(
//                       children: [
//                         // Tab buttons
//                         SingleChildScrollView(
//                             scrollDirection: Axis.horizontal,
//                             child: Padding(
//                               padding: const EdgeInsets.symmetric(vertical: 19),
//                               child: NotificationTabButton(),
//                             )),
//
//                         // Content based on the current tab
//                         Expanded(
//                           child: value.currentInformationTab == 'All'
//                               ? AllNotificationScreen()
//                               : value.currentInformationTab == 'Offers'
//                               ? OffersScreenNotification_CA()
//                               : InformationScreen(),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class NotificationTabButton extends StatelessWidget {
//   NotificationTabButton({
//     Key? key,
//   }) : super(key: key);
//
//   final List<String> TabName = ['All', 'Offers', 'Information'];
//
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.of(context).size.width;
//
//     return Consumer<MainProvider>(
//       builder: (context, value, child) {
//         return Row(
//           mainAxisAlignment: MainAxisAlignment.center, // Centered alignment
//           children: TabName.map((category) {
//             final isSelected = value.currentInformationTab == category;
//             return Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 4),
//               child: GestureDetector(
//                 onTap: () {
//                   value.updateInformationTab(category); // Dynamically update tab
//                 },
//                 child: Container(
//                   padding: EdgeInsets.symmetric(
//                       horizontal: 38, vertical: 11),
//                   decoration: BoxDecoration(
//                     border: Border.all(color: blue3F9D),
//                     borderRadius: BorderRadius.circular(12),
//                     color: isSelected ? blue3F9D : Colors.white,
//                   ),
//                   child: Center(
//                     child: Text_Widget(
//                       text: category,
//                       fontSize: 14,
//                       color: isSelected ? whiteFFFF : black0000,
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           }).toList(),
//         );
//       },
//     );
//   }
// }