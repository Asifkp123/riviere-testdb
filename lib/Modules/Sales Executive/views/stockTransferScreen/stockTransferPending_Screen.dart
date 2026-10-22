import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Widgets/AlertBoxes/alertBox_Approved.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/connectivity_service.dart';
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
  String region,regionId,userId;
   StockTransferPending_Screen({super.key,required this.region,required this.regionId,required this.userId});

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
              return saleExPro.filterStockTransferList.isEmpty && saleExPro.executiveCouponPendingList.isEmpty?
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
                                        text: item.addedById ==  userId?

                                            'Transfer To : ': 'Transfer From : ',
                                        fontSize: font16,
                                        fontweight: wt500,
                                      ),
                                      SizedBox(
                                        width: width*.283,
                                        // color: Colors.red,

                                        child: Text(
                                           item.transferTo == "Sales Executive"
                                              ?

                                           item.addedById ==  userId?
                                           item.transferToExecutiveName :item.addedByName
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
                        item.addedById == Provider.of<AuthProviderForSE>(context, listen: false).addedByIdUser
                            ? SizedBox()
                            : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            PrimaryButton_Widget(
                                text: 'Reject',
                                backgroundColor: red3B30,
                                width: MediaQuery.of(context).size.width * 0.4,
                                onPressed: () {
                                  confirmDeactivation(context, item, regionId);
                                }
                            ),
                            PrimaryButton_Widget(
                                text: 'Approve',
                                backgroundColor: blue8ED0,
                                width: MediaQuery.of(context).size.width * 0.4,
                                onPressed: () {
                                  showDeactivationDialog(context, item, regionId);
                                }
                            ),
                          ],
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
                        Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            PrimaryButton_Widget(
                                text: 'Reject',
                                backgroundColor: red3B30,
                                width: MediaQuery.of(context).size.width*0.4,
                                onPressed: () {
                                  print("REJECT CLICKED..............${item.docId} ${item.transferToExecutiveId}");
                                  confirmDeactivation(context,item,regionId);
                                }
                            ),
                            PrimaryButton_Widget(
                                text: 'Approve',
                                backgroundColor: blue8ED0,
                                width: MediaQuery.of(context).size.width*0.4,
                                onPressed: () {
                                  print("cliked......................Firsttttttttt");
                                       showDeactivationDialog(context,item,regionId);
                                }
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              );
            }),
        sizedBoxHT5,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Consumer<SalesExecutiveProvider>(
              builder: (context12, saleExPro, child) {
              return ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: saleExPro.executiveCouponPendingList.length,
                itemBuilder: (context, index) {
                  final transfer = saleExPro.executiveCouponPendingList[index];

                  DateTime addedDate = saleExPro.getFormattedDateTime(transfer.addedDate);
                  String formattedDate = saleExPro.formatDateForUI(addedDate);
                  String formattedTime = saleExPro.formatTimeForUI(addedDate);

                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 14),
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(13),
                      border: Border.all(
                        color: Colors.purple.withOpacity(0.3),
                        width: 1,
                      ),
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
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: "From: ${transfer.addedByType ?? 'N/A'} - ${transfer.type ?? 'N/A'}",
                                  fontSize: font16,
                                  fontweight: wt500,
                                ),
                                Text_Widget(
                                  text: formattedDate,
                                  fontSize: font14,
                                  fontweight: wt500,
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text_Widget(
                                  text: transfer.transferStatus ?? 'No Status',
                                  fontSize: font14,
                                  fontweight: wt500,
                                  color: Colors.orange,
                                ),
                                Text_Widget(
                                  text: formattedTime,
                                  fontSize: font14,
                                  fontweight: wt500,
                                  color: grey5454,
                                ),
                              ],
                            ),
                          ],
                        ),

                        // Coupon Container
                        StockTransferContainer_Widget_Coupon(
                          title: 'Coupon Transfer',
                          items: [
                            if (transfer.coupons != null &&
                                (transfer.coupons as List).isNotEmpty)
                              ...List.generate(
                                (transfer.coupons as List).length,
                                (couponIndex) {
                                  var coupon =
                                      (transfer.coupons as List)[couponIndex];
                                  List<String> books = [];
                                  if (coupon is Map) {
                                    if (coupon['bookIds'] is List) {
                                      books.addAll((coupon['bookIds'] as List)
                                          .map((e) => e.toString()));
                                    } else if (coupon['bookNumbers'] is List) {
                                      books.addAll((coupon['bookNumbers'] as List)
                                          .map((e) => e.toString()));
                                    }
                                  }
                                  if (books.isEmpty &&
                                      transfer.bookIds != null &&
                                      transfer.bookIds!.isNotEmpty) {
                                    books.addAll(transfer.bookIds!
                                        .map((e) => e.toString()));
                                  }

                                  String? startBook = coupon is Map
                                      ? (coupon['startBookNumber']?.toString() ??
                                          coupon['START_BOOK']?.toString() ??
                                          transfer.startBookNumber)
                                      : transfer.startBookNumber;
                                  String? endBook = coupon is Map
                                      ? (coupon['endBookNumber']?.toString() ??
                                          coupon['END_BOOK']?.toString() ??
                                          transfer.endBookNumber)
                                      : transfer.endBookNumber;
                                  String? series = coupon is Map
                                      ? (coupon['serialNumber']?.toString() ??
                                          coupon['seriesName']?.toString() ??
                                          transfer.seriesName)
                                      : transfer.seriesName;

                                  return {
                                    'label': (coupon is Map
                                            ? coupon['couponName']
                                            : null) ??
                                        'Unknown Coupon',
                                    'count': (coupon is Map
                                            ? (coupon['quantity'] ?? 0)
                                            : 0)
                                        .toString(),
                                    'bookIds': books,
                                    'startBookNumber': startBook,
                                    'endBookNumber': endBook,
                                    'seriesName': series,
                                    'transferId': transfer.id,
                                  };
                                },
                              )
                            else if (transfer.bookIds != null &&
                                transfer.bookIds!.isNotEmpty)
                              {
                                'label': 'Coupon Book',
                                'count': transfer.bookIds!.length.toString(),
                                'bookIds': transfer.bookIds!
                                    .map((e) => e.toString())
                                    .toList(),
                                'startBookNumber': transfer.startBookNumber,
                                'endBookNumber': transfer.endBookNumber,
                                'seriesName': transfer.seriesName,
                                'transferId': transfer.id,
                              },
                          ],
                          icon: CupertinoIcons.ticket_fill,
                          color: Colors.purple,
                          backgroundColor: Color.fromRGBO(230, 200, 255, 0.5),
                        ),

                        sizedBoxHT15,
                        Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 40,
                                child: ElevatedButton(
                                  onPressed: () {
                                    saleExPro.rejectExecutiveCouponTransfer(
                                      context,
                                      transfer,
                                      userId,
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red.shade400,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    elevation: 2,
                                  ),
                                  child: Text(
                                    'Reject',
                                    style: TextStyle(
                                      color: whiteFFFF,
                                      fontSize: font14,
                                      fontWeight: wt600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            sizedBoxWT15,
                            Expanded(
                              child: SizedBox(
                                height: 40,
                                child: ElevatedButton(
                                  onPressed: () {
                                    saleExPro.approveExecutiveCouponTransfer(
                                      context,
                                      transfer,
                                      userId,
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    elevation: 2,
                                  ),
                                  child: Text(
                                    'Approve',
                                    style: TextStyle(
                                      color: whiteFFFF,
                                      fontSize: font14,
                                      fontWeight: wt600,
                                    ),
                                  ),
                                ),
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
          actions: [
            Consumer2<SalesExecutiveProvider, StoreManagerWebProvider>(
              builder: (context, exeProv, storeManagerProv, child) {
                bool isOkLoading = exeProv.isItemLoading(item.docId ?? '') ||
                    (item.addedByType == "Driver"
                        ? exeProv.isApprovingDriverToExecutive
                        : item.addedByType == "Sales Executive"
                        ? exeProv.isApprovingDriverToExecutive
                        : (exeProv.isApprovingDriverToExecutive || exeProv.isApprovingDriverToExecutive));

                bool isCancelLoading = item.addedByType == "Driver"
                    ? exeProv.isCancellingDriverToExecutive
                    : exeProv.isApprovingDriverToExecutive;

                if (isOkLoading) {
                  if (exeProv.isItemLoading(item.docId ?? '')) {
                    return Center(
                      child: Image.asset(
                        'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                        scale: 5,
                      ),
                    );
                  }

                  return Center(
                    child: Image.asset(
                      'assets/loading-ezgif.com-gif-to-webp-converter.webp',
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
                          'assets/loading-ezgif.com-gif-to-webp-converter.webp',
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

                    // Expanded(
                    //   child: PrimaryButton_Widget(
                    //     text: "Ok",
                    //     onPressed: () async {
                    //       final isBackendOk = await exeProv.checkBackendConnection();
                    //       if (!isBackendOk) {
                    //         showSnackbar(context, "Server unavailable. Please try again.");
                    //         return;
                    //       }
                    //       if (exeProv.isApprovingDriverToExecutive) return;
                    //
                    //       try {
                    //         exeProv.isApprovingDriverToExecutive = true;
                    //         exeProv.notifyListeners();
                    //
                    //         if (item.addedByType == "Driver") {
                    //           await exeProv.stockTransferApprove(item.docId, item.transferToExecutiveId, item.routeId.first);
                    //           await exeProv.incrementInStockExecutive(
                    //             routeId: item.routeId.first,
                    //             driverId: item.addedById,
                    //             routeNumber: item.routeNumber.first,
                    //             regionId: item.regionId,
                    //             from: "driver",
                    //             transferDocId: item.docId,
                    //             executiveId: '',
                    //             transferToExecutiveId: item.transferToExecutiveId,
                    //           );
                    //         } else if (item.addedByType == "Sales Executive") {
                    //           await exeProv.stockTransferApprove(item.docId, item.transferToExecutiveId, '', senderExecutiveId: item.addedById);
                    //           await exeProv.incrementInStockExecutive(
                    //             executiveId: item.addedById,
                    //             from: "executive",
                    //             transferDocId: item.docId,
                    //             transferToExecutiveId: '',
                    //             regionId: item.regionId,
                    //             routeNumber: '',
                    //             routeId: '',
                    //             driverId: '',
                    //
                    //           );
                    //         } else if (item.addedByType == "Store Operator" || item.addedByType == "Store Manager") {
                    //           await exeProv.stockTransferApprove(item.docId, item.transferToExecutiveId, '');
                    //           print("executiveId for increment stock : ${item.transferId}");
                    //           await exeProv.incrementInStockExecutive(
                    //             executiveId: item.transferToExecutiveId,
                    //             regionId: item.regionId,
                    //             from: "region",
                    //             transferDocId: item.docId,
                    //             driverId: '',
                    //             routeId: item.regionId,
                    //             routeNumber: '',
                    //             transferToExecutiveId: '',
                    //           );
                    //         }
                    //
                    //         if (!context.mounted) return;
                    //         Navigator.pop(context);
                    //
                    //       } catch (e, stackTrace) {
                    //         print("🔴 [DEBUG] ERROR: $e");
                    //         print("🔴 [DEBUG] StackTrace: $stackTrace");
                    //
                    //         if (!context.mounted) return;
                    //         Navigator.pop(context);
                    //
                    //         HoverSnackbar.show(
                    //           "Transfer Failed",
                    //           "Something went wrong. Please try again.",
                    //           icon: Icons.error_outline_rounded,
                    //           backgroundColor: Colors.red.shade700,
                    //           duration: const Duration(seconds: 4),
                    //         );
                    //
                    //       } finally {
                    //         exeProv.isApprovingDriverToExecutive = false;
                    //         exeProv.notifyListeners();
                    //       }
                    //     },
                    //   ),
                    // ),
                    // Expanded(
                    //   child: PrimaryButton_Widget(
                    //     text: "Ok",
                    //     onPressed: () async {
                    //       if (exeProv.isApprovingDriverToExecutive) return;
                    //
                    //       bool hasNetwork = await checkNetworkBeforeAction(context);
                    //       if (!hasNetwork) {
                    //         return;
                    //       }
                    //
                    //       try {
                    //         exeProv.isApprovingDriverToExecutive = true;
                    //         exeProv.notifyListeners();
                    //
                    //         bool networkLost = false;
                    //         final connectSub = Connectivity().onConnectivityChanged.listen((results) {
                    //           if (results.every((r) => r == ConnectivityResult.none)) {
                    //             networkLost = true;
                    //           }
                    //         });
                    //
                    //         Future<void> networkWatcher() async {
                    //           while (!networkLost) {
                    //             await Future.delayed(const Duration(milliseconds: 500));
                    //           }
                    //           throw Exception("Network lost during transfer.");
                    //         }
                    //
                    //         await Future.any([
                    //           Future(() async {
                    //             if (item.addedByType == "Driver") {
                    //               await exeProv.stockTransferApprove(item.docId, item.transferToExecutiveId, item.routeId.first);
                    //               await exeProv.incrementInStockExecutive(
                    //                 routeId: item.routeId.first,
                    //                 driverId: item.addedById,
                    //                 routeNumber: item.routeNumber.first,
                    //                 regionId: item.regionId,
                    //                 from: "driver",
                    //                 transferDocId: item.docId,
                    //                 executiveId: '',
                    //                 transferToExecutiveId: item.transferToExecutiveId,
                    //               );
                    //             } else if (item.addedByType == "Sales Executive") {
                    //               await exeProv.stockTransferApprove(item.docId, item.transferToExecutiveId, '', senderExecutiveId: item.addedById);
                    //               await exeProv.incrementInStockExecutive(
                    //                 executiveId: item.addedById,
                    //                 from: "executive",
                    //                 transferDocId: item.docId,
                    //                 transferToExecutiveId: '',
                    //                 regionId: item.regionId,
                    //                 routeNumber: '',
                    //                 routeId: '',
                    //                 driverId: '',
                    //               );
                    //             } else if (item.addedByType == "Store Operator" || item.addedByType == "Store Manager") {
                    //               await exeProv.stockTransferApprove(item.docId, item.transferToExecutiveId, '');
                    //               print("executiveId for increment stock : ${item.transferId}");
                    //               await exeProv.incrementInStockExecutive(
                    //                 executiveId: item.transferToExecutiveId,
                    //                 regionId: item.regionId,
                    //                 from: "region",
                    //                 transferDocId: item.docId,
                    //                 driverId: '',
                    //                 routeId: item.regionId,
                    //                 routeNumber: '',
                    //                 transferToExecutiveId: '',
                    //               );
                    //             }
                    //           }),
                    //           networkWatcher(), // fires immediately when net cuts
                    //         ]);
                    //
                    //         await connectSub.cancel();
                    //
                    //         print("🟢 [DEBUG] All operations completed successfully");
                    //
                    //         if (!context.mounted) return;
                    //         Navigator.pop(context);
                    //
                    //         HoverSnackbar.show(
                    //           "Transfer Success",
                    //           "Stock updated successfully.",
                    //           icon: Icons.check_circle_outline_rounded,
                    //           backgroundColor: Colors.green.shade700,
                    //           duration: const Duration(seconds: 3),
                    //         );
                    //
                    //       } catch (e, stackTrace) {
                    //         print("🔴 [DEBUG] ERROR: $e");
                    //         print("🔴 [DEBUG] StackTrace: $stackTrace");
                    //         exeProv.isApprovingDriverToExecutive = false;
                    //         exeProv.notifyListeners();
                    //
                    //         final isUnknownState = e.toString().contains("TIMEOUT_UNKNOWN_STATE");
                    //
                    //         if (!context.mounted) return;
                    //         Navigator.pop(context);
                    //
                    //         HoverSnackbar.show(
                    //           isUnknownState ? "Status Unclear" : "Transfer Failed",
                    //           isUnknownState
                    //               ? "Request timed out. Please pull to refresh and check stock before retrying."
                    //               : "Something went wrong or network lost. Please try again.",
                    //           icon: Icons.error_outline_rounded,
                    //           backgroundColor: isUnknownState ? Colors.orange.shade700 : Colors.red.shade700,
                    //           duration: const Duration(seconds: 4),
                    //         );
                    //
                    //         if (!isUnknownState) {
                    //           await Future.delayed(const Duration(milliseconds: 500));
                    //           await exeProv.revertTransferToPending(item.docId);
                    //
                    //           if (!context.mounted) return;
                    //         }
                    //
                    //       } finally {
                    //         exeProv.isApprovingDriverToExecutive = false;
                    //         exeProv.notifyListeners();
                    //       }
                    //     },
                    //   ),
                    // ),
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: "Ok",
                        onPressed: () async {
                          if (exeProv.isApprovingDriverToExecutive) return;

                          bool hasNetwork = await checkNetworkBeforeAction(context);
                          if (!hasNetwork) {
                            return;
                          }
                          final prefs = await SharedPreferences.getInstance();
                          final String approvedByUserIdValue = prefs.getString('userId') ?? "";
                          final String approvedByUserNameValue = prefs.getString('userName') ?? "";
                          final String approvedByPhoneValue = prefs.getString('phoneNumber') ?? "";
                          final String approvedByJobRoleValue = prefs.getString('job_role') ?? "";
                          try {
                            exeProv.isApprovingDriverToExecutive = true;
                            exeProv.notifyListeners();

                            bool networkLost = false;
                            final connectSub = Connectivity().onConnectivityChanged.listen((results) {
                              if (results.every((r) => r == ConnectivityResult.none)) {
                                networkLost = true;
                              }
                            });

                            Future<void> networkWatcher() async {
                              while (!networkLost) {
                                await Future.delayed(const Duration(milliseconds: 500));
                              }
                              throw Exception("Network lost during transfer.");
                            }

                            await Future.any([
                              Future(() async {
                                if (item.addedByType == "Driver") {
                                  // await exeProv.stockTransferApprove(item.docId, item.transferToExecutiveId, item.routeId.first);
                                  await exeProv.incrementInStockExecutive(
                                    routeId: item.routeId.first,
                                    driverId: item.addedById,
                                    routeNumber: item.routeNumber.first,
                                    regionId: item.regionId,
                                    from: "driver",
                                    transferDocId: item.docId,
                                    executiveId: '',
                                    transferToExecutiveId: item.transferToExecutiveId,

                                    approveDocId: item.docId,                          // ADD
                                    approveExecutiveId: item.transferToExecutiveId,    // ADD
                                    approveReceiverRouteId: item.routeId.first,         // ADD
                                    approvedByUserId: approvedByUserIdValue,              // ADD
                                    approvedByUserName: approvedByUserNameValue,          // ADD
                                    approvedByPhone: approvedByPhoneValue,                // ADD
                                    approvedByJobRole: approvedByJobRoleValue,
                                  );
                                  exeProv.applyApprovedLocalStateExecutive(item);
                                } else if (item.addedByType == "Sales Executive") {
                                  // await exeProv.stockTransferApprove(item.docId, item.transferToExecutiveId, '', senderExecutiveId: item.addedById);
                                  await exeProv.incrementInStockExecutive(
                                    executiveId: item.addedById,
                                    from: "executive",
                                    transferDocId: item.docId,
                                    transferToExecutiveId: '',
                                    regionId: item.regionId,
                                    routeNumber: '',
                                    routeId: '',
                                    driverId: '',

                                    approveDocId: item.docId,                          // ADD
                                    approveExecutiveId: item.transferToExecutiveId,    // ADD
                                    approveSenderExecutiveId: item.addedById,            // ADD
                                    approvedByUserId: approvedByUserIdValue,              // ADD
                                    approvedByUserName: approvedByUserNameValue,          // ADD
                                    approvedByPhone: approvedByPhoneValue,                // ADD
                                    approvedByJobRole: approvedByJobRoleValue,
                                  );
                                  exeProv.applyApprovedLocalStateExecutive(item);
                                } else if (item.addedByType == "Store Operator" || item.addedByType == "Store Manager") {
                                  // await exeProv.stockTransferApprove(item.docId, item.transferToExecutiveId, '');
                                  print("executiveId for increment stock : ${item.transferId}");
                                  await exeProv.incrementInStockExecutive(
                                    executiveId: item.transferToExecutiveId,
                                    regionId: item.regionId,
                                    from: "region",
                                    transferDocId: item.docId,
                                    driverId: '',
                                    routeId: item.regionId,
                                    routeNumber: '',
                                    transferToExecutiveId: '',

                                    approveDocId: item.docId,                          // ADD
                                    approveExecutiveId: item.transferToExecutiveId,    // ADD
                                    approvedByUserId: approvedByUserIdValue,              // ADD
                                    approvedByUserName: approvedByUserNameValue,          // ADD
                                    approvedByPhone: approvedByPhoneValue,                // ADD
                                    approvedByJobRole: approvedByJobRoleValue,
                                  );
                                  exeProv.applyApprovedLocalStateExecutive(item);
                                }
                              }),
                              networkWatcher(), // fires immediately when net cuts
                            ]);

                            await connectSub.cancel();

                            print("🟢 [DEBUG] All operations completed successfully");

                            if (!context.mounted) return;
                            Navigator.pop(context);

                            HoverSnackbar.show(
                              "Transfer Success",
                              "Stock updated successfully.",
                              icon: Icons.check_circle_outline_rounded,
                              backgroundColor: Colors.green.shade700,
                              duration: const Duration(seconds: 3),
                            );

                          } catch (e, stackTrace) {
                            print("🔴 [DEBUG] ERROR: $e");
                            print("🔴 [DEBUG] StackTrace: $stackTrace");
                            exeProv.isApprovingDriverToExecutive = false;
                            exeProv.notifyListeners();

                            final isUnknownState = e.toString().contains("TIMEOUT_UNKNOWN_STATE");

                            if (!context.mounted) return;
                            Navigator.pop(context);

                            HoverSnackbar.show(
                              isUnknownState ? "Status Unclear" : "Transfer Failed",
                              isUnknownState
                                  ? "Request timed out. Please pull to refresh and check stock before retrying."
                                  : "Something went wrong or network lost. Please try again.",
                              icon: Icons.error_outline_rounded,
                              backgroundColor: isUnknownState ? Colors.orange.shade700 : Colors.red.shade700,
                              duration: const Duration(seconds: 4),
                            );

                            if (!isUnknownState) {
                              await Future.delayed(const Duration(milliseconds: 500));
                              await exeProv.revertTransferToPending(item.docId);

                              if (!context.mounted) return;
                            }

                          } finally {
                            exeProv.isApprovingDriverToExecutive = false;
                            exeProv.notifyListeners();
                          }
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

void confirmDeactivation(BuildContext context, StockTransferModel item, String regionId) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context4) {
      return WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: Colors.white,
          titlePadding: EdgeInsets.zero,
          contentPadding: const EdgeInsets.fromLTRB(20, 15, 20, 10),
          actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 15),

          title: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: Colors.red, size: 28),
                const SizedBox(width: 10),
                Text(
                  "Reject Stock Transfer",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    color: Colors.red.shade700,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),

          content: Text(
            "Are you sure you want to reject this stock transfer request",
            style: GoogleFonts.poppins(
              color: Colors.black87,
              fontSize: 14,
            ),
          ),

          actions: [
            Consumer2<SalesExecutiveProvider, StoreManagerWebProvider>(
              builder: (context55, exeProv, storeManagerProv, child) {
                bool isOkLoading = exeProv.isItemLoading(item.docId ?? '') ||
                    exeProv.isApprovingDriverToExecutive;

                bool isCancelLoading =
                    exeProv.isCancellingDriverToExecutive ||
                        exeProv.isApprovingDriverToExecutive;

                return
                  exeProv.isRejected?
                  Center(
                    child: CircularProgressIndicator(color: blue3F9D),
                  ):
                  Row(
                  children: [
                    /// CANCEL BUTTON
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: Colors.grey.shade200,
                          foregroundColor: Colors.black87,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed: isCancelLoading
                            ? null
                            : () {
                          Navigator.pop(context);
                        },
                        child: isCancelLoading
                            ? SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                            : Text("Cancel", style: GoogleFonts.poppins()),
                      ),
                    ),

                    const SizedBox(width: 12),

                    /// OK BUTTON
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: Colors.red.shade600,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed:  () async {
                          if(exeProv.isRejected) return;
                            await exeProv.rejectTransfer(item,context);
                        },
                        child: isOkLoading
                            ? SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                            : Text("Confirm", style: GoogleFonts.poppins()),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      );
    },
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
