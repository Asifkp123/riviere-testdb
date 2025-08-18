import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Widgets/AlertBoxes/alertBox_Approved.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/containerWidgets/tranferListStockTranferPending.dart';
import '../../../../Widgets/containerWidgets/wareHouseListStockTransferPending.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Driver/Provider/Driver_provider.dart';
import '../../../Store Operator/modals/class.dart';
import '../../../store manager (Web)/Controllers/store_manager_web_controller.dart';
import '../../controller/authProviderForSE.dart';
import '../../controller/salesExecutiveProvider.dart';
import '../../models/stockTransferModel.dart';

class StockTransferPending_Screen extends StatelessWidget {
  String region,regionId;
   StockTransferPending_Screen({super.key,required this.region,required this.regionId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            height: 45,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 45,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: grey.withOpacity(0.1),
                        spreadRadius: 0,
                        blurRadius: 2,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: yellowFFC1,
                        radius: 7,
                      ),
                      sizedBoxWT5,
                      Text_Widget(text: 'Warehouse', fontSize: font12),
                      sizedBoxWT15,
                      const CircleAvatar(
                        backgroundColor: blueF3FF,
                        radius: 7,
                      ),
                      sizedBoxWT5,
                      Text_Widget(text: 'Route', fontSize: font12),
                      sizedBoxWT20,
                    ],
                  ),
                ),
                sizedBoxWT10,
                Expanded(
                  child: Container(
                    //height: height / 20.4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: whiteFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.1),
                          spreadRadius: 0,
                          blurRadius: 2,
                          offset: const Offset(0, 0),
                        ),
                      ],
                    ),
                    child: Consumer<SalesExecutiveProvider>(
                      builder: (context23,salesExPro,child) {
                        return DropDownButton_Widget(
                          label: 'All',
                          items: const ['All', 'Warehouse', 'Route'],
                          onChanged: (item){
                            print("rrrrrrrrrrrrrrrr : "+item!);
                            salesExPro.filterPendingStockList(item);
                          },
                          // hint:'Rainbow Water LLC' ,
                        );
                      }
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Consumer<SalesExecutiveProvider>(
            builder: (context12, saleExPro, child) {
              return saleExPro.filterStockTransferList.isEmpty?
              SizedBox(
                height: height/2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/saleExecutive/emptyEnquiryList.png",scale: 1.1,),
                    Text_Widget(
                      text: "No Data found",
                      fontSize: font14,
                      fontweight: wt500,
                      color: Colors.black,
                    ),
                  ],
                ),
              ):ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                physics: const ScrollPhysics(),
                itemCount: saleExPro.filterStockTransferList.length,
                itemBuilder: (context56, index) {
                  var item=saleExPro.filterStockTransferList[index];
                  return item.addedByType=="Driver"||item.addedByType=="Sales Executive"?
                  Container(
                    padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                    margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Icon(
                                        CupertinoIcons.arrow_down_circle_fill,
                                        color: grey5D5D,
                                        size: 18,
                                      ),
                                      sizedBoxWT3,
                                      Text_Widget(
                                        text: 'Transfer From : ',
                                        fontSize: font16,
                                        fontweight: wt500,
                                      ),
                                      SizedBox(
                                        width: width*.283,
                                        // color: Colors.red,

                                        child: Text(
                                           item.transferTo == "Sales Executive"
                                              ? item.addedByName ?? "Executive"
                                              : item.transferRoute,
                                           maxLines: 2, overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.poppins(
                                            fontSize: font16,
                                         fontWeight: wt500,
                                            color: black0000,
                                        ),

                                        ),
                                      ),
                                    ],
                                  ),
                                  Text_Widget(
                                    text: outputTimeFormat.format(item.addedDate),
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text_Widget(
                                    text: 'Pending',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: red30000,
                                  ),
                                  Text_Widget(
                                    text: outputTimeFormat.format(item.addedDate),
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        StockTransferContainer_Widget(
                          backgroundColor: const Color.fromARGB(255, 204, 255, 204),
                          filledCount: item.filledFiveGallonBottle,
                          emptyCount: item.emptyFiveGallonBottle,
                          items:item.otherProductsList.map((product) {
                            return {
                              'label': '${product.productName} -',
                              'count': product.quantity.toString(),
                            };
                          }).toList(),
                        ),
                        sizedBoxHT5,
                       item.addedById  == Provider.of<AuthProviderForSE>(context, listen: false).addedByIdUser?
                           SizedBox():
                        PrimaryButton_Widget(
                            text: 'Approve',
                            backgroundColor: blue8ED0,
                            width: MediaQuery.of(context).size.width / 1.25,
                            onPressed: () {

                              print("clicked......................First");
                              showDeactivationDialog(context,item,regionId);
                            }
                        )
                      ],
                    ),
                  ):
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                    margin: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: yellowEB,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    // text:item.unitName,
                                    text:"Warehouse",
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),
                                  Text_Widget(
                                    text: outputDateFormat1.format(item.addedDate),
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text_Widget(
                                    text: 'Pending',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: red30000,
                                  ),
                                  Text_Widget(
                                    text: outputTimeFormat.format(item.addedDate),
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        StockTransferContainer_Widget(
                          title: item.transferType=="LOADED"?'Loaded':'Unloaded',
                          filledCount: item.filledFiveGallonBottle,
                          emptyCount: item.emptyFiveGallonBottle,
                          items: item.otherProductsList.map((product) {
                            return {
                              'label': '${product.productName} -',
                              'count': product.quantity.toString(),
                            };
                          }).toList(),
                          icon: item.transferType=="LOADED"?CupertinoIcons.arrow_up_circle_fill:CupertinoIcons.arrow_down_circle_fill,
                          color:item.transferType=="LOADED"?greenA140:null,
                          backgroundColor:item.transferType=="LOADED"?null:const Color.fromARGB(255, 255, 228, 224),
                        ),
                        sizedBoxHT5,
                        item.addedById  == Provider.of<AuthProviderForSE>(context, listen: false).addedByIdUser?
                        SizedBox():
                        PrimaryButton_Widget(
                            text: 'Approve',
                            backgroundColor: blue8ED0,
                            width: MediaQuery.of(context).size.width / 1.25,
                            onPressed: () {
                              print("cliked......................Firsttttttttt");
                                   showDeactivationDialog(context,item,regionId);
                            }
                        ),
                      ],
                    ),
                  );
                },
              );
            }),
        // sizedBoxHT15,
        // tranferListStockTranfer(context),
        sizedBoxHT20,
      ],
    );
  }
}

void showDeactivationDialog(BuildContext context, StockTransferModel item,String regionId) {
  showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          backgroundColor: whiteFFFF,
          title: Text(
            "Confirm Transfer",
            style: GoogleFonts.poppins(fontWeight: wt400),
          ),
          content: Text(
            "Do you want to confirm this transfer ?",
            style: GoogleFonts.poppins(color: Colors.black),
          ),
          // actions: [
          //   Consumer2<SalesExecutiveProvider, StoreManagerWebProvider>(
          //     builder: (context, exeProv, storeManagerProv, child) {
          //       bool isOkLoading = exeProv.isItemLoading(item.docId ?? '') ||
          //           (item.addedByType == "Driver"
          //               ? exeProv.isApprovingDriverToExecutive
          //               : item.addedByType == "Sales Executive"
          //               ? exeProv.isApprovingDriverToExecutive
          //               : (exeProv.isApprovingDriverToExecutive || exeProv.isApprovingDriverToExecutive));
          //
          //       bool isCancelLoading = item.addedByType == "Driver"
          //           ? exeProv.isCancellingDriverToExecutive
          //           : exeProv.isApprovingDriverToExecutive;
          actions: [
            Consumer2<SalesExecutiveProvider, StoreManagerWebProvider>(
              builder: (context, exeProv, storeManagerProv, child) {
                bool isOkLoading = exeProv.isItemLoading(item.docId ?? '') ||
                    (item.addedByType == "Driver"
                        ? exeProv.isApprovingDriverToExecutive
                        : item.addedByType == "Sales Executive"
                        ? exeProv.isApprovingExecutiveToExecutive
                        : (storeManagerProv.isApproving || storeManagerProv.isApprovingExecutiveStoreManager));

                bool isCancelLoading = item.addedByType == "Driver"
                    ? exeProv.isCancellingDriverToExecutive
                    : storeManagerProv.isCancelling;


                if (isOkLoading) {
                  if (exeProv.isItemLoading(item.docId ?? '')) {
                    return Center(
                      child: Image.asset(
                        'assets/loading.gif',
                        scale: 5,
                      ),
                    );
                  }

                  return Center(
                    child: Image.asset(
                      'assets/loading.gif',
                      scale: 5,
                    ),
                  );
                }

                return Row(
                  children: [
                    Expanded(
                      child: isCancelLoading
                          ? Center(
                        child: Image.asset(
                          'assets/loading.gif',
                          scale: 5,
                        ),
                      )
                          : SecondaryButton_Widget(
                        text: "Cancel",
                        onPressed: () async {
                          // if (item.addedByType == "Driver") {
                          //   await exeProv.cancelDriverToExecutiveTransfer(item.transferId ?? '');
                          // } else if (item.addedByType == "Store Operator" || item.addedByType == "Store Manager") {
                          //   await storeManagerProv.cancelRouteTransferExecutive(item.transferId ?? '');
                          // }
                          // await exeProv.fetchStockTransfer(regionId);
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    sizedBoxWT10,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: "Ok",
                        // onPressed: () async {
                        //   // print("cliked......................");
                        //   if (item.addedByType == "Driver") {
                        //     exeProv.stockTransferApprove(item.docId);
                        //     await exeProv.incrementReceiverStockExecutive(routeId: item.routeId.first,driverId:item.addedById,from: "driver");
                        //   } else if (item.addedByType == "Sales Executive") {
                        //     exeProv.stockTransferApprove(item.docId);
                        //     await exeProv.incrementReceiverStockExecutive(executiveId: item.addedById,from: "executive");
                        //   } else if (item.addedByType == "Store Operator" || item.addedByType == "Store Manager") {
                        //     exeProv.stockTransferApprove(item.docId);
                        //     await exeProv.incrementReceiverStockExecutive(executiveId: item.transferToExecutiveId,regionId:item.regionId,from: "region");
                        //   }
                        //
                        //   Navigator.pop(context);
                        // },
                        onPressed: () async {
                          // print("cliked......................");

                          // if (item.addedByType == "Driver") {
                          //   exeProv.stockTransferApprove(item.docId);
                          //   await exeProv.updateDriverToExecutiveApproval(item.transferId ?? '');
                          // } else if (item.addedByType == "Store Operator" || item.addedByType == "Store Manager") {
                          //   exeProv.stockTransferApprove(item.docId);
                          //   await storeManagerProv.updateExecutiveApproval(item.transferId ?? '',context);
                          // }
                          if (item.addedByType == "Driver") {
                            exeProv.stockTransferApprove(item.docId);
                            await exeProv.updateDriverToExecutiveApproval(item.transferId ?? '');
                          } else if (item.addedByType == "Sales Executive") {
                            exeProv.stockTransferApprove(item.docId);
                            await exeProv.updateExecutiveToExecutiveApproval(item.transferId ?? '');
                          } else if (item.addedByType == "Store Operator" || item.addedByType == "Store Manager") {
                            exeProv.stockTransferApprove(item.docId);
                            await storeManagerProv.updateExecutiveApproval(item.transferId ?? '',context);
                          }

                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      )
  );
}







//
// class AlertBoxApproveForSalesExecutive extends StatelessWidget {
//   String stockTransferId;
//   AlertBoxApproveForSalesExecutive({super.key,required this.stockTransferId});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return AlertDialog(
//       backgroundColor: whiteFFFF,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(15),
//       ),
//       content: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text_Widget(
//                 text: 'Approval',
//                 fontSize: font16,
//                 fontweight: wt500,
//               ),
//               Text_Widget(
//                 text:
//                 'Are you sure you want to approve this?',
//                 fontSize: font12,
//                 fontweight: wt400,
//               ),
//             ],
//           ),
//           sizedBoxHT25,
//           Row(
//             mainAxisAlignment: MainAxisAlignment.end,
//             children: [
//               // Cancel Button
//               InkWell(
//                 onTap: () {
//                   Navigator.pop(context);
//                 },
//                 child: Container(
//                   height: height / 23,
//                   width: width / 5,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(8),
//                     color: greyF4F4,
//                   ),
//                   child: Center(
//                     child: Text_Widget(
//                       text: "Cancel",
//                       fontSize: font14,
//                       fontweight: wt600,
//                       color: black1111,
//                     ),
//                   ),
//                 ),
//               ),
//               sizedBoxWT10,
//               Consumer<SalesExecutiveProvider>(
//                   builder: (context23,saleExPro,child) {
//                     return InkWell(
//                       onTap: () {
//                         saleExPro.stockTransferApprove(stockTransferId);
//                         finish(context);
//                         showDialog(
//                           context: context,
//                           barrierDismissible: false,
//                           builder: (BuildContext context) {
//                             Future.delayed(Duration(seconds: 1), () {
//                               back(context);
//                             });
//
//                             return AlertDialog(
//                               backgroundColor: Colors.green,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(15),
//                               ),
//                               content: Column(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   const Icon(
//                                     Icons.check_circle,
//                                     color: Colors.white,
//                                     size: 38,
//                                   ),
//                                   sizedBoxHT8,
//                                   Text_Widget(
//                                     text: 'The approval has been completed successfully.',
//                                     fontSize: font16,
//                                     fontweight: wt600,
//                                     color: whiteFFFF,
//                                     textAlign: TextAlign.center,
//                                   ),
//                                 ],
//                               ),
//                             );
//                           },
//                         );
//                       },
//                       child: Container(
//                         height: height / 23,
//                         width: width / 5,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           color: blue3F9D,
//                         ),
//                         child: Center(
//                           child: Text_Widget(
//                             text: "Confirm",
//                             fontSize: font14,
//                             fontweight: wt600,
//                             color: whiteFFFF,
//                           ),
//                         ),
//                       ),
//                     );
//                   }
//               ),
//             ],
//           )
//         ],
//       ),
//     );
//   }
// }