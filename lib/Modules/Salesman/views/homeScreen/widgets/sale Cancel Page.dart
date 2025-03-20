import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/view/widget/salesDetailsContainer_Widget.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';

class CancelSalesDetailsScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  CancelSalesDetailsScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    final salesDetailsProvider =
        Provider.of<SalesmenHomescreenProvider>(context);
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
  CancelSalesDetailsScreenForBuilding({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    final salesDetailsProvider =
        Provider.of<SalesmenHomescreenProvider>(context);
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

class CancelSalesDetailsScreenForPhoneOrder extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  CancelSalesDetailsScreenForPhoneOrder({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    final salesDetailsProvider =
        Provider.of<SalesmenHomescreenProvider>(context);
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
