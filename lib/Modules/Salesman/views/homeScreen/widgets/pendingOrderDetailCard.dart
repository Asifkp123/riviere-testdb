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
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/updateDeliveryTimeButton.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Widgets/AlertBoxes/alertBox_Approved.dart';
import '../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../../Sales Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart';
import '../../../../SalesManager/modelsScreen/percentage_Model.dart';
import '../../../controllers/salesmanHomeScreenController.dart';
import '../../../models/SalesManPhoneOrderModel.dart';

class PendingOrderDetailCard extends StatefulWidget {
  EnquiryModel items;
  final List<String>? ordersCount;
  final String? customerName;
  final bool isFromSalesmanRoute;
  String addedById;
  String addedByName;
  String addedByPhone;
  String userJobRole;
  String from;
  dynamic building;
  bool? isHideShareButton;
  PendingOrderDetailCard({
    super.key,
    this.ordersCount,
    this.customerName,
    this.isFromSalesmanRoute = false,
    required this.items,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.userJobRole,
    required this.from,
    this.building,
    this.isHideShareButton = true,
  });

  @override
  State<PendingOrderDetailCard> createState() => _PendingOrderDetailCardState();
}

class _PendingOrderDetailCardState extends State<PendingOrderDetailCard> {
  bool _isShowingLoader = false;
  void showCustomLoader(BuildContext context) {
    if (_isShowingLoader) return;
    _isShowingLoader = true;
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
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ).then((_) {
      _isShowingLoader = false;
    });
  }

  void hideCustomLoader(BuildContext context) {
    if (_isShowingLoader && mounted) {
      Navigator.pop(context);
      _isShowingLoader = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    SalesExecutiveProvider salesExecutivePro =
        Provider.of<SalesExecutiveProvider>(context, listen: false);
    return Consumer2<SalesManProvider, SalesmenHomescreenProvider>(
        builder: (context12, salesmanPro, salesmanHomePro, child) {
      return InkWell(
        onTap: () => runOnce(() async {
          print(
              '**********in pending order detail carwwwwwwwwwwwwwwd **********');
          print(widget.addedById);

          if (salesmanPro.customerDetailsLoading) {
            showCustomLoader(context);
            return;
          }
          final BuildContext savedContext = context;

          salesmanPro.customerDetailsLoader(true);
          showCustomLoader(context);

          salesmanPro.toggleDismiss();
          salesmanPro.positiveOnlyGrandTotal = 0;

          try {
            switch (salesmanHomePro.selectedStatusCategory) {
              case "Pending":
                final prefs = await SharedPreferences.getInstance();
                final region = prefs.getString('regionId');

                // if (region != null && region.isNotEmpty) {
                //   salesmanPro.fetchCoupons(region);
                // }

                if (widget.addedById.isNotEmpty) {
                  salesmanPro.fetchCouponsStaff(widget.addedById);
                }

                var customerDetailsModel = await salesmanPro
                    .getCustomerDetails(widget.items.customerId);

                salesmanPro.toggleDismiss();
                salesmanPro.clearProducts();
                if (customerDetailsModel != null) {
                  salesmanPro
                      .clearSaleDetailsControllers(customerDetailsModel!);
                }
                salesmanPro.clearExtraAgreementControllers();
                salesmanPro.resetSalesSummaryValues();
                salesmanPro.clearReturnControllers();
                salesmanPro.clearLostControllers();
                salesmanPro.clearCancelAgreement();
                salesmanPro.notifyAgreementPdf(false);
                salesmanPro.resetAllProductPrices();
                salesmanPro.resetSaleState();

                print(
                    '${(customerDetailsModel?.extraRequestedCount ?? 0)} Extraaa ');

                if (customerDetailsModel != null) {
                  bool isDeliveryToday = salesmanPro
                      .isDeliveryToday(salesmanPro.dateController.text);

                  if (isDeliveryToday) {
                    salesExecutivePro.clearQrControllers();
                    salesExecutivePro.clearCouponQRVariables();
                    // await salesmanPro.fetchAndApplyApprovedPetBottlePrices(customerDetailsModel.customerId);
                    salesmanPro.showOtherProducts(customerDetailsModel);
                    await salesExecutivePro.fetchPetBottlesAndAccessories(
                        customerDetailsModel.region);
                    salesmanPro.fetchPetBottlesAndTissue();
                    salesmanPro.clearProducts();
                    salesmanPro.salesDetailsGrandTotalSum(customerDetailsModel);
                    salesmanPro.notifySalesShowCount(customerDetailsModel);
                    await salesmanPro.getFiveGallonProductId();
                    salesmanPro.getCustomerCoupons(widget.items.region,
                        customerId: customerDetailsModel.customerId);
                    salesmanPro.setApprovedFocCount(
                        (customerDetailsModel.extraRequestedCount ?? 0));
                    salesmanPro.setMFocDetails(
                        (customerDetailsModel.extraRequestedMFOCCount ?? 0));
                    salesmanPro.getFiveGallonProductId();
                    salesmanPro.clearSelectedCouponsInitial();
                    log("Start getCustomerCoupons 222222222222");
                    log(widget.from);
                    salesExecutivePro.fetchPetBottleFocStatus(customerDetailsModel.customerId);
                    log("3333333333");

                    hideCustomLoader(context);
                    await Future.delayed(const Duration(milliseconds: 200));
                      print("hehehehehe "+customerDetailsModel.customerId!);
                    callNext(
                      SalesDetailsScreen(
                        customerData: customerDetailsModel,
                        addedByPhone: widget.addedByPhone,
                        addedById: widget.addedById,
                        addedByName: widget.addedByName,
                        fromWhere: 'SALES',
                        phoneOrderId: '',
                        userDesignation: '',
                        fromShiftLocation: '',
                      ),
                      savedContext,
                    );
                  } else {
                    hideCustomLoader(context);
                    await Future.delayed(const Duration(milliseconds: 200));
                    showSnackbar(savedContext, "Sales not allowed today");
                  }
                } else {
                  hideCustomLoader(context);
                  await Future.delayed(const Duration(milliseconds: 200));
                  ScaffoldMessenger.of(savedContext).showSnackBar(
                    const SnackBar(content: Text('Customer details not found')),
                  );
                }
                break;

              case "Completed":
                await salesmanPro.fetchSalesCompletedDetails(
                  savedContext,
                  widget.items.customerId,
                  widget.addedByPhone,
                  widget.addedById,
                  widget.addedByName,
                  'SALE',
                  "",
                  onBeforeNavigate: () => hideCustomLoader(context),
                );
                break;

              case "Cancelled":
                await salesmanPro.fetchCustomerAndCancelledDetails(
                  savedContext,
                  widget.items.customerId,
                  widget.addedByPhone,
                  widget.addedById,
                  widget.addedByName,
                  widget.userJobRole,
                  "",
                  onBeforeNavigate: () => hideCustomLoader(context),
                );
                break;
            }
          } catch (e) {
            hideCustomLoader(context);
            print(e);
          } finally {
            hideCustomLoader(context);
            salesmanPro.customerDetailsLoader(false);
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
                  Row(
                    children: [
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
                              padding:
                                  const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                              child: Text_Widget(
                                text: widget.items.customerCategory,
                                fontSize: font11,
                                color: blue3F9D,
                              ),
                            ),
                          ],
                        ),
                      ),
                      widget.items.isPetBottleCustomer == 'YES'?  sizedBoxWT3:SizedBox(),
                      widget.items.isPetBottleCustomer == 'YES'? Image.asset('assets/petBottles/petBottleCustomerIcon.png',scale: 27,):SizedBox()
                    ],
                  ),

                  // Right Section: Icons Row
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (widget.items.isNewCustomerEnquiry == "FALSE")
                          const Icon(
                            Icons.circle,
                            size: 13.5,
                            color: greenCF08,
                          ),
                        if (widget.items.dndStatus == "YES")
                          const Icon(
                            Icons.remove_circle,
                            size: 13.5,
                            color: red30000,
                          ),
                        if (widget.items.vacationStatus == "YES")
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
                          width: width * .74,
                          child: Text_Widget(
                            text: widget.items.buildingName,
                            fontSize: font14,
                            fontweight: wt500,
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
              CustomerCardWidget(
                items: widget.items,
                shareToDriverWidget: widget.isHideShareButton == false
                    ? shareToDriver(context)
                    : null,
              ),
              if (widget.items.commonCustomerRemark.isNotEmpty) ...[
                const SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Text(
                          widget.items.commonCustomerRemark,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: blue3F9D,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              
            ],
          ),
        ),
      );
    });
  }

  Widget shareToDriver(BuildContext context) {
    final isShared =
        widget.building.selectedCustomerIds.contains(widget.items.customerId);

    return InkWell(
      onTap: () {
        if (!isShared) {
          showAssignCustomerConfirmAlert(
            context: context,
            buildingId: widget.items.buildingId,
            buildingName: widget.items.buildingName,
            customerId: widget.items.customerId,
            section: widget.items.section,
            onSuccess: () {
              setState(() {
                widget.building.selectedCustomerIds
                    .add(widget.items.customerId);
              });

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  backgroundColor: Colors.green,
                  content: Center(child: Text("Shared Successfully")),
                ),
              );
            },
          );
        } else {
          showSnackbar(context, "Already shared ");
        }
      },
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 31,
        width: 31,
        decoration: BoxDecoration(
          color: isShared ? orange9500 : blue8ED0,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Image.asset(
          "assets/icons/shareDeliverIcon (2).png",
          color: whiteFFFF,
          scale: 4,
        ),
      ),
    );
  }
}

class PendingOrderDetailForDriver extends StatefulWidget {
  EnquiryModel items;
  final List<String>? ordersCount;
  final String? customerName;
  final bool isFromSalesmanRoute;
  String addedById;
  String addedByName;
  String addedByPhone;
  String userJobRole;
  String userDesignation;
  PendingOrderDetailForDriver(
      {super.key,
      this.ordersCount,
      this.customerName,
      this.isFromSalesmanRoute = false,
      required this.items,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone,
      required this.userJobRole,
      required this.userDesignation});

  @override
  State<PendingOrderDetailForDriver> createState() =>
      _PendingOrderDetailForDriverState();
}

class _PendingOrderDetailForDriverState
    extends State<PendingOrderDetailForDriver> {
  bool _isShowingLoader = false;
  void showCustomLoader(BuildContext context) {
    if (_isShowingLoader) return;
    _isShowingLoader = true;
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
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ).then((_) {
      _isShowingLoader = false;
    });
  }

  void hideCustomLoader(BuildContext context) {
    if (_isShowingLoader) {
      Navigator.pop(context);
      _isShowingLoader = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    SalesExecutiveProvider salesExecutivePro =
        Provider.of<SalesExecutiveProvider>(context, listen: false);
    return Consumer<SalesManProvider>(builder: (context12, salesmanPro, child) {
      return InkWell(
        onTap: () => runOnce(() async {
          SalesmenHomescreenProvider salesmanHomePro =
              Provider.of<SalesmenHomescreenProvider>(context, listen: false);
          DriverProvider driverPro =
              Provider.of<DriverProvider>(context, listen: false);
          if (salesmanPro.customerDetailsLoading) {
            showCustomLoader(context);
            return;
          }
          showCustomLoader(context);
          salesmanPro.customerDetailsLoader(true);
          salesmanPro.toggleDismiss();

          try {
            switch (driverPro.currentTabAssigned) {
              case "Pending":
                final prefs = await SharedPreferences.getInstance();
                final region = prefs.getString('regionId');
                if (widget.addedById.isNotEmpty) {
                  salesmanPro.fetchCouponsStaff(widget.addedById);
                }

                salesmanPro.toggleDismiss();
                // List<String>? staffRouteId = prefs.getStringList('routeId');
                salesmanPro.clearExtraAgreementControllers();
                salesmanPro.resetSalesSummaryValues();
                salesmanPro.clearReturnControllers();
                salesmanPro.clearLostControllers();
                salesmanPro.clearCancelAgreement();
                salesmanPro.notifyAgreementPdf(false);

                var customerDetailsModel = await salesmanPro
                    .getCustomerDetails(widget.items.customerId);
                if (customerDetailsModel != null) {
                  salesmanPro
                      .clearSaleDetailsControllers(customerDetailsModel!);
                }
                salesmanPro.resetSalesSummaryValues();
                if (customerDetailsModel != null) {
                  salesmanPro.getCustomerCoupons(customerDetailsModel.region,
                      customerId: customerDetailsModel.customerId);
                  // salesmanPro.checkStockAvailable(customerDetailsModel!.route);
                  log("Start clearng couponQrVariables ${customerDetailsModel.approvedFocBottles}");
                  salesExecutivePro.clearCouponQRVariables();
                  log("Start clearng qrControllers");
                  salesExecutivePro.clearQrControllers();
                  log("Start showOtherProducts");
                  // await salesmanPro.fetchAndApplyApprovedPetBottlePrices(customerDetailsModel.customerId);
                  salesmanPro.showOtherProducts(customerDetailsModel);
                  await salesExecutivePro.fetchPetBottlesAndAccessories(
                      customerDetailsModel.region);
                  salesmanPro.fetchPetBottlesAndTissue();
                  log("Start getFiveGallonProductId 2");
                  await salesmanPro.getFiveGallonProductId();
                  salesmanPro.resetSaleState();();
                  log("Start salesDetailsGrandTotalSum");

                  salesmanPro.salesDetailsGrandTotalSum(customerDetailsModel);
                  log("Start notifySalesShowCount");
                  salesmanPro.notifySalesShowCount(customerDetailsModel);
                  salesmanPro.setApprovedFocCount(
                      (customerDetailsModel.extraRequestedCount ?? 0));
                  salesmanPro.setMFocDetails(
                      (customerDetailsModel.extraRequestedMFOCCount ?? 0));
                  salesExecutivePro.fetchPetBottleFocStatus(customerDetailsModel.customerId);
                  salesmanPro.clearSelectedCouponsInitial();
                  if (prefs.getString('job_role') != 'Sales Manager') {
                    print('**********in driver pending **********');
                    hideCustomLoader(context);
                    callNext(
                      SalesDetailsScreen(
                        customerData: customerDetailsModel,
                        addedByPhone: widget.addedByPhone,
                        addedById: widget.addedById,
                        addedByName: widget.addedByName,
                        fromWhere: 'DRIVER',
                        phoneOrderId: '',
                        userDesignation: widget.userDesignation,
                        fromShiftLocation: '',
                      ),
                      context,
                    );
                  } else {
                    hideCustomLoader(context);
                  }
                } else {
                  hideCustomLoader(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Customer details not found')),
                  );
                }
                break;
              case "Completed":
                await salesmanPro.fetchSalesCompletedDetails(
                  context,
                  widget.items.customerId,
                  widget.addedByPhone,
                  widget.addedById,
                  widget.addedByName,
                  'SALE',
                  "",
                  onBeforeNavigate: () => hideCustomLoader(context),
                );
                break;
              case "Cancelled":
                await salesmanPro.fetchCustomerAndCancelledDetails(
                  context,
                  widget.items.customerId,
                  widget.addedByPhone,
                  widget.addedById,
                  widget.addedByName,
                  widget.userJobRole,
                  "",
                  onBeforeNavigate: () => hideCustomLoader(context),
                );
                break;
              default:
                hideCustomLoader(context);
                break;
            }
          } catch (error) {
            hideCustomLoader(context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: ${error.toString()}')),
            );
          } finally {
            hideCustomLoader(context);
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
                  Row(
                    children: [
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
                              padding:
                                  const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                              child: Text_Widget(
                                text: widget.items.customerCategory,
                                fontSize: font11,
                                color: blue3F9D,
                              ),
                            ),
                          ],
                        ),
                      ),
                      widget.items.isPetBottleCustomer == 'YES'?  sizedBoxWT3:SizedBox(),
                      widget.items.isPetBottleCustomer == 'YES'? Image.asset('assets/petBottles/petBottleCustomerIcon.png',scale: 27,):SizedBox(),
                    ],
                  ),

                  // Right Section: Icons Row
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (widget.items.isNewCustomerEnquiry == "FALSE")
                          const Icon(
                            Icons.circle,
                            size: 13.5,
                            color: greenCF08,
                          ),
                        if (widget.items.dndStatus == "YES")
                          const Icon(
                            Icons.remove_circle,
                            size: 13.5,
                            color: red30000,
                          ),
                        if (widget.items.vacationStatus == "YES")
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
                          width: width * .76,
                          child: Text_Widget(
                            text: widget.items.buildingName,
                            fontSize: font14,
                            fontweight: wt500,
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
              CustomerCardWidget(
                items: widget.items,
              )
            ],
          ),
        ),
      );
    });
  }
}

// pending list for phone order
class PendingOrderDetailCard_PhoneOrder extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String userDesignation;
  SalesManPhoneOrderModel customerData;
  String fromWhere;
  PendingOrderDetailCard_PhoneOrder(
      {super.key,
      this.ordersCount,
      this.customerName,
      this.isFromSalesmanRoute = false,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone,
      required this.userDesignation,
      required this.customerData,
      required this.fromWhere});
  final List<String>? ordersCount;
  final String? customerName;
  final bool isFromSalesmanRoute;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    SalesExecutiveProvider salesExecutivePro =
        Provider.of<SalesExecutiveProvider>(context, listen: false);

    bool isSalesExecutive = fromWhere == 'SALES_EXECUTIVE' ||
        fromWhere == 'Sales Executive' ||
        userDesignation == 'Sales Executive';

    bool isOrderAssignedToRoute = customerData.assignedRoute.trim().isNotEmpty &&
        customerData.assignedRoute.trim() != 'None' &&
        customerData.assignedRoute.trim() != 'Unassigned';

    return Consumer2<SalesManProvider, SalesmenHomescreenProvider>(
        builder: (context12, salesmanPro, salesmanHomePro, child) {
      return InkWell(
        onTap: () async {
          if (fromWhere == 'BRANCH_MANAGER') {
            return;
          }

          if (isSalesExecutive && isOrderAssignedToRoute) {
            _showReadOnlyOrderDetailsDialog(context, customerData);
            return;
          }

          if (customerData.acknowledgmentStatus == 'PENDING') {
            _showAcceptTaskDialog(context, customerData, salesmanPro);
            return;
          }

          if (customerData.acknowledgmentStatus == 'REJECTED') {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                  content: Text("Task was rejected. Cannot proceed.")),
            );
            return;
          }

          if (salesmanPro.customerDetailsLoading) {
            showCustomSnackBar(context);
            return;
          }

          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (dialogContext) => WillPopScope(
              onWillPop: () async => false,
              child: Center(
                child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5),
              ),
            ),
          );

          try {
            salesmanPro.toggleDismiss();
            salesmanPro.clearExtraAgreementControllers();
            salesmanPro.resetSalesSummaryValues();
            salesmanPro.clearReturnControllers();
            salesmanPro.clearLostControllers();
            salesmanPro.clearCancelAgreement();
            salesmanPro.notifyAgreementPdf(false);
            var customerDetailsModel =
                await salesmanPro.getCustomerDetails(customerData.customerId);
            if (customerDetailsModel == null) {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Customer details not found')),
              );
              return;
            }
            salesmanPro.clearSaleDetailsControllers(customerDetailsModel);
            salesmanPro.resetSalesSummaryValues();
            salesmanPro.getCustomerCoupons(customerDetailsModel.region,
                customerId: customerDetailsModel.customerId);
            final prefs = await SharedPreferences.getInstance();
            List<String>? staffRouteId = prefs.getStringList('routeId');
            // salesmanPro.checkStockAvailable(staffRouteId!.first);
            salesExecutivePro.clearCouponQRVariables();
            salesExecutivePro.clearQrControllers();
            await salesExecutivePro
                .fetchPetBottlesAndAccessories(customerDetailsModel.region);
            await salesmanPro.fetchPetBottlesAndTissue();
            log("Start getFiveGallonProductId");
            await salesmanPro.getFiveGallonProductId();
            log("Start fetchPhoneOrderProducts 3");
            await salesmanPro
                .fetchPhoneOrderProducts(customerData.phoneOrderId);
            log("Start showOtherProducts");
            // await salesmanPro.fetchAndApplyApprovedPetBottlePrices(customerDetailsModel.customerId);
            salesmanPro.showOtherProducts(customerDetailsModel);
            log("Start salesDetailsGrandTotalSum");
            salesmanPro.salesDetailsGrandTotalSum(customerDetailsModel);
            salesmanPro.notifySalesShowCount(customerDetailsModel);
            salesmanPro.resetSaleState();
            salesmanPro.clearSelectedCouponsInitial();
            salesExecutivePro.fetchPetBottleFocStatus(customerDetailsModel.customerId);
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }

            if (!context.mounted) return;
            if (customerData.referenceCode.isNotEmpty && salesmanPro.referenceCode.isEmpty) {
              salesmanPro.referenceCode = customerData.referenceCode;
            }
            if (customerData.bankTransferStatus.isNotEmpty && salesmanPro.bankTransferStatus.isEmpty) {
              salesmanPro.bankTransferStatus = customerData.bankTransferStatus;
              salesmanPro.paymentLinkStatus = customerData.bankTransferStatus;
            }
            if (customerData.confirmedImage != null && salesmanPro.phoneOrderConfirmedImage == null) {
              salesmanPro.phoneOrderConfirmedImage = customerData.confirmedImage;
            }
            if (customerData.transactionImage != null && salesmanPro.phoneOrderTransactionImage == null) {
              salesmanPro.phoneOrderTransactionImage = customerData.transactionImage;
            }
            print("hehehehehasdasdasdsade "+customerDetailsModel.customerId!);
            callNext(
              SalesDetailsScreen(
                newfrom: fromWhere,
                customerData: customerDetailsModel,
                addedByPhone: addedByPhone,
                addedById: addedById,
                addedByName: addedByName,
                fromWhere: 'PHONE_ORDER',
                phoneOrderId: customerData.phoneOrderId,
                userDesignation: userDesignation,
                fromShiftLocation: '',
              ),
              context,
            );
          } catch (e) {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
            print(e);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error loading customer details: $e')),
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

                  const Spacer(),
                  fromWhere == 'BRANCH_MANAGER' ||
                          (isSalesExecutive && isOrderAssignedToRoute)
                      ? const SizedBox()
                      : customerData.deliveryTime.isNotEmpty
                          ? EditDeliveryTimeButton(
                              deliveryTime: customerData.deliveryTime,
                              customerId: customerData.customerId,
                              phoneOrderId: customerData.phoneOrderId,
                            )
                          : UpdateDeliveryTimeButton(
                              deliveryTime: customerData.deliveryTime,
                              customerId: customerData.customerId,
                              phoneOrderId: customerData.phoneOrderId)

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
                          width: width * .65,
                          child: Text_Widget(
                            text: customerData.buildingName,
                            fontSize: font14,
                            fontweight: wt500,
                          ),
                        ),
                      )
                    ],
                  ),
                  customerData.isPetBottleCustomer == 'YES'? Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Image.asset('assets/petBottles/petBottleCustomerIcon.png',scale: 27,),
                  ):SizedBox(),

                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (customerData.isNewCustomerEnquiry == "FALSE")
                          const Icon(
                            Icons.circle,
                            size: 13.5,
                            color: greenCF08,
                          ),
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
                  alignment: Alignment.topLeft,
                  child: customerData.urgentOrder == "Yes"
                      ? Text_Widget(
                          text: "Very urgent",
                          fontSize: font14,
                          fontweight: wt500,
                          color: Colors.red,
                        )
                      : const SizedBox.shrink()),
              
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
                        ),
                      ),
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
                      
              Align(
                  alignment: Alignment.topLeft,
                  child: customerData.customerMessage != ''
                      ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "Customer message",
                              fontSize: font14,
                              fontweight: wt500,
                              color: Colors.blueAccent,
                            ),
                            Text_Widget(
                              text: " : ",
                              fontSize: font14,
                              fontweight: wt500,
                              color: Colors.blueAccent,
                            ),
                            SizedBox(
                              width: width/2.4,
                              child: Text_Widget(
                                text: customerData.customerMessage,
                                fontSize: font14,
                                fontweight: wt500,
                                color: Colors.blueAccent,
                              ),
                            ),
                          ],
                        )
                      : const SizedBox.shrink()),
              if (customerData.customerMessage != '' &&
                  customerData.customerMessage != null)
                const SizedBox.shrink(),
              if (isSalesExecutive && isOrderAssignedToRoute)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border:
                          Border.all(color: Colors.amber.shade300, width: 0.8),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.lock_outline,
                            size: 14, color: Colors.amber.shade900),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            "Assigned to Route: ${customerData.assignedRoute.isNotEmpty ? customerData.assignedRoute : customerData.route} (Read Only)",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Colors.amber.shade900,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              // if (isSalesExecutive &&
              //     (customerData.acknowledgmentStatus == 'ACCEPTED' ||
              //         customerData.acknowledgedBy.isNotEmpty))
              //   Padding(
              //     padding: const EdgeInsets.only(top: 6.0),
              //     child: Container(
              //       width: double.infinity,
              //       padding: const EdgeInsets.symmetric(
              //           horizontal: 10, vertical: 8),
              //       decoration: BoxDecoration(
              //         color: const Color(0xFFE8F5E9),
              //         borderRadius: BorderRadius.circular(10),
              //         border:
              //             Border.all(color: Colors.green.shade400, width: 0.8),
              //       ),
              //       child: Row(
              //         children: [
              //           Icon(Icons.check_circle,
              //               size: 16, color: Colors.green.shade700),
              //           const SizedBox(width: 8),
              //           Expanded(
              //             child: Column(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 Text(
              //                   "Accepted by: ${customerData.acknowledgedBy.isNotEmpty ? customerData.acknowledgedBy : 'Route Staff'}",
              //                   style: TextStyle(
              //                     fontSize: 12,
              //                     fontWeight: FontWeight.w600,
              //                     color: Colors.green.shade900,
              //                   ),
              //                 ),
              //                 if (customerData.acknowledgedAt != null)
              //                   Text(
              //                     "Accepted time: ${DateFormat('dd-MM-yyyy hh:mm a').format(customerData.acknowledgedAt!)}",
              //                     style: TextStyle(
              //                       fontSize: 11,
              //                       fontWeight: FontWeight.w400,
              //                       color: Colors.green.shade800,
              //                     ),
              //                   ),
              //               ],
              //             ),
              //           ),
              //         ],
              //       ),
              //     ),
              //   ),
              if (customerData.customerMessageNew.trim().isNotEmpty) ...[
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue.shade200, width: 0.8),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.message_outlined, size: 16, color: blue3F9D),
                      const SizedBox(width: 6),
                      const Text(
                        "Customer Message: ",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: blue3F9D,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          customerData.customerMessageNew,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              if (customerData.acknowledgmentStatus == 'PENDING' &&
                  fromWhere != 'BRANCH_MANAGER' &&
                  !(isSalesExecutive && isOrderAssignedToRoute))
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                  child: Row(
                    children: [
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            _showAcceptTaskDialog(
                                context, customerData, salesmanPro);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text("Accept",
                              style: TextStyle(color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ),
              if (customerData.acknowledgmentStatus == 'REJECTED')
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      "Task Rejected",
                      style: TextStyle(
                          color: Colors.red, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    });
  }

  void _showReadOnlyOrderDetailsDialog(
      BuildContext context, SalesManPhoneOrderModel order) {
    showReadOnlyOrderDetailsDialog(context, order);
  }

  void _showAcceptTaskDialog(BuildContext context,
      SalesManPhoneOrderModel phoneOrder, SalesManProvider sPro) {
    showDialog(
      context: context,
      builder: (dialogContext) => Consumer<SalesManProvider>(
        builder: (consumerContext, salesmanPro, child) {
          int index = salesmanPro.saleManPhoneOrdersList
              .indexWhere((e) => e.phoneOrderId == phoneOrder.phoneOrderId);
          SalesManPhoneOrderModel latestOrder = index != -1
              ? salesmanPro.saleManPhoneOrdersList[index] as SalesManPhoneOrderModel
              : phoneOrder;

          return Dialog(
            // Using Dialog for cleaner sizing control
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 1. Icon Header
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: const Color(0xFFE8EFFF),
                    child: const Icon(Icons.calendar_month_rounded,
                        color: Color(0xFF0052CC), size: 28),
                  ),
                  const SizedBox(height: 20),

                  // 2. Title
                  const Text(
                    "Accept Task?",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 3. Description
                  const Text(
                    "By accepting this task, you're committing to complete it by the deadline. This action will assign the task to your personal queue.",
                    textAlign: TextAlign.start, // Left aligned in your UI
                    style: TextStyle(
                      color: Color(0xFF475569),
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 4. Deadline Container (Styled like the UI)
                  InkWell(
                    onTap: () {
                      salesmanPro.clearScheduledControllers();
                      _showEditDeliveryTimeDialog(
                          dialogContext,
                          latestOrder.customerId,
                          latestOrder.phoneOrderId,
                          salesmanPro);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5FF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.access_time_filled,
                              size: 18, color: Color(0xFF0052CC)),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              latestOrder.deliveryTime.isNotEmpty
                                  ? "Due ${latestOrder.deliveryTime}"
                                  : "Expected delivery time",
                              style: const TextStyle(
                                color: Color(0xFF0F172A),
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          const Icon(Icons.edit,
                              size: 16, color: Color(0xFF0052CC)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // 5. Action Buttons
                  ElevatedButton(
                    // onPressed: () {
                    //   if (latestOrder.deliveryTime.isEmpty) {
                    //     ScaffoldMessenger.of(dialogContext).showSnackBar(
                    //       const SnackBar(
                    //           content:
                    //               Text("Please select delivery time first")),
                    //     );
                    //   } else {
                    //     Navigator.pop(dialogContext);
                    //     salesmanPro.updatePhoneOrderAcknowledgmentStatus(
                    //         latestOrder.phoneOrderId, 'ACCEPTED', context);
                    //   }
                    // },
                    onPressed: () async {
                      if (latestOrder.deliveryTime.isEmpty) {
                        ScaffoldMessenger.of(dialogContext).showSnackBar(
                          const SnackBar(content: Text("Please select delivery time first")),
                        );
                        return;
                      }


                      Navigator.pop(dialogContext);

                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (_) =>  Center(
                          child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5),
                        ),
                      );

                      try {
                        await salesmanPro.updatePhoneOrderAcknowledgmentStatus(
                          latestOrder.phoneOrderId, 'ACCEPTED', context,
                        );
                      } catch (e) {
                        print(e);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Failed to accept task")),
                        );
                      } finally {

                        if (Navigator.canPop(context)) Navigator.pop(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0052CC),
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 54),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      elevation: 0,
                    ),
                    child: const Text("Accept",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 54),
                      side: const BorderSide(color: Color(0xFFCBD5E1)),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: const Text(
                      "Cancel",
                      style: TextStyle(
                          color: Color(0xFF475569),
                          fontWeight: FontWeight.w600,
                          fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showEditDeliveryTimeDialog(BuildContext context, String customerId,
      String phoneOrderId, SalesManProvider salesmanPro) {
    showDialog(
      context: context,
      builder: (BuildContext context85) {
        return AlertDialog(
          backgroundColor: const Color(0xFFF8FAFC),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Center(
            child: Text(
              "Select Delivery Time",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B)),
            ),
          ),
          content: Consumer<SalesManProvider>(
            builder: (context48, salesmanPro, child) {
              return SizedBox(
                height: 140,
                width: 320,
                child: GridView.builder(
                  shrinkWrap: true,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 2.2,
                  ),
                  itemCount: salesmanPro.getAvailableSlots().length,
                  itemBuilder: (BuildContext context55, int index) {
                    bool isSelected =
                        salesmanPro.selectedScheduleIndex == index;
                    return GestureDetector(
                      onTap: () {
                        salesmanPro.updateRescheduleTime(
                            index, salesmanPro.getAvailableSlots()[index]);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF0052CC)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF0052CC)
                                : const Color(0xFFE2E8F0),
                            width: 1.5,
                          ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                      color: const Color(0xFF0052CC)
                                          .withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4))
                                ]
                              : null,
                        ),
                        child: Center(
                          child: Text(
                            salesmanPro.getAvailableSlots()[index],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.w500,
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF475569),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context85),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 48),
                        side: const BorderSide(color: Color(0xFFCBD5E1)),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text("Cancel",
                          style: TextStyle(
                              color: Color(0xFF475569),
                              fontWeight: FontWeight.w600)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (salesmanPro.rescheduledDeliveryTime.isEmpty) {
                          showToast('Please select a time slot');
                          return;
                        }
                        salesmanPro.editDeliveryTime(
                            customerId, phoneOrderId, context85);
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 48),
                        backgroundColor: const Color(0xFF0052CC),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text("Update",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

void showReadOnlyOrderDetailsDialog(
    BuildContext context, SalesManPhoneOrderModel order) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return ReadOnlyOrderDetailsBottomSheet(order: order);
    },
  );
}

class ReadOnlyOrderDetailsBottomSheet extends StatefulWidget {
  final SalesManPhoneOrderModel order;
  const ReadOnlyOrderDetailsBottomSheet({super.key, required this.order});

  @override
  State<ReadOnlyOrderDetailsBottomSheet> createState() =>
      _ReadOnlyOrderDetailsBottomSheetState();
}

class _ReadOnlyOrderDetailsBottomSheetState
    extends State<ReadOnlyOrderDetailsBottomSheet> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final salesmanPro =
          Provider.of<SalesManProvider>(context, listen: false);
      salesmanPro.fetchPhoneOrderProducts(widget.order.phoneOrderId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    final salesHomePro =
        Provider.of<SalesmenHomescreenProvider>(context, listen: false);
    final currentTabUpper = salesHomePro.currentTabPhoneOrder.toUpperCase();
    final statusUpper = order.phoneOrderStatus.toUpperCase();

    final isCancelled = statusUpper == 'CANCELLED' ||
        statusUpper == 'CANCELED' ||
        currentTabUpper == 'CANCELLED';
    final isRescheduled =
        statusUpper == 'RESCHEDULED' || currentTabUpper == 'RESCHEDULED';
    final isCompleted =
        statusUpper == 'COMPLETED' || currentTabUpper == 'COMPLETED';

    return Consumer<SalesManProvider>(
      builder: (context, salesmanPro, child) {
        return SafeArea(
          child: Container(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.85,
            ),
            decoration: const BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Order Details',
                        fontSize: 18,
                        fontweight: wt600,
                        color: Colors.black,
                      ),
                      Container(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text_Widget(
                          text: order.phoneOrderStatus,
                          fontSize: 12,
                          fontweight: wt600,
                          color: blue3F9D,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.amber.shade300),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.lock_outline,
                            size: 16, color: Colors.amber.shade900),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            "Assigned to Route: ${order.assignedRoute.isNotEmpty ? order.assignedRoute : order.route} (Read Only)",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.amber.shade900,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  _buildReadOnlySectionTitle("Customer Details"),
                  _buildReadOnlyDetailItem("Customer Name", order.customerName),
                  _buildReadOnlyDetailItem("Customer ID", order.customerId),
                  _buildReadOnlyDetailItem("Phone Number", order.customerPhone),
                  _buildReadOnlyDetailItem("Category", order.customerCategory),
                  if (order.customerCode.isNotEmpty)
                    _buildReadOnlyDetailItem("Customer Code", order.customerCode),
          
                  const Divider(height: 24),
          
                  _buildReadOnlySectionTitle("Delivery & Location"),
                  _buildReadOnlyDetailItem(
                      "Building",
                      "${order.buildingName} ${order.buildingNumber}".trim()),
                  _buildReadOnlyDetailItem(
                      "Floor / Room",
                      "Floor: ${order.floor}, Room: ${order.roomNumber}".trim()),
                  if (order.location.isNotEmpty)
                    _buildReadOnlyDetailItem("Location", order.location),
                  _buildReadOnlyDetailItem(
                      "Delivery Time",
                      order.deliveryTime.isNotEmpty
                          ? order.deliveryTime
                          : "Not set"),
          
                  const Divider(height: 24),
          
                  _buildReadOnlySectionTitle("Order Summary"),
                  if (salesmanPro.phoneOrderProductsLoading)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.0),
                      child: Center(
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: blue3F9D,
                          ),
                        ),
                      ),
                    )
                  else ...[
                    Builder(
                      builder: (context) {
                        final isCompleted = order.phoneOrderStatus.toUpperCase() == 'COMPLETED';
                        final int fiveGallonCount = isCompleted
                            ? (salesmanPro.orderedFiveGallonBottles > 0
                                ? salesmanPro.orderedFiveGallonBottles
                                : order.fiveGallonBottle)
                            : (order.fiveGallonBottle > 0
                                ? order.fiveGallonBottle
                                : salesmanPro.orderedFiveGallonBottles);
                        final bool hasFiveGallonInList = salesmanPro
                            .phoneOrderProductsList
                            .any((p) =>
                                p.category.toLowerCase().contains("five gallon") ||
                                p.name.toLowerCase().contains("five gallon"));
          
                        final List<Widget> summaryItems = [];
          
                        if (!hasFiveGallonInList && fiveGallonCount > 0) {
                          summaryItems.add(_buildReadOnlyDetailItem(
                              "Five Gallon Bottles", "$fiveGallonCount Bottles"));
                        }
          
                        for (final product in salesmanPro.phoneOrderProductsList) {
                          String label = product.name.isNotEmpty
                              ? product.name
                              : product.category;
                          String qtyString =
                              "${product.quantity} ${product.quantity == 1 ? 'item' : 'items'}";
                          if (product.totalPrice > 0) {
                            qtyString +=
                                " (${product.totalPrice.toStringAsFixed(2)} AED)";
                          }
                          summaryItems.add(_buildReadOnlyDetailItem(label, qtyString));
                        }
          
                        if (summaryItems.isEmpty) {
                          summaryItems.add(_buildReadOnlyDetailItem(
                              "Five Gallon Bottles", "${order.fiveGallonBottle} Bottles"));
                        }
          
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: summaryItems,
                        );
                      },
                    ),
                  ],
                  if (order.paymentMode.isNotEmpty && !isCancelled && !isRescheduled)
                    _buildReadOnlyDetailItem("Payment Mode", order.paymentMode),
                  if (order.bankTransferStatus.isNotEmpty && !isCancelled && !isRescheduled && !isCompleted)
                    _buildReadOnlyDetailItem(
                        "Payment Status", order.bankTransferStatus),
          
                  if (isCancelled ||
                      order.cancelReason.isNotEmpty ||
                      order.cancelledByName.isNotEmpty) ...[
                    const Divider(height: 24),
                    _buildReadOnlySectionTitle("Cancellation Details"),
                    if (order.cancelReason.isNotEmpty)
                      _buildReadOnlyDetailItem(
                          "Cancelled Reason", order.cancelReason),
                    if (order.cancelledByName.isNotEmpty)
                      _buildReadOnlyDetailItem(
                          "Cancelled By", order.cancelledByName),
                  ],
          
                  if (order.customerMessage.isNotEmpty) ...[
                    const Divider(height: 24),
                    _buildReadOnlySectionTitle("Customer Message"),
                    Text(
                      order.customerMessage,
                      style: const TextStyle(
                          fontSize: 13, color: Colors.blueAccent),
                    ),
                  ],
          
                  if (order.acknowledgmentStatus == 'ACCEPTED' ||
                      order.acknowledgedBy.isNotEmpty) ...[
                    const Divider(height: 24),
                    _buildReadOnlySectionTitle("Task Acknowledgment"),
                    _buildReadOnlyDetailItem(
                        "Accepted By",
                        order.acknowledgedBy.isNotEmpty
                            ? order.acknowledgedBy
                            : "Route Staff"),
                    if (order.acknowledgedAt != null)
                      _buildReadOnlyDetailItem(
                          "Accepted Time",
                          DateFormat('dd-MM-yyyy hh:mm a')
                              .format(order.acknowledgedAt!)),
                  ],
          
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: PrimaryButton_Widget(
                      text: "Close",
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildReadOnlySectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: blue3F9D,
        ),
      ),
    );
  }

  Widget _buildReadOnlyDetailItem(String label, String value) {
    if (value.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                  fontWeight: FontWeight.w400),
            ),
          ),
          const Text(" :  ",
              style: TextStyle(fontSize: 13, color: Colors.grey)),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black,
                  fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

class CompleteOrderDetailCard extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  CompleteOrderDetailCard(
      {super.key,
      this.ordersCount,
      this.customerName,
      this.isFromSalesmanRoute = false,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone});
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
                    const Icon(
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
              const Expanded(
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
      this.isFromSalesmanRoute = false,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone});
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
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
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
              const Expanded(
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

class PendingOrderDetailCardAdmin extends StatelessWidget {
  CustomerModel items;
  final List<String>? ordersCount;
  final String? customerName;
  final bool isFromSalesmanRoute;
  String addedById;
  String addedByName;
  String addedByPhone;
  String userJobRole;
  String from;
  PendingOrderDetailCardAdmin(
      {super.key,
      this.ordersCount,
      this.customerName,
      this.isFromSalesmanRoute = false,
      required this.items,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone,
      required this.userJobRole,
      required this.from});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    SalesExecutiveProvider salesExecutivePro =
        Provider.of<SalesExecutiveProvider>(context, listen: false);
    return Consumer2<SalesManProvider, SalesmenHomescreenProvider>(
        builder: (context12, salesmanPro, salesmanHomePro, child) {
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
                salesmanPro.clearExtraAgreementControllers();
                salesmanPro.resetSalesSummaryValues();
                salesmanPro.clearReturnControllers();
                salesmanPro.clearLostControllers();
                salesmanPro.clearCancelAgreement();
                salesmanPro.notifyAgreementPdf(false);
                var customerDetailsModel =
                    await salesmanPro.getCustomerDetails(items.customerId);
                if (customerDetailsModel == null) {
                  await Future.delayed(const Duration(milliseconds: 500));
                  customerDetailsModel =
                      await salesmanPro.getCustomerDetails(items.customerId);
                }
                if (customerDetailsModel == null) {
                  await Future.delayed(const Duration(milliseconds: 500));
                  customerDetailsModel =
                      await salesmanPro.getCustomerDetails(items.customerId);
                }
                if (customerDetailsModel != null) {
                  // salesmanPro.checkStockAvailable(customerDetailsModel.routeId);
                  salesExecutivePro.clearCouponQRVariables();
                  salesExecutivePro.clearQrControllers();
                  // await salesmanPro.fetchAndApplyApprovedPetBottlePrices(customerDetailsModel.customerId);
                  salesmanPro.showOtherProducts(customerDetailsModel);
                  salesmanPro.fetchPetBottlesAndTissue();
                  await salesmanPro.getFiveGallonProductId();
                  salesmanPro.salesDetailsGrandTotalSum(customerDetailsModel);
                  salesmanPro.notifySalesShowCount(customerDetailsModel);
                  salesmanPro.resetSaleState();
                  salesmanPro.clearSelectedCouponsInitial();
                  salesExecutivePro.fetchPetBottleFocStatus(customerDetailsModel.customerId);
                  print('**********in admin pending **********');
                  if (from != 'salesman' && from != 'driver') {
                    callNext(
                      SalesDetailsScreen(
                        customerData: customerDetailsModel,
                        addedByPhone: addedByPhone,
                        addedById: addedById,
                        addedByName: addedByName,
                        fromWhere: 'SALES',
                        phoneOrderId: '',
                        userDesignation: userJobRole,
                        fromShiftLocation: '',
                      ),
                      context,
                    );
                  }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Customer details not found')),
                  );
                }
                break;
              case "Completed":
                await salesmanPro.fetchSalesCompletedDetails(
                    context,
                    items.customerId,
                    addedByPhone,
                    addedById,
                    addedByName,
                    'SALE',
                    "");
                break;
              case "Cancelled":
                await salesmanPro.fetchCustomerAndCancelledDetails(
                    context,
                    items.customerId,
                    addedByPhone,
                    addedById,
                    addedByName,
                    userJobRole,
                    "");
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
                          padding:
                              const EdgeInsets.only(top: 3, bottom: 3, left: 5),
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
                        padding: const EdgeInsets.only(left: 8, right: 10),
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
              CustomerCardWidgetAdmin(
                items: items,
              )
            ],
          ),
        ),
      );
    });
  }
}

Future<void> showAssignCustomerConfirmAlert({
  required BuildContext context,
  required String buildingId,
  required String buildingName,
  required String section,
  required String customerId,
  required Function onSuccess,
}) async {
  SalesManProvider salesManProvider =
      Provider.of<SalesManProvider>(context, listen: false);

  return showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          "Confirm",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: const Text(
          "Do you want to assign this customer to the driver?",
          style: TextStyle(fontSize: 15),
        ),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
            child: const Text("Assign"),
            onPressed: () async {
              Navigator.pop(context); // close alert

              // Call your single-customer assignment function
              await salesManProvider.shareSingleCustomerToDriver(
                buildingId: buildingId,
                buildingName: buildingName,
                section: section,
                customerId: customerId,
              );

              // optional callback
              onSuccess();
            },
          ),
        ],
      );
    },
  );
}
