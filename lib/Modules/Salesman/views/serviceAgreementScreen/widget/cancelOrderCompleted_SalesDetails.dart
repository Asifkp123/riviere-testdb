import 'package:flutter/material.dart';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Driver/views/homeScreen.dart/views/phoneOrderScreen/view/widget/salesDetailsContainer_Widget.dart';



class OrderCancelCompletedSalesDetailsScreen extends StatelessWidget {
  const OrderCancelCompletedSalesDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {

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
              const SalesDetailsContainer_Widget(),
              sizedBoxHT10,
              Column(
                children: [
                  sizedBoxHT15,
                  Container(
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
                            Container(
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
                            sizedBoxWT10,
                            Container(
                              width: 15,
                              height: 15,
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Color(0xFF5BEE00), Color(0xFF31D200)],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 14,
                                ),
                              ),
                            ),
                          ],
                        ),

                      ],
                    ),
                  ),
                ],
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
                          text: 'Customer Cancellation Summary',
                          fontSize: font13,
                          fontweight: wt500,
                          color: black0000,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Deposit',
                          fontSize: font13,
                          fontweight: wt400,
                        ),
                        Text_Widget(
                          text: '30 AED',
                          fontSize: font13,
                          fontweight: wt400,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    const Divider(
                      color: grey9B9B,
                      thickness: 0.5,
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
                          text: '-30 AED',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              sizedBoxHT20,
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SecondaryButton_Widget(
                width: width / 2.2, text: 'Cancel', onPressed: () {}),
            PrimaryButton_Widget(
                text: 'Submit',
                width: width / 2.2,
                onPressed: () {
                  showCustomBottomSheet(context);
                }),
          ],
        ),
      ),
    );
  }

  void showCustomBottomSheet(BuildContext context,) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      isDismissible: false,
      builder: (BuildContext context) {
        Future.delayed(const Duration(seconds: 3), () {
          back(context);
          callNext(const NavBarScreen(), context);
        });

        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  ClipOval(
                    child: Image.asset(
                      'assets/icons/deactivecancelIcon.png',
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: 'Customer Deactivated!',
                        fontSize: 13,
                        fontweight: wt500,
                        color: black0000,
                      ),
                      Text_Widget(
                        text: 'The customer has been Deactivated',
                        fontSize: 11,
                        fontweight: wt400,
                        color: grey5454,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // void showConfirmationDialog(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     barrierDismissible:
  //     false, // Prevents closing the dialog by tapping outside
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         insetPadding: EdgeInsets.symmetric(horizontal: 10),
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(15),
  //         ),
  //         content: Container(
  //           color: whiteF7F7,
  //           width: 400,
  //           padding: EdgeInsets.symmetric(vertical: 1),
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               Image.asset(
  //                 "assets/images/Comfirm_Successfull.gif",
  //                 scale: 7,
  //               ),
  //               Text(
  //                 'Successfully Delivered ',
  //                 style: TextStyle(
  //                   fontWeight: FontWeight.bold,
  //                   fontSize: 15,
  //                 ),
  //               ),
  //               SizedBox(height: 10),
  //               Text_Widget(
  //                 text: 'Please Confirm Payment Received ',
  //                 fontSize: 11,
  //                 fontweight: FontWeight.w400,
  //                 color: grey5454,
  //                 textAlign: TextAlign.center,
  //               ),
  //               SizedBox(height: 10),
  //               Text(
  //                 '196.5 AED',
  //                 style: TextStyle(
  //                   fontWeight: FontWeight.w600,
  //                   fontSize: 29,
  //                 ),
  //               ),
  //               SizedBox(height: 7),
  //               Row(
  //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                 children: [
  //                   Expanded(
  //                       child: SecondaryButton_Widget(
  //                           text: 'Share Invoice',
  //                           onPressed: () {
  //                             Navigator.pop(context);
  //                           })),
  //                   sizedBoxWT10,
  //                   Expanded(
  //                     child: PrimaryButton_Widget(
  //                         text: 'Confirm',
  //                         onPressed: () {
  //                           Navigator.pop(context);
  //                         }),
  //                   ),
  //                 ],
  //               ),
  //             ],
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }
}