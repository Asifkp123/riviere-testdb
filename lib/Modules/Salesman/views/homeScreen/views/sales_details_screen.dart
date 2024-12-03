import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'package:riviere/Modules/Salesman/widgets/service_agreement_subscreen.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButtonWithIcon_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/coupenRedeemedContainer_widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Driver/Dialogs/showAddOtherProductsDialog.dart';
import '../../../../Driver/views/homeScreen.dart/views/phoneOrderScreen/view/widget/salesDetailsContainer_Widget.dart';
import '../../../widgets/orderCancellation_ForSalesman.dart';

class SalesDetailsScreen extends StatelessWidget {
   SalesDetailsScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    final salesDetailsProvider =
        Provider.of<Salesmanhomescreencontroller>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Sales Details',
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
              // Consumer<MainProvider>(
              //   builder: (context,value,child) {
              //     return AnimatedContainer(
              //       duration: const Duration(milliseconds: 300),
              //       padding: const EdgeInsets.symmetric(vertical: 10),
              //       decoration: BoxDecoration(
              //         color: whiteFFFF,
              //         borderRadius: BorderRadius.circular(16),
              //         boxShadow: [
              //           BoxShadow(
              //             color: grey.withOpacity(0.2),
              //             spreadRadius: 1,
              //             blurRadius: 2,
              //             offset: const Offset(0, 1),
              //           ),
              //         ],
              //       ),
              //       child:
              //        Column(
              //          children: [
              //            HomeContainer_Widget(
              //           //   length: width/1.1,
              //            ),
              //            if (value.isExpanded)
              //              Column(
              //                children: [
              //                  Container(
              //                    margin:EdgeInsets.only(top: 16),
              //                    padding: EdgeInsets.symmetric(horizontal: 12,vertical: 13),
              //                    decoration:
              //                    BoxDecoration(
              //                      color: whiteFFFF,
              //                      borderRadius:
              //                      BorderRadius.circular(24),
              //                    ),
              //                    child:
              //                    Column(
              //                      children: [
              //                        sizedBoxHT3,
              //
              //                        Row(
              //                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //                          children: [
              //                            Text_Widget(
              //                              text: 'Five Gallon Bottle ( 4 Item)',
              //                              fontSize: font14,),
              //                            Text_Widget(
              //                              text: '112.5 AED',
              //                              fontSize: font14,),
              //                          ],
              //                        ),
              //                        sizedBoxHT5,
              //                        Row(
              //                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //                          children: [
              //                            Text_Widget(
              //                              text: 'Free of Cost ( 1 Item )',
              //                              fontSize: font14,),
              //                            Text_Widget(
              //                              text: '0 AED',
              //                              fontSize: font14,),
              //                          ],
              //                        ),
              //                        sizedBoxHT5,
              //
              //                      ],
              //                    ),
              //                  ),
              //                ],
              //              ),
              //            InkWell(
              //              onTap: () {
              //                value.toggle(); // Toggle function from provider
              //              },
              //              child: Container(
              //                  margin: EdgeInsets.only(top: 8),
              //                  padding: const EdgeInsets.all(4),
              //                  width: width / 1.2,
              //                  alignment: Alignment.center,
              //                  decoration: BoxDecoration(
              //                    borderRadius: BorderRadius.circular(16),
              //                    color: blueF3FF,),
              //                  child: Text_Widget(
              //                    text: value.isExpanded
              //                        ? 'Show Less'
              //                        : 'Show More',
              //                    fontSize: font9,
              //                    color: blue3F9D,
              //                    fontweight: wt500,)
              //
              //
              //              ),
              //            ),
              //          ],
              //        ),
              //
              //     );
              //   }
              // ),
              SalesDetailsContainer_Widget(),
              sizedBoxHT10,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Five Gallon Bottle ',
                          fontSize: font16,
                          fontweight: wt500,
                          color: blue3F9D,
                        )
                      ],
                    ),
                    sizedBoxHT20,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: width / 3.7,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Icon(
                                CupertinoIcons.tag,
                                size: 24,
                                color: black0000,
                              ),
                              Text_Widget(
                                text: 'Deposit',
                                fontSize: font16,
                                fontweight: wt600,
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Text_Widget(
                              text: '4',
                              fontSize: font22,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                      ],
                    ),
                    sizedBoxHT20,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              CupertinoIcons.tag,
                              size: 24,
                              color: black0000,
                            ),
                            sizedBoxWT20,
                            Text_Widget(
                              text: 'Facility',
                              fontSize: font16,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                        SizedBox(
                          width: 107,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                onTap: salesDetailsProvider.decrementfacility,
                                child: const CircleAvatar(
                                  radius: 15,
                                  backgroundColor: blueF3FF,
                                  child: Icon(
                                    CupertinoIcons.minus,
                                    color: blue3F9D,
                                    size: 18,
                                  ),
                                ),
                              ),
                              Text_Widget(
                                text: '${salesDetailsProvider.facilityCount}',
                                fontSize: font22,
                                fontweight: wt500,
                              ),
                              InkWell(
                                onTap: salesDetailsProvider.incrementfacility,
                                child: const CircleAvatar(
                                  radius: 15,
                                  backgroundColor: blueF3FF,
                                  child: Icon(
                                    CupertinoIcons.plus,
                                    color: blue3F9D,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT20,
                    Divider(
                      color: grey9B9B,
                      thickness: 1,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Total Prize',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        Text_Widget(
                          text: '112.5 AED',
                          fontSize: font16,
                          fontweight: wt600,
                          color: blue3F9D,
                        ),
                      ],
                    )
                  ],
                ),
              ),
              sizedBoxHT16,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  PrimaryButton_Widget(
                      text: 'Add other product +',
                      backgroundColor: blueF3FF,
                      textColor: blue3F9D,
                      width: width / 2.15,
                      fontweight: wt400,
                      fontSize: font11,
                      onPressed: () {
                        showAddOtherProductDialog(context);
                      }),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ServiceAgreementSubscreen(),
                          ));
                    },
                    child: PrimaryButtonWithIcon_Widget(
                        text: 'Service Agreements',
                        image: 'assets/icons/serviceAgreement_Icon.png',
                        backgroundColor: blue8ED0,
                        fontSize: font11,
                        fontweight: wt400,
                        width: width / 2.15,
                        onPressed: () {}),
                  ),
                ],
              ),
              CoupenRedeemedContainerWidget(),
              sizedBoxHT16,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 13, vertical: 13),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(23),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Payment Type ',
                          fontSize: font16,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                    sizedBoxHT20,
                    Consumer<MainProvider>(builder: (context, value, child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: <Widget>[
                                    Transform.scale(
                                      scale: 1.2,
                                      child: Radio<String>(
                                        value: 'Cash',
                                        activeColor: blue8ED0,
                                        groupValue: value.selectedValue,
                                        onChanged: value.setSelectedValue,
                                      ),
                                    ),
                                    Text_Widget(
                                      text: 'Cash',
                                      fontSize: font14,
                                      fontweight: wt600,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                                Row(
                                  children: <Widget>[
                                    Transform.scale(
                                      scale: 1.2,
                                      child: Radio<String>(
                                        value: 'Credit',
                                        activeColor: blue8ED0,
                                        groupValue: value.selectedValue,
                                        onChanged: value.setSelectedValue,
                                      ),
                                    ),
                                    Text_Widget(
                                      text: 'Credit',
                                      fontSize: font14,
                                      fontweight: wt600,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWT40,
                          SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: <Widget>[
                                    Transform.scale(
                                      scale: 1.2,
                                      child: Radio<String>(
                                        value: 'Card',
                                        activeColor: blue8ED0,
                                        groupValue: value.selectedValue,
                                        onChanged: value.setSelectedValue,
                                      ),
                                    ),
                                    Text_Widget(
                                      text: 'Card',
                                      fontSize: font14,
                                      fontweight: wt600,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                                Row(
                                  children: <Widget>[
                                    Transform.scale(
                                      scale: 1.2,
                                      child: Radio<String>(
                                        value: 'Coupon',
                                        activeColor: blue8ED0,
                                        groupValue: value.selectedValue,
                                        onChanged: value.setSelectedValue,
                                      ),
                                    ),
                                    Text_Widget(
                                      text: 'Coupon',
                                      fontSize: font14,
                                      fontweight: wt600,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }),
                  ],
                ),
              ),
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
                          text: 'water Dispenser',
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
                          text: 'Total',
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
              sizedBoxHT20,
              PrimaryButtonWithIcon_Widget(
                  text: 'Scan Barcode and Redeem',
                  image: 'assets/icons/barcodeAndRedeem_Icon.png',
                  iconColor: blue3F9D,
                  textColor: blue3F9D,
                  backgroundColor: blueF3FF,
                  fontSize: font12,
                  fontweight: wt400,
                  width: width / 1.1,
                  onPressed: () {}),
              sizedBoxHT20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SecondaryButton_Widget(
                      width: width / 2.2, text: 'Cancel Order', onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => orderCancellation_ForSalesman(),));
                  }),
                  PrimaryButton_Widget(
                      text: 'Submit',
                      width: width / 2.2,
                      onPressed: () {
                        showConfirmationDialog(context);
                      }),
                ],
              ),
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
