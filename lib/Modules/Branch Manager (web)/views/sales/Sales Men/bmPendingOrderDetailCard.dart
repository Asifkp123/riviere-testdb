import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/salesDetailsForShareToDriver.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/updateDeliveryTimeButton.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Widgets/AlertBoxes/alertBox_Approved.dart';
import '../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../Sales Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart';
import '../../../../SalesManager/modelsScreen/percentage_Model.dart';
import '../../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../../Salesman/models/SalesManPhoneOrderModel.dart';
import '../../../screens/sales/BmView_SalesDetailsScreen.dart';
import 'Widgets/BMCustomCardWidget.dart';


class BMPendingOrderDetailCard extends StatelessWidget {
  EnquiryModel items;
  final List<String>? ordersCount;
  final String? customerName;
  final bool isFromSalesmanRoute;
  String addedById;
  String addedByName;
  String addedByPhone;
  String userJobRole;
  String from;
  BMPendingOrderDetailCard({super.key, this.ordersCount,this.customerName,this.isFromSalesmanRoute = false,
    required this.items,required this.addedById,required this.addedByName,required this.addedByPhone,required this.userJobRole,required this.from});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    SalesExecutiveProvider salesExecutivePro=Provider.of<SalesExecutiveProvider>(context,listen: false);
    return Consumer2<SalesManProvider,SalesmenHomescreenProvider>(
        builder: (context12,salesmanPro,salesmanHomePro,child) {
          return InkWell(
            onTap: () => runOnce(()async {
              log("Reach Line No 1: From where sales details called: $from");

              if (salesmanPro.customerDetailsLoading) {
                log("Reach Line No 2: Customer details loading");
                showCustomSnackBar(context);
                return;
              }
              log("Reach Line No 3: Setting customer details loader");
              salesmanPro.customerDetailsLoader(true);
              salesmanPro.toggleDismiss();

              try {
                log("Reach Line No 4: Switch statement - Status: ${salesmanHomePro.selectedStatusCategory}");
                switch (salesmanHomePro.selectedStatusCategory) {
                  case "Pending":
                    log("Reach Line No 5: Case Pending");
                    salesmanPro.toggleDismiss();
                    log("Reach Line No 5.1: Case Pending");
                    salesmanPro.clearSaleDetailsControllers(null);
                    log("Reach Line No 5.2: Case Pending");
                    salesmanPro.clearExtraAgreementControllers();
                    log("Reach Line No 5.3: Case Pending");
                    salesmanPro.clearReturnControllers();
                    log("Reach Line No 5.4: Case Pending");
                    salesmanPro.clearLostControllers();
                    log("Reach Line No 5.5: Case Pending");
                    salesmanPro.clearCancelAgreement();
                    log("Reach Line No 5.6: Case Pending");
                    salesmanPro.notifyAgreementPdf(false);
                    log("Reach Line No 6: Fetching customer details");
                    var customerDetailsModel = await salesmanPro.getCustomerDetails(items.customerId);
                    if (customerDetailsModel != null) {
                      log("Reach Line No 7: Customer details found");
                      bool isDeliveryToday = salesmanPro.isDeliveryToday(salesmanPro.dateController.text);
                      if (isDeliveryToday) {
                        log("Reach Line No 8: Delivery is today");
                        // salesmanPro.checkStockAvailable(customerDetailsModel.routeId);
                        salesExecutivePro.clearQrControllers();
                        salesExecutivePro.clearCouponQRVariables();
                        // await salesmanPro.fetchAndApplyApprovedPetBottlePrices(customerDetailsModel.customerId);
                        salesmanPro.showOtherProducts(customerDetailsModel);
                        salesmanPro.salesDetailsGrandTotalSum(customerDetailsModel);
                        salesmanPro.notifySalesShowCount(customerDetailsModel);
                        log("Reach Line No 9: Checking from parameter - $from");
                        if(from!='salesman'&&from!='driver')  {
                          log("Reach Line No 10: Navigating to sales details screen");
                          callNext(
                            BMViewSalesDetailsScreen(
                              customerData: customerDetailsModel,
                              addedByPhone: addedByPhone,
                              addedById: addedById,
                              addedByName: addedByName, fromWhere: 'SALES', phoneOrderId: '', userDesignation: '', fromShiftLocation: '',
                            ),
                            context,
                          );
                        }
                      } else {
                        log("Reach Line No 11: Delivery not today");
                        // showSnackbar(context, "Sales not allowed today");
                        print("✘ Sale not allowed today");
                      }

                    }
                    else {
                      log("Reach Line No 12: Customer details not found");
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Customer details not found')),
                      );
                    }
                    break;
                  case "Completed":
                    log("Reach Line No 13: Case Completed");
                    await salesmanPro.fetchSalesCompletedDetails(context, items.customerId, addedByPhone, addedById, addedByName,'SALE',"branchManager");
                    break;
                  case "Cancelled":
                    log("Reach Line No 14: Case Cancelled");
                    await salesmanPro.fetchCustomerAndCancelledDetails(context, items.customerId, addedByPhone, addedById, addedByName,userJobRole,"branchManager");
                    break;
                  default:
                    log("Reach Line No 15: Default case");
                    break;
                }
              } finally {
                log("Reach Line No 16: Finally block - resetting loader");
                salesmanPro.customerDetailsLoader(false); // Ensure loader resets
              }
            }),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: whiteFFFF,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Left Section: Customer Category
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              CupertinoIcons.person,
                              color: blue3F9D,
                              size: 13,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                              child: Text_Widget(
                                text: items.customerCategory,
                                fontSize: font11,
                                color: blue3F9D,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Right Section: Icons Row
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [

                            if (items.recentlyAdded == "YES")
                              const Icon(
                                Icons.circle,
                                size: 13.5,
                                color: greenCF08,
                              ),
                            if (items.dndStatus == "YES")
                              const Icon(
                                Icons.remove_circle,
                                size: 13.5,
                                color: red30000,
                              ),

                            if (items.vacationStatus == "YES")
                              CircleAvatar(
                                radius: 6,
                                backgroundColor: yellowD200,
                                child: Center(
                                  child: Image.asset(
                                    'assets/icons/markVacation_Img.png',
                                    color: whiteFFFF,
                                    fit: BoxFit.cover,
                                    scale: 6,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),

                      Row(
                        children: [
                          const Icon(
                            Icons.corporate_fare_outlined,
                            color: black0000,
                            size: 24,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: SizedBox(
                              width: width*.28,
                              child: Text_Widget(
                                text: items.buildingName,
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ),
                          )
                        ],
                      ),

                  BMCustomerCardWidget(items: items,)
                ],
              ),
            ),
          );
        }
    );
  }
}

class PendingOrderDetailForDriver extends StatelessWidget {
  EnquiryModel items;
  final List<String>? ordersCount;
  final String? customerName;
  final bool isFromSalesmanRoute;
  String addedById;
  String addedByName;
  String addedByPhone;
  String userJobRole;
  String userDesignation;
  PendingOrderDetailForDriver({super.key, this.ordersCount,this.customerName,this.isFromSalesmanRoute = false,
    required this.items,required this.addedById,required this.addedByName,required this.addedByPhone,required this.userJobRole,required this.userDesignation});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    SalesExecutiveProvider salesExecutivePro=Provider.of<SalesExecutiveProvider>(context,listen: false);
    return Consumer<SalesManProvider>(
        builder: (context12,salesmanPro,child) {
          return InkWell(
            onTap: () async {
              SalesmenHomescreenProvider salesmanHomePro=Provider.of<SalesmenHomescreenProvider>(context,listen: false);
              DriverProvider driverPro=Provider.of<DriverProvider>(context,listen: false);
              if (salesmanPro.customerDetailsLoading) {
                showCustomSnackBar(context);
                return;
              }
              salesmanPro.customerDetailsLoader(true);
              salesmanPro.toggleDismiss();

              try {
                switch (driverPro.currentTabAssigned) {
                  case "Pending":
                    salesmanPro.toggleDismiss();
                    final prefs = await SharedPreferences.getInstance();
                    // List<String>? staffRouteId = prefs.getStringList('routeId');
                    salesmanPro.clearSaleDetailsControllers(null);
                    salesmanPro.clearExtraAgreementControllers();
                    salesmanPro.clearReturnControllers();
                    salesmanPro.clearLostControllers();
                    salesmanPro.clearCancelAgreement();
                    salesmanPro.notifyAgreementPdf(false);
                    var customerDetailsModel = await salesmanPro.getCustomerDetails(items.customerId);
                    if (customerDetailsModel != null) {
                      // salesmanPro.checkStockAvailable(customerDetailsModel!.route);
                      salesExecutivePro.clearCouponQRVariables();
                      salesExecutivePro.clearQrControllers();
                      // await salesmanPro.fetchAndApplyApprovedPetBottlePrices(customerDetailsModel.customerId);
                      salesmanPro.showOtherProducts(customerDetailsModel);
                      salesmanPro.salesDetailsGrandTotalSum(customerDetailsModel);
                      salesmanPro.notifySalesShowCount(customerDetailsModel);
                      if(prefs.getString('job_role')!='Sales Manager'){
                        callNext(
                          BMViewSalesDetailsScreen(
                            customerData: customerDetailsModel,
                            addedByPhone: addedByPhone,
                            addedById: addedById,
                            addedByName: addedByName, fromWhere: 'DRIVER', phoneOrderId: '', userDesignation: userDesignation, fromShiftLocation: '',
                          ),
                          context,
                        );
                      }

                    }
                    else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Customer details not found')),
                      );
                    }
                    break;
                  case "Completed":
                    await salesmanPro.fetchSalesCompletedDetails(context, items.customerId, addedByPhone, addedById, addedByName,'SALE',"");
                    break;
                  case "Cancelled":
                    await salesmanPro.fetchCustomerAndCancelledDetails(context, items.customerId, addedByPhone, addedById, addedByName,userJobRole,"branchManager");
                    break;
                  default:
                    break;
                }
              } catch (error) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Error: ${error.toString()}')),
                );
              } finally {
                salesmanPro.customerDetailsLoader(false); // Ensure loader resets
              }
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: whiteFFFF,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Left Section: Customer Category
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              CupertinoIcons.person,
                              color: blue3F9D,
                              size: 13,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                              child: Text_Widget(
                                text: items.customerCategory,
                                fontSize: font11,
                                color: blue3F9D,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Right Section: Icons Row
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            if (items.recentlyAdded == "YES")
                              const Icon(
                                Icons.circle,
                                size: 13.5,
                                color: greenCF08,
                              ),
                            if (items.dndStatus == "YES")
                              const Icon(
                                Icons.remove_circle,
                                size: 13.5,
                                color: red30000,
                              ),
                            if (items.vacationStatus == "YES")
                              CircleAvatar(
                                radius: 6,
                                backgroundColor: yellowD200,
                                child: Center(
                                  child: Image.asset(
                                    'assets/icons/markVacation_Img.png',
                                    color: whiteFFFF,
                                    fit: BoxFit.cover,
                                    scale: 6,
                                  ),
                                ),
                              ),

                          ],
                        ),
                      ),
                    ],
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.corporate_fare_outlined,
                            color: black0000,
                            size: 24,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: SizedBox(
                              width: width*.76,
                              child: Text_Widget(
                                text: items.buildingName,
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ),
                          )
                        ],
                      ),

                    ],
                  ),
                  CustomerCardWidget(items: items,
                  )
                ],
              ),
            ),
          );
        }
    );
  }
}

// pending list for phone order
class BMPendingOrderDetailCard_PhoneOrder extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String userDesignation;
  SalesManPhoneOrderModel customerData;
  BMPendingOrderDetailCard_PhoneOrder(
      {super.key,
        this.ordersCount,
        this.customerName,
        this.isFromSalesmanRoute = false,
        required this.addedById,required this.addedByName,required this.addedByPhone,required this.userDesignation,required this.customerData
      });
  final List<String>? ordersCount;
  final String? customerName;
  final bool isFromSalesmanRoute;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    SalesExecutiveProvider salesExecutivePro=Provider.of<SalesExecutiveProvider>(context,listen: false);
    return Consumer2<SalesManProvider,SalesmenHomescreenProvider>(
        builder: (context12,salesmanPro,salesmanHomePro,child) {
          return InkWell(
            onTap: () async {
              if (salesmanPro.customerDetailsLoading) {
                showCustomSnackBar(context);
                return;
              }
              salesmanPro.toggleDismiss();
              salesmanPro.clearSaleDetailsControllers(null);
              salesmanPro.clearExtraAgreementControllers();
              salesmanPro.clearReturnControllers();
              salesmanPro.clearLostControllers();
              salesmanPro.clearCancelAgreement();
              salesmanPro.notifyAgreementPdf(false);
              var customerDetailsModel = await salesmanPro.getCustomerDetails(customerData.customerId,);
              if (customerDetailsModel != null) {
                final prefs = await SharedPreferences.getInstance();
                List<String>? staffRouteId = prefs.getStringList('routeId');
                // salesmanPro.checkStockAvailable(staffRouteId!.first);
                salesExecutivePro.clearCouponQRVariables();
                salesExecutivePro.clearQrControllers();
                salesmanPro.fetchPetBottlesAndTissue();
                await salesmanPro.fetchPhoneOrderProducts(customerData.phoneOrderId);
                // await salesmanPro.fetchAndApplyApprovedPetBottlePrices(customerData.customerId);
                salesmanPro.showOtherProducts(customerDetailsModel);
                salesmanPro.salesDetailsGrandTotalSum(customerDetailsModel);
                salesmanPro.notifySalesShowCount(customerDetailsModel);


                callNext(BMViewSalesDetailsScreen(
                  customerData: customerDetailsModel,
                  addedByPhone: addedByPhone,
                  addedById: addedById,
                  addedByName: addedByName, fromWhere: 'PHONE_ORDER', phoneOrderId: customerData.phoneOrderId, userDesignation: userDesignation, fromShiftLocation: '',), context,
                );
              }
              else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Customer details not found')),
                );
              }
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: whiteFFFF,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        //  constraints: BoxConstraints(maxWidth: width/1.8,),
                        decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              CupertinoIcons.person,
                              color: blue3F9D,
                              size: 12,
                            ),
                            Padding(
                              padding:
                              const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                              child: Text_Widget(
                                text: customerData.customerCategory,
                                fontSize: font10,
                                color: blue3F9D,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Spacer(),
                      customerData.deliveryTime.isNotEmpty?
                      EditDeliveryTimeButton(deliveryTime: customerData.deliveryTime, customerId: customerData.customerId, phoneOrderId: customerData.phoneOrderId,)
                          : UpdateDeliveryTimeButton(deliveryTime: customerData.deliveryTime, customerId: customerData.customerId, phoneOrderId: customerData.phoneOrderId)

                      // else
                      // EditDeliveryTimeButton()
                      //     : UpdateDeliveryTimeButton()

                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.corporate_fare_outlined,
                            color: black0000,
                            size: 24,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: SizedBox(
                              width: width*.65,
                              child: Text_Widget(
                                text: customerData.buildingName,
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ),
                          )
                        ],
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            if (customerData.dndStatus == "YES")
                              const Icon(
                                Icons.remove_circle,
                                size: 13.5,
                                color: red30000,
                              ),

                            if (customerData.customerStatus == "VACATION")
                              CircleAvatar(
                                radius: 6,
                                backgroundColor: yellowD200,
                                child: Center(
                                  child: Image.asset(
                                    'assets/icons/markVacation_Img.png',
                                    color: whiteFFFF,
                                    fit: BoxFit.cover,
                                    scale: 6,
                                  ),
                                ),
                              ),

                          ],
                        ),
                      ),
                    ],
                  ),
                  CustomerCardWidget(
                    items: EnquiryModel.fromSalesManPhoneOrder(customerData),
                    fromPhoneOrder: true,
                    // customereName: customerName,
                  ),
                  sizedBoxHT5,
                  Align(
                      alignment:Alignment.topLeft,child:
                  customerData.urgentOrder == "Yes"?
                  Text_Widget(
                    text: "Very urgent",
                    fontSize: font14,
                    fontweight: wt500,
                    color: Colors.red,
                  ):const SizedBox.shrink()
                  ),
                  if (customerData.paymentMode.trim().toUpperCase().contains("BANK TRANSFER") ||
                      customerData.paymentMode.trim().toUpperCase().contains("PAYMENT LINK") ||
                      customerData.paymentMode.trim().toUpperCase().contains("PAYMENT_LINK"))
                    Column(
                      children: [
                        sizedBoxHT5,
                        Align(
                            alignment: Alignment.topLeft,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: customerData.paymentMode.trim().toUpperCase().contains("PAYMENT LINK") ||
                                          customerData.paymentMode.trim().toUpperCase().contains("PAYMENT_LINK")
                                      ? "Payment Link Status"
                                      : "Bank Transfer Status",
                                  fontSize: font14,
                                  fontweight: wt500,
                                  color: Colors.black,
                                ),
                                Text_Widget(
                                  text: " : ",
                                  fontSize: font14,
                                  fontweight: wt500,
                                  color: Colors.black,
                                ),
                                SizedBox(
                                  width: 140,
                                  child: Text_Widget(
                                    text: customerData.bankTransferStatus.isNotEmpty 
                                        ? customerData.bankTransferStatus 
                                        : "PENDING",
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: customerData.bankTransferStatus.toUpperCase() == "APPROVED"
                                        ? Colors.green
                                        : customerData.bankTransferStatus.toUpperCase() == "REJECTED"
                                            ? Colors.red
                                            : Colors.orange,
                                  ),
                                ),
                              ],
                            )),
                        if (customerData.referenceCode.isNotEmpty) ...[
                          sizedBoxHT5,
                          Align(
                              alignment: Alignment.topLeft,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Reference Code",
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: Colors.black,
                                  ),
                                  Text_Widget(
                                    text: " : ",
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: Colors.black,
                                  ),
                                  Expanded(
                                    child: Text_Widget(
                                      text: customerData.referenceCode,
                                      fontSize: font14,
                                      fontweight: wt500,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              )),
                        ],
                      ],
                    ),
                ],
              ),
            ),
          );
        }
    );
  }
}

// another 2 list ..........

class CompleteOrderDetailCard extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  CompleteOrderDetailCard(
      {super.key,
        this.ordersCount,
        this.customerName,
        this.isFromSalesmanRoute = false,required this.addedById,required this.addedByName,required this.addedByPhone});
  final List<String>? ordersCount;
  final String? customerName;
  final bool isFromSalesmanRoute;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                //  constraints: BoxConstraints(maxWidth: width/1.8,),
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(
                      CupertinoIcons.person,
                      color: blue3F9D,
                      size: 13,
                    ),
                    Padding(
                      padding:
                      const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                      child: Text_Widget(
                        text: 'Residence Customer',
                        fontSize: font11,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Stack(
                      children: [
                        SizedBox(
                          width: 30,
                          child: Icon(
                            Icons.circle,
                            size: 14,
                            color: greenCF08,
                          ),
                        ),
                        Positioned(
                          right: 0,
                          child: Icon(
                            Icons.remove_circle,
                            size: 14,
                            color: red30000,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.corporate_fare_outlined,
                    color: black0000,
                    size: 24,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text_Widget(
                      text: 'Demo Building Name',
                      fontSize: font14,
                      fontweight: wt500,
                    ),
                  )
                ],
              ),

            ],
          ),
          CustomerCardWidget(
            // customereName: customerName,
          )
        ],
      ),
    );
  }
}


class CancelOrderDetailCard extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  CancelOrderDetailCard(
      {super.key,
        this.ordersCount,
        this.customerName,
        this.isFromSalesmanRoute = false,required this.addedById,required this.addedByName,required this.addedByPhone});
  final List<String>? ordersCount;
  final String? customerName;
  final bool isFromSalesmanRoute;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {

                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  //  constraints: BoxConstraints(maxWidth: width/1.8,),
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        CupertinoIcons.person,
                        color: blue3F9D,
                        size: 13,
                      ),
                      Padding(
                        padding:
                        const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                        child: Text_Widget(
                          text: 'Residence Customer',
                          fontSize: font11,
                          color: blue3F9D,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Stack(
                      children: [
                        SizedBox(
                          width: 30,
                          child: Icon(
                            Icons.circle,
                            size: 14,
                            color: greenCF08,
                          ),
                        ),
                        Positioned(
                          right: 0,
                          child: Icon(
                            Icons.remove_circle,
                            size: 14,
                            color: red30000,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Spacer(),
              // if (isFromSalesmanRoute)
              //   Container(
              //     padding: EdgeInsets.symmetric(horizontal: 7),
              //     height: 30,
              //     decoration: BoxDecoration(
              //         color: blueF3FF, borderRadius: BorderRadius.circular(13)),
              //     child: Row(
              //       children: [
              //         Image.asset("assets/icons/updateTimeIcon.png"),
              //         sizedBoxWT5,
              //         Center(
              //           child: Text_Widget(
              //             text: "12.30",
              //             fontSize: 10,
              //             fontweight: FontWeight.w400,
              //           ),
              //         )
              //       ],
              //     ),
              //   )
              // else
              //   Consumer<SalesmenHomescreenController>(
              //     builder: (context, ref, child) {
              //       return ref.isUpdateDeliveryTime == true &&
              //               customerName == 'Customer Name 1'
              //           ? EditDeliveryTimeButton()
              //           : UpdateDeliveryTimeButton();
              //     },
              //   ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.corporate_fare_outlined,
                    color: black0000,
                    size: 24,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text_Widget(
                      text: 'Demo Building Name',
                      fontSize: font14,
                      fontweight: wt500,
                    ),
                  )
                ],
              ),

            ],
          ),
          CustomerCardWidget(
            // customereName: customerName,
          )
        ],
      ),
    );
  }
}


class BMPendingOrderDetailCardAdmin extends StatelessWidget {
  CustomerModel items;
  final List<String>? ordersCount;
  final String? customerName;
  final bool isFromSalesmanRoute;
  String addedById;
  String addedByName;
  String addedByPhone;
  String userJobRole;
  String from;
  BMPendingOrderDetailCardAdmin({super.key, this.ordersCount,this.customerName,this.isFromSalesmanRoute = false,
    required this.items,required this.addedById,required this.addedByName,required this.addedByPhone,required this.userJobRole,required this.from});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    SalesExecutiveProvider salesExecutivePro=Provider.of<SalesExecutiveProvider>(context,listen: false);
    return Consumer2<SalesManProvider,SalesmenHomescreenProvider>(
        builder: (context12,salesmanPro,salesmanHomePro,child) {
          return InkWell(
            onTap: () async {

              if (salesmanPro.customerDetailsLoading) {
                showCustomSnackBar(context);
                return;
              }
              salesmanPro.customerDetailsLoader(true);
              salesmanPro.toggleDismiss();

              try {
                switch (salesmanHomePro.selectedStatusCategory) {
                  case "Pending":
                    salesmanPro.toggleDismiss();
                    salesmanPro.clearSaleDetailsControllers(null);
                    salesmanPro.clearExtraAgreementControllers();
                    salesmanPro.clearReturnControllers();
                    salesmanPro.clearLostControllers();
                    salesmanPro.clearCancelAgreement();
                    salesmanPro.notifyAgreementPdf(false);
                    var customerDetailsModel = await salesmanPro.getCustomerDetails(items.customerId);
                    if (customerDetailsModel != null) {
                      // salesmanPro.checkStockAvailable(customerDetailsModel.routeId);
                      salesExecutivePro.clearCouponQRVariables();
                      salesExecutivePro.clearQrControllers();
                      // await salesmanPro.fetchAndApplyApprovedPetBottlePrices(items.customerId);
                      salesmanPro.showOtherProducts(customerDetailsModel);
                      salesmanPro.salesDetailsGrandTotalSum(customerDetailsModel);
                      salesmanPro.notifySalesShowCount(customerDetailsModel);
                      if(from!='salesman'&&from!='driver')  {
                        callNext(
                          BMViewSalesDetailsScreen(
                            customerData: customerDetailsModel,
                            addedByPhone: addedByPhone,
                            addedById: addedById,
                            addedByName: addedByName, fromWhere: 'SALES', phoneOrderId: '', userDesignation: userJobRole, fromShiftLocation: '',
                          ),
                          context,
                        );
                      }}
                    else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Customer details not found')),
                      );
                    }
                    break;
                  case "Completed":
                    await salesmanPro.fetchSalesCompletedDetails(context, items.customerId, addedByPhone, addedById, addedByName,'SALE',"branchManager");
                    break;
                  case "Cancelled":
                    await salesmanPro.fetchCustomerAndCancelledDetails(context, items.customerId, addedByPhone, addedById, addedByName,userJobRole,"branchManager");
                    break;
                  default:
                    break;
                }
              } finally {
                salesmanPro.customerDetailsLoader(false); // Ensure loader resets
              }
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: whiteFFFF,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Left Section: Customer Category
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              CupertinoIcons.person,
                              color: blue3F9D,
                              size: 13,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                              child: Text_Widget(
                                text: items.customerCategory,
                                fontSize: font11,
                                color: blue3F9D,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Right Section: Icons Row
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [

                            if (items.recentlyAdded == "YES")
                              const Icon(
                                Icons.circle,
                                size: 13.5,
                                color: greenCF08,
                              ),
                            if (items.dndStatus == "YES")
                              const Icon(
                                Icons.remove_circle,
                                size: 13.5,
                                color: red30000,
                              ),

                            // if (items.s == "YES")
                            //   CircleAvatar(
                            //     radius: 6,
                            //     backgroundColor: yellowD200,
                            //     child: Center(
                            //       child: Image.asset(
                            //         'assets/icons/markVacation_Img.png',
                            //         color: whiteFFFF,
                            //         fit: BoxFit.cover,
                            //         scale: 6,
                            //       ),
                            //     ),
                            //   ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.corporate_fare_outlined,
                            color: black0000,
                            size: 24,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 8,right: 10),
                            child: SizedBox(
                              width: width * 0.35,
                              child: Text_Widget(
                                text: items.buildingName,
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  CustomerCardWidgetAdmin(items: items,
                  )
                ],
              ),
            ),
          );
        }
    );
  }
}
