import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class Information_TransparentContainer extends StatelessWidget {
  const Information_TransparentContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: AlertDialog(
        backgroundColor: black1111.withOpacity(.7),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        content: SizedBox(
          height: MediaQuery.of(context).size.height * 0.6,
          width: MediaQuery.of(context).size.width * 0.5,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.info,
                        color: whiteFFFF,
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Notification",
                        fontSize: font16,
                        fontweight: wt600,
                        color: whiteFFFF,
                      )
                    ],
                  ),
                  InkWell(
                    onTap: () {
                      back(context);
                    },
                    child: CircleAvatar(
                      backgroundColor: grey5454.withOpacity(.5),
                      radius: 15,
                      child: Icon(
                        Icons.close,
                        color: whiteFFFF,
                        size: 12,
                      ),
                    ),
                  )
                ],
              ),
              sizedBoxHT20,
              Consumer<CustomerCareWebMainProvider>(
                builder: (context,custCarePro,_) {
                  return SizedBox(
                    height: MediaQuery.of(context).size.height * 0.51,
                    child: custCarePro.loadNotifications?Center(child: CircularProgressIndicator(color: clFFFFFF,)):
                    GridView.builder(
                      shrinkWrap: true,
                      physics: ScrollPhysics(),
                      padding: EdgeInsets.all(8),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 20,
                        childAspectRatio: 4.5,
                      ),
                      itemCount: custCarePro.notificationModelList.length,
                      itemBuilder: (context, index) {
                        final notification = custCarePro.notificationModelList[index];
                        String formatDateTime(DateTime dateTime) {
                          final formatter = DateFormat('dd-MM-yyyy  hh:mm a');
                          return formatter.format(notification.dateTime);
                        }
                        return
                        Container(
                          // height: height/12,
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            // borderRadius: BorderRadius.circular(10),
                            // boxShadow: [
                            //   BoxShadow(
                            //     color: Colors.black12,
                            //     blurRadius: 5,
                            //     spreadRadius: 2,
                            //   ),
                            // ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: notification.title,
                                fontSize: font12,
                                fontweight: wt700,
                                color: whiteFFFF,
                              ),
                              SizedBox(height: 4),
                              Text_Widget(
                                text: notification.description,
                                fontSize: font12,
                                fontweight: wt400,
                                color: whiteFFFF,
                              ),
                              SizedBox(height: 4),
                              Text_Widget(
                                text: formatDateTime(notification.dateTime),
                                fontSize: font10,
                                fontweight: wt400,
                                color: whiteFFFF,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                }
              ),

              // Row(
              //   children: [
              //     Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         Padding(
              //           padding: const EdgeInsets.only(left: 5),
              //           child: Row(
              //             children: [
              //               Column(
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   Text_Widget(
              //                     text: "Emergency Repairs",
              //                     fontSize: font12,
              //                     fontweight: wt700,
              //                     color: whiteFFFF,
              //                   ),
              //                   Text_Widget(
              //                     text: "Power outages affecting water systems",
              //                     fontSize: font11,
              //                     fontweight: wt400,
              //                     color: whiteFFFF,
              //                   ),
              //                   Text_Widget(
              //                     text: "06-07-2024  04:37 PM",
              //                     fontSize: font9,
              //                     fontweight: wt400,
              //                     color: whiteFFFF,
              //                   ),
              //                 ],
              //               ),
              //             ],
              //           ),
              //         ),
              //         sizedBoxHT20,
              //         Padding(
              //           padding: const EdgeInsets.only(left: 5),
              //           child: Row(
              //             children: [
              //               Column(
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   Text_Widget(
              //                     text: "Water Quality Assurance",
              //                     fontSize: font12,
              //                     fontweight: wt700,
              //                     color: whiteFFFF,
              //                   ),
              //                   Text_Widget(
              //                     text:
              //                         "Flushing systems and maintaining treatment facilities \nto ensure safe drinking water.",
              //                     fontSize: font11,
              //                     fontweight: wt400,
              //                     color: whiteFFFF,
              //                   ),
              //                   Text_Widget(
              //                     text: "06-07-2024  04:37 PM",
              //                     fontSize: font9,
              //                     fontweight: wt400,
              //                     color: whiteFFFF,
              //                   ),
              //                 ],
              //               ),
              //             ],
              //           ),
              //         ),
              //         sizedBoxHT20,
              //         Padding(
              //           padding: const EdgeInsets.only(left: 5),
              //           child: Row(
              //             children: [
              //               Column(
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   Text_Widget(
              //                     text: "System Upgrades",
              //                     fontSize: font12,
              //                     fontweight: wt700,
              //                     color: whiteFFFF,
              //                   ),
              //                   Text_Widget(
              //                     text:
              //                         "Enhancing our network with newer technology and \nexpanded capacity.",
              //                     fontSize: font11,
              //                     fontweight: wt400,
              //                     color: whiteFFFF,
              //                   ),
              //                   Text_Widget(
              //                     text: "06-07-2024  04:37 PM",
              //                     fontSize: font9,
              //                     fontweight: wt400,
              //                     color: whiteFFFF,
              //                   ),
              //                 ],
              //               ),
              //             ],
              //           ),
              //         ),
              //       ],
              //     ),
              //     sizedBoxWT10,
              //     Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         Padding(
              //           padding: const EdgeInsets.only(left: 5),
              //           child: Row(
              //             children: [
              //               Column(
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   Text_Widget(
              //                     text: "Emergency Repairs",
              //                     fontSize: font12,
              //                     fontweight: wt700,
              //                     color: whiteFFFF,
              //                   ),
              //                   Text_Widget(
              //                     text: "Power outages affecting water systems",
              //                     fontSize: font11,
              //                     fontweight: wt400,
              //                     color: whiteFFFF,
              //                   ),
              //                   Text_Widget(
              //                     text: "06-07-2024  04:37 PM",
              //                     fontSize: font9,
              //                     fontweight: wt400,
              //                     color: whiteFFFF,
              //                   ),
              //                 ],
              //               ),
              //             ],
              //           ),
              //         ),
              //         sizedBoxHT20,
              //         Padding(
              //           padding: const EdgeInsets.only(left: 5),
              //           child: Row(
              //             children: [
              //               Column(
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   Text_Widget(
              //                     text: "Water Quality Assurance",
              //                     fontSize: font12,
              //                     fontweight: wt700,
              //                     color: whiteFFFF,
              //                   ),
              //                   Text_Widget(
              //                     text:
              //                         "Flushing systems and maintaining treatment facilities \nto ensure safe drinking water.",
              //                     fontSize: font11,
              //                     fontweight: wt400,
              //                     color: whiteFFFF,
              //                   ),
              //                   Text_Widget(
              //                     text: "06-07-2024  04:37 PM",
              //                     fontSize: font9,
              //                     fontweight: wt400,
              //                     color: whiteFFFF,
              //                   ),
              //                 ],
              //               ),
              //             ],
              //           ),
              //         ),
              //         sizedBoxHT20,
              //         Padding(
              //           padding: const EdgeInsets.only(left: 5),
              //           child: Row(
              //             children: [
              //               Column(
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   Text_Widget(
              //                     text: "System Upgrades",
              //                     fontSize: font12,
              //                     fontweight: wt700,
              //                     color: whiteFFFF,
              //                   ),
              //                   Text_Widget(
              //                     text:
              //                         "Enhancing our network with newer technology and expanded capacity.",
              //                     fontSize: font11,
              //                     fontweight: wt400,
              //                     color: whiteFFFF,
              //                   ),
              //                   Text_Widget(
              //                     text: "06-07-2024  04:37 PM",
              //                     fontSize: font9,
              //                     fontweight: wt400,
              //                     color: whiteFFFF,
              //                   ),
              //                 ],
              //               ),
              //             ],
              //           ),
              //         ),
              //       ],
              //     ),
              //   ],
              // ),
              // sizedBoxHT27,
              // Consumer<CustomerCareWebMainProvider>(
              //   builder: (context,value,child) {
              //     return Row(mainAxisAlignment: MainAxisAlignment.center,
              //       children: [
              //         Container(
              //           height: height / 18,
              //           width: width / 5.8,
              //           decoration: BoxDecoration(
              //             color: whiteFFFF,
              //             borderRadius: BorderRadius.circular(25),
              //           ),
              //           child: Center(
              //               child: Text_Widget(
              //             text: "Load More",
              //             fontSize: font11,
              //             fontweight: wt600,
              //             color: blue3F9D,
              //           )),
              //         ),
              //         // SizedBox(width: 10,),
              //
              //
              //         // Container(
              //         //   height: height / 18,
              //         //   width: width / 5.8,
              //         //   decoration: BoxDecoration(
              //         //     color: whiteFFFF,
              //         //     borderRadius: BorderRadius.circular(25),
              //         //   ),
              //         //   child: InkWell(
              //         //     onTap: () {
              //         //       showDialog(
              //         //         context: context,
              //         //         builder: (BuildContext context) {
              //         //           String title = "";
              //         //           String subtitle = "";
              //         //
              //         //           return AlertDialog(
              //         //             backgroundColor: Colors.white,
              //         //             title: Text("Add Information"),
              //         //             content: Container(
              //         //               height: height / 3,
              //         //               width: width/4,
              //         //
              //         //               child: Column(
              //         //                 children: [
              //         //                   Container(
              //         //                     height: 80,
              //         //                     width: double.infinity,
              //         //
              //         //                     decoration: BoxDecoration(
              //         //                         border: Border.all(
              //         //                           color: grey,
              //         //                         ),
              //         //                         borderRadius: BorderRadius.circular(16)
              //         //
              //         //                     ),
              //         //                     child: Padding(
              //         //                       padding: const EdgeInsets.symmetric(horizontal: 5),
              //         //                       child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              //         //                         children: [
              //         //                           Padding(
              //         //                             padding: const EdgeInsets.only(top: 5),
              //         //                             child: Text_Widget(text: "Title",fontSize: 15,),
              //         //                           ),
              //         //                 Expanded(
              //         //                   child: SingleChildScrollView(
              //         //                     scrollDirection: Axis.vertical,
              //         //                     child: ConstrainedBox(
              //         //                       constraints: BoxConstraints(
              //         //                         minHeight: 40, // Ensures it starts with a small height
              //         //                         maxHeight: 60, // Limits the expansion before scrolling
              //         //                       ),
              //         //                       child: TextFormField(
              //         //                         controller: value.titleController,
              //         //                         decoration: InputDecoration(
              //         //                           border: InputBorder.none,
              //         //                           contentPadding: EdgeInsets.symmetric(vertical: 5),
              //         //                         ),
              //         //                         keyboardType: TextInputType.multiline,
              //         //                         maxLines: null, // Allows dynamic line expansion
              //         //                       ),
              //         //                     ),
              //         //                   ),)
              //         //
              //         //                         ],
              //         //                       ),
              //         //                     ),
              //         //                   ),
              //         //                   SizedBox(height: 15),
              //         //                   Expanded(
              //         //                     child: Container(
              //         //                       height: 110,
              //         //                       width: double.infinity,
              //         //
              //         //                       decoration: BoxDecoration(
              //         //                         border: Border.all(
              //         //                           color: grey,
              //         //                         ),
              //         //                         borderRadius: BorderRadius.circular(16)
              //         //
              //         //                       ),
              //         //                       child: Padding(
              //         //                         padding: const EdgeInsets.symmetric(horizontal: 5),
              //         //                         child: Column(
              //         //                           crossAxisAlignment: CrossAxisAlignment.start,
              //         //                           children: [
              //         //                             Padding(
              //         //                               padding: const EdgeInsets.only(top: 5),
              //         //                               child: Text_Widget(text: "Subtitle Description",fontSize: 15,),
              //         //                             ),
              //         //                             Expanded(
              //         //                               child: SingleChildScrollView(
              //         //                                 scrollDirection: Axis.vertical,
              //         //                                 child: ConstrainedBox(
              //         //                                   constraints: BoxConstraints(
              //         //                                     minHeight: 10, // Ensures it starts with a small height
              //         //                                     maxHeight: 110, // Limits the expansion before scrolling
              //         //                                   ),
              //         //                                   child: TextFormField(
              //         //
              //         //                                     controller: value.subtitleController,
              //         //                                     decoration: InputDecoration(
              //         //                                       border: InputBorder.none,
              //         //                                       // contentPadding: EdgeInsets.symmetric( horizontal: 8),
              //         //                                     ),
              //         //                                     keyboardType: TextInputType.multiline,
              //         //                                     maxLines: null, // Allows dynamic expansion before scrolling
              //         //                                   ),
              //         //                                 ),
              //         //                               ),
              //         //                             )
              //         //
              //         //                           ],
              //         //                         ),
              //         //                       ),
              //         //                     ),
              //         //                   ),
              //         //                 ],
              //         //               ),
              //         //             ),
              //         //             actions: [
              //         //
              //         //               SecondaryButton_Widget(text: "text", onPressed: () {
              //         //                 Navigator.of(context).pop();
              //         //               },),
              //         //               PrimaryButton_Widget(text: "Save", onPressed: () {
              //         //                 value.addInformation(context);
              //         //                 Navigator.of(context).pop();
              //         //               },)
              //         //
              //         //             ],
              //         //           );
              //         //         },
              //         //       );
              //         //     },
              //         //     child: Center(
              //         //       child: Text_Widget(
              //         //         text: "Add Information",
              //         //         fontSize: font11,
              //         //         fontweight: wt600,
              //         //         color: blue3F9D,
              //         //       ),
              //         //     ),
              //         //   ),
              //         // )
              //
              //
              //
              //         // Container(
              //         //   height: height / 18,
              //         //   width: width / 5.8,
              //         //   decoration: BoxDecoration(
              //         //     color: whiteFFFF,
              //         //     borderRadius: BorderRadius.circular(25),
              //         //   ),
              //         //   child: Center(
              //         //       child: Text_Widget(
              //         //     text: "Add Information",
              //         //     fontSize: font11,
              //         //     fontweight: wt600,
              //         //     color: blue3F9D,
              //         //   )),
              //         // ),
              //       ],
              //     );
              //   }
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
