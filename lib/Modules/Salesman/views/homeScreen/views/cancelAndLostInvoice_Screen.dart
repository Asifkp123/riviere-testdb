import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Models/productModel.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Driver/Provider/Driver_provider.dart';
import '../../../../Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../Sales Executive/controller/serviceAgreementControllerForSE.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/AgreementRecieptScreen.dart';
import '../../../../Sales Executive/views/navBar/bottomNavigation_Widget.dart';
import '../../../controllers/salesManProvider.dart';
import '../../../controllers/serviceAgreementController.dart';
import '../../../pdfGenerate/invoicePdfForSalesMan.dart';
import '../../navBarScreen/navBarScreen.dart';
import '../../serviceAgreementScreen/views/ServiceAgreementInvoiceScreen.dart';

class CancelAndLostInvoiceScreen extends StatelessWidget {
  final CustomerDetailsModel customerData;
  String billId;
  String userPhone;
  double totalAmount;
  String fromWhere;
  String userDesignation;
  final String? callType;
  CancelAndLostInvoiceScreen({super.key,required this.customerData,required this.billId,required this.userPhone,
    required this.totalAmount,required this.fromWhere,required this.userDesignation,required this.callType});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title:'Service Agreement',
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Consumer<SalesManProvider>(
              builder: (context56,salesmanPro,child) {
                print("callType in invoice screen : $callType");
print("cancelAgreementLostGrandTotal : ${salesmanPro.cancelAgreementLostGrandTotal}");
print("cancelAgreementGrandTotal : ${salesmanPro.cancelAgreementGrandTotal}");
                return Column(
                  children: [
                    Column(
                      children: [
                        salesmanPro.agreementSelectionIndex == 0
                            ? CancelAgreement(customerData: customerData, totalAmount: salesmanPro.cancelAgreementLostGrandTotal,
                          userPhone: userPhone, agreementType: 'Lost', agreementList: salesmanPro.lostAccessoriesList, callType: callType,billID: billId)
                            : CancelAgreement(customerData: customerData, totalAmount: salesmanPro.cancelAgreementTotalAmount,
                          userPhone: userPhone, agreementType: 'Cancel', agreementList: salesmanPro.cancelledAccessoriesList,  callType: callType,billID: billId, ),
                      ],
                    ),

                    salesmanPro.lostAccessoriesList.any((e) => e.salesCount != 0) ||
                        salesmanPro.lostFacilityFiveGallon != 0 ||
                        salesmanPro.lostDepositFiveGallon != 0
                        ?
                    // salesmanPro.lostDepositQuantity > 0 ||
                    //     salesmanPro.lostAccessoriesList.any((e) => e.salesCount != 0)?
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomIconButton(
                            index: 1,
                            onTap: () {
                              salesmanPro.updateAgreementSelection(1);
                            },
                            icon: Icons.keyboard_arrow_left,
                          ),
                          sizedBoxWT15,
                          CustomIconButton(
                            index: 0,
                            onTap: () {
                              salesmanPro.updateAgreementSelection(0);
                            },
                            icon: Icons.keyboard_arrow_right,
                          ),
                        ],
                      ),
                    ):const SizedBox.shrink()
                  ],
                );
              }
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: SafeArea(
          child: SizedBox(
            height: 50,
            child:Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0,),
              child: Row(
                children: [
                  Consumer2<SalesManProvider, ServiceAgreementProviderForSE>(
                    builder: (ctx, salesmanPro, agreementPro, _) {
                      // agreementPro.isGeneratePdf= false;
                      if (agreementPro.isLoadingShareAgreement) {
                        return const Expanded(
                          child: Center(
                            child: SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: blue0DED,
                              ),
                            ),
                          ),
                        );
                      }

                      return Expanded(
                        child: SecondaryButton_Widget(
                          text: "Share",
                          onPressed:() => runOnce((){
                            agreementPro.loadingShareAgreement(true);
                            CombinedPdfExport.shareCancelAndLostPdf(
                              context: context,
                              customerData: customerData,
                              billId: billId,
                              salesmanPro: salesmanPro,
                              userPhone: userPhone,
                              callType: callType,
                            );

                          }),
                        ),
                      );
                    },
                  ),

                  sizedBoxWT10,
                  Expanded(
                    child: Consumer2<SalesManProvider,DriverProvider>(
                        builder: (context32,salesmanPro,driverPro,child) {
                          return PrimaryButton_Widget(
                            text: "Home",
                            onPressed: () async {
                              final prefs = await SharedPreferences.getInstance();
                              String? userId = prefs.getString('userId');
                              String? userName = prefs.getString('userName');
                              String? phoneNumber = prefs.getString('phoneNumber');
                              String? route =  prefs.getString('route');
                              String? region =   prefs.getString('region');
                              String? regionId = prefs.getString('regionId');
                              String? jobRole = prefs.getString('job_role');
                              List<String>? routeId = prefs.getStringList('routeId');

                              if(fromWhere=="DRIVER"||(userDesignation=="Driver"&&fromWhere=="PHONE_ORDER")){
                                DateTime day = DateTime.now();
                                DateTime firstDate = DateTime(day.year, day.month, day.day);
                                DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                driverPro.fetchSharedToDriverPendingBuilding(firstDate,endDate,route!,regionId!);
                                pushAndRemoveUntil(NavBarScreen_Driver(userId: userId!, userName: userName!, userPhone: phoneNumber!, userRouteNumber: route, userRegionId: regionId!, userRegion: region!, userDesignation:jobRole!, userRouteId: routeId!.first,), context);
                              }else if(fromWhere=="SALES_EXECUTIVE"||(userDesignation=="Sales Executive"&&fromWhere=="PHONE_ORDER")){
                                pushAndRemoveUntil(BottomNavigation(userId: userId!, userName: userName!, userPhone: phoneNumber!, region: region!, regionId: regionId!,), context);
                              } else{
                                pushAndRemoveUntil(NavBarScreenForSaleMan(userId: userId!, userName: userName!, userPhone: phoneNumber!, region:region!,
                                  regionId: regionId!, route: route!, userDesignation: jobRole!, routeId: routeId!.first,), context);
                              }
                            },
                          );
                        }
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
class CancelAgreement extends StatelessWidget {
  final CustomerDetailsModel customerData;
  final double totalAmount;
  String userPhone;
  String agreementType;
  List<ProductsModel>agreementList;
  final String? callType;
  String billID;

  CancelAgreement({super.key,required this.customerData,required this.totalAmount,
    required this.userPhone,required this.agreementType,required this.agreementList,this.callType,required this.billID});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
print("callType in CancelAgreement widget : $callType");
    return AspectRatio(
      aspectRatio: 1 / 1.41,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        decoration: const BoxDecoration(
          color: Colors.white, // Background color of the container
          gradient: LinearGradient(
            colors: [Colors.white, Colors.white],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0x1A000000), // Matches #0000001A
              offset: Offset(0, 0), // No horizontal or vertical offset
              blurRadius: 6, // Creates a 6px blur
              spreadRadius: 0, // No spread
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      "assets/images/agitha.png",
                      scale: 10,
                    ),
                    const SizedBox(
                      height: 2,
                    ),
                    Text(
                      "Mineral-Water",
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(
                      height: 3,
                    ),
                    Text(
                      "Inside (ICAD - Building #504 - Al Jazair St - 1)",
                      style: GoogleFonts.inter(
                        fontSize: 7,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Toll Free 800 50005",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "email: info@rivierawater.com",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    )
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Consumer<ServiceAgreementProviderForSalesMan>(
                        builder: (context32,agreementPro,child) {
                          return Text(
                            // "${agreementPro.serviceAgreementCategory} Agreement",
                            "$agreementType Agreement",
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              color: Colors.black,
                              fontWeight: FontWeight.w800,
                            ),
                          );
                        }


                    ),

                    Text(
                      "${agreementShortCode(agreementType)}$billID",
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    Text(
                      "${customerData.region}-${customerData.route}",
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      customerData.landMark,
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),

              ],
            ),
            sizedBoxHT5,
            Divider(
              color: grey9B9B.withOpacity(0.5),
            ),
            sizedBoxHT5,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        customerData.customerName,
                        style: GoogleFonts.inter(
                          fontSize: 10.2,
                          color: Colors.black,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        customerData.customerCode.trim().isNotEmpty
                            ? customerData.customerCode.trim()
                            : customerData.customerId,
                        style: GoogleFonts.inter(
                          fontSize: 8.5,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                        maxLines: 1,
                      ),
                      Text(
                        customerData.customerPhone,
                        style: GoogleFonts.inter(
                          fontSize: 8.5,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        customerData.email,
                        style: GoogleFonts.inter(
                          fontSize: 8.5,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      )
                    ],
                  ),
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Building Name  :",
                          style: GoogleFonts.inter(
                            fontSize: 8.5,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(
                          width: width*.2,
                          child: Text(
                            customerData.buildingName,
                            style: GoogleFonts.inter(
                              fontSize: 8.5,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "Building Number:${customerData.buildingNumber}",
                      style: GoogleFonts.inter(
                        fontSize: 8.5,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Floor Number    : ${customerData.floor}",
                      style: GoogleFonts.inter(
                        fontSize: 8.5,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Room Number   : ${customerData.roomNumber}",
                      style: GoogleFonts.inter(
                        fontSize: 8.5,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    if(customerData.trnNumber.isNotEmpty)

                      Text(
                        "TRN : ${customerData.trnNumber}",
                        style: const TextStyle(
                          fontSize: 9,
                          color: Colors.black,
                        ),
                      ),
                  ],
                )
              ],
            ),
            sizedBoxHT10,
            SizedBox(
              width: double.infinity,
              child:Consumer<SalesManProvider>(
                  builder: (context11, salesManPro, child) {
                    bool isLostAdjustment = callType == "LostAdjustment";
                    print("callType..........Agrement : $isLostAdjustment");
print("dnkjvnidfvind : ${salesManPro.cancelledDepositFiveGallon}");
                    List<SalesTableItem> tableItems = [];
                    // if(agreementType=="Cancel"){
                    //   if (salesManPro.cancelledDepositFiveGallon != 0) {
                    //     tableItems.add(
                    //       SalesTableItem(
                    //         itemName: 'Five Gallon',
                    //         saleType: 'Deposit',
                    //         price: customerData.fiveGallonBottle.depositPrice,
                    //         quantity: salesManPro.cancelledDepositFiveGallon,
                    //         amount:customerData.fiveGallonBottle.depositPrice* salesManPro.cancelledDepositFiveGallon,
                    //       ),
                    //     );
                    //   }
                    //   if (salesManPro.cancelledFacilityFiveGallon!= 0) {
                    //     tableItems.add(
                    //       SalesTableItem(
                    //         itemName: 'Five Gallon',
                    //         saleType: 'Facility',
                    //         price: 0,
                    //         quantity: salesManPro.cancelledFacilityFiveGallon,
                    //         amount: 0,
                    //       ),
                    //     );
                    //   }
                    //   for (var item in salesManPro.cancelledAccessoriesList) {
                    //     if(item.quantity>0||item.salesCount>0){
                    //       tableItems.add(
                    //         SalesTableItem(
                    //           itemName: item.productName,
                    //           saleType: item.plans,
                    //           price: item.plans == "Sale" ? item.price : 0,
                    //           quantity: item.quantity > 0 ? item.quantity : item.salesCount,
                    //           amount: item.plans == "Sale"
                    //               ? ((item.price * item.quantity > 0 ? item.quantity : item.salesCount).toDouble())
                    //               : 0.0,
                    //
                    //         ),
                    //       );
                    //     }
                    //   }
                    // }

                    if(agreementType == "Cancel") {
                      // Five Gallon Deposit
                      if (salesManPro.cancelledDepositFiveGallon != 0) {
                        tableItems.add(
                          SalesTableItem(
                            itemName: 'Five Gallon',
                            saleType: 'Deposit',
                            price: customerData.fiveGallonBottle.depositPrice,
                            quantity: salesManPro.cancelledDepositFiveGallon,
                            amount: customerData.fiveGallonBottle.depositPrice * salesManPro.cancelledDepositFiveGallon,
                          ),
                        );
                      }

                      // Five Gallon Facility
                      if (salesManPro.cancelledFacilityFiveGallon != 0) {
                        tableItems.add(
                          SalesTableItem(
                            itemName: 'Five Gallon',
                            saleType: 'Facility',
                            price: 0,
                            quantity: salesManPro.cancelledFacilityFiveGallon,
                            amount: 0,
                          ),
                        );
                      }
                      print("setting call type .................."+callType.toString());
                      if (callType == "LostAdjustment"||callType == "LostAgreement") {
                        print(callType);
                        print("enterlostadjustment..................");
                        for (var item in salesManPro.cancelledAccessoriesFromAgreement) {
                          tableItems.add(
                            SalesTableItem(
                              itemName: item.productName,
                              saleType: item.plans,
                              price: item.plans == "Sale" ? item.price : 0,
                              quantity: item.salesCount,
                              amount: item.plans == "Sale" ? (item.price * item.salesCount).toDouble() : 0.0,
                            ),
                          );
                        }
                      }
                      else {
                        for (var item in salesManPro.cancelledAccessoriesList) {
                          print("entercancel...............................");
                          if(item.quantity > 0 || item.salesCount > 0) {
                            tableItems.add(
                              SalesTableItem(
                                itemName: item.productName,
                                saleType: item.plans,
                                price: item.plans == "Sale" ? item.price : 0,
                                quantity: item.quantity > 0 ? item.quantity : item.salesCount,
                                amount: item.plans == "Sale"
                                    ? ((item.price * (item.quantity > 0 ? item.quantity : item.salesCount)).toDouble())
                                    : 0.0,
                              ),
                            );
                          }
                        }
                      }
                    }

                    else {

                      if (salesManPro.lostDepositFiveGallon != 0) {
                        tableItems.add(
                          SalesTableItem(
                            itemName: 'Five Gallon',
                            saleType: 'Deposit',
                            price: 0,
                            quantity: salesManPro.lostDepositFiveGallon,
                            amount: 0.0,
                          ),
                        );
                      }


                      if (salesManPro.lostFacilityFiveGallon != 0) {
                        tableItems.add(
                          SalesTableItem(
                            itemName: 'Five Gallon',
                            saleType: 'Facility',

                            price: customerData.fiveGallonBottle.depositPrice,

                            quantity: salesManPro.lostFacilityFiveGallon,
                            amount: customerData.fiveGallonBottle.depositPrice * salesManPro.lostFacilityFiveGallon,
                          ),
                        );
                      }

                      for (var item in salesManPro.lostAccessoriesList) {
                        if(item.salesCount > 0) {
                          tableItems.add(
                            SalesTableItem(
                              itemName: item.productName,
                              saleType: item.plans,
                              price: isLostAdjustment ? 0 : (item.plans == "Sale" ? 0 : item.price),
                              quantity: item.salesCount,
                              amount: isLostAdjustment ? 0.0 : (item.plans == "Sale" ? 0.0 : ((item.price * item.salesCount).toDouble())),
                            ),
                          );
                        }
                      }

                      if (isLostAdjustment) {

                        // Five Gallon (Adjusted)
                        if (salesManPro.inHandFiveGallonQty > 0) {
                          tableItems.add(
                            SalesTableItem(
                              itemName: 'Five Gallon (Adjusted)',
                              saleType: 'Facility',
                              price: 0,
                              quantity: salesManPro.inHandFiveGallonQty,
                              amount: 0.0,
                            ),
                          );
                        }

                        salesManPro.inHandProductQty.forEach((productId, qty) {
                          if (qty > 0) {
                            final product = salesManPro.cancelledAccessoriesList.firstWhere(
                                  (item) => item.productId == productId,
                              orElse: () => ProductsModel(productId: productId, productName: "", price: 0, originalPrice: 0),
                            );

                            tableItems.add(
                              SalesTableItem(
                                itemName: '${product.productName} (Adjusted)',
                                saleType: product.plans,
                                price: 0,
                                quantity: qty,
                                amount: 0.0,
                              ),
                            );
                          }
                        });
                      }
                    }

                    if (tableItems.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: DataTable(
                            columnSpacing: 20,
                            horizontalMargin: 3,
                            dataRowMinHeight: 7,
                            dataRowMaxHeight: 18,
                            headingRowColor:
                            MaterialStateColor
                                .resolveWith(
                                  (states) => whiteFFFF,
                            ),
                            dividerThickness: 1.01,
                            showBottomBorder: true,
                            headingRowHeight: 20,
                            columns: <DataColumn>[
                              DataColumn(
                                label: Text(
                                  "ITEM",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              // DataColumn(
                              //   label: Text(
                              //     "SERIAL NUMBER",
                              //     textAlign: TextAlign.center,
                              //     style: GoogleFonts.inter(
                              //       fontSize: 8,
                              //       color: Colors.black,
                              //       fontWeight: FontWeight.w600,
                              //     ),
                              //     maxLines: 1,
                              //   ),
                              // ),
                              DataColumn(
                                label: Text(
                                  "SALE TYPE",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  "PRICE",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  "QTY",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  "TOTAL",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                ),
                              ),
                            ],
                            rows: tableItems.map((item) => DataRow(
                              cells: [
                                DataCell(
                                  Text(
                                    item.itemName,
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 7.45,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                                // DataCell(
                                //   Text(
                                //    '--',
                                //     textAlign: TextAlign.center,
                                //     style: GoogleFonts.inter(
                                //       fontSize: 7,
                                //       color: Colors.black,
                                //       fontWeight: FontWeight.w500,
                                //     ),
                                //     maxLines: 1,
                                //   ),
                                // ),
                                DataCell(
                                  Text(
                                    item.saleType,
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 7,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    item.price.toString(),
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 7,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    item.quantity.toString(),
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 7,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    item.amount.toString(),
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 7,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                              ],
                            )).toList(),
                          ),
                        ),
                        sizedBoxHT5,
                        Padding(
                          padding:
                          const EdgeInsets
                              .only(right: 8),
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment
                                .end,
                            children: [
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text:
                                      "Total Amount",
                                      style: GoogleFonts
                                          .inter(
                                        fontSize:
                                        9,
                                        color: Colors
                                            .black,
                                        fontWeight:
                                        FontWeight
                                            .w600,
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                      ": ",
                                      style: GoogleFonts
                                          .inter(
                                        fontSize:
                                        9,
                                        color: Colors
                                            .black,
                                        fontWeight:
                                        FontWeight
                                            .w600,
                                      ),
                                    ),
                                    TextSpan(
                                      // text: "${tableItems.fold(0.0, (price, item) => price +item.amount).toStringAsFixed(2)} AED",
                                      text: "$totalAmount AED",
                                      style: GoogleFonts
                                          .inter(
                                        fontSize:
                                        9,
                                        color: Colors
                                            .black,
                                        fontWeight:
                                        FontWeight
                                            .w800,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        sizedBoxHT5,
                      ],
                    );
                  }
              ),
            ),
            sizedBoxHT10,
            Row(
              children: [
                Expanded(
                  child: Consumer<SalesExecutiveProvider>(
                      builder: (context12,provider,child) {
                        return RichText(
                          textAlign: TextAlign.start,
                          text: TextSpan(
                            style: GoogleFonts.inter(
                              fontSize: 7,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                            children: [
                              TextSpan(
                                text: "This is agreed between both parties mentioned here under on the ",
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                  fontSize: 8,
                                ),
                              ),
                              TextSpan(
                                text: "Date of ${outputDateFormat.format(DateTime.now())}",
                                // text: "Date of ${provider.outputDateFormat.format(customerData.createdAt!)}",
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 8,
                                ),
                              ),
                              TextSpan(
                                text:
                                " Riviere Mineral Water desalination & filling factory shall be called first party and ",
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                  fontSize: 8,
                                ),
                              ),
                              TextSpan(
                                text:
                                customerData.customerName,
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 8,
                                ),
                              ),
                              TextSpan(
                                text:
                                " Shall be called as second party.",
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                  fontSize: 8,
                                ),
                              ),

                            ],
                          ),
                          softWrap: true,
                          overflow: TextOverflow.visible,
                        );
                      }
                  ),
                ),
              ],
            ),
            sizedBoxHT15,
            Container(
              width: double.infinity,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.white, // Background color of the container
                  border: Border.all(color: grey9B9B.withOpacity(0.3))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Customer signed and verified details through  OTP",
                    style: GoogleFonts.inter(
                      fontSize: 9,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      // "Sales Executive Name   : ${customerData.addedByName}",
                      "Area Salesman Mob No : $userPhone  ",
                      style: GoogleFonts.inter(
                        fontSize: 6.69,
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Service Day : ${customerData.serviceDay} ",
                      style: GoogleFonts.inter(
                        fontSize: 6,
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


class CustomIconButton extends StatelessWidget {
  final double? size;
  final int index;
  final IconData icon;
  final VoidCallback onTap;
  const CustomIconButton(
      {super.key,
        this.size,
        required this.icon,
        required this.onTap,
        required this.index});

  @override
  Widget build(BuildContext context) {
    ServiceAgreementProviderForSE provider=Provider.of<ServiceAgreementProviderForSE>(context,listen: false);
    SalesManProvider salesManProvider=Provider.of<SalesManProvider>(context,listen: false);
    final selectedIndex = salesManProvider.agreementSelectionIndex;
    final isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: size ?? 50,
        width: size ?? 50,
        decoration: BoxDecoration(
          border: Border.all(
              color: !isSelected
                  ? grey
                  : const Color.fromARGB(122, 158, 158, 158)),
          borderRadius: BorderRadius.circular(100),
          color: !isSelected ? whiteFFFF : whiteF4F4,
          boxShadow: [
            !isSelected
                ? const BoxShadow(
              color: Colors.grey,
              offset: Offset(0, 0),
              blurRadius: 4,
              spreadRadius: 0,
            )
                : const BoxShadow(
              color: whiteF4F4,
              offset: Offset(0, 0),
              blurRadius: 4,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Icon(
          icon,
          color: !isSelected ? black0000 : const Color.fromARGB(104, 0, 0, 0),
        ),
      ),
    );
  }

}

String agreementShortCode(String agreementType) {
  print(agreementType);
  switch (agreementType.toUpperCase()) {
    case "CANCEL":
      return "Cl";
    case "LOST":
      return "Lt";
    default:
      return agreementType; // fallback if needed
  }
}


