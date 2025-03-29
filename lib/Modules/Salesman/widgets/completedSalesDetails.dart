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
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Constants/my_functions.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../controllers/salesManProvider.dart';
import '../models/salesDetailsModel.dart';

class CompletedSalesDetailsScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  final CustomerDetailsModel customerData;
  final SummaryDetailsModel summaryData;
  CompletedSalesDetailsScreen({super.key, required this.customerData,required this.addedById,required this.addedByName,required this.addedByPhone,required this.summaryData});

  @override
  Widget build(BuildContext context) {
    final salesDetailsProvider =
        Provider.of<SalesmenHomescreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Sale Completed',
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
              sizedBoxHT10,
              Consumer<SalesManProvider>(
                builder: (context32,salesmanPro,child) {
                  return Column(
                    children: [

                      summaryData.agreementType.isNotEmpty?
                      Container(
                        margin: const EdgeInsets.only(top: 15),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 11, vertical: 23),
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(24)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: "Service Agreement",
                                  fontSize: 15,
                                  color: blue3F9D,
                                  fontweight: wt500,
                                ),
                                Consumer<SalesManProvider>(
                                  builder: (context23,salesManPro,child) {
                                    return InkWell(
                                      onTap: (){
                                        // salesManPro.
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 11, vertical: 6),
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                color: blue3F9D, width: 0.5),
                                            borderRadius:
                                            BorderRadius.circular(11)),
                                        child: Row(
                                          children: [
                                            Image.asset(
                                              "assets/images/pdf_Img.png",
                                              scale: 2.3,
                                            ),
                                            sizedBoxWT3,
                                            Text_Widget(
                                              text: "Download PDF",
                                              fontSize: 15,
                                              color: blue3F9D,
                                              fontweight: wt500,
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }
                                )
                              ],
                            ),
                            sizedBoxHT10,
                            Row(
                              children: [
                                Text_Widget(
                                  text: "Existing Agreement Upgraded",
                                  fontSize: 13,
                                  color: black0000,
                                  fontweight: wt400,
                                ),
                                sizedBoxWT5,
                                const CircleAvatar(
                                  radius: 7,
                                  backgroundColor: greenE100,
                                  child: Center(
                                    child: Icon(
                                      Icons.check,
                                      size: 10,
                                      color: whiteFFFF,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ):SizedBox.shrink(),
                    ],
                  );
                }
              ),
              sizedBoxHT10,
              Container(
                margin: const EdgeInsets.only(top: 16),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    sizedBoxHT3,
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Order Summary ',
                          fontSize: font14,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Water (${summaryData.dsrBottles})',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text:"${summaryData.customerPrice*summaryData.dsrBottles} AED",
                          fontSize: font14,
                        ),
                      ],
                    ),
                    summaryData.products.values.where((e)=>e.productCategory == "Pet Bottles").toList().isNotEmpty?
                    Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(26)),
                            child: Text_Widget(
                              text: 'Other Items',
                              fontSize: font10,
                              color: blue3F9D,
                            ),
                          ),
                        ],
                      ),
                    ):const SizedBox.shrink(),
                    summaryData.products.values.where((e)=>e.productCategory == "Pet Bottles").toList().isNotEmpty?
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: ListView.builder(
                          itemCount:summaryData.products.values.where((e)=>e.productCategory == "Pet Bottles").length,
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context5,int index){
                            var item=summaryData.products.values.where((e)=>e.productCategory == "Pet Bottles").toSet().toList()[index];
                            return  Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: '${item.productName}(${item.quantity})',
                                  fontSize: font13,
                                ),
                                Text_Widget(
                                  text: '${item.price*item.quantity} AED',
                                  fontSize: font13,
                                )
                              ],
                            );

                          }),
                    ):const SizedBox.shrink(),
                    summaryData.agreementType.isNotEmpty?
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(26)),
                            child: Text_Widget(
                              text: '${capitalizeFirstLetter(summaryData.agreementType)} Agreement',
                              fontSize: font10,
                              color: blue3F9D,
                            ),
                          ),
                        ],
                      ),
                    ):const SizedBox.shrink(),
                    summaryData.fiveGallonBottle.deposit!=0?Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Five Gallon - Deposit (${summaryData.fiveGallonBottle.deposit})',
                            fontSize: font13,
                          ),
                          Text_Widget(
                            text: '${summaryData.fiveGallonBottle.deposit*summaryData.fiveGallonBottle.depositPrice} AED',
                            fontSize: font13,
                          )
                        ],
                      ),
                    ):const SizedBox.shrink(),
                    summaryData.fiveGallonBottle.facility!=0?Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Five Gallon - Facility (${summaryData.fiveGallonBottle.facility})',
                            fontSize: font13,
                          ),
                          Text_Widget(
                            text: '0 AED',
                            fontSize: font13,
                          )
                        ],
                      ),
                    ):const SizedBox.shrink(),
                    summaryData.products.values.where((e)=>e.productCategory == "Accessories").toList().isNotEmpty?
                    ListView.builder(
                        itemCount:summaryData.products.values.where((e)=>e.productCategory == "Accessories").length,
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context5,int index){
                          var item=summaryData.products.values.where((e)=>e.productCategory == "Accessories").toSet().toList()[index];
                          return  Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: '${item.productName}(${item.quantity})',
                                  fontSize: font13,
                                ),
                                Text_Widget(
                                  text: '${item.price*item.quantity} AED',
                                  fontSize: font13,
                                )
                              ],
                            ),
                          );

                        }):const SizedBox.shrink(),
                    const Divider(
                      color: grey9B9B,
                      thickness: 1,
                    ),
                    sizedBoxHT3,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Total ',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        Text_Widget(
                          text: '${summaryData.grandTotal} AED',
                          fontSize: font14,
                          fontweight: wt600,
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

  void showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible:
          false, // Prevents closing the dialog by tapping outside
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Container(
            color: whiteF7F7,
            width: 400,
            padding: EdgeInsets.symmetric(vertical: 1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  "assets/images/Comfirm_Successfull.gif",
                  scale: 7,
                ),
                Text(
                  'Successfully Delivered ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                SizedBox(height: 10),
                Text_Widget(
                  text: 'Please Confirm Payment Received ',
                  fontSize: 11,
                  fontweight: FontWeight.w400,
                  color: grey5454,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Text(
                  '196.5 AED',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 29,
                  ),
                ),
                SizedBox(height: 7),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child: SecondaryButton_Widget(
                            text: 'Share Invoice',
                            onPressed: () {
                              Navigator.pop(context);
                            })),
                    sizedBoxWT10,
                    Expanded(
                      child: PrimaryButton_Widget(
                          text: 'Confirm',
                          onPressed: () {
                            Navigator.pop(context);
                          }),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class CompletedSalesDetailsScreenForBuilding extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  CompletedSalesDetailsScreenForBuilding({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    final salesDetailsProvider =
        Provider.of<SalesmenHomescreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Sale Completed',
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
              sizedBoxHT10,
              Container(
                margin: EdgeInsets.only(top: 16),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    sizedBoxHT3,
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Order Summery ',
                          fontSize: font14,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Five Gallon Bottle ( 4 Item)',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: '112.5 AED',
                          fontSize: font14,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Free of Cost ( 1 Item )',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: '0 AED',
                          fontSize: font14,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              color: blueF3FF,
                              borderRadius: BorderRadius.circular(26)),
                          child: Text_Widget(
                            text: 'Other Items',
                            fontSize: font10,
                            color: blue3F9D,
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Hot & Cool Dispenser ',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: '50 AED',
                          fontSize: font14,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: '60 bottle + Cooler Coupon',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: '420 AED',
                          fontSize: font14,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Divider(
                      color: grey9B9B,
                      thickness: 1,
                    ),
                    sizedBoxHT3,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Total ',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        Text_Widget(
                          text: '496 AED',
                          fontSize: font14,
                          fontweight: wt600,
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

  void showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible:
          false, // Prevents closing the dialog by tapping outside
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Container(
            color: whiteF7F7,
            width: 400,
            padding: EdgeInsets.symmetric(vertical: 1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  "assets/images/Comfirm_Successfull.gif",
                  scale: 7,
                ),
                Text(
                  'Successfully Delivered ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                SizedBox(height: 10),
                Text_Widget(
                  text: 'Please Confirm Payment Received ',
                  fontSize: 11,
                  fontweight: FontWeight.w400,
                  color: grey5454,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Text(
                  '196.5 AED',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 29,
                  ),
                ),
                SizedBox(height: 7),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child: SecondaryButton_Widget(
                            text: 'Share Invoice',
                            onPressed: () {
                              Navigator.pop(context);
                            })),
                    sizedBoxWT10,
                    Expanded(
                      child: PrimaryButton_Widget(
                          text: 'Confirm',
                          onPressed: () {
                            Navigator.pop(context);
                          }),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
