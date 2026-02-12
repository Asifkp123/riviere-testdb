import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Modules/Store Manager/views/navBar_storeManager/navBar_StoreManager.dart';
import '../../Modules/Store Operator/Route_ForStoreOperator.dart';
import '../textWidget/texts_Widget.dart';

class AlertBox_ClosingCompleted extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  final bool fromRouteScreen;

   AlertBox_ClosingCompleted({super.key,required this.fromRouteScreen,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteFFFF,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: 'Closing Completed',
                fontSize: font16,
                fontweight: wt600,
              ),
              Text_Widget(
                text:
                    'Daily Closing Process Completed. Confirm To Update In Records.',
                fontSize: font12,
                fontweight: wt400,
                color: grey5454,
              ),
            ],
          ),
          sizedBoxHT35,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Cancel Button
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                 padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: greyF4F4,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "Cancel",
                      fontSize: font14,
                      fontweight: wt600,
                      color: black1111,
                    ),
                  ),
                ),
              ),
              sizedBoxWT10,
              // Confirm Button
              InkWell(
                onTap: () {
                  Navigator.pop(context);

                  //success dialog
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (BuildContext context) {
                      Future.delayed(Duration(seconds: 1), () {
                        Navigator.pop(context);

                        // after the success dialog with green background
                        if (fromRouteScreen) {
                          callNext(NavBarStoreManager(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,), context);
                        }else{
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                backgroundColor: whiteFFFF,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: 'Stock Transfer',
                                          fontSize: font16,
                                          fontweight: wt600,
                                        ),
                                        Text_Widget(
                                          text:
                                          'Do you Want to Transfer Stock Now? ',
                                          fontSize: font12,
                                          fontweight: wt400,
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT25,
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        // Cancel Button
                                        InkWell(
                                          onTap: () {
                                            callNext(NavBarStoreManager(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,),
                                                context);
                                          },
                                          child: Container(
                                            padding: EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(8),
                                              color: greyF4F4,
                                            ),
                                            child: Center(
                                              child: Text_Widget(
                                                text: "Cancel",
                                                fontSize: font14,
                                                fontweight: wt600,
                                                color: black1111,
                                              ),
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        InkWell(
                                          onTap: () {
                                            Navigator.pop(context);
                                            callNext(DetailsPageStockTransfer(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,executiveId: '',),
                                                context);
                                          },
                                          child: Container(
                                            height: height / 23,
                                            width: width / 5,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(8),
                                              color: blue3F9D,
                                            ),
                                            child: Center(
                                              child: Text_Widget(
                                                text: "Transfer",
                                                fontSize: font14,
                                                fontweight: wt600,
                                                color: whiteFFFF,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              );
                            },
                          );
                        }
                      });

                      return AlertDialog(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        content: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: Colors.white,
                              size: 38,
                            ),
                            sizedBoxHT8,
                            Text_Widget(
                              text: 'Process Completed',
                              fontSize: font16,
                              fontweight: wt600,
                              color: whiteFFFF,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
                child: Container(
                 padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: blue3F9D,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "Confirm",
                      fontSize: font14,
                      fontweight: wt600,
                      color: whiteFFFF,
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:riviere/Constants/my_functions.dart';

// import '../../Constants/fontSize.dart';
// import '../../Constants/fontWeights.dart';
// import '../../Constants/myColors.dart';
// import '../../Modules/Store Manager/views/navBar_storeOparator/navBar_StoreManager.dart';
// import '../../Modules/Store Operator/Route_ForStoreOperator.dart';
// import '../textWidget/texts_Widget.dart';

// class AlertBox_ClosingCompleted extends StatelessWidget {
//   const AlertBox_ClosingCompleted({super.key});

//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;

//     return AlertDialog(
//       backgroundColor: whiteFFFF,
//       title: Text_Widget(
//         text: 'Closing Completed',
//         fontSize: font16,
//         fontweight: wt500,
//       ),
//       content: Text_Widget(
//         text: 'Daily Closing Process Completed. Confirm To Update In Records.',
//         fontSize: font12,
//         fontweight: wt400,
//         color: grey5454,
//       ),
//       actions: [
//         // Cancel Button
//         InkWell(
//           onTap: () {
//             Navigator.pop(context);
//           },
//           child: Container(
//             height: height / 23,
//             width: width / 5,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(8),
//               color: greyF4F4,
//             ),
//             child: Center(
//               child: Text_Widget(
//                 text: "Cancel",
//                 fontSize: font14,
//                 fontweight: wt600,
//                 color: black1111,
//               ),
//             ),
//           ),
//         ),
//         // Confirm Button
//         InkWell(
//           onTap: () {
//             Navigator.pop(context);

//             //success dialog
//             showDialog(
//               context: context,
//               barrierDismissible: false,
//               builder: (BuildContext context) {
//                 Future.delayed(Duration(seconds: 1), () {
//                   Navigator.pop(context);

//                   // after the success dialog with green background
//                   showDialog(
//                     context: context,
//                     barrierDismissible: false,
//                     builder: (BuildContext context) {
//                       return AlertDialog(
//                         backgroundColor: whiteFFFF,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         title: Text_Widget(
//                           text: 'Stock Transfer',
//                           fontSize: font16,
//                           fontweight: wt500,
//                         ),
//                         content: Text_Widget(
//                           text: 'Do you Want to Transfer Stock Now? ',
//                           fontSize: font12,
//                           fontweight: wt400,
//                         ),
//                         actions: [
//                           // Cancel Button
//                           InkWell(
//                             onTap: () {
//                               callNext(NavBarStoreManager(), context);
//                             },
//                             child: Container(
//                               height: height / 23,
//                               width: width / 5,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(8),
//                                 color: greyF4F4,
//                               ),
//                               child: Center(
//                                 child: Text_Widget(
//                                   text: "Cancel",
//                                   fontSize: font14,
//                                   fontweight: wt600,
//                                   color: black1111,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           InkWell(
//                             onTap: () {
//                               Navigator.pop(context);
//                               callNext(Route_ForStoreOperator(), context);
//                             },
//                             child: Container(
//                               height: height / 23,
//                               width: width / 5,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(8),
//                                 color: blue3F9D,
//                               ),
//                               child: Center(
//                                 child: Text_Widget(
//                                   text: "Transfer",
//                                   fontSize: font14,
//                                   fontweight: wt600,
//                                   color: whiteFFFF,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       );
//                     },
//                   );
//                 });

//                 return AlertDialog(
//                   backgroundColor: Colors.green,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   content: Container(
//                     height: height / 5,
//                     width: width / 2.5,
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(
//                           Icons.check_circle,
//                           color: Colors.white,
//                           size: 48,
//                         ),
//                         SizedBox(height: 16),
//                         Text_Widget(
//                           text: 'Process Completed',
//                           fontSize: font16,
//                           fontweight: wt600,
//                           color: whiteFFFF,
//                           textAlign: TextAlign.center,
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             );
//           },
//           child: Container(
//             height: height / 23,
//             width: width / 5,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(8),
//               color: blue3F9D,
//             ),
//             child: Center(
//               child: Text_Widget(
//                 text: "Confirm",
//                 fontSize: font14,
//                 fontweight: wt600,
//                 color: whiteFFFF,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
