import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/view/widget/salesDetailsContainer_Widget.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButtonWithIcon_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../Sales Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart';
import '../../../controllers/salesManProvider.dart';
import '../../../models/SalesManPhoneOrderModel.dart';
import '../../../models/salesDetailsModel.dart';

class CancelSalesDetailsScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  CancelSalesDetailsScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    final salesDetailsProvider =
        Provider.of<SalesmenHomescreenProvider>(context);
    SalesExecutiveProvider salesExecutivePro=Provider.of<SalesExecutiveProvider>(context,listen: false);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Canceled',
        fontSize: font16,
        fontWeight: wt600,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          child: Column(
            children: [
              SalesDetailsContainer_Widget(customerData: CustomerDetailsModel.dummy(),addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,),
              sizedBoxHT5,
              Container(
                margin: EdgeInsets.only(top: 16),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sizedBoxHT3,
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Cancel Reason',
                          color: Colors.black,
                          fontSize: font15,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Text_Widget(
                      text: 'Customer on vacation',
                      fontSize: font13,
                      color: Colors.red,
                    ),
                  ],
                ),
              ),
              // sizedBoxHT5,
              Container(
                margin: EdgeInsets.only(top: 16),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sizedBoxHT3,
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Time',
                          color: Colors.black,
                          fontSize: font13,
                          fontweight: wt500,
                        ),
                        Spacer(),
                        Text_Widget(
                          text: '10:00 Am',
                          color: Colors.black,
                          fontSize: font13,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // sizedBoxHT20,
              // PrimaryButtonWithIcon_Widget(
              //     text: 'Scan Barcode and Redeem',
              //     image: 'assets/icons/barcodeAndRedeem_Icon.png',
              //     iconColor: blue3F9D,
              //     textColor: blue3F9D,
              //     backgroundColor: blueF3FF,
              //     fontSize: font12,
              //     fontweight: wt400,
              //     width: width / 1.1,
              //     onPressed: () {}),
              // sizedBoxHT20,
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     SecondaryButton_Widget(
              //         width: width / 2.2, text: 'Cancel', onPressed: () {}),
              //     PrimaryButton_Widget(
              //         text: 'Submit',
              //         width: width / 2.2,
              //         onPressed: () {
              //           showConfirmationDialog(context);
              //         }),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

class CancelSalesDetailsScreenForBuilding extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String loginJobRole;
  final CustomerDetailsModel customerData;
  final CancelledModel cancelledData;
  CancelSalesDetailsScreenForBuilding({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,
    required this.customerData,required this.cancelledData,required this.loginJobRole});

  @override
  Widget build(BuildContext context) {
    SalesExecutiveProvider salesExecutivePro=Provider.of<SalesExecutiveProvider>(context,listen: false);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Cancelled',
        fontSize: font16,
        fontWeight: wt600,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          child: Column(
            children: [
              SalesDetailsContainer_Widget(customerData: customerData,addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,),
              sizedBoxHT5,
              Container(
                margin: const EdgeInsets.only(top: 16),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sizedBoxHT3,
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Cancel Reason',
                          color: Colors.black,
                          fontSize: font15,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Text_Widget(
                      text: cancelledData.cancelReason,
                      fontSize: font13,
                      color: Colors.red,
                    ),
                    sizedBoxHT5,
                    Align(
                      alignment: FractionalOffset.centerRight,
                      child: Text_Widget(
                        text: outputDateTimeFormat.format(cancelledData.cancelDate),
                        color: Colors.black87,
                        fontSize: font12,
                        fontweight: wt400,
                      ),
                    ),
                  ],
                ),
              ),
              // sizedBoxHT5,
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      /// commented yasar
      // floatingActionButton: Consumer2<SalesManProvider,SalesmenHomescreenProvider>(
      //     builder: (context12,salesmanPro,salesmanHomePro,child) {
      //       return loginJobRole!="Sales Manager"?
      //         Container(
      //         height: 45,
      //         width: width,
      //         margin: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
      //         decoration: BoxDecoration(
      //           borderRadius:BorderRadius.circular(25),
      //           boxShadow: [
      //             BoxShadow(
      //               color: Colors.black.withOpacity(0.2),
      //               spreadRadius: 1,
      //               blurRadius: 3,
      //               offset: const Offset(0, 1),
      //             ),
      //           ],
      //         ),
      //         child: ElevatedButton(
      //           onPressed: () async {
      //             salesmanPro.toggleDismiss();
      //             salesmanPro.clearExtraAgreementControllers();
      //             salesmanPro.clearReturnControllers();
      //             salesmanPro.clearLostControllers();
      //             salesmanPro.clearCancelAgreement();
      //             salesmanPro.clearSaleDetailsControllers();
      //             salesmanPro.notifyAgreementPdf(false);
      //             var customerDetailsModel = await salesmanPro.getCustomerDetails(customerData.customerId);
      //             if (customerDetailsModel != null) {
      //               final prefs = await SharedPreferences.getInstance();
      //               List<String>? staffRouteId = prefs.getStringList('routeId');
      //               salesmanPro.checkStockAvailable(staffRouteId!.first);
      //               salesExecutivePro.clearQrControllers();
      //               salesmanPro.showOtherProducts(customerDetailsModel);
      //               salesmanPro.salesDetailsGrandTotalSum(customerDetailsModel);
      //               salesmanPro.notifySalesShowCount(customerDetailsModel);
      //               // print("pssssssssssssssssss : "+from);
      //               // if(from!='salesman'&&from!='driver')  {
      //                 callNext(
      //                   SalesDetailsScreen(
      //                     customerData: customerDetailsModel,
      //                     addedByPhone: addedByPhone,
      //                     addedById: addedById,
      //                     addedByName: addedByName, fromWhere: 'SALES', phoneOrderId: '', userDesignation: '',
      //                   ),
      //                   context,
      //                 );
      //               }
      //             else {
      //               ScaffoldMessenger.of(context).showSnackBar(
      //                 const SnackBar(content: Text('Customer details not found')),
      //               );
      //             }
      //
      //           },
      //           style: ElevatedButton.styleFrom(
      //             side: BorderSide(color: violet3F9D),
      //             backgroundColor: Colors.white,
      //             foregroundColor: Colors.white,
      //             padding: const EdgeInsets.symmetric(vertical: 8),
      //             shape: RoundedRectangleBorder(
      //               borderRadius: BorderRadius.circular(20),
      //             ),
      //             elevation: 0,
      //           ),
      //           child: const Text(
      //             'Sale Again',
      //             style: TextStyle(
      //               fontSize: 16,
      //               color: violet3F9D,
      //               fontFamily: "Poppins",
      //               fontWeight: FontWeight.w600,
      //             ),
      //           ),
      //         ),
      //       ):const SizedBox.shrink();
      //     }
      // ) ,

    );
  }
}

class CancelSalesDetailsScreenForPhoneOrder extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  CustomerDetailsModel customerData;
  String cancelReason;
  DateTime addedDate;
  CancelSalesDetailsScreenForPhoneOrder({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.customerData,required this.cancelReason,required this.addedDate,});

  @override
  Widget build(BuildContext context) {
    final salesDetailsProvider =
        Provider.of<SalesmenHomescreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Cancelled',
        fontSize: font16,
        fontWeight: wt600,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          child: Column(
            children: [

              SalesDetailsContainer_Widget(customerData:customerData,addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,),
              sizedBoxHT5,
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    sizedBoxHT8,
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Orders',
                          fontSize: font16,
                          fontweight: wt500,
                          color: Colors.black,
                        )
                      ],
                    ),
                    const SizedBox(height: 8),
                    Consumer<SalesManProvider>(
                        builder: (context34,salesmanPro,child) {
                        return ListView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: salesmanPro.phoneOrderProductsList.length,
                          itemBuilder: (context, index) {
                            final product = salesmanPro.phoneOrderProductsList[index];
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded( // Prevent overflow
                                    flex: 2,
                                    child: Text_Widget(
                                      text: '${product.name} (${product.quantity} item${product.quantity > 1 ? 's' : ''})',
                                      fontSize: font13,
                                      fontweight: wt500,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Text_Widget(
                                    text: '${product.totalPrice.toStringAsFixed(2)} AED',
                                    fontSize: font13,
                                    fontweight: wt500,
                                    color: Colors.black,
                                    textAlign: TextAlign.right,
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      }
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 16),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sizedBoxHT3,
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Cancel Reason',
                          color: Colors.black,
                          fontSize: font15,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Text_Widget(
                      text: cancelReason,
                      fontSize: font13,
                      color: Colors.red,
                    ),
                  ],
                ),
              ),
              // sizedBoxHT5,
              Container(
                margin: EdgeInsets.only(top: 16),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sizedBoxHT3,
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Time',
                          color: Colors.black,
                          fontSize: font13,
                          fontweight: wt500,
                        ),
                        const Spacer(),
                        Text_Widget(
                          text: outputTimeFormat.format(addedDate),
                          color: Colors.black,
                          fontSize: font13,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // sizedBoxHT20,
              // PrimaryButtonWithIcon_Widget(
              //     text: 'Scan Barcode and Redeem',
              //     image: 'assets/icons/barcodeAndRedeem_Icon.png',
              //     iconColor: blue3F9D,
              //     textColor: blue3F9D,
              //     backgroundColor: blueF3FF,
              //     fontSize: font12,
              //     fontweight: wt400,
              //     width: width / 1.1,
              //     onPressed: () {}),
              // sizedBoxHT20,
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     SecondaryButton_Widget(
              //         width: width / 2.2, text: 'Cancel', onPressed: () {}),
              //     PrimaryButton_Widget(
              //         text: 'Submit',
              //         width: width / 2.2,
              //         onPressed: () {
              //           showConfirmationDialog(context);
              //         }),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
class RescheduledSalesDetailsForPhoneOrder extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  CustomerDetailsModel customerData;
  String cancelReason;
  DateTime addedDate;
  RescheduledSalesDetailsForPhoneOrder({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.customerData,required this.cancelReason,required this.addedDate,});

  @override
  Widget build(BuildContext context) {
    final salesDetailsProvider =
        Provider.of<SalesmenHomescreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Rescheduled',
        fontSize: font16,
        fontWeight: wt600,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          child: Column(
            children: [

              SalesDetailsContainer_Widget(customerData:customerData,addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,),
              sizedBoxHT15,
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    sizedBoxHT8,
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Orders',
                          fontSize: font16,
                          fontweight: wt500,
                          color: Colors.black,
                        )
                      ],
                    ),
                    const SizedBox(height: 6),
                    Consumer<SalesManProvider>(
                        builder: (context34,salesmanPro,child) {
                        return ListView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: salesmanPro.phoneOrderProductsList.length,
                          itemBuilder: (context, index) {
                            final product = salesmanPro.phoneOrderProductsList[index];
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded( // Prevent overflow
                                    flex: 2,
                                    child: Text_Widget(
                                      text: '${product.name} (${product.quantity} item${product.quantity > 1 ? 's' : ''})',
                                      fontSize: font13,
                                      fontweight: wt500,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Text_Widget(
                                    text: '${product.totalPrice.toStringAsFixed(2)} AED',
                                    fontSize: font13,
                                    fontweight: wt500,
                                    color: Colors.black,
                                    textAlign: TextAlign.right,
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      }
                    ),
                  ],
                ),
              ),
              sizedBoxHT20,
              PrimaryButtonWithIcon_Widget(
                  text: 'Reschedule Phone Order',
                  backgroundColor: blue8ED0,
                  fontSize: font13,
                  fontweight: wt400,
                  width: width ,
                  height: 40,
                  iconColor: blue8ED0,
                  onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
