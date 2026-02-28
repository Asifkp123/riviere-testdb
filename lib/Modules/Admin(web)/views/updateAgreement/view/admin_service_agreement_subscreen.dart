  // import 'package:flutter/material.dart';
  // import 'package:provider/provider.dart';
  // import 'package:riviere/Constants/fontSize.dart';
  // import 'package:riviere/Constants/myColors.dart';
  // import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
  // import 'package:riviere/Modules/Sales%20Executive/models/customerDetailsModel.dart';
  // import 'package:riviere/Modules/Admin(web)/views/updateAgreement/view/admin_subservice_agreement_cancel.dart';
  // import 'package:riviere/Modules/Admin(web)/views/updateAgreement/view/admin_subservice_agreement_extra.dart';
  // import 'package:riviere/Modules/Admin(web)/views/updateAgreement/view/admin_subservice_agreement_lost.dart';
  // import 'package:riviere/Modules/Admin(web)/views/updateAgreement/view/admin_subserviceagreement_return.dart';
  // import 'package:riviere/Modules/Admin(web)/views/updateAgreement/view/admin_subservice_screen_tabbar.dart';
  // import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
  // import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
  // import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
  //
  // import '../../../../../../../Constants/my_functions.dart';
  // import '../../../../Sales Executive/views/homeScreen/view/phoneOrderScreen/view/service_agreement_subscreen.dart';
  //
  // class AdminServiceAgreementSubscreen extends StatefulWidget {
  //   final CustomerDetailsModel customerData;
  //   final String fromWhere;
  //   final String phoneOrderId;
  //   final String fromShiftLocation;
  //
  //   const AdminServiceAgreementSubscreen(
  //       {super.key,
  //       required this.customerData,
  //       required this.fromWhere,
  //       this.phoneOrderId = '',
  //       required this.fromShiftLocation});
  //
  //   @override
  //   State<AdminServiceAgreementSubscreen> createState() =>
  //       _AdminServiceAgreementSubscreenState();
  // }
  //
  // class _AdminServiceAgreementSubscreenState
  //     extends State<AdminServiceAgreementSubscreen> {
  //   @override
  //   void initState() {
  //     super.initState();
  //     final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
  //     final salesExPro =
  //         Provider.of<SalesExecutiveProvider>(context, listen: false);
  //
  //     WidgetsBinding.instance.addPostFrameCallback((_) async {
  //       // salesmanPro.setStockReturnCheck(widget.fromShiftLocation);
  //       // print("widget.fromShiftLocation${widget.fromShiftLocation}");
  //       // salesmanPro.clearExtraAgreementSelections();
  //       // salesExPro.resetAccessoriesSelection();
  //       // salesmanPro.clearServiceAgreementData();
  //       // Provider.of<ServiceAgreementProviderForSalesMan>(context, listen: false)
  //       //     .onCategorySelected("Extra");
  //       // await salesExPro.fetchExtraAgreementAccessories(context);
  //       // await salesmanPro.fetchAllAccessoriesForServiceAgreement(context);
  //     });
  //   }
  //
  //   @override
  //   Widget build(BuildContext context) {
  //     var height = MediaQuery.of(context).size.height;
  //     var width = MediaQuery.of(context).size.width;
  //     return Consumer<SalesManProvider>(builder: (context, salesmanPro, child) {
  //       return Scaffold(
  //         backgroundColor: whiteF7F7,
  //         appBar: CommonAppbarWidget(
  //           title: 'Service Agreement',
  //           isBackVisible: true,
  //           back: () {
  //             // Navigator.pop(context);
  //             // salesmanPro.clearServiceAgreementData();
  //           },
  //         ),
  //         body: Padding(
  //           padding: const EdgeInsets.symmetric(horizontal: 16.0),
  //           child: DefaultTabController(
  //             length: 4,
  //             child: SizedBox(
  //               height: height,
  //               child: Column(
  //                 children: [
  //                   const SizedBox(
  //                     height: 10,
  //                   ),
  //                   AdminSubserviceScreenTabbar(
  //                     onCategorySelected: (category) {
  //                       Provider.of<ServiceAgreementProviderForSalesMan>(context,
  //                               listen: false)
  //                           .onCategorySelected(category);
  //                     },
  //                   ),
  //                   const SizedBox(
  //                     height: 10,
  //                   ),
  //                   Expanded(
  //                     child: Consumer<ServiceAgreementProviderForSalesMan>(
  //                       builder: (context, provider, child) {
  //                         switch (provider.serviceAgreementCategory) {
  //                           case "Extra":
  //                             return AdminSubserviceAgreementExtra(
  //                                 customerData: widget.customerData);
  //                           case "Return":
  //                             return AdminSubServiceAgreementReturn(
  //                               customerData: widget.customerData,
  //                               fromShiftLocation: widget.fromShiftLocation,
  //                             );
  //
  //                           case "Lost":
  //                             return AdminSubserviceAgreementLost(
  //                                 customerData: widget.customerData);
  //                           case "Cancel":
  //                             return AdminSubserviceAgreementCancel(
  //                                 customerData: widget.customerData);
  //                           default:
  //                             return Container();
  //                         }
  //                       },
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ),
  //         floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
  //         floatingActionButton:
  //             Consumer2<ServiceAgreementProviderForSalesMan, SalesManProvider>(
  //           builder: (context1, provider, salesmanPro, child) {
  //             bool isVisible = false;
  //
  //             if (provider.serviceAgreementCategory == "Extra" &&
  //                 salesmanPro.extraAgreementGrandTotal > 0) {
  //               isVisible = true;
  //             } else if (provider.serviceAgreementCategory == "Return" &&
  //                 salesmanPro.returnGrandTotal > 0) {
  //               isVisible = true;
  //             } else if (provider.serviceAgreementCategory == "Lost" &&
  //                 salesmanPro.lostGrandTotal > 0) {
  //               isVisible = true;
  //             } else if (provider.serviceAgreementCategory == "Cancel" &&
  //                 salesmanPro.cancelGrandTotal > 0) {
  //               isVisible = true;
  //             }
  //
  //             return Visibility(
  //               visible: isVisible,
  //               child: Container(
  //                 color: whiteFFFF,
  //                 padding:
  //                     const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
  //                 child: PrimaryButton_Widget(
  //                   text: 'Submit',
  //                   onPressed: () {
  //                           // Existing logic
  //                           if (provider.serviceAgreementCategory == "Return" &&
  //                               widget.fromShiftLocation !=
  //                                   'Shift location page') {
  //                             // salesmanPro.addServiceAgreement(
  //                             //     context,
  //                             //     widget.customerData,
  //                             //     provider.serviceAgreementCategory,
  //                             //     salesmanPro.returnBottleIsStockReturn,
  //                             //     widget.phoneOrderId,
  //                             //     widget.fromWhere);
  //                             Navigator.push(
  //                                 context,
  //                                 MaterialPageRoute(
  //                                     builder: (context) =>
  //                                         OrderCancelCompletedSalesDetailsScreen(
  //                                           fromWhere: "Service Agreement Return",
  //                                           customerData: widget.customerData,
  //                                         )));
  //                           } else {
  //                             Navigator.push(
  //                                 context,
  //                                 MaterialPageRoute(
  //                                     builder: (context) =>
  //                                         OtpVerificationSalesManScreen(
  //                                           customerData: widget.customerData,
  //                                           fromWhere: widget.fromWhere,
  //                                           serviceAgreementCategory:
  //                                               provider.serviceAgreementCategory,
  //                                           phoneOrderId: widget.phoneOrderId,
  //                                           isStockReturn: salesmanPro
  //                                               .returnBottleIsStockReturn,
  //                                         )));
  //                           }
  //                         },
  //                 ),
  //               ),
  //             );
  //           },
  //         ),
  //       );
  //     });
  //   }
  // }
