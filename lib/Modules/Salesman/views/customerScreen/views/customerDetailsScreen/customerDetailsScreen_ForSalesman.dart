import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/Dialogs/showMarkVacationDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/EditCustomerProfileScreen/editCustomerDetails.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/salesScreen_ForSalesman.dart';
import 'package:riviere/Modules/Salesman/widgets/coupone_section_in_customer_details.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/TextFormField_Widget.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../../SalesManager/views/Customers/views/Customer HomeScreen/Customer Details/CustomerDetails_Activity.dart';
import '../../../../Dialogs/markVacation.dart';
import '../../../../Dialogs/serviceRequest_ForSM.dart';
import '../../../../controllers/ServiceRequestControllers.dart';
import '../../../../controllers/customerDetailScreenController.dart';
import '../../../../controllers/salesmanHomeScreenController.dart';
import '../../../../controllers/serviceAgreementController.dart';
import '../PhoneOrderFroCustomer/ServiceAgreementForCustomerDetails/ServiceAgreementForCustomerDetails.dart';
import 'in_hand_product_for_salesman.dart';
import 'phoneOrdersScreen_ForSalesman.dart';
import 'update_foc_price_screen.dart';

class CustomerDetailsScreenForSalesman extends StatefulWidget {
  final CustomerDetailsModel customerData;
  String addedById;
  String addedByName;
  String addedByPhone;
  String fromWhere;
  CustomerDetailsScreenForSalesman(
      {super.key,
      this.showEditButton = false,
      required this.customerData,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone,
      required this.fromWhere});
  final bool? showEditButton;

  @override
  State<CustomerDetailsScreenForSalesman> createState() => _CustomerDetailsScreenForSalesmanState();
}

class _CustomerDetailsScreenForSalesmanState extends State<CustomerDetailsScreenForSalesman> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
      salesExPro.fetchPriceApprovalStatus(
          widget.customerData.customerId, widget.customerData.enquiryId);
    });
  }

  @override
  Widget build(BuildContext context) {
    var customerData = widget.customerData;
    var addedById = widget.addedById;
    var addedByName = widget.addedByName;
    var addedByPhone = widget.addedByPhone;
    var fromWhere = widget.fromWhere;

    String customerStatus = customerData.customerStatus.isEmpty ? "-" : customerData.customerStatus;
    String dbStatus = customerData.dbStatus.isEmpty ? "-" : customerData.dbStatus;

    String displayStatus = customerStatus;
    if (dbStatus.toUpperCase() == "CANCEL" &&
        customerStatus.toUpperCase() == "INACTIVE") {
      displayStatus = "CANCEL";
    } else if (customerStatus.toUpperCase() == "INACTIVE") {
      displayStatus = "INACTIVE";
    }

    Color statusColor;

    switch (displayStatus.toUpperCase()) {
      case 'PENDING':
        statusColor = const Color(0xFFFFA726);
        break;
      case 'ACTIVE':
        statusColor = const Color(0xFF4CAF50);
        break;
      case 'CANCELLED':
      case 'CANCEL':
      case 'INACTIVE':
        statusColor = const Color(0xFFC62828);
        break;
      case 'VACATION':
        statusColor = const Color(0xFF91C4BF);
        break;
      default:
        statusColor = Colors.black;
    }

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var container = WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, customerData); // return updated data
        return false; // prevent default pop (since we already popped)
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: whiteFFFF,
        ),
        child: Row(
          children: [
            const CircleAvatar(
              backgroundColor: yellowFBE6,
              child: ImageIcon(AssetImage('assets/icons/markVacation_Img.png'),
                  color: yellowD300, size: 20),
            ),
            sizedBoxWT10,
            Text_Widget(
              text: "Mark Vacation",
              fontSize: font14,
            ),
            const Spacer(),
            IconButton(
              onPressed: () {
                showMarkVacationDialog(context);
              }
              //  => showMarkVacationDialog(context)
              ,
              icon: const Icon(
                Icons.navigate_next_outlined,
              ),
            ),
          ],
        ),
      ),
    );
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Customer Details',
        onBackPressed: () {
          // Navigator.pop(context);
          Navigator.pop(context, customerData);
          print("dmksdmvomsdovm ${customerData.enableDndStatus}");
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Consumer2<MainProvider, SalesExecutiveProvider>(
                  builder: (context565, value, v, _) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: grey.withOpacity(0.1),
                        spreadRadius: 0.5,
                        blurRadius: 1,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sizedBoxHT10,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              sizedBoxHT10,
                              const CircleAvatar(
                                radius: 22,
                                backgroundColor: whiteFFFF,
                                backgroundImage:
                                    AssetImage('assets/icons/person2_Icon.png'),
                              ),
                            ],
                          ),
                          sizedBoxWT10,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: customerData.customerName,
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: customerData.customerPhone,
                                fontSize: font14,
                              ),
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: blueF3FF,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.person_2_outlined,
                                      color: blue3F9D,
                                      size: 12,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 2),
                                      child: Text_Widget(
                                        text: customerData.classification,
                                        fontSize: font10,
                                        color: blue3F9D,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          widget.customerData.isPetBottleCustomer == 'YES'?  sizedBoxWT3:SizedBox(),
                          widget.customerData.isPetBottleCustomer == 'YES'? Image.asset('assets/petBottles/petBottleCustomerIcon.png',scale: 27,):SizedBox(),
                          sizedBoxWT3,
                          if (widget.customerData.isNewCustomerEnquiry == "FALSE")
                            const Icon(
                              Icons.circle,
                              size: 13.5,
                              color: greenCF08,
                            ),
                          // Consumer<SalesExecutiveProvider>(
                          //   builder: (context, value, child) {
                          //     if (value.isEditFOC) return const SizedBox();
                          //
                          //     return IconTextButton_Widget(
                          //       image: 'assets/icons/edit_Icon.png',
                          //       label: 'Edit',
                          //       onPressed: () {
                          //         value.setFoc(customerData.approvedFocBottles
                          //             .toString());
                          //         value.toggleFOCEdit(true);
                          //       },
                          //       backgroundColor: blue8ED0,
                          //       iconColor: whiteFFFF,
                          //       width: 70,
                          //       height: 30,
                          //       borderRadius: 4,
                          //     );
                          //   },
                          // ),
                        ],
                      ),

                      Row(
                        children: [
                          FittedBox(
                            child: Container(
                              margin: const EdgeInsets.only(top: 16),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 11, horizontal: 20),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: greyF4F5,
                              ),
                              child: Column(
                                children: [
                                  Text_Widget(
                                      text: 'Customer Status',
                                      fontSize: font10),
                                  sizedBoxHT3,
                                  Text_Widget(
                                    text: displayStatus,
                                    fontSize: font16,
                                    fontweight: wt700,
                                    color: statusColor,
                                  )
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(top: 16),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 11, horizontal: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: greyF4F5,
                              ),
                              child: Column(
                                children: [
                                  Text_Widget(
                                      text: 'Weekly Average Consumption',
                                      fontSize: font10),
                                  sizedBoxHT3,
                                  Consumer<SalesExecutiveProvider>(
                                      builder: (context3, sxP, child) {
                                    return Text_Widget(
                                      text: sxP.customerAverageConsumption
                                          .toString(),
                                      fontSize: font16,
                                      fontweight: wt700,
                                      color: blue8ED0,
                                    );
                                  }),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          InkWell(
                            onTap: () {
                              print('map Button clicked');
                              launchMaps(customerData.latitude,
                                  customerData.longitude);
                            },
                            child: Image.asset(
                              'assets/mapButton.png',
                              scale: 2.5,
                            ),
                          ),
                          sizedBoxWT20,
                          InkWell(
                            onTap: () {
                              whatsappLaunch(
                                  number: customerData.customerPhone,
                                  message: '');
                            },
                            child: Image.asset(
                              'assets/whatsAppButton.png',
                              scale: 2.5,
                            ),
                          ),
                          sizedBoxWT20,
                          InkWell(
                            onTap: () {
                              launchUrl(Uri.parse(
                                  "tel://${customerData.customerPhone}"));
                            },
                            child: Image.asset(
                              'assets/callButton.png',
                              scale: 2.3,
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Consumer<SalesExecutiveProvider>(
                        builder: (context, salesExPro, child) {
                          String statusText = "Price Approval: N/A";
                          Color statusColor = grey9B9B;

                          if (salesExPro.priceApprovalStatus == "PENDING") {
                            statusText = "Price Approval: Pending";
                            statusColor = Colors.orange;
                          } else if (salesExPro.priceApprovalStatus == "APPROVED") {
                            statusText = "Price Approval: Approved";
                            statusColor = green00A82A;
                          } else if (salesExPro.priceApprovalStatus == "REJECTED") {
                            statusText = "Price Approval: Rejected";
                            statusColor = Colors.red;
                          } else {
                            // If no status is found in provider, don't show anything or show N/A
                            return const SizedBox();
                          }

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: statusText,
                                color: statusColor,
                                fontSize: font12,
                                fontweight: wt500,
                              ),
                              if (salesExPro.priceApprovalStatus == "REJECTED") ...[
                                sizedBoxHT5,
                                Text_Widget(
                                  text: "Rejected Customer Price: ${salesExPro.rejectedCustomerPrice} AED",
                                  color: grey9B9B,
                                  fontSize: font11,
                                  fontweight: wt400,
                                ),
                                sizedBoxHT5,
                                Text_Widget(
                                  text: "Customer Price: ${salesExPro.revertedRegionPrice} AED",
                                  color: grey9B9B,
                                  fontSize: font11,
                                  fontweight: wt400,
                                ),
                              ],
                              sizedBoxHT10,
                            ],
                          );
                        },
                      ),

                      // Text_Widget(
                      //     text: customerData.appro,
                      //     color: grey9B9B,
                      //     fontSize: font12),
                      // sizedBoxHT10,

                      // Consumer<SalesExecutiveProvider>(
                      //   builder: (context, value4, child) {
                      //     if (!value4.isEditFOC) return const SizedBox();
                      //
                      //     return Row(
                      //       crossAxisAlignment: CrossAxisAlignment.center,
                      //       mainAxisAlignment: MainAxisAlignment.center,
                      //       children: [
                      //         Expanded(
                      //           flex: 3,
                      //           child: TextFormField_Widget(
                      //             inputFormatters: [
                      //               FilteringTextInputFormatter.digitsOnly
                      //             ],
                      //             keyboardType: TextInputType.number,
                      //             controller: value4.enquiryCustomerFOCBottleCt,
                      //             title: "FOC Bottles",
                      //             onChanged: (String value) {
                      //               value4.fetchBottlePriceCalculation(value);
                      //             },
                      //             validator: (value) {
                      //               return null;
                      //             },
                      //           ),
                      //         ),
                      //         const SizedBox(width: 15),
                      //         Consumer<SalesExecutiveProvider>(
                      //           builder: (context, value, child) {
                      //             if (!value.isEditFOC) return const SizedBox();
                      //
                      //             return Expanded(
                      //               flex: 1,
                      //               child: Column(
                      //                 children: [
                      //                   const SizedBox(height: 30),
                      //                   value.isSavingFOC
                      //                       ? const SizedBox(
                      //                           width: 18,
                      //                           height: 18,
                      //                           child:
                      //                               CircularProgressIndicator(
                      //                             strokeWidth: 2,
                      //                             color: Colors.blue,
                      //                           ),
                      //                         )
                      //                       : IconTextButton_Widget(
                      //                           label: value.isSavingFOC
                      //                               ? ''
                      //                               : 'Save',
                      //                           onPressed: () async {
                      //                             final foc = int.tryParse(value
                      //                                     .enquiryCustomerFOCBottleCt
                      //                                     .text) ??
                      //                                 0;
                      //
                      //                             if (foc <= 0) {
                      //                               ScaffoldMessenger.of(
                      //                                       context)
                      //                                   .showSnackBar(
                      //                                 const SnackBar(
                      //                                   content: Text(
                      //                                       'Please enter FOC bottle count'),
                      //                                   backgroundColor:
                      //                                       Colors.red,
                      //                                 ),
                      //                               );
                      //                               return;
                      //                             }
                      //
                      //                             if (foc ==
                      //                                 customerData
                      //                                     .approvedFocBottles) {
                      //                               ScaffoldMessenger.of(
                      //                                       context)
                      //                                   .showSnackBar(
                      //                                 const SnackBar(
                      //                                   content: Text(
                      //                                       'This FOC bottle count is already approved'),
                      //                                   backgroundColor:
                      //                                       Colors.orange,
                      //                                   duration: Duration(
                      //                                       seconds: 2),
                      //                                 ),
                      //                               );
                      //                               return;
                      //                             }
                      //                             if (foc ==
                      //                                 customerData
                      //                                     .approvedFocBottles) {
                      //                               ScaffoldMessenger.of(
                      //                                       context)
                      //                                   .showSnackBar(
                      //                                 const SnackBar(
                      //                                   content: Text(
                      //                                       'This FOC bottle count is already approved'),
                      //                                   backgroundColor:
                      //                                       Colors.orange,
                      //                                   duration: Duration(
                      //                                       seconds: 2),
                      //                                 ),
                      //                               );
                      //                               return;
                      //                             }
                      //                             await value
                      //                                 .saveFocBottleDetails(
                      //                               requestedBottles: foc,
                      //                               context: context,
                      //                               customerId:
                      //                                   customerData.customerId,
                      //                               enquiryId:
                      //                                   customerData.enquiryId,
                      //                               userName: addedByName,
                      //                               userPhone: addedByPhone,
                      //                               userId: addedById,
                      //                             );
                      //
                      //                             value.toggleFOCEdit(false);
                      //                           },
                      //                           backgroundColor: blue8ED0,
                      //                           iconColor: whiteFFFF,
                      //                           width: 70,
                      //                           height: 40,
                      //                           borderRadius: 4,
                      //                           image:
                      //                               'assets/icons/edit_Icon.png',
                      //                         ),
                      //                 ],
                      //               ),
                      //             );
                      //           },
                      //         ),
                      //       ],
                      //     );
                      //   },
                      // ),

                      if (int.tryParse(v.enquiryCustomerFOCBottleCt.text) !=
                          (customerData.approvedFocBottles))
                        Column(
                          children: [
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Requested Bottles",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            // Text_Widget(
                            //     text: customerData.focBottlesCount.toString(),
                            //     fontSize: font14),
                            Text_Widget(
                              text: v.enquiryCustomerFOCBottleCt.text,
                              fontSize: font14,
                            ),
                          ],
                        ),
                      if (customerData.approvedFocBottles > 0)
                        Column(
                          children: [
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Total FOC Bottles",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                              text: customerData.approvedFocBottles != 0
                                  ? customerData.approvedFocBottles.toString()
                                  : customerData.focBottlesCount.toString(),
                              fontSize: font14,
                            ),
                          ],
                        ),

                      // Text_Widget(
                      //     text: customerData.focBottlesCount.toString(),
                      //     fontSize: font14),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (customerData.customerCode.trim().isNotEmpty)
                            SizedBox(
                              width: width / 2.5,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Customer Code",
                                    color: grey9B9B,
                                    fontSize: font12,
                                  ),
                                  sizedBoxHT5,
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Flexible(
                                        child: Text_Widget(
                                          text: customerData.customerCode,
                                          fontSize: font14,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      InkWell(
                                        onTap: () {
                                          Clipboard.setData(ClipboardData(text: customerData.customerCode));
                                          Fluttertoast.showToast(
                                            msg: "Customer Code copied",
                                            toastLength: Toast.LENGTH_SHORT,
                                            gravity: ToastGravity.BOTTOM,
                                          );
                                        },
                                        child: const Icon(
                                          Icons.copy_rounded,
                                          size: 16,
                                          color: blue3F9D,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                          if (customerData.customerCode.trim().isNotEmpty)
                            sizedBoxWT14,

                          SizedBox(
                            width: width / 2.5,
                            child: Column(
                              crossAxisAlignment: customerData.customerCode.trim().isNotEmpty
                                  ? CrossAxisAlignment.end
                                  : CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: "Customer ID",
                                  color: grey9B9B,
                                  fontSize: font12,
                                ),
                                sizedBoxHT5,
                                Text_Widget(
                                  text: customerData.customerId.isNotEmpty
                                      ? customerData.customerId
                                      : "NIL",
                                  fontSize: font14,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),           
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: width / 2.5,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                    text: "Region",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.region,
                                    fontSize: font14),
                              ],
                            ),
                          ),
                          sizedBoxWT14,
                          SizedBox(
                            width: width / 2.5,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text_Widget(
                                    text: "Route",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.route,
                                    fontSize: font14),
                              ],
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: width / 2.5,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                    text: "Phone Number",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Flexible(
                                      child: Text_Widget(
                                          text: customerData.customerPhone,
                                          fontSize: font14),
                                    ),
                                    const SizedBox(width: 6),
                                    InkWell(
                                      onTap: () {
                                        Clipboard.setData(ClipboardData(text: customerData.customerPhone));
                                        Fluttertoast.showToast(
                                          msg: "Phone Number copied",
                                          toastLength: Toast.LENGTH_SHORT,
                                          gravity: ToastGravity.BOTTOM,
                                        );
                                      },
                                      child: const Icon(
                                        Icons.copy_rounded,
                                        size: 16,
                                        color: blue3F9D,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWT14,
                          SizedBox(
                            width: width / 2.5,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text_Widget(
                                    text: "WhatsApp Number",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.whatsappNumber,
                                    fontSize: font14),
                              ],
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                              text: "Location",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(
                              text: customerData.location.isNotEmpty ? customerData.location : "Nil",
                              fontSize: font14),
                        ],
                      ),
                      sizedBoxHT10,

                      // Expanded content
                      if (value.isExpanded)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: width / 2.5,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                          text: "Building Name",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.buildingName,
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                                sizedBoxWT14,
                                SizedBox(
                                  width: width / 2.5,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text_Widget(
                                          text: "Building Number",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.buildingNumber,
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT10,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: width / 2.5,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                          text: "Floor",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.floor,
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                                sizedBoxWT14,
                                SizedBox(
                                  width: width / 2.5,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text_Widget(
                                          text: "Room",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.roomNumber,
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT10,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                    text: "Building Location",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.buildingLocation.isNotEmpty
                                        ? customerData.buildingLocation
                                        : "Nil",
                                    fontSize: font14),
                              ],
                            ),
                            sizedBoxHT10,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: width / 2.5,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                          text: "Street",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.streetName,
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                                sizedBoxWT14,
                                SizedBox(
                                  width: width / 2.5,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text_Widget(
                                          text: "Landmark",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.landMark.isNotEmpty ? customerData.landMark : "Nil",
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT10,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                    text: "Main Road",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.mainRoad,
                                    fontSize: font14),
                              ],
                            ),
                            sizedBoxHT10,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                    text: "Service Day",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.serviceDay.map((day) {
                                      final d = day.trim().toLowerCase();
                                      if (d.startsWith('sun')) return 'Sunday';
                                      if (d.startsWith('mon')) return 'Monday';
                                      if (d.startsWith('tue')) return 'Tuesday';
                                      if (d.startsWith('wed')) return 'Wednesday';
                                      if (d.startsWith('thu')) return 'Thursday';
                                      if (d.startsWith('fri')) return 'Friday';
                                      if (d.startsWith('sat')) return 'Saturday';
                                      return day;
                                    }).join(', '),
                                    fontSize: font14),
                              ],
                            ),
                            sizedBoxHT10,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                    text: "Remark",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.remarks,
                                    fontSize: font14),
                              ],
                            ),
                            sizedBoxHT10,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: width / 2.5,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                          text: "Customer Price",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: "${customerData.customerPrice.toStringAsFixed(2)} AED",
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                                sizedBoxWT14,
                                SizedBox(
                                  width: width / 2.5,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text_Widget(
                                          text: "DSR Bottles",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.dsrBottles.toString(),
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT10,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: width / 2.5,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                          text: "Joined Date",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.createdAt != null
                                              ? "${customerData.createdAt!.day.toString().padLeft(2, '0')}-${customerData.createdAt!.month.toString().padLeft(2, '0')}-${customerData.createdAt!.year}"
                                              : "N/A",
                                          fontSize: font14),
                                      if (customerData.customerStatus.trim().toLowerCase() == "inactive") ...[
                                        sizedBoxHT10,
                                        Text_Widget(
                                            text: "Inactive date",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text: customerData.inActiveDate != null
                                                ? "${customerData.inActiveDate!.day.toString().padLeft(2, '0')}-${customerData.inActiveDate!.month.toString().padLeft(2, '0')}-${customerData.inActiveDate!.year}"
                                                : "N/A",
                                            fontSize: font14),
                                      ],
                                    ],
                                  ),
                                ),
                                sizedBoxWT14,
                                SizedBox(
                                  width: width / 2.5,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text_Widget(
                                          text: "Next Service Date",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.lastServiceDate != null
                                              ? DateFormat('dd MMM yyyy').format(customerData.lastServiceDate!.add(const Duration(days: 7)))
                                              : '',
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT10,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                    text: "Added By",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.addedByName,
                                    fontSize: font14),
                              ],
                            ),
                            sizedBoxHT10,
                            if (customerData.classification == "Corporate Customer") ...[
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: width / 2.5,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                            text: "Credit Limit",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text: customerData.creditLimit,
                                            fontSize: font14),
                                      ],
                                    ),
                                  ),
                                  sizedBoxWT14,
                                  SizedBox(
                                    width: width / 2.5,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text_Widget(
                                            text: "Payment Mode",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text: customerData.paymentMode,
                                            fontSize: font14),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              sizedBoxHT10,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: width / 2.5,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                            text: "Payment Terms",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text: customerData.paymentTerm,
                                            fontSize: font14),
                                      ],
                                    ),
                                  ),
                                  sizedBoxWT14,
                                  SizedBox(
                                    width: width / 2.5,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text_Widget(
                                            text: "Credit Customer",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text: customerData.isCreditCustomer,
                                            fontSize: font14),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              sizedBoxHT10,
                            ],
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: customerData.customerPhoneNumbers.length > 1
                                  ? customerData.customerPhoneNumbers
                                      .asMap()
                                      .entries
                                      .where((entry) => entry.key > 0)
                                      .map((entry) {
                                      final index = entry.key;
                                      final number = entry.value;
                                      final label = index == 1
                                          ? "Second Mobile Number"
                                          : index == 2
                                              ? "Third Mobile Number"
                                              : index == 3
                                                  ? "Fourth Mobile Number"
                                                  : "Mobile Number ${index + 1}";

                                      return Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                            text: label,
                                            fontSize: font12,
                                            color: grey9B9B,
                                          ),
                                          sizedBoxHT5,
                                          Text_Widget(
                                            text: number,
                                            fontSize: font14,
                                          ),
                                          sizedBoxHT10,
                                        ],
                                      );
                                    }).toList()
                                  : [],
                            ),

                          ],
                        ),

                      InkWell(
                        onTap: () {
                          value.toggle(); // Toggle function from provider
                        },
                        child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            padding: const EdgeInsets.all(5),
                            width: width / 1.2,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: greyF4F5,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(
                                  text: value.isExpanded
                                      ? 'View Less'
                                      : 'View More',
                                  fontSize: font16,
                                  color: blue3F9D,
                                ),
                              ],
                            )),
                      ),
                    ],
                  ),
                );
              }),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    Expanded(child: Consumer<CustomerDetailsProvider>(
                        builder: (context25, customerPro, child) {
                      return InkWell(
                        onTap: () {
                          print("testttt");
                          DateTime day = DateTime.now();
                          DateTime firstDate = DateTime(
                            day.subtract(const Duration(days: 180)).year,
                            day.subtract(const Duration(days: 180)).month,
                            day.subtract(const Duration(days: 180)).day,
                          );
                          // DateTime firstDate =
                          //     DateTime(day.year, day.month, day.day);
                          DateTime endDate = DateTime(
                              day.year, day.month, day.day, 23, 59, 59, 999);
                          customerPro.defaultSalesDate(firstDate, endDate);
                          customerPro.fetchCustomerActivities(
                              customerData.customerId,
                              startDate: firstDate,
                              endDate: endDate);
                          callNext(
                              CustomerDetailsActivity(
                                from: "SalesMan",
                                customerId: customerData.customerId,
                              ),
                              context);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(14)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'Activity',
                                fontSize: 14,
                                fontweight: wt400,
                              ),
                              const Icon(
                                Icons.arrow_forward_ios_sharp,
                                size: 18,
                                color: black454F,
                              )
                            ],
                          ),
                        ),
                      );
                    })),
                    sizedBoxWT10,
                    Expanded(child: Consumer<CustomerDetailsProvider>(
                        builder: (context25, customerPro, child) {
                      return InkWell(
                        onTap: () {
                          DateTime day = DateTime.now();
                          DateTime firstDate = DateTime(
                            day.subtract(const Duration(days: 180)).year,
                            day.subtract(const Duration(days: 180)).month,
                            day.subtract(const Duration(days: 180)).day,
                          );
                          // DateTime firstDate =
                          //     DateTime(day.year, day.month, day.day);
                          DateTime endDate = DateTime(
                              day.year, day.month, day.day, 23, 59, 59, 999);
                          // CT1745991290047
                          customerPro.defaultSalesDate(firstDate, endDate);
                          customerPro.fetchSalesForCustomer(
                              customerData.customerId, firstDate, endDate);
                          callNext(
                              SalesScreenForSalesman(
                                customerId: customerData.customerId,
                              ),
                              context);
                        },
                        // callNext(const CustomerDetailsSales(), context);

                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(14)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'Sales',
                                fontSize: 14,
                                fontweight: wt400,
                              ),
                              const Icon(
                                Icons.arrow_forward_ios_sharp,
                                size: 18,
                                color: black454F,
                              )
                            ],
                          ),
                        ),
                      );
                    }))
                  ],
                ),
              ),
              sizedBoxHT10,
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: CustomerDetailsCoupons(
                  couponsData: customerData.coupons,
                ),
              ),
              if (fromWhere != 'BRANCH_MANAGER')
                Consumer3<Servicerequestcontrollers, CustomerDetailsProvider,
                        SalesExecutiveProvider>(
                    builder: (context8, pro, customerPro, salesExePro, child) {
                  return InkWell(
                    onTap: () async {
                      salesExePro
                          .fetchFocRequestStatus(customerData.customerId);
                      salesExePro.fetchMarketingFocRequestStatus(
                          customerData.customerId);
                      salesExePro.fetchPriceApprovalStatus(
                          customerData.customerId, customerData.enquiryId);
                      salesExePro.fetchPetBottleDiscountProducts(widget.customerData.customerId);
                      for (var item in salesExePro.petBottleList) {
                        item.isSelected = false;
                        item.salesCountController.clear();
                        // item.priceController.clear();
                        item.focController.clear();
                        item.salesCount = 0;
                        item.price = 0.0;
                      }
                      callNext(
                          UpdateFOCAndPriceScreen(
                              customerData: customerData,
                              addedById: addedById,
                              addedByName: addedByName,
                              addedByPhone: addedByPhone,
                              staffType: 'Salesman'),
                          context);
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      padding:
                          const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: Color(0xFFFFF5EC),
                            child: ImageIcon(AssetImage('assets/editIcons.png'),
                                color: red70000, size: 20),
                          ),
                          sizedBoxWT10,
                          Text_Widget(
                            text: "Requests",
                            fontSize: font14,
                          ),
                          const Spacer(),
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Icon(
                              Icons.navigate_next_outlined,
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                }),

              Consumer2<ServiceAgreementProviderForSalesMan,
                      SalesmenHomescreenProvider>(
                  builder: (context55, serviceProvider, homeProvider, child) {
                return Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                          backgroundColor: greenFCE6,
                          child: Icon(
                            Icons.remove_circle,
                            color: Colors.red,
                          )),
                      sizedBoxWT10,
                      Text_Widget(
                        text: "DND ",
                        fontSize: font14,
                      ),
                      const Spacer(),
                      // Switch(
                      //   value: serviceProvider.isDNDEnabled,
                      //   onChanged: (val) {
                      //     print(customerData.customerId+"iddd");
                      //     serviceProvider.toggleDND(val,customerData.customerId);
                      //   },
                      //   activeColor: Colors.red,
                      // ),

                      Switch(
                        value: serviceProvider.isDNDEnabled,
                        // value: customerData.enableDndStatus!,
                        onChanged: (val) async {
                          final prefs = await SharedPreferences.getInstance();
                          String route = prefs.getString('route') ?? "";
                          String regionId = prefs.getString('regionId') ?? "";
                          String section = prefs.getString('section') ?? "";
                          final routeIdList = prefs.getStringList('routeId');
                          String routeId = (routeIdList != null && routeIdList.isNotEmpty)
                              ? routeIdList.first
                              : '';
                          // If the switch is about to turn ON the DND flag
                          if (val) {
                            final confirmed = await showDialog<bool>(
                              context: context,
                              barrierDismissible: false,
                              builder: (_) => AlertDialog(
                                title: Text(
                                  'Enable DND?',
                                  style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                          fontSize: font14,
                                          fontWeight: wt500,
                                          color: Colors.black)),
                                ),
                                content: Text(
                                  'Are you sure you want to enable DND?',
                                  style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                          fontSize: font14,
                                          fontWeight: wt400,
                                          color: Colors.black)),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(_, false),
                                    child: Text('Cancel',
                                        style: GoogleFonts.poppins(
                                            textStyle: TextStyle(
                                                fontSize: font15,
                                                fontWeight: wt400,
                                                color: Colors.blue))),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.pop(_, true),
                                    child: Text('Confirm',
                                        style: GoogleFonts.poppins(
                                            textStyle: TextStyle(
                                                fontSize: font15,
                                                fontWeight: wt400,
                                                color: Colors.red))),
                                  ),
                                ],
                              ),
                            );
                            if (confirmed != true) return;
                          }

                          SalesManProvider salesManPro =
                              Provider.of<SalesManProvider>(context,
                                  listen: false);
                          await serviceProvider.toggleDND(val,
                              customerData.customerId, customerData, context);

                          // finish(context);
                          // finish(context);
                          DateTime firstDate = DateTime(
                              salesManPro.salesManHomeDateTime.year,
                              salesManPro.salesManHomeDateTime.month,
                              salesManPro.salesManHomeDateTime.day);
                          DateTime endDate = firstDate.add(const Duration(
                              hours: 23, minutes: 59, seconds: 59));
                          switch (homeProvider.selectedStatusCategory) {
                            case "Pending":
                              await salesManPro.fetchSaleBuildings(
                                  'pending',
                                  firstDate,
                                  endDate,
                                  routeId,
                                  route,
                                  regionId,
                                  section);
                              if (salesManPro.filterSalesBuildingsData!
                                  .buildings.isNotEmpty) {
                                if (homeProvider.selectedMode != "Expand") {
                                  salesManPro.collapseAllBuildings();
                                } else {
                                  salesManPro.expandAllBuildings();
                                  homeProvider.toggleMode();
                                }
                              }
                              break;
                            case "Completed":
                              await salesManPro.fetchSaleBuildings(
                                  'completed',
                                  firstDate,
                                  endDate,
                                  routeId,
                                  route,
                                  regionId,
                                  section);
                              if (salesManPro.filterSalesBuildingsData!
                                  .buildings.isNotEmpty) {
                                salesManPro.collapseAllBuildings();
                              }
                              break;
                            default:
                              await salesManPro.fetchSaleBuildings(
                                  'cancelled',
                                  firstDate,
                                  endDate,
                                  routeId,
                                  route,
                                  regionId,
                                  section);
                              if (salesManPro.filterSalesBuildingsData!
                                  .buildings.isNotEmpty) {
                                salesManPro.collapseAllBuildings();
                              }
                              break;
                          }
                        },
                        activeColor: Colors.red,
                      ),
                    ],
                  ),
                );
              }),

              Consumer<ServiceAgreementProviderForSalesMan>(
                  builder: (context55, serviceProvider, child) {
                return InkWell(
                  onTap: () {
                    serviceProvider.fetchServiceAgreementsForCustomer(
                        customerData.customerId, "NEW");
                    callNext(
                        ServiceAgreementsScreenCustomerDetails(
                          customerId: customerData.customerId,
                        ),
                        context);
                  },
                  child: Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: greenFCE6,
                          child: ImageIcon(
                              AssetImage(
                                  'assets/icons/serviceAgreements_Icon.png'),
                              color: greenE100,
                              size: 20),
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: "Service Agreements ",
                          fontSize: font14,
                        ),
                        const Spacer(),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Icon(
                            Icons.navigate_next_outlined,
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }),

              Consumer<CustomerDetailsProvider>(
                  builder: (context25, customerPro, child) {
                return InkWell(
                  onTap: () {
                    DateTime day = DateTime.now();
                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                    DateTime endDate =
                        DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                    customerPro.fetchPhoneOrdersForCustomer(
                        customerData.customerId, firstDate, endDate);
                    customerPro.defaultPhoneOrderDate(day);
                    // customerPro.fetchPhoneOrdersForCustomer("CT1745991290047",firstDate,endDate);
                    callNext(
                        PhoneOrderScreenForSalesman(
                          customerId: customerData.customerId,
                        ),
                        context);
                  },
                  child: Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: blueF0FF,
                          child: ImageIcon(AssetImage('assets/icons/order.png'),
                              color: blue66FF, size: 23),
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: "Phone Order",
                          fontSize: font14,
                        ),
                        const Spacer(),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Icon(
                            Icons.navigate_next_outlined,
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }),
              // if(fromWhere !='BRANCH_MANAGER') Consumer<Servicerequestcontrollers>(
              //     builder: (context8, pro, child) {
              //     return InkWell(
              //       onTap: () {
              //         pro.setSubmittingRequest(false);
              //         showServiceRequestForSMDialog(context,customerData!.customerId,customerData!.customerName,
              //             customerData!.customerPhone,customerData!.classification,customerData!.route,addedByName,customerData);
              //       },
              //       child: Container(
              //         margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              //         padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
              //         decoration: BoxDecoration(
              //           borderRadius: BorderRadius.circular(8),
              //           color: whiteFFFF,
              //         ),
              //         child: Row(
              //           children: [
              //             const CircleAvatar(
              //               backgroundColor: Color(0xFFFFF5EC),
              //               child: ImageIcon(
              //                   AssetImage('assets/icons/power-service.png'),
              //                   color: red70000,
              //                   size: 20),
              //             ),
              //             sizedBoxWT10,
              //             Text_Widget(
              //               text: "Service Request",
              //               fontSize: font14,
              //             ),
              //             const Spacer(),
              //             const Padding(
              //               padding: EdgeInsets.all(8.0),
              //               child: Icon(
              //                 Icons.navigate_next_outlined,
              //               ),
              //             )
              //           ],
              //         ),
              //       ),
              //     );
              //   }
              // ),
              if (fromWhere != 'BRANCH_MANAGER')
                Consumer2<Servicerequestcontrollers, CustomerDetailsProvider>(
                    builder: (context8, pro, customerPro, child) {
                  return InkWell(
                    onTap: () async {
                      customerPro.inHandProductData = {};
                      // print(" Service request tap");
                      print("Current Customer ID: ${customerData.customerId}");
                      // print(" Force loading inHandProductData...");
                      await customerPro
                          .loadInHandProductData(customerData.customerId);

                      // print(inHandProductData: ${customerPro.inHandProductData}");

                      bool hasRequiredProduct = false;
                      var inHandData = customerPro.inHandProductData;

                      if (inHandData['products'] != null) {
                        Map products = inHandData['products'];

                        // print("Products keys: ${products.keys.toList()}");

                        hasRequiredProduct = products.values.any((item) =>
                            item['name'] == "Fresh Hot & Cool Dispenser");

                        // print("Has Fresh Hot & Cool Dispenser: $hasRequiredProduct");
                      } else {
                        // print(" inHandData or products is NULL!");
                      }

                      // if (!hasRequiredProduct) {
                      //   showToast(
                      //       'You do not have the Fresh Hot & Cool Dispenser product.');
                      //   return;
                      // }

                      pro.setSubmittingRequest(false);
                      showServiceRequestForSMDialog(
                          context,
                          customerData.customerId,
                          customerData.customerName,
                          customerData.customerPhone,
                          customerData.classification,
                          customerData.route,
                          addedByName,
                          customerData);
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      padding:
                          const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: Color(0xFFFFF5EC),
                            child: ImageIcon(
                                AssetImage('assets/icons/power-service.png'),
                                color: red70000,
                                size: 20),
                          ),
                          sizedBoxWT10,
                          Text_Widget(
                            text: "Service Request",
                            fontSize: font14,
                          ),
                          const Spacer(),
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Icon(
                              Icons.navigate_next_outlined,
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                }),

              if (fromWhere != 'BRANCH_MANAGER')
                InkWell(
                    onTap: () {
                      showMarkVacationForSMDialog(context, customerData);
                    },
                    child: container),

              /// yasar commented
              // Consumer<CustomerDetailsProvider>(
              //     builder: (context, value, child) {
              //   return InkWell(
              //     onTap: () {
              //       // showShiftLocationForSMDialog(context);
              //       // value.initCustomerData(customerData, context);
              //       callNext(
              //           ShiftLocationForSalesMan(
              //             customerId: customerData.customerId,
              //             regionId: customerData.regionId,
              //             addedById: addedById,
              //             addedByName: addedByName,
              //             addedByPhone:addedByPhone,
              //             addedByType: "SALESMAN",
              //           ),
              //           context);
              //     },
              //     child: Container(
              //       margin:
              //           const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              //       padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
              //       decoration: BoxDecoration(
              //         borderRadius: BorderRadius.circular(8),
              //         color: whiteFFFF,
              //       ),
              //       child: Row(
              //         children: [
              //           const CircleAvatar(
              //             backgroundColor: blueFAFC,
              //             child: ImageIcon(
              //                 AssetImage('assets/icons/shiftCustomer_Icon.png'),
              //                 color: blueC6E1,
              //                 size: 20),
              //           ),
              //           sizedBoxWT10,
              //           Text_Widget(
              //             text: "Shift Location",
              //             fontSize: font14,
              //           ),
              //           const Spacer(),
              //           const Padding(
              //             padding: EdgeInsets.all(8.0),
              //             child: Icon(
              //               Icons.navigate_next_outlined,
              //             ),
              //           )
              //         ],
              //       ),
              //     ),
              //   );
              // }),
              Consumer<CustomerDetailsProvider>(
                  builder: (context25, customerPro, child) {
                return InkWell(
                  onTap: () {
                    customerPro.loadInHandProductData(customerData.customerId);
                    callNext(const InHandProductForSalesman(), context);
                  },
                  child: Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: violet00DA,
                          child: ImageIcon(
                              AssetImage(
                                'assets/icons/inHandIcon.png',
                              ),
                              color: violet100DA,
                              size: 20),
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: "In Hand Products",
                          fontSize: font14,
                        ),
                        const Spacer(),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Icon(
                            Icons.navigate_next_outlined,
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }),
              // if (fromWhere != 'BRANCH_MANAGER')
              //   InkWell(
              //     onTap: () {
              //       callNext(
              //           UpdateFOCAndPriceScreen(
              //             customerData: customerData,
              //             addedById: addedById,
              //             addedByName: addedByName,
              //             addedByPhone: addedByPhone,
              //           ),
              //           context);
              //     },
              //     child: Container(
              //       margin:
              //           const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              //       padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
              //       decoration: BoxDecoration(
              //         borderRadius: BorderRadius.circular(8),
              //         color: whiteFFFF,
              //       ),
              //       child: Row(
              //         children: [
              //           const CircleAvatar(
              //             backgroundColor: Color(0xFFE3F2FD),
              //             child: Icon(
              //               Icons.edit_note,
              //               color: Colors.blue,
              //               size: 24,
              //             ),
              //           ),
              //           sizedBoxWT10,
              //           Text_Widget(
              //             text: "Update FOC & Price",
              //             fontSize: font14,
              //           ),
              //           const Spacer(),
              //           const Padding(
              //             padding: EdgeInsets.all(8.0),
              //             child: Icon(
              //               Icons.navigate_next_outlined,
              //             ),
              //           )
              //         ],
              //       ),
              //     ),
              //   ),
              if (fromWhere != 'BRANCH_MANAGER')
                Consumer<SalesManProvider>(builder: (context25, value, child) {
                    return InkWell(
                      onTap: () {
                        value.fetchComplaintReasonProducts();
                        showRegisterComplaintDialog(
                          context,
                          customerData,
                        );
                      },
                      child: Container(
                        margin:
                            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: whiteFFFF,
                        ),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: Color.fromARGB(26, 227, 0, 0),
                              child: ImageIcon(
                                  AssetImage(
                                    'assets/images/complaints.png',
                                  ),
                                  color: red30000,
                                  size: 20),
                            ),
                            sizedBoxWT10,
                            Text_Widget(
                              text: "Register Complaint",
                              fontSize: font14,
                            ),
                            const Spacer(),
                            const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Icon(
                                Icons.navigate_next_outlined,
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  }
                ),
              sizedBoxHT10,
            ],
          ),
        ),
      ),
    );
  }



  /// single selection ui

  void showRegisterComplaintDialog(
      BuildContext context, CustomerDetailsModel customerData) {
    var width = MediaQuery.of(context).size.width;
    final exe = Provider.of<SalesExecutiveProvider>(context, listen: false);
    final value = Provider.of<SalesManProvider>(context, listen: false);
    String selectedBottleProductId = "";
    String selectedComplaint = "";
    String selectedWaterQualityIssue = "";
    String selectedBottleQualityIssue = "";
    String selectedDeliveryProblem = "";
    String selectedSalesmanBehaviorIssue = "";
    String selectedSubscriptionIssue = "";
    String selectedCoolerProblem = "";
    String selectedBottleDispenserIssueStr = "";
    int bottleCount = 0;
    String? selectedBottleType = '';
    String? selectedSubIssue = '';
    String selectedDamageProductId = '';
    String selectedDamageProductCategory = '';
    String selectedReasonType = '';
    TextEditingController complaintDetailsController = TextEditingController();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF1F1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: StatefulBuilder(
            builder: (context, setState) {
              Widget buildSelectableComplaintType(String complaint) {
                bool isSelected = selectedComplaint == complaint;
                return InkWell(
                  onTap: () {
                    setState(() {
                      selectedComplaint = complaint;
                      selectedBottleType = '';
                      selectedWaterQualityIssue = '';
                      selectedBottleQualityIssue = '';
                      selectedDeliveryProblem = '';
                      selectedSalesmanBehaviorIssue = '';
                      selectedSubscriptionIssue = '';
                      selectedCoolerProblem = '';
                      selectedBottleDispenserIssueStr = '';
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text_Widget(
                          text: complaint,
                          fontSize: 14,
                          fontweight: wt400,
                          color: black1111,
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            border: Border.all(color: blue3F9D, width: 1),
                            shape: BoxShape.circle,
                            color: isSelected ? blue3F9D : Colors.transparent,
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }

              Widget buildWaterQualityOption(String issue, {String docId = '', String categoryName = ''}) {
                bool isSelected = selectedWaterQualityIssue == issue;
                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    setState(() {
                      selectedWaterQualityIssue = issue;
                      selectedSubIssue = issue;
                      selectedDamageProductId = docId;
                      selectedDamageProductCategory = categoryName;
                      selectedReasonType = issue;
                    });
                  },
                  child: Container(
                    width: width,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: issue,
                          fontSize: 14,
                          fontweight: wt400,
                          color: black1111,
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            border: Border.all(color: blue3F9D, width: 1),
                            shape: BoxShape.circle,
                            color: isSelected ? blue3F9D : Colors.transparent,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              Widget buildBottleQualityOption(String issue, {String docId = '', String categoryName = ''}) {
                bool isSelected = selectedBottleQualityIssue == issue;
                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    setState(() {
                      selectedBottleQualityIssue = issue;
                      selectedSubIssue = issue;
                    });
                  },
                  child: Container(
                    width: width,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: issue,
                          fontSize: 14,
                          fontweight: wt400,
                          color: black1111,
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            border: Border.all(color: blue3F9D, width: 1),
                            shape: BoxShape.circle,
                            color: isSelected ? blue3F9D : Colors.transparent,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              Widget buildDeliveryProblemOption(String issue) {
                bool isSelected = selectedDeliveryProblem == issue;
                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    setState(() {
                      selectedDeliveryProblem = issue;
                      selectedSubIssue = issue;
                    });
                  },
                  child: Container(
                    width: width,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: issue,
                          fontSize: 14,
                          fontweight: wt400,
                          color: black1111,
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            border: Border.all(color: blue3F9D, width: 1),
                            shape: BoxShape.circle,
                            color: isSelected ? blue3F9D : Colors.transparent,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              Widget buildSubscriptionIssueOption(String issue) {
                bool isSelected = selectedSubscriptionIssue == issue;
                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    setState(() {
                      selectedSubscriptionIssue = issue;
                      selectedSubIssue = issue;
                    });
                  },
                  child: Container(
                    width: width,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: issue,
                          fontSize: 14,
                          fontweight: wt400,
                          color: black1111,
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            border: Border.all(color: blue3F9D, width: 1),
                            shape: BoxShape.circle,
                            color: isSelected ? blue3F9D : Colors.transparent,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              Widget buildCoolerProblemOption(String issue) {
                bool isSelected = selectedCoolerProblem == issue;
                return Container(
                  width: width,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: issue,
                        fontSize: 14,
                        fontweight: wt400,
                        color: black1111,
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedCoolerProblem = issue;
                            selectedSubIssue = issue;
                          });
                        },
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            border: Border.all(color: blue3F9D, width: 1),
                            shape: BoxShape.circle,
                            color: isSelected ? blue3F9D : Colors.transparent,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              Widget buildBottleDispenserOption(String issue) {
                bool isSelected = selectedBottleDispenserIssueStr == issue;
                return Container(
                  width: width,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: issue,
                        fontSize: 14,
                        fontweight: wt400,
                        color: black1111,
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedBottleDispenserIssueStr = issue;
                            selectedSubIssue = issue;
                          });
                        },
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            border: Border.all(color: blue3F9D, width: 1),
                            shape: BoxShape.circle,
                            color: isSelected ? blue3F9D : Colors.transparent,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              bool isReplacementSelected = selectedComplaint == 'Replacement';
              bool isQualitySelected = selectedComplaint == 'Quality';
              bool isServiceSelected = selectedComplaint == 'Service Issue';
              // bool isEquipmentIssueSelected =
              //     selectedComplaint == 'Equipment Issue';
              bool isSupportAgentSelected =
                  selectedComplaint == 'Support Agent';
              bool isOtherSelected = selectedComplaint == 'Other';
              bool isWaterQualitySelected =
                  selectedBottleType == 'Water Quality';
              bool isBottleQualitySelected =
                  selectedBottleType == 'Bottle Quality';
              bool isDeliveryProblemsSelected =
                  selectedBottleType == 'Delivery Problems';
              bool isSalesmanBehaviorSelected =
                  selectedBottleType == 'Salesman Behavior';
              bool isSubscriptionIssuesSelected =
                  selectedBottleType == 'Subscription Issues';
              bool isCoolerProblemsSelected =
                  selectedBottleType == 'Cooler Problems';
              bool isBottleDispenserSelected =
                  selectedBottleType == 'Bottle Dispenser Issues';
              return Container(
                width: width,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Center(
                        child: Text(
                          'Register Complaint',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          buildSelectableComplaintType('Quality'),
                          buildSelectableComplaintType('Service Issue'),
                          // buildSelectableComplaintType('Equipment Issue'),
                          buildSelectableComplaintType('Support Agent'),
                          // buildSelectableComplaintType('Replacement'),
                          buildSelectableComplaintType('Other'),
                        ],
                      ),
                      if (isReplacementSelected || isQualitySelected) ...[
                        const Text_Widget(
                            text: 'Select Replacement Product', fontSize: 11),
                        sizedBoxHT10,
                        if (isReplacementSelected && customerData.fiveGallonBottle != null)
                          Column(
                            children: [
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    selectedBottleType = "Five Gallon Bottle";
                                    selectedBottleProductId = exe.fiveGallonList.isNotEmpty
                                        ? exe.fiveGallonList.first.productId
                                        : '';
                                  });
                                },
                                child: Container(
                                  width: width,
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: whiteFFFF,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: "Five Gallon Bottle",
                                        fontSize: 14,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        width: 16,
                                        height: 16,
                                        decoration: BoxDecoration(
                                          border: Border.all(color: blue3F9D, width: 1),
                                          shape: BoxShape.circle,
                                          color: selectedBottleType == "Five Gallon Bottle"
                                              ? blue3F9D
                                              : Colors.transparent,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              if (isReplacementSelected) ...[
                                sizedBoxHT10,
                                const Text_Widget(text: 'Select Reason', fontSize: 11),
                                sizedBoxHT10,
                                if (value.isFetchingComplaintProducts)
                                  const Center(child: CircularProgressIndicator())
                                else
                                  ...value.complaintReasonProducts
                                      .where((p) => ['Bottle Leak', 'Cap Leak', 'Others'].contains(p.productName))
                                      .map((product) {
                                    bool isSelected = selectedReasonType == product.productName;
                                    return Column(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            setState(() {
                                              selectedReasonType = product.productName;
                                              selectedDamageProductId = product.docId;
                                              selectedDamageProductCategory = product.productCategoryName;
                                            });
                                          },
                                          child: Container(
                                            width: width,
                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(14),
                                              color: whiteFFFF,
                                            ),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text: product.productName,
                                                  fontSize: 14,
                                                  fontweight: wt400,
                                                  color: black1111,
                                                ),
                                                const SizedBox(width: 8),
                                                Container(
                                                  width: 16,
                                                  height: 16,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(color: blue3F9D, width: 1),
                                                    shape: BoxShape.circle,
                                                    color: isSelected ? blue3F9D : Colors.transparent,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        sizedBoxHT10,
                                      ],
                                    );
                                  }).toList(),
                              ],
                            ],
                          ),
                        if (isReplacementSelected)
                          ...customerData.products.entries.map((entry) {
                            final product = entry.value as ProductsModel;
                            if (product.productCategory == 'Pet Bottles' ||
                                product.productCategory == 'Others' ||
                                product.productName == 'Cup Holder' ||
                                product.productName == '4 Gallon Bottle') {
                              return const SizedBox.shrink();
                            }
                            final isSelected =
                                selectedBottleType == product.productName;
                            return Column(
                              children: [
                                sizedBoxHT10,
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      selectedBottleType = product.productName;
                                      selectedBottleProductId =
                                          product.productId;
                                    });
                                  },
                                  child: Container(
                                    width: width,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 10),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color: whiteFFFF,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: product.productName,
                                          fontSize: 14,
                                          fontweight: wt400,
                                          color: black1111,
                                        ),
                                        const SizedBox(width: 8),
                                        Container(
                                          width: 16,
                                          height: 16,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                color: blue3F9D, width: 1),
                                            shape: BoxShape.circle,
                                            color: isSelected
                                                ? blue3F9D
                                                : Colors.transparent,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }),
                        if (isReplacementSelected ||
                            (isQualitySelected &&
                                (selectedBottleType == 'Water Quality' ||
                                    selectedBottleType == 'Bottle Quality'))) ...[
                          sizedBoxHT10,
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: 'Bottle Count',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const Spacer(),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      if (bottleCount > 0) bottleCount--;
                                    });
                                  },
                                  child: Container(
                                    height: 30,
                                    width: 30,
                                    decoration: const BoxDecoration(
                                      color: blueF3FF,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(Icons.remove, size: 20),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text_Widget(
                                  text: '$bottleCount',
                                  fontSize: 17,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      if ((customerData.dsrBottles +
                                          (customerData.approvedFocBottles ?? 0) +
                                          (customerData.approvedMarketingFocBottles ?? 0)) >
                                          bottleCount) {
                                        bottleCount++;
                                      } else {
                                        showSnackbar(context,
                                            'Maximum Available Bottle Count is ${(customerData.dsrBottles + (customerData.approvedFocBottles ?? 0) + (customerData.approvedMarketingFocBottles ?? 0))}');
                                      }
                                    });
                                  },
                                  child: Container(
                                    height: 30,
                                    width: 30,
                                    decoration: const BoxDecoration(
                                      color: blueF3FF,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(Icons.add),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        if (customerData.products.isEmpty)
                          const Padding(
                            padding: EdgeInsets.only(top: 10),
                            child: Text_Widget(
                              text: 'No products available for replacement',
                              fontSize: 12,
                              color: Colors.red,
                            ),
                          ),
                      ],
                      if (isQualitySelected) ...[
                        sizedBoxHT10,
                        const Text_Widget(
                            text: 'Select Quality Issue Type', fontSize: 11),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Water Quality';
                              selectedWaterQualityIssue = '';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Water Quality',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: isWaterQualitySelected
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Bottle Quality';
                              selectedBottleQualityIssue = '';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Bottle Quality',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: isBottleQualitySelected
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (isWaterQualitySelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Water Quality Issue', fontSize: 11),
                          sizedBoxHT10,
                          ...value.complaintReasonProducts
                              .where((p) => ['Taste Difference', 'Expiry bottle'].contains(p.productName))
                              .map((product) => Column(children: [
                            buildWaterQualityOption(
                              product.productName,
                              docId: product.docId,
                              categoryName: product.productCategoryName,
                            ),
                            sizedBoxHT10,
                          ]))
                              .toList(),
                          // buildWaterQualityOption('Taste'),
                          // sizedBoxHT10,
                          // buildWaterQualityOption('Odor'),
                          // sizedBoxHT10,
                          // buildWaterQualityOption('Contamination'),
                        ],
                        if (isBottleQualitySelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Bottle Quality Issue',
                              fontSize: 11),
                          sizedBoxHT10,
                          ...value.complaintReasonProducts
                              .where((p) => ['Bottle Leak', 'Cap Leak', 'Others'].contains(p.productName))
                              .map((product) => Column(children: [
                            buildBottleQualityOption(
                              product.productName,
                              docId: product.docId,
                              categoryName: product.productCategoryName,
                            ),
                            sizedBoxHT10,
                          ]))
                              .toList(),
                          // buildBottleQualityOption('Leakage'),
                          // sizedBoxHT10,
                          // buildBottleQualityOption('Damaged Bottle'),
                        ],
                      ],
                      if (isServiceSelected) ...[
                        sizedBoxHT10,
                        const Text_Widget(
                            text: 'Select Service issue', fontSize: 11),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Delivery Problems';
                              selectedDeliveryProblem = '';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Delivery Problems',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: isDeliveryProblemsSelected
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        // Uncomment if needed for Salesman Behavior
                        // sizedBoxHT10,
                        // InkWell(
                        //   onTap: () {
                        //     setState(() {
                        //       selectedBottleType = 'Salesman Behavior';
                        //       selectedSalesmanBehaviorIssue = '';
                        //     });
                        //   },
                        //   child: Container(... similar to above ...),
                        // ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Subscription Issues';
                              selectedSubscriptionIssue = '';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Subscription Issues',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: isSubscriptionIssuesSelected
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (isDeliveryProblemsSelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Delivery Problem', fontSize: 11),
                          sizedBoxHT10,
                          buildDeliveryProblemOption('late delivery'),
                          sizedBoxHT10,
                          buildDeliveryProblemOption('missed delivery'),
                          sizedBoxHT10,
                        ],
                        // Uncomment if needed
                        // if (isSalesmanBehaviorSelected) ...[
                        //   sizedBoxHT10,
                        //   const Text_Widget(text: 'Select Salesman Behavior Issue', fontSize: 11),
                        //   sizedBoxHT10,
                        //   _buildSalesmanBehaviorOption('rude behavior'),
                        //   sizedBoxHT10,
                        //   _buildSalesmanBehaviorOption('incorrect order handling'),
                        //   sizedBoxHT10,
                        // ],
                        if (isSubscriptionIssuesSelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Subscription Issue', fontSize: 11),
                          sizedBoxHT10,
                          buildSubscriptionIssueOption('incorrect billing'),
                          sizedBoxHT10,
                          buildSubscriptionIssueOption('plan mismatch'),
                          sizedBoxHT10,
                        ],
                      ],
                      // if (isEquipmentIssueSelected) ...[
                      //   sizedBoxHT10,
                      //   const Text_Widget(
                      //       text: 'Select Equipment Issue Type', fontSize: 11),
                      //   sizedBoxHT10,
                      //   InkWell(
                      //     onTap: () {
                      //       setState(() {
                      //         selectedBottleType = 'Cooler Problems';
                      //         selectedCoolerProblem = '';
                      //       });
                      //     },
                      //     child: Container(
                      //       width: width,
                      //       padding: const EdgeInsets.symmetric(
                      //           horizontal: 10, vertical: 10),
                      //       decoration: BoxDecoration(
                      //         borderRadius: BorderRadius.circular(14),
                      //         color: whiteFFFF,
                      //       ),
                      //       child: Row(
                      //         mainAxisSize: MainAxisSize.min,
                      //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //         children: [
                      //           Text_Widget(
                      //             text: 'Cooler Problems',
                      //             fontSize: 14,
                      //             fontweight: wt400,
                      //             color: black1111,
                      //           ),
                      //           const SizedBox(width: 8),
                      //           Container(
                      //             width: 16,
                      //             height: 16,
                      //             decoration: BoxDecoration(
                      //               border:
                      //                   Border.all(color: blue3F9D, width: 1),
                      //               shape: BoxShape.circle,
                      //               color: isCoolerProblemsSelected
                      //                   ? blue3F9D
                      //                   : Colors.transparent,
                      //             ),
                      //           ),
                      //         ],
                      //       ),
                      //     ),
                      //   ),
                      //   sizedBoxHT10,
                      //   InkWell(
                      //     onTap: () {
                      //       setState(() {
                      //         selectedBottleType = 'Bottle Dispenser Issues';
                      //         selectedBottleDispenserIssueStr = '';
                      //       });
                      //     },
                      //     child: Container(
                      //       width: width,
                      //       padding: const EdgeInsets.symmetric(
                      //           horizontal: 10, vertical: 10),
                      //       decoration: BoxDecoration(
                      //         borderRadius: BorderRadius.circular(14),
                      //         color: whiteFFFF,
                      //       ),
                      //       child: Row(
                      //         mainAxisSize: MainAxisSize.min,
                      //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //         children: [
                      //           Text_Widget(
                      //             text: 'Bottle Dispenser Issues',
                      //             fontSize: 14,
                      //             fontweight: wt400,
                      //             color: black1111,
                      //           ),
                      //           const SizedBox(width: 8),
                      //           Container(
                      //             width: 16,
                      //             height: 16,
                      //             decoration: BoxDecoration(
                      //               border:
                      //                   Border.all(color: blue3F9D, width: 1),
                      //               shape: BoxShape.circle,
                      //               color: isBottleDispenserSelected
                      //                   ? blue3F9D
                      //                   : Colors.transparent,
                      //             ),
                      //           ),
                      //         ],
                      //       ),
                      //     ),
                      //   ),
                      //   if (isCoolerProblemsSelected) ...[
                      //     sizedBoxHT10,
                      //     const Text_Widget(
                      //         text: 'Select Cooler Problem', fontSize: 11),
                      //     sizedBoxHT10,
                      //     buildCoolerProblemOption('not cooling'),
                      //     sizedBoxHT10,
                      //     buildCoolerProblemOption('leakage'),
                      //   ],
                      //   if (isBottleDispenserSelected) ...[
                      //     sizedBoxHT10,
                      //     const Text_Widget(
                      //         text: 'Select Bottle Dispenser Issue',
                      //         fontSize: 11),
                      //     sizedBoxHT10,
                      //     buildBottleDispenserOption('malfunctioning parts'),
                      //     sizedBoxHT10,
                      //     buildBottleDispenserOption('not dispensing water'),
                      //   ],
                      // ],
                      if (isSupportAgentSelected) ...[
                        sizedBoxHT10,
                        const Text_Widget(
                            text: 'Select Support Agent Type', fontSize: 11),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Rude Behavior';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Rude Behavior',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType == 'Rude Behavior'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Issue Not Resolved';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Issue Not Resolved',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Issue Not Resolved'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Delayed Response';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Delayed Response',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color:
                                        selectedBottleType == 'Delayed Response'
                                            ? blue3F9D
                                            : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Gave Incorrect Information';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Gave Incorrect Information',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Gave Incorrect Information'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Ignored Complaint';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Ignored Complaint',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Ignored Complaint'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                      if (isOtherSelected) ...[
                        sizedBoxHT10,
                        const Text_Widget(
                            text:
                                'Any additional complaints that do not fit into the above categories.',
                            fontSize: 11),
                      ],
                      const SizedBox(height: 20),
                      Container(
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: TextField(
                          controller: complaintDetailsController,
                          maxLines: 3,
                          decoration: InputDecoration(
                            hintText: "Brief the Complaint",
                            hintStyle: TextStyle(
                                color: grey5454,
                                fontWeight: wt400,
                                fontSize: 14),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                        ),
                      ),
                      sizedBoxHT20,
                      Row(
                        children: [
                          Expanded(
                            child: SecondaryButton_Widget(
                                text: 'Cancel',
                                onPressed: () {
                                  back(context);
                                }),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Consumer<SalesManProvider>(
                                builder: (context, value, child) {
                              return PrimaryButton_Widget(
                                  text: 'Submit',
                                  onPressed: () async {
                                    bool isValid = true;
                                    String errorMessage =
                                        'Please fill in all required fields';
                                    // Basic validation
                                    if (selectedComplaint.isEmpty) {
                                      isValid = false;
                                      errorMessage =
                                          'Please select a complaint type';
                                    }
                                    if (complaintDetailsController
                                        .text.isEmpty) {
                                      isValid = false;
                                      errorMessage =
                                          'Please enter complaint details';
                                    }
                                    // Specific validations
                                    if (isReplacementSelected &&
                                        (selectedBottleType == null ||
                                            selectedBottleType!.isEmpty ||
                                            bottleCount == 0)) {
                                      isValid = false;
                                      errorMessage =
                                          'Please select a replacement product and count';
                                    }
                                    if (isQualitySelected) {
                                      if (selectedBottleType == null ||
                                          selectedBottleType!.isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select a quality issue type';
                                      } else if (isWaterQualitySelected &&
                                          selectedWaterQualityIssue.isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select one water quality issue';
                                      } else if (isBottleQualitySelected &&
                                          selectedBottleQualityIssue.isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select one bottle quality issue';
                                      }
                                    }
                                    if (isServiceSelected) {
                                      if (selectedBottleType == null ||
                                          selectedBottleType!.isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select a service issue type';
                                      } else if (isDeliveryProblemsSelected &&
                                          selectedDeliveryProblem.isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select one delivery problem';
                                      } else if (isSalesmanBehaviorSelected &&
                                          selectedSalesmanBehaviorIssue
                                              .isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select one salesman behavior issue';
                                      } else if (isSubscriptionIssuesSelected &&
                                          selectedSubscriptionIssue.isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select one subscription issue';
                                      }
                                    }
                                    // if (isEquipmentIssueSelected) {
                                    //   if (selectedBottleType == null ||
                                    //       selectedBottleType!.isEmpty) {
                                    //     isValid = false;
                                    //     errorMessage =
                                    //         'Please select an equipment issue type';
                                    //   } else if (isCoolerProblemsSelected &&
                                    //       selectedCoolerProblem.isEmpty) {
                                    //     isValid = false;
                                    //     errorMessage =
                                    //         'Please select one cooler problem';
                                    //   } else if (isBottleDispenserSelected &&
                                    //       selectedBottleDispenserIssueStr
                                    //           .isEmpty) {
                                    //     isValid = false;
                                    //     errorMessage =
                                    //         'Please select one bottle dispenser issue';
                                    //   }
                                    // }
                                    if (isSupportAgentSelected &&
                                        (selectedBottleType == null ||
                                            selectedBottleType!.isEmpty)) {
                                      isValid = false;
                                      errorMessage =
                                          'Please select one support agent issue';
                                    }
                                    if (!isValid) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(errorMessage),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }
                                    showDialog(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (BuildContext context) {
                                        return const Center(
                                          child: CircularProgressIndicator(),
                                        );
                                      },
                                    );
                                    Map<String, dynamic> additionalData = {};
                                    if (isWaterQualitySelected) {
                                      additionalData['waterQualityIssue'] =
                                          selectedWaterQualityIssue;
                                    }
                                    if (isBottleQualitySelected) {
                                      additionalData['bottleQualityIssue'] =
                                          selectedBottleQualityIssue;
                                    }
                                    if (isDeliveryProblemsSelected) {
                                      additionalData['deliveryProblem'] =
                                          selectedDeliveryProblem;
                                    }
                                    if (isSalesmanBehaviorSelected) {
                                      additionalData['salesmanBehaviorIssue'] =
                                          selectedSalesmanBehaviorIssue;
                                    }
                                    if (isSubscriptionIssuesSelected) {
                                      additionalData['subscriptionIssue'] =
                                          selectedSubscriptionIssue;
                                    }
                                    if (isCoolerProblemsSelected) {
                                      additionalData['coolerProblem'] =
                                          selectedCoolerProblem;
                                    }
                                    if (isBottleDispenserSelected) {
                                      additionalData['bottleDispenserIssue'] =
                                          selectedBottleDispenserIssueStr;
                                    }
                                    if (isSupportAgentSelected) {
                                      additionalData['supportAgentIssue'] =
                                          selectedBottleType;
                                    }
                                    value.addCustomerComplaint(
                                      customerData.customerId,
                                      customerData.customerName,
                                      customerData.customerCode,
                                      selectedComplaint,
                                      selectedBottleType ?? '',
                                      (isReplacementSelected ||
                                              isQualitySelected)
                                          ? bottleCount
                                          : 0,
                                      selectedSubIssue!,
                                      complaintDetailsController.text,
                                      selectedBottleProductId,
                                      additionalData: additionalData,
                                      customerDataSalesMan: customerData,
                                      damageItems: (isReplacementSelected || isQualitySelected) && selectedDamageProductId.isNotEmpty
                                          ? [
                                        {
                                          'productCategory': selectedDamageProductCategory,
                                          'productId': selectedDamageProductId,
                                          'productName': selectedReasonType,
                                          'quantity': bottleCount,
                                        }
                                      ]
                                          : [],
                                    );
                                    Navigator.pop(context);
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                            'Complaint submitted successfully!'),
                                        backgroundColor: Colors.green,
                                      ),
                                    );
                                  });
                            }),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class CustomerDetailsScreenForSalesManager extends StatelessWidget {
  final CustomerDetailsModel customerData;
  String addedById;
  String addedByName;
  String addedByPhone;
  CustomerDetailsScreenForSalesManager(
      {super.key,
      this.showEditButton = false,
      required this.customerData,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone});
  final bool? showEditButton;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var container = WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, customerData); // return updated data
        return false; // prevent default pop (since we already popped)
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: whiteFFFF,
        ),
        child: Row(
          children: [
            const CircleAvatar(
              backgroundColor: yellowFBE6,
              child: ImageIcon(AssetImage('assets/icons/markVacation_Img.png'),
                  color: yellowD300, size: 20),
            ),
            sizedBoxWT10,
            Text_Widget(
              text: "Mark Vacation",
              fontSize: font14,
            ),
            const Spacer(),
            IconButton(
              onPressed: () {
                showMarkVacationDialog(context);
              }
              //  => showMarkVacationDialog(context)
              ,
              icon: const Icon(
                Icons.navigate_next_outlined,
              ),
            ),
          ],
        ),
      ),
    );
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Customer Details',
        onBackPressed: () {
          // Navigator.pop(context);
          Navigator.pop(context, customerData);
          print("dmksdmvomsdovm ${customerData.enableDndStatus}");
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Consumer<MainProvider>(builder: (context565, value, _) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: grey.withOpacity(0.1),
                        spreadRadius: 0.5,
                        blurRadius: 1,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sizedBoxHT10,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              sizedBoxHT10,
                              const CircleAvatar(
                                radius: 22,
                                backgroundColor: whiteFFFF,
                                backgroundImage:
                                    AssetImage('assets/icons/person2_Icon.png'),
                              ),
                            ],
                          ),
                          sizedBoxWT10,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: customerData.customerName,
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: customerData.customerPhone,
                                fontSize: font14,
                              ),
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: blueF3FF,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.person_2_outlined,
                                      color: blue3F9D,
                                      size: 12,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 2),
                                      child: Text_Widget(
                                        text: customerData.classification,
                                        fontSize: font10,
                                        color: blue3F9D,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          showEditButton == true
                              ? IconTextButton_Widget(
                                  image: 'assets/icons/edit_Icon.png',
                                  label: 'Edit',
                                  onPressed: () {
                                    callNext(
                                        EditCustomerProfileScreen(), context);
                                  },
                                  backgroundColor: blue8ED0,
                                  iconColor: whiteFFFF,
                                  width: 70,
                                  height: 30,
                                  borderRadius: 4,
                                )
                              : const SizedBox(),
                        ],
                      ),

                      Row(
                        children: [
                          FittedBox(
                            child: Container(
                              margin: const EdgeInsets.only(top: 16),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 11, horizontal: 20),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: greyF4F5,
                              ),
                              child: Column(
                                children: [
                                  Text_Widget(
                                      text: 'Customer Status',
                                      fontSize: font10),
                                  sizedBoxHT3,
                                  Text_Widget(
                                    text: customerData.customerStatus,
                                    fontSize: font16,
                                    fontweight: wt700,
                                    color: greenCB00,
                                  )
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(top: 16),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 11, horizontal: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: greyF4F5,
                              ),
                              child: Column(
                                children: [
                                  Text_Widget(
                                      text: 'Weekly Average Consumption',
                                      fontSize: font10),
                                  sizedBoxHT3,
                                  Consumer<SalesExecutiveProvider>(
                                      builder: (context3, sxP, child) {
                                    return Text_Widget(
                                      text: sxP.customerAverageConsumption
                                          .toString(),
                                      fontSize: font16,
                                      fontweight: wt700,
                                      color: blue8ED0,
                                    );
                                  }),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                  text: "Customer Price",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                  text:
                                      "${customerData.customerPrice.toStringAsFixed(2)} AED",
                                  fontSize: font14),
                            ],
                          ),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                InkWell(
                                  onTap: () {
                                    print('map Button clicked');
                                    launchMaps(customerData.latitude,
                                        customerData.longitude);
                                  },
                                  child: Image.asset(
                                    'assets/mapButton.png',
                                    scale: 2.5,
                                  ),
                                ),
                                sizedBoxWT20,
                                InkWell(
                                  onTap: () {
                                    whatsappLaunch(
                                        number: customerData.customerPhone,
                                        message: '');
                                  },
                                  child: Image.asset(
                                    'assets/whatsAppButton.png',
                                    scale: 2.5,
                                  ),
                                ),
                                sizedBoxWT20,
                                InkWell(
                                  onTap: () {
                                    launchUrl(Uri.parse(
                                        "tel://${customerData.customerPhone}"));
                                  },
                                  child: Image.asset(
                                    'assets/callButton.png',
                                    scale: 2.3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Text_Widget(
                          text: "DSR Bottles",
                          color: grey9B9B,
                          fontSize: font12),
                      sizedBoxHT5,
                      Text_Widget(
                          text: customerData.dsrBottles.toString(),
                          fontSize: font14),
                      sizedBoxHT10,
                      Text_Widget(
                          text: "Building Name",
                          color: grey9B9B,
                          fontSize: font12),
                      sizedBoxHT5,

                      Text_Widget(
                          text: customerData.buildingName, fontSize: font14),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Region",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.region,
                                    fontSize: font14),
                              ],
                            ),
                          ),
                          SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Route",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.route, fontSize: font14),
                              ],
                            ),
                          ),
                          SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Floor",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.floor, fontSize: font14),
                              ],
                            ),
                          ),
                          SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Room Number",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.roomNumber,
                                    fontSize: font14),
                              ],
                            ),
                          )
                        ],
                      ),
                      sizedBoxHT10,

                      // Expanded content
                      if (value.isExpanded)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Service Day",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.serviceDay
                                              .join(", "),
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    // mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Customer ID",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.customerId,
                                          fontSize: font14),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Whatsapp",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.whatsappNumber,
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 15),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Next Service Date",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.lastServiceDate !=
                                                  null
                                              ? DateFormat('dd MMM yyyy')
                                                  .format(customerData
                                                      .lastServiceDate!
                                                      .add(const Duration(
                                                          days: 7)))
                                              : '',
                                          fontSize: font14),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Email ID",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.email.isEmpty
                                    ? "Nil"
                                    : customerData.email,
                                fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Building Location",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.buildingLocation,
                                fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Location",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.location, fontSize: font14),
                            sizedBoxHT10,
                            customerData.trnNumber.isEmpty
                                ? const SizedBox()
                                : Text_Widget(
                                    text: "TR Number",
                                    color: grey9B9B,
                                    fontSize: font12),
                            customerData.trnNumber.isEmpty
                                ? const SizedBox()
                                : sizedBoxHT5,
                            customerData.trnNumber.isEmpty
                                ? const SizedBox()
                                : Text_Widget(
                                    text: customerData.trnNumber,
                                    fontSize: font14),
                            customerData.trnNumber.isEmpty
                                ? const SizedBox()
                                : sizedBoxHT10,
                            Text_Widget(
                                text: "Street Name",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.streetName.isNotEmpty
                                    ? customerData.streetName
                                    : "Nil",
                                fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Main Road",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.mainRoad.isNotEmpty
                                    ? customerData.mainRoad
                                    : 'Nil',
                                fontSize: font14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Salesman",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.addedByType
                                                      ?.toLowerCase() ==
                                                  'salesman'
                                              ? customerData.addedByName
                                              : "NIL",
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Sales Executive",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.addedByType
                                                      ?.toLowerCase() ==
                                                  'sales executive'
                                              ? customerData.addedByName
                                              : "NIL",
                                          fontSize: font14),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Previous Supplier",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.previousSupplier.isEmpty
                                    ? 'Nil'
                                    : customerData.previousSupplier,
                                fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Remarks",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.remarks.isEmpty
                                    ? 'Nil'
                                    : customerData.remarks,
                                fontSize: font14),
                          ],
                        ),

                      InkWell(
                        onTap: () {
                          value.toggle(); // Toggle function from provider
                        },
                        child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            padding: const EdgeInsets.all(5),
                            width: width / 1.2,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: greyF4F5,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(
                                  text: value.isExpanded
                                      ? 'View Less'
                                      : 'View More',
                                  fontSize: font16,
                                  color: blue3F9D,
                                ),
                              ],
                            )),
                      ),
                    ],
                  ),
                );
              }),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    Expanded(child: Consumer<CustomerDetailsProvider>(
                        builder: (context25, customerPro, child) {
                      return InkWell(
                        onTap: () {
                          print("testttt");
                          DateTime day = DateTime.now();
                          DateTime firstDate = DateTime(
                            day.subtract(const Duration(days: 180)).year,
                            day.subtract(const Duration(days: 180)).month,
                            day.subtract(const Duration(days: 180)).day,
                          );
                          // DateTime firstDate =
                          //     DateTime(day.year, day.month, day.day);
                          DateTime endDate = DateTime(
                              day.year, day.month, day.day, 23, 59, 59, 999);
                          customerPro.defaultSalesDate(firstDate, endDate);
                          customerPro.fetchCustomerActivities(
                              customerData.customerId,
                              startDate: firstDate,
                              endDate: endDate);
                          callNext(
                              CustomerDetailsActivity(
                                customerId: customerData.customerId,
                                from: "SalesManager",
                              ),
                              context);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(14)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'Activity',
                                fontSize: 14,
                                fontweight: wt400,
                              ),
                              const Icon(
                                Icons.arrow_forward_ios_sharp,
                                size: 18,
                                color: black454F,
                              )
                            ],
                          ),
                        ),
                      );
                    })),
                    sizedBoxWT10,
                    Expanded(child: Consumer<CustomerDetailsProvider>(
                        builder: (context25, customerPro, child) {
                      return InkWell(
                        onTap: () {
                          DateTime day = DateTime.now();
                          DateTime firstDate = DateTime(
                            day.subtract(const Duration(days: 180)).year,
                            day.subtract(const Duration(days: 180)).month,
                            day.subtract(const Duration(days: 180)).day,
                          );

// end of today

                          // DateTime firstDate =
                          //     DateTime(day.year, day.month, day.day);
                          DateTime endDate = DateTime(
                              day.year, day.month, day.day, 23, 59, 59, 999);
                          // CT1745991290047
                          customerPro.defaultSalesDate(firstDate, endDate);
                          customerPro.fetchSalesForCustomer(
                              customerData.customerId, firstDate, endDate);
                          callNext(
                              SalesScreenForSalesman(
                                customerId: customerData.customerId,
                              ),
                              context);
                        },
                        // callNext(const CustomerDetailsSales(), context);

                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(14)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'Sales',
                                fontSize: 14,
                                fontweight: wt400,
                              ),
                              const Icon(
                                Icons.arrow_forward_ios_sharp,
                                size: 18,
                                color: black454F,
                              )
                            ],
                          ),
                        ),
                      );
                    }))
                  ],
                ),
              ),
              // Consumer2<ServiceAgreementProviderForSalesMan,SalesmenHomescreenProvider>(
              //     builder: (context55,serviceProvider,homeProvider, child) {
              //       return Container(
              //         margin:
              //         const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              //         padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
              //         decoration: BoxDecoration(
              //           borderRadius: BorderRadius.circular(8),
              //           color: whiteFFFF,
              //         ),
              //         child: Row(
              //           children: [
              //             const CircleAvatar(
              //                 backgroundColor: greenFCE6,
              //                 child: Icon(Icons.remove_circle,color: Colors.red,)
              //             ),
              //             sizedBoxWT10,
              //             Text_Widget(
              //               text: "DND ",
              //               fontSize: font14,
              //             ),
              //             const Spacer(),
              //             // Switch(
              //             //   value: serviceProvider.isDNDEnabled,
              //             //   onChanged: (val) {
              //             //     print(customerData.customerId+"iddd");
              //             //     serviceProvider.toggleDND(val,customerData.customerId);
              //             //   },
              //             //   activeColor: Colors.red,
              //             // ),
              //
              //             Switch(
              //               value: serviceProvider.isDNDEnabled,
              //               // value: customerData.enableDndStatus!,
              //               onChanged: (val) async {
              //                 final prefs = await SharedPreferences.getInstance();
              //                 String route =  prefs.getString('route')??"";
              //                 String regionId =  prefs.getString('regionId')??"";
              //                 String section = prefs.getString('section')??"";
              //                 String routeId = prefs.getStringList('routeId')?.first ?? '';
              //                 // If the switch is about to turn ON the DND flag
              //                 if (val) {
              //                   final confirmed = await showDialog<bool>(
              //                     context: context,
              //                     barrierDismissible: false,
              //                     builder: (_) => AlertDialog(
              //                       title:  Text('Enable DND?',style:GoogleFonts.poppins(
              //                           textStyle: TextStyle(
              //                               fontSize: font14,
              //                               fontWeight: wt500,
              //                               color: Colors.black)),),
              //                       content: Text(
              //                         'Are you sure you want to enable DND?',style:GoogleFonts.poppins(
              //                           textStyle: TextStyle(
              //                               fontSize: font14,
              //                               fontWeight: wt400,
              //                               color: Colors.black)),),
              //                       actions: [
              //                         TextButton(
              //                           onPressed: () => Navigator.pop(_, false),
              //                           child:  Text('Cancel',style:GoogleFonts.poppins(
              //                               textStyle: TextStyle(
              //                                   fontSize: font15,
              //                                   fontWeight: wt400,
              //                                   color: Colors.blue))),
              //                         ),
              //                         TextButton(
              //                           onPressed: () => Navigator.pop(_, true),
              //                           child:  Text('Confirm',style:GoogleFonts.poppins(
              //                               textStyle: TextStyle(
              //                                   fontSize: font15,
              //                                   fontWeight: wt400,
              //                                   color: Colors.red))),
              //                         ),
              //                       ],
              //                     ),
              //                   );
              //                   if (confirmed != true) return;
              //                 }
              //
              //                 SalesManProvider salesManPro= Provider.of<SalesManProvider>(context,listen: false);
              //                 await serviceProvider.toggleDND(val, customerData.customerId,customerData,context);
              //
              //                 // finish(context);
              //                 // finish(context);
              //                 DateTime firstDate = DateTime(salesManPro.salesManHomeDateTime.year, salesManPro.salesManHomeDateTime.month,salesManPro.salesManHomeDateTime.day);
              //                 DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
              //                 switch(homeProvider.selectedStatusCategory){
              //                   case "Pending":
              //                     await salesManPro.fetchSaleBuildings('pending',firstDate, endDate,routeId,route,regionId,section);
              //                     if(salesManPro.filterSalesBuildingsData!.buildings.isNotEmpty){
              //                       if (homeProvider.selectedMode != "Expand"){
              //                         salesManPro.collapseAllBuildings();
              //                       }
              //                       else{
              //                         salesManPro.expandAllBuildings();
              //                         homeProvider.toggleMode();
              //                       }
              //
              //                     }
              //                     break;
              //                   case "Completed":
              //                     await salesManPro.fetchSaleBuildings('completed',firstDate, endDate,routeId,route,regionId,section);
              //                     if(salesManPro.filterSalesBuildingsData!.buildings.isNotEmpty){
              //                       salesManPro.collapseAllBuildings();
              //                     }
              //                     break;
              //                   default:
              //                     await salesManPro.fetchSaleBuildings('cancelled',firstDate, endDate,routeId,route,regionId,section);
              //                     if(salesManPro.filterSalesBuildingsData!.buildings.isNotEmpty){
              //                       salesManPro.collapseAllBuildings();
              //                     }
              //                     break;
              //
              //                 }
              //
              //               },
              //               activeColor: Colors.red,
              //             ),
              //           ],
              //         ),
              //       );
              //     }),

              Consumer<ServiceAgreementProviderForSalesMan>(
                  builder: (context55, serviceProvider, child) {
                return InkWell(
                  onTap: () {
                    serviceProvider.fetchServiceAgreementsForCustomer(
                        customerData.customerId, "NEW");
                    callNext(
                        ServiceAgreementsScreenCustomerDetails(
                          customerId: customerData.customerId,
                        ),
                        context);
                  },
                  child: Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: greenFCE6,
                          child: ImageIcon(
                              AssetImage(
                                  'assets/icons/serviceAgreements_Icon.png'),
                              color: greenE100,
                              size: 20),
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: "Service Agreements ",
                          fontSize: font14,
                        ),
                        const Spacer(),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Icon(
                            Icons.navigate_next_outlined,
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }),
              Consumer<CustomerDetailsProvider>(
                  builder: (context25, customerPro, child) {
                return InkWell(
                  onTap: () {
                    DateTime day = DateTime.now();
                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                    DateTime endDate =
                        DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                    customerPro.fetchPhoneOrdersForCustomer(
                        customerData.customerId, firstDate, endDate);
                    customerPro.defaultPhoneOrderDate(day);
                    // customerPro.fetchPhoneOrdersForCustomer("CT1745991290047",firstDate,endDate);
                    callNext(
                        PhoneOrderScreenForSalesman(
                          customerId: customerData.customerId,
                        ),
                        context);
                  },
                  child: Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: blueF0FF,
                          child: ImageIcon(AssetImage('assets/icons/order.png'),
                              color: blue66FF, size: 23),
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: "Phone Order",
                          fontSize: font14,
                        ),
                        const Spacer(),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Icon(
                            Icons.navigate_next_outlined,
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }),
              // Consumer<Servicerequestcontrollers>(
              //     builder: (context8, pro, child) {
              //       return InkWell(
              //         onTap: () {
              //           pro.setSubmittingRequest(false);
              //           showServiceRequestForSMDialog(context,customerData!.customerId,customerData!.customerName,
              //               customerData!.customerPhone,customerData!.classification,customerData!.route,addedByName,customerData);
              //         },
              //         child: Container(
              //           margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              //           padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
              //           decoration: BoxDecoration(
              //             borderRadius: BorderRadius.circular(8),
              //             color: whiteFFFF,
              //           ),
              //           child: Row(
              //             children: [
              //               const CircleAvatar(
              //                 backgroundColor: Color(0xFFFFF5EC),
              //                 child: ImageIcon(
              //                     AssetImage('assets/icons/power-service.png'),
              //                     color: red70000,
              //                     size: 20),
              //               ),
              //               sizedBoxWT10,
              //               Text_Widget(
              //                 text: "Service Request",
              //                 fontSize: font14,
              //               ),
              //               const Spacer(),
              //               const Padding(
              //                 padding: EdgeInsets.all(8.0),
              //                 child: Icon(
              //                   Icons.navigate_next_outlined,
              //                 ),
              //               )
              //             ],
              //           ),
              //         ),
              //       );
              //     }
              // ),
              // InkWell(
              //     onTap: () {
              //       showMarkVacationForSMDialog(context, customerData);
              //     },
              //     child: container),
              /// yasar commented
              // Consumer<CustomerDetailsProvider>(
              //     builder: (context, value, child) {
              //   return InkWell(
              //     onTap: () {
              //       // showShiftLocationForSMDialog(context);
              //       // value.initCustomerData(customerData, context);
              //       callNext(
              //           ShiftLocationForSalesMan(
              //             customerId: customerData.customerId,
              //             regionId: customerData.regionId,
              //             addedById: addedById,
              //             addedByName: addedByName,
              //             addedByPhone:addedByPhone,
              //             addedByType: "SALESMAN",
              //           ),
              //           context);
              //     },
              //     child: Container(
              //       margin:
              //           const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              //       padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
              //       decoration: BoxDecoration(
              //         borderRadius: BorderRadius.circular(8),
              //         color: whiteFFFF,
              //       ),
              //       child: Row(
              //         children: [
              //           const CircleAvatar(
              //             backgroundColor: blueFAFC,
              //             child: ImageIcon(
              //                 AssetImage('assets/icons/shiftCustomer_Icon.png'),
              //                 color: blueC6E1,
              //                 size: 20),
              //           ),
              //           sizedBoxWT10,
              //           Text_Widget(
              //             text: "Shift Location",
              //             fontSize: font14,
              //           ),
              //           const Spacer(),
              //           const Padding(
              //             padding: EdgeInsets.all(8.0),
              //             child: Icon(
              //               Icons.navigate_next_outlined,
              //             ),
              //           )
              //         ],
              //       ),
              //     ),
              //   );
              // }),
              Consumer<CustomerDetailsProvider>(
                  builder: (context25, customerPro, child) {
                return InkWell(
                  onTap: () {
                    customerPro.loadInHandProductData(customerData.customerId);
                    callNext(const InHandProductForSalesman(), context);
                  },
                  child: Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: violet00DA,
                          child: ImageIcon(
                              AssetImage(
                                'assets/icons/inHandIcon.png',
                              ),
                              color: violet100DA,
                              size: 20),
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: "In Hand Products",
                          fontSize: font14,
                        ),
                        const Spacer(),
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Icon(
                            Icons.navigate_next_outlined,
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }),
              // InkWell(
              //   onTap: () {
              //     showRegisterComplaintDialog(context,customerData,);
              //   },
              //   child: Container(
              //     margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              //     padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
              //     decoration: BoxDecoration(
              //       borderRadius: BorderRadius.circular(8),
              //       color: whiteFFFF,
              //     ),
              //     child: Row(
              //       children: [
              //         const CircleAvatar(
              //           backgroundColor: Color.fromARGB(26, 227, 0, 0),
              //           child: ImageIcon(
              //               AssetImage(
              //                 'assets/images/complaints.png',
              //               ),
              //               color: red30000,
              //               size: 20),
              //         ),
              //         sizedBoxWT10,
              //         Text_Widget(
              //           text: "Register Complaint",
              //           fontSize: font14,
              //         ),
              //         const Spacer(),
              //         const Padding(
              //           padding: EdgeInsets.all(8.0),
              //           child: Icon(
              //             Icons.navigate_next_outlined,
              //           ),
              //         )
              //       ],
              //     ),
              //   ),
              // ),
              sizedBoxHT10,
            ],
          ),
        ),
      ),
    );
  }


  /// single selection ui

  void showRegisterComplaintDialog(
      BuildContext context, CustomerDetailsModel customerData) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final exe = Provider.of<SalesExecutiveProvider>(context, listen: false);
    final value = Provider.of<SalesManProvider>(context, listen: false);
    String selectedBottleProductId = "";
    String selectedComplaint = "";
    String selectedWaterQualityIssue = "";
    String selectedBottleQualityIssue = "";
    String selectedDeliveryProblem = "";
    String selectedSalesmanBehaviorIssue = "";
    String selectedSubscriptionIssue = "";
    String selectedCoolerProblem = "";
    String selectedBottleDispenserIssueStr = "";
    int bottleCount = 0;
    String? selectedBottleType = '';
    String? selectedSubIssue = '';
    String selectedDamageProductId = '';
    String selectedDamageProductCategory = '';
    String selectedReasonType = '';
    TextEditingController complaintDetailsController = TextEditingController();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF1F1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: StatefulBuilder(
            builder: (context, setState) {
              Widget buildSelectableComplaintType(String complaint) {
                bool isSelected = selectedComplaint == complaint;
                return InkWell(
                  onTap: () {
                    setState(() {
                      selectedComplaint = complaint;
                      selectedBottleType = '';
                      selectedWaterQualityIssue = '';
                      selectedBottleQualityIssue = '';
                      selectedDeliveryProblem = '';
                      selectedSalesmanBehaviorIssue = '';
                      selectedSubscriptionIssue = '';
                      selectedCoolerProblem = '';
                      selectedBottleDispenserIssueStr = '';
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text_Widget(
                          text: complaint,
                          fontSize: 14,
                          fontweight: wt400,
                          color: black1111,
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            border: Border.all(color: blue3F9D, width: 1),
                            shape: BoxShape.circle,
                            color: isSelected ? blue3F9D : Colors.transparent,
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }

              Widget buildWaterQualityOption(String issue, {String docId = '', String categoryName = ''}) {
                bool isSelected = selectedWaterQualityIssue == issue;
                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    setState(() {
                      selectedWaterQualityIssue = issue;
                      selectedSubIssue = issue;
                      selectedDamageProductId = docId;
                      selectedDamageProductCategory = categoryName;
                      selectedReasonType = issue;
                    });
                  },
                  child: Container(
                    width: width,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: issue,
                          fontSize: 14,
                          fontweight: wt400,
                          color: black1111,
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            border: Border.all(color: blue3F9D, width: 1),
                            shape: BoxShape.circle,
                            color: isSelected ? blue3F9D : Colors.transparent,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              Widget buildBottleQualityOption(String issue, {String docId = '', String categoryName = ''}) {
                bool isSelected = selectedBottleQualityIssue == issue;
                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    setState(() {
                      selectedBottleQualityIssue = issue;
                      selectedSubIssue = issue;
                    });
                  },
                  child: Container(
                    width: width,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: issue,
                          fontSize: 14,
                          fontweight: wt400,
                          color: black1111,
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            border: Border.all(color: blue3F9D, width: 1),
                            shape: BoxShape.circle,
                            color: isSelected ? blue3F9D : Colors.transparent,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              Widget buildDeliveryProblemOption(String issue) {
                bool isSelected = selectedDeliveryProblem == issue;
                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    setState(() {
                      selectedDeliveryProblem = issue;
                      selectedSubIssue = issue;
                    });
                  },
                  child: Container(
                    width: width,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: issue,
                          fontSize: 14,
                          fontweight: wt400,
                          color: black1111,
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            border: Border.all(color: blue3F9D, width: 1),
                            shape: BoxShape.circle,
                            color: isSelected ? blue3F9D : Colors.transparent,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              Widget buildSubscriptionIssueOption(String issue) {
                bool isSelected = selectedSubscriptionIssue == issue;
                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    setState(() {
                      selectedSubscriptionIssue = issue;
                      selectedSubIssue = issue;
                    });
                  },
                  child: Container(
                    width: width,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: issue,
                          fontSize: 14,
                          fontweight: wt400,
                          color: black1111,
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            border: Border.all(color: blue3F9D, width: 1),
                            shape: BoxShape.circle,
                            color: isSelected ? blue3F9D : Colors.transparent,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              Widget buildCoolerProblemOption(String issue) {
                bool isSelected = selectedCoolerProblem == issue;
                return Container(
                  width: width,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: issue,
                        fontSize: 14,
                        fontweight: wt400,
                        color: black1111,
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedCoolerProblem = issue;
                            selectedSubIssue = issue;
                          });
                        },
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            border: Border.all(color: blue3F9D, width: 1),
                            shape: BoxShape.circle,
                            color: isSelected ? blue3F9D : Colors.transparent,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              Widget buildBottleDispenserOption(String issue) {
                bool isSelected = selectedBottleDispenserIssueStr == issue;
                return Container(
                  width: width,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: issue,
                        fontSize: 14,
                        fontweight: wt400,
                        color: black1111,
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedBottleDispenserIssueStr = issue;
                            selectedSubIssue = issue;
                          });
                        },
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            border: Border.all(color: blue3F9D, width: 1),
                            shape: BoxShape.circle,
                            color: isSelected ? blue3F9D : Colors.transparent,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              bool isReplacementSelected = selectedComplaint == 'Replacement';
              bool isQualitySelected = selectedComplaint == 'Quality';
              bool isServiceSelected = selectedComplaint == 'Service Issue';
              bool isEquipmentIssueSelected =
                  selectedComplaint == 'Equipment Issue';
              bool isSupportAgentSelected =
                  selectedComplaint == 'Support Agent';
              bool isOtherSelected = selectedComplaint == 'Other';
              bool isWaterQualitySelected =
                  selectedBottleType == 'Water Quality';
              bool isBottleQualitySelected =
                  selectedBottleType == 'Bottle Quality';
              bool isDeliveryProblemsSelected =
                  selectedBottleType == 'Delivery Problems';
              bool isSalesmanBehaviorSelected =
                  selectedBottleType == 'Salesman Behavior';
              bool isSubscriptionIssuesSelected =
                  selectedBottleType == 'Subscription Issues';
              bool isCoolerProblemsSelected =
                  selectedBottleType == 'Cooler Problems';
              bool isBottleDispenserSelected =
                  selectedBottleType == 'Bottle Dispenser Issues';
              return Container(
                width: width,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Center(
                        child: Text(
                          'Register Complaint',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          buildSelectableComplaintType('Quality'),
                          buildSelectableComplaintType('Service Issue'),
                          buildSelectableComplaintType('Equipment Issue'),
                          buildSelectableComplaintType('Support Agent'),
                          // buildSelectableComplaintType('Replacement'),
                          buildSelectableComplaintType('Other'),
                        ],
                      ),
                      if (isReplacementSelected) ...[
                        sizedBoxHT10,
                        const Text_Widget(
                            text: 'Select Replacement Product', fontSize: 11),
                        sizedBoxHT10,
                        if (isReplacementSelected && customerData.fiveGallonBottle != null)
                          Column(
                            children: [
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    selectedBottleType = "Five Gallon Bottle";
                                    selectedBottleProductId = exe.fiveGallonList.isNotEmpty
                                        ? exe.fiveGallonList.first.productId
                                        : '';
                                  });
                                },
                                child: Container(
                                  width: width,
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: whiteFFFF,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: "Five Gallon Bottle",
                                        fontSize: 14,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        width: 16,
                                        height: 16,
                                        decoration: BoxDecoration(
                                          border: Border.all(color: blue3F9D, width: 1),
                                          shape: BoxShape.circle,
                                          color: selectedBottleType == "Five Gallon Bottle"
                                              ? blue3F9D
                                              : Colors.transparent,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              if (isReplacementSelected) ...[
                                sizedBoxHT10,
                                const Text_Widget(text: 'Select Reason', fontSize: 11),
                                sizedBoxHT10,
                                if (value.isFetchingComplaintProducts)
                                  const Center(child: CircularProgressIndicator())
                                else
                                  ...value.complaintReasonProducts
                                      .where((p) => ['Bottle Leak', 'Cap Leak', 'Others'].contains(p.productName))
                                      .map((product) {
                                    bool isSelected = selectedReasonType == product.productName;
                                    return Column(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            setState(() {
                                              selectedReasonType = product.productName;
                                              selectedDamageProductId = product.docId;
                                              selectedDamageProductCategory = product.productCategoryName;
                                            });
                                          },
                                          child: Container(
                                            width: width,
                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(14),
                                              color: whiteFFFF,
                                            ),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text: product.productName,
                                                  fontSize: 14,
                                                  fontweight: wt400,
                                                  color: black1111,
                                                ),
                                                const SizedBox(width: 8),
                                                Container(
                                                  width: 16,
                                                  height: 16,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(color: blue3F9D, width: 1),
                                                    shape: BoxShape.circle,
                                                    color: isSelected ? blue3F9D : Colors.transparent,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        sizedBoxHT10,
                                      ],
                                    );
                                  }).toList(),
                              ],
                            ],
                          ),
                        ...customerData.products.entries.map((entry) {
                          final product = entry.value as ProductsModel;
                          if (product.productCategory == 'Pet Bottles' ||
                              product.productCategory == 'Others' ||
                              product.productName == 'Cup Holder' ||
                              product.productName == '4 Gallon Bottle') {
                            return const SizedBox.shrink();
                          }
                          final isSelected =
                              selectedBottleType == product.productName;
                          return Column(
                            children: [
                              sizedBoxHT10,
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    selectedBottleType = product.productName;
                                    selectedBottleProductId = product.productId;
                                  });
                                },
                                child: Container(
                                  width: width,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: whiteFFFF,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: product.productName,
                                        fontSize: 14,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        width: 16,
                                        height: 16,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              color: blue3F9D, width: 1),
                                          shape: BoxShape.circle,
                                          color: isSelected
                                              ? blue3F9D
                                              : Colors.transparent,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),
                        if (isReplacementSelected ||
                            (isQualitySelected &&
                                (selectedBottleType == 'Water Quality' ||
                                    selectedBottleType == 'Bottle Quality'))) ...[
                          sizedBoxHT10,
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: 'Bottle Count',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const Spacer(),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      if (bottleCount > 0) bottleCount--;
                                    });
                                  },
                                  child: Container(
                                    height: 30,
                                    width: 30,
                                    decoration: const BoxDecoration(
                                      color: blueF3FF,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(Icons.remove, size: 20),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text_Widget(
                                  text: '$bottleCount',
                                  fontSize: 17,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      if ((customerData.dsrBottles +
                                          (customerData.approvedFocBottles ?? 0) +
                                          (customerData.approvedMarketingFocBottles ?? 0)) >
                                          bottleCount) {
                                        bottleCount++;
                                      } else {
                                        showSnackbar(context,
                                            'Maximum Available Bottle Count is ${(customerData.dsrBottles + (customerData.approvedFocBottles ?? 0) + (customerData.approvedMarketingFocBottles ?? 0))}');
                                      }
                                    });
                                  },
                                  child: Container(
                                    height: 30,
                                    width: 30,
                                    decoration: const BoxDecoration(
                                      color: blueF3FF,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(Icons.add),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        if (customerData.products.isEmpty)
                          const Padding(
                            padding: EdgeInsets.only(top: 10),
                            child: Text_Widget(
                              text: 'No products available for replacement',
                              fontSize: 12,
                              color: Colors.red,
                            ),
                          ),
                      ],
                      if (isQualitySelected) ...[
                        sizedBoxHT10,
                        const Text_Widget(
                            text: 'Select Quality Issue Type', fontSize: 11),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Water Quality';
                              selectedWaterQualityIssue = '';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Water Quality',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: isWaterQualitySelected
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Bottle Quality';
                              selectedBottleQualityIssue = '';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Bottle Quality',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: isBottleQualitySelected
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (isWaterQualitySelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Water Quality Issue', fontSize: 11),
                          sizedBoxHT10,
                          ...value.complaintReasonProducts
                              .where((p) => ['Taste Difference', 'Expiry bottle'].contains(p.productName))
                              .map((product) {
                            return Column(children: [
                              buildWaterQualityOption(
                                product.productName,
                                docId: product.docId,
                                categoryName: product.productCategoryName,
                              ),
                              sizedBoxHT10,
                            ]);
                          }).toList(),
                          // buildWaterQualityOption('Taste'),
                          // sizedBoxHT10,
                          // buildWaterQualityOption('Odor'),
                          // sizedBoxHT10,
                          // buildWaterQualityOption('Contamination'),
                        ],
                        if (isBottleQualitySelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Bottle Quality Issue',
                              fontSize: 11),
                          sizedBoxHT10,
                          ...value.complaintReasonProducts
                              .where((p) => ['Bottle Leak', 'Cap Leak', 'Others'].contains(p.productName))
                              .map((product) => Column(children: [
                            buildBottleQualityOption(
                              product.productName,
                              docId: product.docId,
                              categoryName: product.productCategoryName,
                            ),
                            sizedBoxHT10,
                          ]))
                          // buildBottleQualityOption('Leakage'),
                          // sizedBoxHT10,
                          // buildBottleQualityOption('Damaged Bottle'),
                        ],
                      ],
                      if (isServiceSelected) ...[
                        sizedBoxHT10,
                        const Text_Widget(
                            text: 'Select Service issue', fontSize: 11),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Delivery Problems';
                              selectedDeliveryProblem = '';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Delivery Problems',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: isDeliveryProblemsSelected
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        // Uncomment if needed for Salesman Behavior
                        // sizedBoxHT10,
                        // InkWell(
                        //   onTap: () {
                        //     setState(() {
                        //       selectedBottleType = 'Salesman Behavior';
                        //       selectedSalesmanBehaviorIssue = '';
                        //     });
                        //   },
                        //   child: Container(... similar to above ...),
                        // ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Subscription Issues';
                              selectedSubscriptionIssue = '';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Subscription Issues',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: isSubscriptionIssuesSelected
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (isDeliveryProblemsSelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Delivery Problem', fontSize: 11),
                          sizedBoxHT10,
                          buildDeliveryProblemOption('late delivery'),
                          sizedBoxHT10,
                          buildDeliveryProblemOption('missed delivery'),
                          sizedBoxHT10,
                        ],
                        // Uncomment if needed
                        // if (isSalesmanBehaviorSelected) ...[
                        //   sizedBoxHT10,
                        //   const Text_Widget(text: 'Select Salesman Behavior Issue', fontSize: 11),
                        //   sizedBoxHT10,
                        //   _buildSalesmanBehaviorOption('rude behavior'),
                        //   sizedBoxHT10,
                        //   _buildSalesmanBehaviorOption('incorrect order handling'),
                        //   sizedBoxHT10,
                        // ],
                        if (isSubscriptionIssuesSelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Subscription Issue', fontSize: 11),
                          sizedBoxHT10,
                          buildSubscriptionIssueOption('incorrect billing'),
                          sizedBoxHT10,
                          buildSubscriptionIssueOption('plan mismatch'),
                          sizedBoxHT10,
                        ],
                      ],
                      if (isEquipmentIssueSelected) ...[
                        sizedBoxHT10,
                        const Text_Widget(
                            text: 'Select Equipment Issue Type', fontSize: 11),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Cooler Problems';
                              selectedCoolerProblem = '';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Cooler Problems',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: isCoolerProblemsSelected
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Bottle Dispenser Issues';
                              selectedBottleDispenserIssueStr = '';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Bottle Dispenser Issues',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: isBottleDispenserSelected
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (isCoolerProblemsSelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Cooler Problem', fontSize: 11),
                          sizedBoxHT10,
                          buildCoolerProblemOption('not cooling'),
                          sizedBoxHT10,
                          buildCoolerProblemOption('leakage'),
                        ],
                        if (isBottleDispenserSelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Bottle Dispenser Issue',
                              fontSize: 11),
                          sizedBoxHT10,
                          buildBottleDispenserOption('malfunctioning parts'),
                          sizedBoxHT10,
                          buildBottleDispenserOption('not dispensing water'),
                        ],
                      ],
                      if (isSupportAgentSelected) ...[
                        sizedBoxHT10,
                        const Text_Widget(
                            text: 'Select Support Agent Type', fontSize: 11),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Rude Behavior';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Rude Behavior',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType == 'Rude Behavior'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Issue Not Resolved';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Issue Not Resolved',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Issue Not Resolved'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Delayed Response';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Delayed Response',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color:
                                        selectedBottleType == 'Delayed Response'
                                            ? blue3F9D
                                            : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Gave Incorrect Information';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Gave Incorrect Information',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Gave Incorrect Information'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Ignored Complaint';
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Ignored Complaint',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: blue3F9D, width: 1),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Ignored Complaint'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                      if (isOtherSelected) ...[
                        sizedBoxHT10,
                        const Text_Widget(
                            text:
                                'Any additional complaints that do not fit into the above categories.',
                            fontSize: 11),
                      ],
                      const SizedBox(height: 20),
                      Container(
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: TextField(
                          controller: complaintDetailsController,
                          maxLines: 3,
                          decoration: InputDecoration(
                            hintText: "Brief the Complaint",
                            hintStyle: TextStyle(
                                color: grey5454,
                                fontWeight: wt400,
                                fontSize: 14),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                        ),
                      ),
                      sizedBoxHT20,
                      Row(
                        children: [
                          Expanded(
                            child: SecondaryButton_Widget(
                                text: 'Cancel',
                                onPressed: () {
                                  back(context);
                                }),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Consumer<SalesManProvider>(
                                builder: (context, value, child) {
                              return PrimaryButton_Widget(
                                  text: 'Submit',
                                  onPressed: () async {
                                    bool isValid = true;
                                    String errorMessage =
                                        'Please fill in all required fields';
                                    // Basic validation
                                    if (selectedComplaint.isEmpty) {
                                      isValid = false;
                                      errorMessage =
                                          'Please select a complaint type';
                                    }
                                    if (complaintDetailsController
                                        .text.isEmpty) {
                                      isValid = false;
                                      errorMessage =
                                          'Please enter complaint details';
                                    }
                                    // Specific validations
                                    if (isReplacementSelected &&
                                        (selectedBottleType == null ||
                                            selectedBottleType!.isEmpty ||
                                            bottleCount == 0)) {
                                      isValid = false;
                                      errorMessage =
                                          'Please select a replacement product and count';
                                    }
                                    if (isQualitySelected) {
                                      if (selectedBottleType == null ||
                                          selectedBottleType!.isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select a quality issue type';
                                      } else if (isWaterQualitySelected &&
                                          selectedWaterQualityIssue.isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select one water quality issue';
                                      } else if (isBottleQualitySelected &&
                                          selectedBottleQualityIssue.isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select one bottle quality issue';
                                      }
                                    }
                                    if (isServiceSelected) {
                                      if (selectedBottleType == null ||
                                          selectedBottleType!.isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select a service issue type';
                                      } else if (isDeliveryProblemsSelected &&
                                          selectedDeliveryProblem.isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select one delivery problem';
                                      } else if (isSalesmanBehaviorSelected &&
                                          selectedSalesmanBehaviorIssue
                                              .isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select one salesman behavior issue';
                                      } else if (isSubscriptionIssuesSelected &&
                                          selectedSubscriptionIssue.isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select one subscription issue';
                                      }
                                    }
                                    if (isEquipmentIssueSelected) {
                                      if (selectedBottleType == null ||
                                          selectedBottleType!.isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select an equipment issue type';
                                      } else if (isCoolerProblemsSelected &&
                                          selectedCoolerProblem.isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select one cooler problem';
                                      } else if (isBottleDispenserSelected &&
                                          selectedBottleDispenserIssueStr
                                              .isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select one bottle dispenser issue';
                                      }
                                    }
                                    if (isSupportAgentSelected &&
                                        (selectedBottleType == null ||
                                            selectedBottleType!.isEmpty)) {
                                      isValid = false;
                                      errorMessage =
                                          'Please select one support agent issue';
                                    }
                                    if (!isValid) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(errorMessage),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }
                                    showDialog(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (BuildContext context) {
                                        return const Center(
                                          child: CircularProgressIndicator(),
                                        );
                                      },
                                    );
                                    Map<String, dynamic> additionalData = {};
                                    if (isWaterQualitySelected) {
                                      additionalData['waterQualityIssue'] =
                                          selectedWaterQualityIssue;
                                    }
                                    if (isBottleQualitySelected) {
                                      additionalData['bottleQualityIssue'] =
                                          selectedBottleQualityIssue;
                                    }
                                    if (isDeliveryProblemsSelected) {
                                      additionalData['deliveryProblem'] =
                                          selectedDeliveryProblem;
                                    }
                                    if (isSalesmanBehaviorSelected) {
                                      additionalData['salesmanBehaviorIssue'] =
                                          selectedSalesmanBehaviorIssue;
                                    }
                                    if (isSubscriptionIssuesSelected) {
                                      additionalData['subscriptionIssue'] =
                                          selectedSubscriptionIssue;
                                    }
                                    if (isCoolerProblemsSelected) {
                                      additionalData['coolerProblem'] =
                                          selectedCoolerProblem;
                                    }
                                    if (isBottleDispenserSelected) {
                                      additionalData['bottleDispenserIssue'] =
                                          selectedBottleDispenserIssueStr;
                                    }
                                    if (isSupportAgentSelected) {
                                      additionalData['supportAgentIssue'] =
                                          selectedBottleType;
                                    }
                                    value.addCustomerComplaint(
                                      customerData.customerId,
                                      customerData.customerName,
                                      customerData.customerCode,
                                      selectedComplaint,
                                      selectedBottleType ?? '',
                                      isReplacementSelected ? bottleCount : 0,
                                      selectedSubIssue!,
                                      complaintDetailsController.text,
                                      selectedBottleProductId,
                                      additionalData: additionalData,
                                      customerDataSalesMan: customerData,
                                      damageItems: (isReplacementSelected || isQualitySelected) && selectedDamageProductId.isNotEmpty
                                          ? [
                                        {
                                          'productCategory': selectedDamageProductCategory,
                                          'productId': selectedDamageProductId,
                                          'productName': selectedReasonType,
                                          'quantity': bottleCount,
                                        }
                                      ]
                                          : [],
                                    );
                                    Navigator.pop(context);
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                            'Complaint submitted successfully!'),
                                        backgroundColor: Colors.green,
                                      ),
                                    );
                                  });
                            }),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
