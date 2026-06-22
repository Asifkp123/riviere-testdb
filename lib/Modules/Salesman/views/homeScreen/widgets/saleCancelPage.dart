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
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../Sales Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart';
import '../../../controllers/salesManProvider.dart';
import '../../../models/salesDetailsModel.dart';

class CancelSalesDetailsScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  CancelSalesDetailsScreen(
      {super.key,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    final salesDetailsProvider =
        Provider.of<SalesmenHomescreenProvider>(context);
    SalesExecutiveProvider salesExecutivePro =
        Provider.of<SalesExecutiveProvider>(context, listen: false);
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
              SalesDetailsContainer_Widget(
                customerData: CustomerDetailsModel.dummy(),
                addedByPhone: addedByPhone,
                addedById: addedById,
                addedByName: addedByName,
                viewFrom: '',
              ),
              sizedBoxHT5,
              Container(
                margin: const EdgeInsets.only(top: 16),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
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
                margin: const EdgeInsets.only(top: 16),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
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

class CancelSalesDetailsScreenForBuilding extends StatefulWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String loginJobRole;
  final String viewFrom;
  final CustomerDetailsModel customerData;
  final CancelledModel cancelledData;

  const CancelSalesDetailsScreenForBuilding({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.customerData,
    required this.cancelledData,
    required this.loginJobRole,
    required this.viewFrom,
  });

  @override
  State<CancelSalesDetailsScreenForBuilding> createState() =>
      _CancelSalesDetailsScreenForBuildingState();
}

class _CancelSalesDetailsScreenForBuildingState
    extends State<CancelSalesDetailsScreenForBuilding> {
  void showCustomLoader(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black54,
      builder: (_) => WillPopScope(
        onWillPop: () async => false,
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(blue3F9D),
                ),
                SizedBox(height: 15),
                Text(
                  'Please wait...',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    decoration: TextDecoration.none,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void hideCustomLoader(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    SalesExecutiveProvider salesExecutivePro =
        Provider.of<SalesExecutiveProvider>(context, listen: false);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // Determine if FAB should be hidden based on role or viewFrom
    bool shouldHideFab = widget.loginJobRole == "Sales Manager" ||
        widget.loginJobRole == "Branch Manager" ||
        widget.viewFrom == "PENDING_TASK";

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
              SalesDetailsContainer_Widget(
                customerData: widget.customerData,
                addedByPhone: widget.addedByPhone,
                addedById: widget.addedById,
                addedByName: widget.addedByName,
                viewFrom: widget.viewFrom,
              ),
              sizedBoxHT5,
              Container(
                margin: const EdgeInsets.only(top: 16),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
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
                      text: widget.cancelledData.cancelReason,
                      fontSize: font13,
                      color: Colors.red,
                    ),
                    sizedBoxHT5,
                    Align(
                      alignment: FractionalOffset.centerRight,
                      child: Text_Widget(
                        text: outputDateTimeFormat
                            .format(widget.cancelledData.cancelDate),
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
      floatingActionButton: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: shouldHideFab
              ? const SizedBox.shrink()
              : Consumer2<SalesManProvider, SalesmenHomescreenProvider>(
                  builder: (context12, salesmanPro, salesmanHomePro, child) {
                  return Container(
                    height: 45,
                    width: width,
                    margin: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 3,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: () => runOnce(() async {
                        if (salesmanPro.customerDetailsLoading) {
                          showCustomLoader(context);
                          return;
                        }

                        final BuildContext savedContext = context;

                        salesmanPro.customerDetailsLoader(true);
                        showCustomLoader(context);

                        try {
                          salesmanPro.toggleDismiss();
                          salesmanPro.clearExtraAgreementControllers();
                          salesmanPro.clearReturnControllers();
                          salesmanPro.clearLostControllers();
                          salesmanPro.clearCancelAgreement();
                          salesmanPro.clearSaleDetailsControllers(null);
                          salesmanPro.notifyAgreementPdf(false);

                          var fetchedCustomerDetails =
                              await salesmanPro.getCustomerDetails(
                                  widget.customerData.customerId);

                          if (fetchedCustomerDetails != null) {
                            final prefs = await SharedPreferences.getInstance();
                            List<String>? staffRouteId =
                                prefs.getStringList('routeId') ?? [];

                            final totalDsrBottle =
                                await salesmanPro.todayBalanceDsrBottles(
                              staffRouteId.first,
                              fetchedCustomerDetails.customerId,
                            );

                            int balanceDsr = fetchedCustomerDetails.dsrBottles -
                                totalDsrBottle;
                            balanceDsr = balanceDsr < 0 ? 0 : balanceDsr;

                            final totalFocBottle =
                                await salesmanPro.todayBalanceFocBottles(
                              staffRouteId.first,
                              fetchedCustomerDetails.customerId,
                            );

                            int balanceFoc =
                                fetchedCustomerDetails.focBottlesCount! -
                                    totalFocBottle;
                            balanceFoc = balanceFoc < 0 ? 0 : balanceFoc;

                            final updatedCustomerDetails =
                                fetchedCustomerDetails.copyWith(
                              dsrBottles: balanceDsr,
                              approvedFocBottles: balanceFoc,
                            );

                            salesExecutivePro.clearQrControllers();
                            salesExecutivePro
                                .checkStockAvailable(staffRouteId.first);
                            salesmanPro.dismissSaleBool();
                            // await salesmanPro.fetchAndApplyApprovedPetBottlePrices(widget.customerData.customerId);
                            salesmanPro
                                .showOtherProducts(updatedCustomerDetails);
                            salesmanPro.fetchPetBottlesAndTissue();
                            salesmanPro.salesDetailsGrandTotalSum(
                                updatedCustomerDetails);
                            salesmanPro
                                .notifySalesShowCount(updatedCustomerDetails);
                            salesmanPro.getCustomerCoupons( updatedCustomerDetails.region,
                                customerId: updatedCustomerDetails.customerId);
                            await salesmanPro.getFiveGallonProductId();
                            hideCustomLoader(context);
                            await Future.delayed(
                                const Duration(milliseconds: 200));

                            callNext(
                              SalesDetailsScreen(
                                customerData: updatedCustomerDetails,
                                addedByPhone: widget.addedByPhone,
                                addedById: widget.addedById,
                                addedByName: widget.addedByName,
                                fromWhere: 'SALES',
                                phoneOrderId: '',
                                userDesignation: '',
                                fromShiftLocation: 'No',
                              ),
                              savedContext,
                            );
                          } else {
                            hideCustomLoader(context);
                            await Future.delayed(
                                const Duration(milliseconds: 200));

                            ScaffoldMessenger.of(savedContext).showSnackBar(
                              const SnackBar(
                                  content: Text('Customer details not found')),
                            );
                          }
                        } finally {
                          salesmanPro.customerDetailsLoader(false);
                        }
                      }),
                      style: ElevatedButton.styleFrom(
                        side: const BorderSide(color: violet3F9D),
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Sale',
                        style: TextStyle(
                          fontSize: 16,
                          color: violet3F9D,
                          fontFamily: "Poppins",
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                })),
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
  CancelSalesDetailsScreenForPhoneOrder({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.customerData,
    required this.cancelReason,
    required this.addedDate,
  });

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
              SalesDetailsContainer_Widget(
                customerData: customerData,
                addedByPhone: addedByPhone,
                addedById: addedById,
                addedByName: addedByName,
                viewFrom: '',
              ),
              sizedBoxHT5,
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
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
                        builder: (context34, salesmanPro, child) {
                      return ListView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: salesmanPro.phoneOrderProductsList.length,
                        itemBuilder: (context, index) {
                          final product =
                              salesmanPro.phoneOrderProductsList[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  // Prevent overflow
                                  flex: 2,
                                  child: Text_Widget(
                                    text:
                                        '${product.name} (${product.quantity} item${product.quantity > 1 ? 's' : ''})',
                                    fontSize: font13,
                                    fontweight: wt500,
                                    color: Colors.black,
                                  ),
                                ),
                                Text_Widget(
                                  text:
                                      '${product.totalPrice.toStringAsFixed(2)} AED',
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
                    }),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 16),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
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
                margin: const EdgeInsets.only(top: 16),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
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
  String phoneOrderId;
  DateTime addedDate;
  RescheduledSalesDetailsForPhoneOrder({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.customerData,
    required this.phoneOrderId,
    required this.addedDate,
  });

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
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            child: Column(
              children: [
                SalesDetailsContainer_Widget(
                  customerData: customerData,
                  addedByPhone: addedByPhone,
                  addedById: addedById,
                  addedByName: addedByName,
                  viewFrom: '',
                ),
                sizedBoxHT15,
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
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
                          builder: (context34, salesmanPro, child) {
                        return ListView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: salesmanPro.phoneOrderProductsList.length,
                          itemBuilder: (context, index) {
                            final product =
                                salesmanPro.phoneOrderProductsList[index];
                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 4.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    // Prevent overflow
                                    flex: 2,
                                    child: Text_Widget(
                                      text:
                                          '${product.name} (${product.quantity} item${product.quantity > 1 ? 's' : ''})',
                                      fontSize: font13,
                                      fontweight: wt500,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Text_Widget(
                                    text:
                                        '${product.totalPrice.toStringAsFixed(2)} AED',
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
                      }),
                    ],
                  ),
                ),
                sizedBoxHT20,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
