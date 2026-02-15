import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/serviceAgreementControllerForSE.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/salesDetailsContainer_Widget.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/subservice_agreement_cancel.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/subservice_agreement_extra.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/subservice_agreement_lost.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/subservice_screen_tabbar.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/subserviceagreement_return.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottomNavigation_Widget.dart';

import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../../Constants/myAlerts.dart';
import '../../../../../../Salesman/controllers/authProviderForSalesMan.dart';
import '../../../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../../../../Salesman/services/agreement_service.dart';
import '../../../../../../Salesman/views/homeScreen/AgreementOtpVerification_Salesman.dart';
import '../../../../../models/customerDetailsModel.dart';

class ServiceAgreementSubscreen extends StatelessWidget {
  final CustomerDetailsModel customerData;
  String fromWhere,phoneOrderId,fromShiftLocation;
   ServiceAgreementSubscreen({super.key,required this.customerData,required this.fromWhere,required this.phoneOrderId,required this.fromShiftLocation});

  @override
  Widget build(BuildContext context) {
    final salesmanPro = Provider.of<SalesManProvider>(context,listen: false);

    var height = MediaQuery.of(context).size.height;
        return Scaffold(
          backgroundColor: whiteF7F7,
          appBar: Appbar_Widget(
            title: "Service Agreement", height: height / 15,onBackPressed: (){
            salesmanPro.clearLostControllers();
            salesmanPro.clearReturnControllers();
            salesmanPro.clearExtraAgreementControllers();
            salesmanPro.clearCancelAgreement();
            finish(context);
          },),
          body: SafeArea(
            child: Consumer<ServiceAgreementProviderForSalesMan>(
                builder: (context56, provider, child) {
                return Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      Consumer<ServiceAgreementProviderForSalesMan>(
                        builder: (context56, provider, child) {
                          return Container(
                            height: 45,
                            decoration: BoxDecoration(
                              border: Border.all(color: whiteE6E6),
                              borderRadius: BorderRadius.circular(10.91),
                              color: whiteFFFF,
                            ),
                            width: double.infinity,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Expanded(child: buildTab("Extra")),
                                  const SizedBox(width: 5),
                                  Expanded(child: buildTab("Return")),
                                  const SizedBox(width: 5),
                                  Expanded(child: buildTab("Lost")),
                                  const SizedBox(width: 5),
                                  Expanded(child: buildTab("Cancel")),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      sizedBoxHT10,
                      getContentForSelectedCategory(provider.serviceAgreementCategory,customerData,context)
                    ],
                  ),
                );
              }
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
          // floatingActionButton: Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          //   child: Consumer<ServiceAgreementProviderForSalesMan>(
          //       builder: (context86, provider,child) {
          //       return Row(
          //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //         children: [
          //           Expanded(
          //             child: SecondaryButton_Widget(
          //               text: 'Cancel',
          //               fontSize: font14,
          //               onPressed: () {
          //                 SalesManProvider salesmanPro = Provider.of<SalesManProvider>(context,listen: false);
          //                 salesmanPro.clearLostControllers();
          //                 salesmanPro.clearReturnControllers();
          //                 salesmanPro.clearExtraAgreementControllers();
          //                 salesmanPro.clearCancelAgreement();
          //                 back(context);
          //               },
          //             ),
          //           ),
          //           const SizedBox(width: 5),
          //           Expanded(
          //             child: Consumer<AuthProviderForSalesMan>(
          //               builder: (context699,authPro,child) {
          //                 return PrimaryButton_Widget(
          //                   text: 'Get OTP',
          //                   fontSize: font14,
          //                   onPressed: salesmanPro.isOtpLoading
          //                 ? null :()=>runOnce(() async
          //                   {
          //
          //                     final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
          //                     final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
          //                     final authPro = Provider.of<AuthProviderForSalesMan>(context, listen: false);
          //                     final service = AgreementService(salesmanPro, authPro, salesExPro);
          //                     await service.handleAgreement(
          //                       context,
          //                       category: provider.serviceAgreementCategory,
          //                       customerData: customerData,
          //                       fromWhere: fromWhere,
          //                       phoneOrderId: phoneOrderId,
          //                       fromShiftLocation: fromShiftLocation,
          //                       callNextReplacement: callNextReplacement,
          //                     );
          //
          //                   }
          //                   ),
          //                   child: salesmanPro.isOtpLoading
          //                       ? const SizedBox(
          //                     height: 20,
          //                     width: 20,
          //                     child: CircularProgressIndicator(
          //                       color: Colors.white,
          //                       strokeWidth: 2,
          //                     ),
          //                   ): null,
          //                 );
          //               }
          //             ),
          //           ),
          //
          //         ],
          //       );
          //     }
          //   ),
          // ),
          floatingActionButton: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Consumer2<ServiceAgreementProviderForSalesMan, SalesManProvider>(
              builder: (context86, provider, salesmanPro, child) {
                //
                // final hasLostItems =
                //     salesmanPro.lostAccessoriesList.any((e) => e.salesCount != 0) ||
                //         salesmanPro.lostFacilityFiveGallon > 0 ||
                //         salesmanPro.lostDepositFiveGallon > 0;
                //
                // final isCancelTab = provider.serviceAgreementCategory == "Cancel";
                //
                // final showRequestButton = isCancelTab && hasLostItems;
                final hasLostItems =
                    salesmanPro.lostAccessoriesList.any((e) => e.salesCount != 0) ||
                        salesmanPro.lostFacilityFiveGallon > 0 ||
                        salesmanPro.lostDepositFiveGallon > 0;

                final hasCancelItems =
                    salesmanPro.fiveGallonCancelQuantity > 0 ||
                        salesmanPro.cancelledAccessoriesList.any((e) => e.salesCount != 0);

                final isCancelTab = provider.serviceAgreementCategory == "Cancel";

                final showRequestButton = isCancelTab && (hasLostItems && hasCancelItems);


                return showRequestButton
                    ? Row(
                  children: [
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: 'Request',
                        fontSize: font14,
                        onPressed: () {
                          if (isCancelTab) {
                            if (!salesmanPro.checkCompleteProductCancelled(customerData)) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Please complete product cancellation before requesting."),
                                  backgroundColor: Colors.redAccent,
                                  duration: Duration(seconds: 2),
                                ),
                              );
                              return;
                            }
                          }

                          showDialog(
                            context: context,
                            builder: (BuildContext dialogContext) {
                              return Consumer<SalesManProvider>(
                                builder: (context, salesmanPro, child) {
                                  return AlertDialog(
                                    backgroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    title: Text_Widget(
                                      text: 'Confirm Request',
                                      fontSize: font16,
                                      fontweight: wt600,
                                      color: Colors.black,
                                    ),
                                    content: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "Are you sure you want to apply this request?",
                                          fontSize: font14,
                                          color: grey9B9B,
                                        ),
                                        sizedBoxHT10,
                                        TextField(
                                          controller: salesmanPro.requestRemarkController,
                                          decoration: InputDecoration(
                                            hintText: 'Enter your remark here...',
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            contentPadding: const EdgeInsets.symmetric(
                                                vertical: 8, horizontal: 10),
                                          ),
                                          maxLines: 2,
                                          style: const TextStyle(fontSize: 13),
                                        ),
                                      ],
                                    ),
                                    actions: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: SecondaryButton_Widget(
                                              height: 34,
                                              text: 'Cancel',
                                              onPressed: () {
                                                Navigator.of(dialogContext).pop();
                                                salesmanPro.clearRequestRemark();
                                              },
                                            ),
                                          ),
                                          sizedBoxWT10,
                                          Expanded(
                                            child: PrimaryButton_Widget(
                                              height: 34,
                                              text: 'Confirm',
                                              onPressed: () async {
                                                print("clikeddddddddddddddddddddddddddddddddd");

                                                if (salesmanPro.requestRemarkController.text
                                                    .trim()
                                                    .isEmpty) {
                                                  ScaffoldMessenger.of(dialogContext).showSnackBar(
                                                    const SnackBar(
                                                      content: Text('Please enter a remark before confirming.'),
                                                      backgroundColor: Colors.redAccent,
                                                      duration: Duration(seconds: 2),
                                                    ),
                                                  );
                                                  return;
                                                }

                                                final scaffoldMessenger = ScaffoldMessenger.of(context);
                                                final navigator = Navigator.of(context);

                                                Navigator.of(dialogContext).pop();

                                                try {
                                                  await salesmanPro.lostWithCancelAdd(
                                                    context,
                                                    customerData,
                                                    salesmanPro.requestRemarkController.text.trim(),
                                                  );

                                                  salesmanPro.clearRequestRemark();
                                                  scaffoldMessenger.showSnackBar(
                                                    const SnackBar(
                                                      content: Text('Request sent successfully.'),
                                                      backgroundColor: Colors.green,
                                                      duration: Duration(seconds: 2),
                                                    ),
                                                  );

                                                  await Future.delayed(const Duration(milliseconds: 300));

                                                  navigator.pop();
                                                  navigator.pop();

                                                } catch (e) {
                                                  scaffoldMessenger.showSnackBar(
                                                    SnackBar(
                                                      content: Text('Error: ${e.toString()}'),
                                                      backgroundColor: Colors.red,
                                                      duration: const Duration(seconds: 3),
                                                    ),
                                                  );
                                                }
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                )
                    : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                        text: 'Cancel',
                        fontSize: font14,
                        onPressed: () {
                          SalesManProvider salesmanPro =
                          Provider.of<SalesManProvider>(context, listen: false);
                          salesmanPro.clearLostControllers();
                          salesmanPro.clearReturnControllers();
                          salesmanPro.clearExtraAgreementControllers();
                          salesmanPro.clearCancelAgreement();
                          back(context);
                        },
                      ),
                    ),

                    const SizedBox(width: 5),

                    Expanded(
                      child: Consumer<AuthProviderForSalesMan>(
                        builder: (context699, authPro, child) {
                          return PrimaryButton_Widget(
                            text: 'Get OTP',
                            fontSize: font14,
                            onPressed: salesmanPro.isOtpLoading
                                ? null
                                : () => runOnce(() async {
                              final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
                              final salesmanPro =
                              Provider.of<SalesManProvider>(context,
                                  listen: false);
                              final authPro =
                              Provider.of<AuthProviderForSalesMan>(context,
                                  listen: false);
                              print("clikeddddddddddddddddddddddddddddddddd");
                              print("clikeddddddddddddddddddddddddddddddddd"+provider.serviceAgreementCategory);
                              print("clikeddddddddddddddddddddddddddddddddd"+fromWhere);
                              print("clikeddddddddddddddddddddddddddddddddd"+phoneOrderId);
                              print("clikeddddddddddddddddddddddddddddddddd"+fromShiftLocation);
                              final service = AgreementService(
                                  salesmanPro, authPro, salesExPro);
                              await service.handleAgreement(
                                context,
                                category: provider.serviceAgreementCategory,
                                customerData: customerData,
                                fromWhere: fromWhere,
                                phoneOrderId: phoneOrderId,
                                fromShiftLocation: fromShiftLocation,
                                callNextReplacement: callNextReplacement,
                              );
                            }),
                            child: salesmanPro.isOtpLoading
                                ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                                : null,
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

        );
  }

  Widget getContentForSelectedCategory(String category,CustomerDetailsModel customerData,BuildContext context) {
    switch (category) {
      case "Extra":
        return SubserviceAgreementExtra(customerData: customerData,);
      case "Return":
        return SubServiceAgreementReturn(customerData: customerData, fromShiftLocation: fromShiftLocation,);
      case "Lost":
        return SubserviceAgreementLost(customerData: customerData,);
      case "Cancel":
        return SubserviceAgreementCancel(customerData: customerData);
      default:
        return SubserviceAgreementExtra(customerData: customerData,);
    }
  }

  Widget buildTab(String category) {
    return Consumer2<ServiceAgreementProviderForSalesMan,SalesManProvider>(
      builder: (context33,provider,salesmanPro,child) {
        return InkWell(
          onTap: ()  {
            provider.onCategorySelected(category);
            switch(provider.serviceAgreementCategory){
              case "Extra":
                salesmanPro.clearExtraAgreementControllers();
                break;
              case "Return":
                 salesmanPro.setReturnAccessoriesList(customerData);
                salesmanPro.clearReturnControllers();
                break;
                case "Lost":
                   salesmanPro.setLostAccessoriesList(customerData);
                  salesmanPro.clearLostControllers();
                  break;
              case "Cancel":
                salesmanPro.clearLostControllers();
                salesmanPro.clearAgreementsCancel();
                // salesmanPro.clearCancelAgreement();
                salesmanPro.setLostAccessoriesList(customerData);
                salesmanPro.setCancelledFiveGallon(customerData);
                salesmanPro.setCancelAgreementItems(customerData,);
                provider.toggleCancelContainerVisibility(false);
                salesmanPro.cancelGrandTotal(customerData);
                break;
              default:
                break;
            }


          },
          child: Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 10), // Reduced horizontal padding
            height: 27,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(7),
              color: provider.serviceAgreementCategory == category ? blue3F9D : greyF3F3,
            ),
            child: Center(
              child: Text_Widget(
                text: category,
                fontSize: 12,
                fontweight: FontWeight.w400,
                color: provider.serviceAgreementCategory == category
                    ? Colors.white
                    : Colors.black,
              ),
            ),
          ),
        );
      }
    );
  }

}

class OtpVerificationSalesManScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  final String category;
  OtpVerificationSalesManScreen({super.key, required this.category,required this.addedById,required this.addedByName,required this.addedByPhone});
  final TextEditingController otpController = TextEditingController(text: '134899');

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle:
          TextStyle(fontSize: font16, color: black0000, fontWeight: wt400),
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromRGBO(234, 239, 243, 1)),
        borderRadius: BorderRadius.circular(20),
      ),
    );

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    String otpMessage = 'We have sent a 6-digit password on your mobile number +91 98765 43210';

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
        ),
        title: const Text(
          "OTP Verification",
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              sizedBoxHT35,
              Container(
                // color: Colors.red,
                padding: EdgeInsets.symmetric(horizontal: width / 30),
                child: Column(
                  children: [
                    Text_Widget(
                      text: "Detecting OTP (29 s)",
                      fontSize: font14,
                      fontweight: wt500,
                    ),
                    sizedBoxHT25,
                    Text_Widget(
                      text:
                          'We have sent a 6-digit password on your mobile number',
                      fontSize: font12,
                      textAlign: TextAlign.center,
                    ),
                    sizedBoxHT8,
                    Text_Widget(
                      text: '+91 98765 43210',
                      fontSize: font12,
                      textAlign: TextAlign.center,
                    ),
                    sizedBoxHT25,
                  ],
                ),
              ),
              Pinput(
                controller: otpController,
                length: 6,
                defaultPinTheme: defaultPinTheme.copyWith(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                focusedPinTheme: defaultPinTheme.copyWith(
                    decoration: const BoxDecoration(
                  color: whiteFFFF,
                )),
                pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                showCursor: true,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(6),
                  FilteringTextInputFormatter.digitsOnly
                ],
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  if(value.length==6){

                  }
                },
              ),
              sizedBoxHT25,
              TextButton(
                onPressed: () {},
                child: Text(
                  'Resend OTP',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: font14,
                      fontWeight: wt500,
                      color: blue8ED0,
                      decoration: TextDecoration.underline,
                      decorationColor: blue8ED0,
                      decorationThickness: 2,
                      decorationStyle: TextDecorationStyle.solid,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 43.0, left: 25, right: 25),
        child: PrimaryButton_Widget(
          text: "Verify",
          fontSize: 16,
          width: width / 1.15,
          height: height / 17,
          onPressed: () {
            String agreementText = getAgreementTextForCategory(category);
            _showCustomBottomSheetAndNavigate(context, agreementText,addedById,addedByName,addedByPhone);
          },
        ),
      ),
    );
  }

  void _showCustomBottomSheetAndNavigate(
      BuildContext context, String agreementText,String addedById,String addedByName,String addedByPhone) {
    String gifImage = getGifForCategory(category);

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      isDismissible: false,
      builder: (BuildContext bottomSheetContext) {
        return WillPopScope(
          onWillPop: () async => false,
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    ClipOval(
                      child: Image.asset(
                        gifImage,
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
                          text: 'Agreement Updated!',
                          fontSize: 13,
                          fontweight: wt500,
                          color: black0000,
                        ),
                        Text_Widget(
                          text: agreementText,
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
          ),
        );
      },
    );

    Future.delayed(const Duration(seconds: 2), () {
      back(context);

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => category == 'Cancel'
              ? const OrderCancelCompletedSalesDetailsScreen()
              : SalesDetailsScreen(customerData: CustomerDetailsModel.dummy(),addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, fromWhere: '', phoneOrderId: '', userDesignation: '', fromShiftLocation: '',),
        ),
      );
    });
  }

  String getAgreementTextForCategory(String category) {
    switch (category) {
      case "Extra":
        return "This agreement has been upgraded";
      case "Return":
        return "Return agreement Downgraded";
      case "Lost":
        return "Lost Agreement has been Verified";
      case "Cancel":
        return "The customer has been Deactivated";
      default:
        return "This agreement has been upgraded.";
    }
  }

  String getGifForCategory(String category) {
    switch (category) {
      case "Cancel":
        return 'assets/images/cancelgif.png';
      default:
        return 'assets/images/Right gif.gif';
    }
  }
}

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
              SalesDetailsContainer_Widget(),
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                  border:
                                      Border.all(color: blue3F9D, width: 0.5),
                                  borderRadius: BorderRadius.circular(11)),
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
                                  colors: [
                                    Color(0xFF5BEE00),
                                    Color(0xFF31D200)
                                  ],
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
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
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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

  void showCustomBottomSheet(
    BuildContext context,
  ) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      isDismissible: false,
      builder: (BuildContext context) {
        Future.delayed(const Duration(seconds: 3), () {
          back(context);
          callNext(BottomNavigation(userId: '', userName: '', userPhone: '', region: '', regionId: '',), context);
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
}
