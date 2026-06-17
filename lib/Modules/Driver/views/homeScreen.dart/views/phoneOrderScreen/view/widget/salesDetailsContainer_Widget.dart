import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/enquiryCustomerDetailScreen.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/views/Customer%20HomeScreen/Customer%20Details/CustomerDetails_Sales.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/customerDetailsScreen_ForSalesman.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../../Constants/fontSize.dart';
import '../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../../Admin(web)/controllers/admin_controllers.dart';
import '../../../../../../../Branch Manager (web)/screens/sales/BM_customer_details_view.dart';
import '../../../../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../../../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../../../../../Salesman/views/serviceRequestScreen/serviceRequestListScreen.dart';
import 'package:flutter/services.dart';

class SalesDetailsContainer_Widget extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String viewFrom;
  final VoidCallback? onPressed;
  final CustomerDetailsModel customerData;
  SalesDetailsContainer_Widget(
      {super.key,
      this.onPressed,
      required this.customerData,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone,
      required this.viewFrom});

  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesManProvider>(builder: (context25, value, child) {
      return AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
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
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 3),
                            child: Icon(
                              CupertinoIcons.person,
                              color: blue3F9D,
                              size: 13,
                            ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                            child: Text_Widget(
                              text: customerData.classification,
                              fontSize: font11,
                              color: blue3F9D,
                            ),
                          ),
                        ],
                      ),
                    ),
                    customerData.isPetBottleCustomer == 'YES'?sizedBoxWT3:SizedBox(),
                    customerData.isPetBottleCustomer == 'YES'? Image.asset('assets/petBottles/petBottleCustomerIcon.png',scale: 27,):SizedBox(),
                  ],
                ),
                SizedBox(
                  child: Row(
                    children: [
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
            sizedBoxHT8,
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(
                  Icons.corporate_fare_outlined,
                  color: black0000,
                  size: 24,
                ),

                // Building name with flexible space
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text_Widget(
                      text: customerData.buildingName,
                      fontSize: font14,
                      fontweight: wt500,
                      textOverflow:
                          TextOverflow.ellipsis, // avoid text overflow
                    ),
                  ),
                ),
              ],
            ),
            sizedBoxHT15,
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            // height: 60,
                            width: width / 5.5,
                            decoration: const BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10),
                                topRight: Radius.circular(10),
                              ),
                              color: blue8ED0,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(
                                  text: customerData.roomNumber.isNotEmpty
                                      ? 'Room'
                                      : 'Floor',
                                  fontSize: font14,
                                  color: whiteFFFF,
                                  fontweight: wt500,
                                ),
                                Text_Widget(
                                  text: customerData.roomNumber.isNotEmpty
                                      ? customerData.roomNumber.toString()
                                      : customerData.floor.toString(),
                                  fontSize: 20,
                                  fontweight: wt700,
                                  color: whiteFFFF,
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            top: -2,
                            left: 20,
                            right: 20,
                            child: ClipRRect(
                              borderRadius: const BorderRadius.only(
                                  bottomLeft: Radius.circular(2),
                                  bottomRight: Radius.circular(2)),
                              child: Container(
                                height: 4,
                                width: 15,
                                decoration: const BoxDecoration(
                                  color: whiteFFFF,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Stack(
                        children: [
                          Container(
                            height: 28,
                            width: width / 5.5,
                            decoration: const BoxDecoration(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(10),
                                bottomRight: Radius.circular(10),
                              ),
                              color: blue8ED0,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/icons/water_bottle.png",
                                  scale: 3.5,
                                ),
                                sizedBoxWT5,
                                Text_Widget(
                                  text: customerData.dsrBottles.toString(),
                                  fontSize: font16,
                                  color: whiteFFFF,
                                  fontweight: wt600,
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            bottom: -2,
                            left: 15,
                            right: 15,
                            child: ClipRRect(
                              borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(2),
                                  topRight: Radius.circular(2)),
                              child: Container(
                                height: 4,
                                width: 20,
                                decoration: const BoxDecoration(
                                  color: whiteFFFF,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      Visibility(
                        visible: customerData.approvedFocBottles > 0,
                        child: SizedBox(
                          height: 10,
                        ),
                      ),
                      Visibility(
                        visible: customerData.approvedFocBottles > 0,
                        child: Text_Widget(
                          text: 'FOC ${customerData.approvedFocBottles}',
                          fontSize: 14,
                          color: Colors.black,
                          fontweight: wt600,
                        ),
                      ),
                      Visibility(
                        visible:
                            (customerData.approvedMarketingFocBottles ?? 0) > 0,
                        child: Text_Widget(
                          text:
                              'MFOC ${customerData.approvedMarketingFocBottles}',
                          fontSize: 13,
                          color: Colors.black,
                          fontweight: wt600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    width: 14,
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Container(
                          // width: width / 1.44,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromARGB(125, 244, 244, 245),
                          ),
                          padding: const EdgeInsets.symmetric(
                              vertical: 7, horizontal: 13),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                  text: customerData.customerName,
                                  color: black0000,
                                  fontweight: wt500,
                                  fontSize: font13),
                              sizedBoxHT5,
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: customerData.customerPhone,
                                        fontSize: font13,
                                        color: grey5A5A,
                                      ),
                                      GestureDetector(
                                        onLongPress: () {
                                          Clipboard.setData(
                                            ClipboardData(
                                                text: customerData.customerId),
                                          );

                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                                content: Text(
                                                    "Copied to clipboard")),
                                          );
                                        },
                                        child: Text_Widget(
                                          text: customerData
                                                  .customerCode.isNotEmpty
                                              ? customerData.customerCode
                                              : customerData.customerId,
                                          fontSize: font13,
                                          color: grey5A5A,
                                        ),
                                      )
                                    ],
                                  ),
                                  Text_Widget(
                                    text:
                                        "${customerData.customerPrice.toStringAsFixed(2)} AED",
                                    fontSize: 13.5,
                                    fontweight: wt600,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 13,
                        ),
                        FittedBox(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 5, horizontal: 8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color:
                                      const Color.fromARGB(125, 244, 244, 245),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.corporate_fare_outlined,
                                      color: black0000,
                                      size: 14,
                                    ),
                                    const SizedBox(
                                      width: 2,
                                    ),
                                    Text_Widget(
                                      text: customerData.buildingNumber,
                                      fontSize: font14,
                                      fontweight: wt500,
                                    ),
                                  ],
                                ),
                              ),
                              customerData.floor.isNotEmpty
                                  ? Container(
                                      margin: const EdgeInsets.only(left: 10),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 8),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: const Color.fromARGB(
                                            125, 244, 244, 245),
                                      ),
                                      child: Row(
                                        children: [
                                          Image.asset(
                                            "assets/icons/stacks.png",
                                            scale: 4,
                                          ),
                                          const SizedBox(
                                            width: 2,
                                          ),
                                          Text_Widget(
                                            text: customerData.floor.toString(),
                                            fontSize: font14,
                                            fontweight: wt500,
                                          ),
                                        ],
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                              const SizedBox(
                                width: 10,
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 4, horizontal: 8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color:
                                      const Color.fromARGB(125, 244, 244, 245),
                                ),
                                child: Row(
                                  children: [
                                    Text_Widget(
                                      text: 'Route',
                                      fontSize: font14,
                                      fontweight: wt500,
                                    ),
                                    const SizedBox(
                                      width: 2,
                                    ),
                                    Text_Widget(
                                      text: customerData.route,
                                      fontSize: font14,
                                      fontweight: wt500,
                                    ),
                                  ],
                                ),
                              ),
                              customerData.customerTaxCategory!.isNotEmpty
                                  ? Container(
                                      margin: const EdgeInsets.only(left: 10),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 8),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: const Color.fromARGB(
                                            125, 244, 244, 245),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          Image.asset(
                                            "assets/icons/tax.png",
                                            scale: 33,
                                            color: blue3F9D,
                                          ),
                                          const SizedBox(
                                            width: 2,
                                          ),
                                          Text_Widget(
                                            text: customerData
                                                        .customerTaxCategory ==
                                                    "EXCLUDING"
                                                ? "EXCL VAT"
                                                : customerData
                                                            .customerTaxCategory ==
                                                        "INCLUDING"
                                                    ? "INC VAT"
                                                    : "",
                                            fontSize: font10,
                                            color: blue3F9D,
                                          ),
                                        ],
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            sizedBoxHT10,
            if (value.isExpandedCustomerDetails)
              Column(
                children: [
                  sizedBoxHT15,
                  if (viewFrom != 'branchManager')
                    InkWell(
                      onTap: () {
                        // showRegisterComplaintDialog(context,customerData.customerId,customerData.customerName,customerData);
                        showRegisterComplaintDialog(
                          context,
                          customerData,
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 8),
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
                            IconButton(
                              onPressed: () {
                                showRegisterComplaintDialog(
                                  context,
                                  customerData,
                                );
                              },
                              icon: Icon(
                                Icons.navigate_next_outlined,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  sizedBoxHT15,
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    // width: width/1.3,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        sizedBoxHT3,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: 'Deposit Amount',
                              fontSize: font14,
                            ),
                            // Text_Widget(
                            //   text: customerData.fiveGallonBottle!.deposit!=0?'${customerData.fiveGallonBottle?.depositPrice.toStringAsFixed(2)}AED':'0',
                            //   fontSize: font14,
                            //   color: blue3F9D,
                            //   fontweight: FontWeight.w500,
                            // ),
                            Text_Widget(
                              text: customerData.fiveGallonBottle!.deposit != 0
                                  ? '${(customerData.fiveGallonBottle!.deposit * 20).toStringAsFixed(2)} AED'
                                  : '0 AED',
                              fontSize: font14,
                              color: blue3F9D,
                              fontweight: FontWeight.w500,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: 'DSR Bottles',
                              fontSize: font14,
                            ),
                            Text_Widget(
                              text: customerData.dsrBottles.toString(),
                              fontSize: font14,
                              color: blue3F9D,
                              fontweight: FontWeight.w500,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                      ],
                    ),
                  ),
                  sizedBoxHT10,
                  Consumer2<MainProvider, ServiceAgreementProviderForSalesMan>(
                      builder: (context33, mainPro, smPro, child) {
                    return InkWell(
                      onTap: () async {
                        mainPro.toggleDismiss();
                        SalesExecutiveProvider provider =
                            Provider.of<SalesExecutiveProvider>(context,
                                listen: false);
                        provider
                            .weeklyAverageConsumption(customerData.customerId);
                        smPro.setDndStatusForCustomer(
                            customerData.enableDndStatus!);
                        SharedPreferences prefs =
                            await SharedPreferences.getInstance();
                        String? loginType = prefs.getString('loginType') ?? '';
                        provider.enquiryCustomerFOCBottleCt.text =
                            customerData.focBottlesCount.toString();
                        provider.notifyListeners();
                        provider.toggleFOCEdit(false);
                        if (loginType == 'BranchManager' && kIsWeb) {
                          /// For Branch manager access to customer details
                          callNext(
                              BMCustomerDetailsScreenForSalesman(
                                customerData: customerData,
                                addedByName: addedByName,
                                addedById: addedById,
                                addedByPhone: addedByPhone,
                              ),
                              context);
                        } else {
                          callNext(
                              CustomerDetailsScreenForSalesman(
                                customerData: customerData,
                                addedByName: addedByName,
                                addedById: addedById,
                                addedByPhone: addedByPhone,
                                fromWhere: '',
                              ),
                              context);
                        }
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 10),
                        width: width / 1,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: blue3F9D),
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              spreadRadius: 1,
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Customer Details",
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: wt500,
                                    color: blue3F9D)),
                            const Icon(
                              Icons.keyboard_arrow_right,
                              color: blue3F9D,
                            )
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            InkWell(
              onTap: () {
                if (value.isExpandedCustomerDetails) {
                  value.toggleDismiss();
                } else {
                  value.toggle();
                }
              },
              child: Container(
                  margin: const EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.all(4),
                  // width: width / 1.1,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: blueF3FF,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Column(
                        children: [
                          Icon(
                            Icons.keyboard_arrow_up_outlined,
                            color: blue3F9D,
                            size: 10,
                          ),
                          Icon(
                            Icons.keyboard_arrow_down_outlined,
                            color: blue3F9D,
                            size: 10,
                          ),
                        ],
                      ),
                      sizedBoxWT3,
                      Text_Widget(
                        text: value.isExpandedCustomerDetails
                            ? 'View Less'
                            : 'View More',
                        fontSize: font11,
                        color: blue3F9D,
                        fontweight: wt500,
                      ),
                    ],
                  )),
            ),
          ],
        ),
      );
    });
  }
}

// void showRegisterComplaintDialog(BuildContext context,String customerId,String customerName,CustomerDetailsModel customerData) {
//   var height = MediaQuery.of(context).size.height;
//   var width = MediaQuery.of(context).size.width;
//
//   List<String> selectedComplaints = [];
//   List<String> selectedWaterQualityIssues = [];
//   List<String> selectedBottleQualityIssues = [];
//   List<String> selectedDeliveryProblems = [];
//   List<String> selectedSalesmanBehavior = [];
//   List<String> selectedSubscriptionIssues  = [];
//   List<String> selectedCoolerProblems  = [];
//   List<String> selectedBottleDispenserIssue  = [];
//   int bottleCount = 0;
//   String? selectedBottleType = '';
//
//   TextEditingController complaintDetailsController = TextEditingController();
//
//   showDialog(
//     context: context,
//     builder: (BuildContext context) {
//       return Dialog(
//         insetPadding: const EdgeInsets.symmetric(horizontal: 15),
//         backgroundColor: whiteF1F1,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(20.0),
//         ),
//         child: StatefulBuilder(
//           builder: (context, setState) {
//             bool isReplacementSelected = selectedComplaints.contains('Replacement');
//             bool isQualitySelected = selectedComplaints.contains('Quality');
//             bool isServiceSelected = selectedComplaints.contains('Service Issue');
//             bool isEquipmentIssueSelected = selectedComplaints.contains('Equipment Issue');
//             bool isSupportAgentSelected = selectedComplaints.contains('Support Agent');
//             bool isOtherSelected = selectedComplaints.contains('Other');
//             bool isWaterQualitySelected = selectedBottleType == 'Water Quality';
//             bool isBottleQualitySelected = selectedBottleType == 'Bottle Quality';
//             bool isDeliveryProblemsSelected = selectedBottleType == 'Delivery Problems';
//             bool isSalesmanBehaviorSelected = selectedBottleType == 'Salesman Behavior';
//             bool isSubscriptionIssuesSelected = selectedBottleType == 'Subscription Issues';
//             bool isCoolerProblemsSelected = selectedBottleType == 'Cooler Problems';
//             bool isBottleDispenserSelected = selectedBottleType == 'Bottle Dispenser Issues';
//
//
//
//             return Container(
//               width: width,
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//               child: SingleChildScrollView(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Center(
//                       child: Text(
//                         'Register Complaint',
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     Wrap(
//                       spacing: 10,
//                       runSpacing: 10,
//                       children: [
//
//                         _buildSelectableComplaintType(context, setState, selectedComplaints, 'Quality'),
//                         _buildSelectableComplaintType(context, setState, selectedComplaints, 'Service Issue'),
//                         _buildSelectableComplaintType(context, setState, selectedComplaints, 'Equipment Issue'),
//                         _buildSelectableComplaintType(context, setState, selectedComplaints, 'Support Agent'),
//                         _buildSelectableComplaintType(context, setState, selectedComplaints, 'Replacement'),
//                         _buildSelectableComplaintType(context, setState, selectedComplaints, 'Other'),
//                       ],
//                     ),
//
//                     if (isReplacementSelected) ...[
//                       sizedBoxHT10,
//                       const Text_Widget(text: 'Select Replacement Product', fontSize: 11),
//                       sizedBoxHT10,
//
//                       ...customerData.products.entries.map((entry) {
//                         final product = entry.value as ProductsModel;
//                         final isSelected = selectedBottleType == product.productName;
//
//                         return Column(
//                           children: [
//                             sizedBoxHT10,
//                             InkWell(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType = product.productName;
//                                 });
//                               },
//                               child: Container(
//                                 width: width,
//                                 padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(14),
//                                   color: whiteFFFF,
//                                 ),
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Text_Widget(
//                                       text: product.productName,
//                                       fontSize: 14,
//                                       fontweight: wt400,
//                                       color: black1111,
//                                     ),
//                                     const SizedBox(width: 8),
//                                     Container(
//                                       width: 16,
//                                       height: 16,
//                                       decoration: BoxDecoration(
//                                         border: Border.all(color: blue3F9D, width: 1),
//                                         shape: BoxShape.circle,
//                                         color: isSelected ? blue3F9D : Colors.transparent,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         );
//                       }).toList(),
//
//                       if (customerData.products.isEmpty)
//                         const Padding(
//                           padding: EdgeInsets.only(top: 10),
//                           child: Text_Widget(
//                             text: 'No products available for replacement',
//                             fontSize: 12,
//                             color: Colors.red,
//                           ),
//                         ),
//                     ],
//
//                     if (isQualitySelected) ...[
//                       sizedBoxHT10,
//                       const Text_Widget(
//                           text: 'Select Quality Issue Type', fontSize: 11),
//                       sizedBoxHT10,
//                       InkWell(
//                         onTap: (){
//                           setState(() {
//                             selectedBottleType = 'Water Quality';
//                             // Clear water quality issues when toggling off
//                             if (selectedBottleType != 'Water Quality') {
//                               selectedWaterQualityIssues.clear();
//                             }
//                           });
//                         },
//                         child: Container(
//                           width: width,
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 10),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(14),
//                             color: whiteFFFF,
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text_Widget(
//                                 text: 'Water Quality',
//                                 fontSize: 14,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               const SizedBox(width: 8),
//                               Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Water Quality'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                       sizedBoxHT10,
//                       InkWell(
//                         onTap: () {
//                           setState(() {
//                             selectedBottleType = 'Bottle Quality';
//                             // Clear water quality issues when toggling off
//                             if (selectedBottleType != 'Bottle Quality') {
//                               selectedBottleQualityIssues.clear();
//                             }
//                           });
//                         },
//                         child: Container(
//                           width: width,
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 10),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(14),
//                             color: whiteFFFF,
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text_Widget(
//                                 text: 'Bottle Quality',
//                                 fontSize: 14,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               const SizedBox(width: 8),
//                               Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Bottle Quality'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//
//                       // Water Quality specific issues - only show when Water Quality is selected
//                       if (isWaterQualitySelected) ...[
//                         sizedBoxHT10,
//                         const Text_Widget(
//                             text: 'Select Water Quality Issues', fontSize: 11),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(context, setState, selectedWaterQualityIssues, 'Taste'),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(context, setState, selectedWaterQualityIssues, 'Odor'),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(context, setState, selectedWaterQualityIssues, 'Contamination'),
//                       ],
//                       if (isBottleQualitySelected) ...[
//                         sizedBoxHT10,
//                         const Text_Widget(
//                             text: 'Select Bottle Quality Issues', fontSize: 11),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(context, setState, selectedBottleQualityIssues, 'Leakage'),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(context, setState, selectedBottleQualityIssues, 'Damaged Bottle'),
//
//                       ],
//                     ],
//
//                     if (isServiceSelected) ...[
//                       sizedBoxHT10,
//                       const Text_Widget(
//                           text: 'Select Service issue', fontSize: 11),
//                       sizedBoxHT10,
//                       Container(
//                         width: width,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: 'Delivery Problems',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(width: 8),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType = 'Delivery Problems';
//                                   // Clear water quality issues when toggling off
//                                   if (selectedBottleType != 'Delivery Problems') {
//                                     selectedDeliveryProblems.clear();
//                                   }
//                                 });
//                               },
//                               child: Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Delivery Problems'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                       sizedBoxHT10,
//                       Container(
//                         width: width,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: 'Salesman Behavior',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(width: 8),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType = 'Salesman Behavior';
//                                   if (selectedBottleType != 'Salesman Behavior') {
//                                     selectedSalesmanBehavior.clear();
//                                   }
//
//                                 });
//                               },
//                               child: Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color: selectedBottleType ==
//                                       'Salesman Behavior'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                       sizedBoxHT10,
//                       Container(
//                         width: width,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: 'Subscription Issues',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(width: 8),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType = 'Subscription Issues';
//                                   if (selectedBottleType != 'Subscription Issues') {
//                                     selectedSubscriptionIssues.clear();
//                                   }
//
//                                 });
//                               },
//                               child: Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color: selectedBottleType ==
//                                       'Subscription Issues'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                       if (isDeliveryProblemsSelected) ...[
//                         sizedBoxHT10,
//                         const Text_Widget(
//                             text: 'Select Delivery Problems Issues', fontSize: 11),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(context, setState, selectedDeliveryProblems, 'late delivery'),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(context, setState, selectedDeliveryProblems, 'missed delivery'),
//                         sizedBoxHT10,
//                       ],
//
//                       if (isSalesmanBehaviorSelected) ...[
//                         sizedBoxHT10,
//                         const Text_Widget(
//                             text: 'Select Salesman Behavior Issues', fontSize: 11),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(context, setState, selectedSalesmanBehavior, 'rude behavior'),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(context, setState, selectedSalesmanBehavior, 'incorrect order handling'),
//                         sizedBoxHT10,
//                       ],
//                       if (isSubscriptionIssuesSelected) ...[
//                         sizedBoxHT10,
//                         const Text_Widget(
//                             text: 'Select Subscription Issues Issues', fontSize: 11),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(context, setState, selectedSubscriptionIssues, 'incorrect billing'),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(context, setState, selectedSubscriptionIssues, 'plan mismatch'),
//                         sizedBoxHT10,
//                       ],
//                     ],
//
//                     if (isEquipmentIssueSelected) ...[
//                       sizedBoxHT10,
//                       const Text_Widget(
//                           text: 'Select Equipment Issue Type', fontSize: 11),
//                       sizedBoxHT10,
//                       InkWell(
//                         onTap: () {
//                           setState(() {
//                             selectedBottleType = 'Cooler Problems';
//                             // Clear water quality issues when toggling off
//                             if (selectedBottleType != 'Cooler Problems') {
//                               selectedCoolerProblems.clear();
//                             }
//                           });
//                         },
//                         child: Container(
//                           width: width,
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 10),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(14),
//                             color: whiteFFFF,
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text_Widget(
//                                 text: 'Cooler Problems',
//                                 fontSize: 14,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               const SizedBox(width: 8),
//                               Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Cooler Problems'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                       sizedBoxHT10,
//                       InkWell(
//                         onTap: () {
//                           setState(() {
//                             selectedBottleType = 'Bottle Dispenser Issues';
//                             // Clear water quality issues when toggling off
//                             if (selectedBottleType != 'Bottle Dispenser Issues') {
//                               selectedBottleDispenserIssue.clear();
//                             }
//                           });
//                         },
//                         child: Container(
//                           width: width,
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 10),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(14),
//                             color: whiteFFFF,
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text_Widget(
//                                 text: 'Bottle Dispenser Issues',
//                                 fontSize: 14,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               const SizedBox(width: 8),
//                               Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Bottle Dispenser Issues'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//
//                       // Water Quality specific issues - only show when Water Quality is selected
//                       if (isCoolerProblemsSelected) ...[
//                         sizedBoxHT10,
//                         const Text_Widget(
//                             text: 'Select Cooler Problems', fontSize: 11),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(context, setState, selectedCoolerProblems, 'not cooling'),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(context, setState, selectedCoolerProblems, 'leakage'),
//
//                       ],
//                       if (isBottleDispenserSelected) ...[
//                         sizedBoxHT10,
//                         const Text_Widget(
//                             text: 'Select Bottle Dispenser Issues', fontSize: 11),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(context, setState, selectedBottleDispenserIssue, 'malfunctioning parts'),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(context, setState, selectedBottleDispenserIssue, 'not dispensing water'),
//
//                       ],
//                     ],
//
//                     if (isSupportAgentSelected) ...[
//                       sizedBoxHT10,
//                       const Text_Widget(
//                           text: 'Select Support Agent Type', fontSize: 11),
//                       sizedBoxHT10,
//                       InkWell(
//                         onTap: () {
//                           setState(() {
//                             selectedBottleType = 'Rude Behavior';
//                             // Clear water quality issues when toggling off
//                             if (selectedBottleType != 'Rude Behavior') {
//                               // selectedCoolerProblems.clear();
//                             }
//                           });
//                         },
//                         child: Container(
//                           width: width,
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 10),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(14),
//                             color: whiteFFFF,
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text_Widget(
//                                 text: 'Rude Behavior',
//                                 fontSize: 14,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               const SizedBox(width: 8),
//                               Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Rude Behavior'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                       sizedBoxHT10,
//                       InkWell(
//                         onTap: () {
//                           setState(() {
//                             selectedBottleType = 'Issue Not Resolved';
//                             // Clear water quality issues when toggling off
//                             if (selectedBottleType != 'Issue Not Resolved') {
//                               // selectedBottleDispenserIssue.clear();
//                             }
//                           });
//                         },
//                         child: Container(
//                           width: width,
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 10),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(14),
//                             color: whiteFFFF,
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text_Widget(
//                                 text: 'Issue Not Resolved',
//                                 fontSize: 14,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               const SizedBox(width: 8),
//                               Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Issue Not Resolved'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                       sizedBoxHT10,
//                       InkWell(
//                         onTap: () {
//                           setState(() {
//                             selectedBottleType = 'Delayed Response';
//                             // Clear water quality issues when toggling off
//                             if (selectedBottleType != 'Delayed Response') {
//                               // selectedBottleDispenserIssue.clear();
//                             }
//                           });
//                         },
//                         child: Container(
//                           width: width,
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 10),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(14),
//                             color: whiteFFFF,
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text_Widget(
//                                 text: 'Delayed Response',
//                                 fontSize: 14,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               const SizedBox(width: 8),
//                               Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Delayed Response'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                       sizedBoxHT10,
//                       InkWell(
//                         onTap: () {
//                           setState(() {
//                             selectedBottleType = 'Gave Incorrect Information';
//                             // Clear water quality issues when toggling off
//                             if (selectedBottleType != 'Gave Incorrect Information') {
//                               // selectedBottleDispenserIssue.clear();
//                             }
//                           });
//                         },
//                         child: Container(
//                           width: width,
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 10),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(14),
//                             color: whiteFFFF,
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text_Widget(
//                                 text: 'Gave Incorrect Information',
//                                 fontSize: 14,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               const SizedBox(width: 8),
//                               Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Gave Incorrect Information'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                       sizedBoxHT10,
//                       InkWell(
//                         onTap: () {
//                           setState(() {
//                             selectedBottleType = 'Ignored Complaint';
//                             // Clear water quality issues when toggling off
//                             if (selectedBottleType != 'Ignored Complaint') {
//                               // selectedBottleDispenserIssue.clear();
//                             }
//                           });
//                         },
//                         child: Container(
//                           width: width,
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 10),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(14),
//                             color: whiteFFFF,
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text_Widget(
//                                 text: 'Ignored Complaint',
//                                 fontSize: 14,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               const SizedBox(width: 8),
//                               Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Ignored Complaint'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//
//                     if (isOtherSelected) ...[
//                       sizedBoxHT10,
//                       const Text_Widget(
//                           text: 'Any additional complaints that do not fit into the above categories.', fontSize: 11),
//
//                     ],
//                     // Only show bottle count if needed
//                     if (isReplacementSelected) ...[
//                       sizedBoxHT10,
//                       InkWell(
//                         onTap: () {
//                           setState(() {
//                             if (bottleCount > 0) {
//                               bottleCount--;
//                             }
//                           });
//                         },
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 10),
//                           decoration: BoxDecoration(
//                             color: whiteFFFF,
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                           child: Row(
//                             children: [
//                               Text_Widget(
//                                 text: 'Bottle Count',
//                                 fontSize: 14,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               const Spacer(),
//                               Container(
//                                 height: 30,
//                                 width: 30,
//                                 decoration: const BoxDecoration(
//                                   color: blueF3FF,
//                                   shape: BoxShape.circle,
//                                 ),
//                                 child: Icon(Icons.remove, size: 20),
//                               ),
//                               const SizedBox(
//                                 width: 8,
//                               ),
//                               Text_Widget(
//                                 text: '$bottleCount',
//                                 fontSize: 17,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               const SizedBox(
//                                 width: 8,
//                               ),
//                               GestureDetector(
//                                 onTap: () {
//                                   setState(() {
//                                     bottleCount++;
//                                   });
//                                 },
//                                 child: Container(
//                                   height: 30,
//                                   width: 30,
//                                   decoration: const BoxDecoration(
//                                     color: blueF3FF,
//                                     shape: BoxShape.circle,
//                                   ),
//                                   child: Icon(Icons.add),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//
//                     const SizedBox(height: 20),
//                     Container(
//                       decoration: BoxDecoration(
//                         color: whiteFFFF,
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                       child: TextField(
//                         controller: complaintDetailsController,
//                         maxLines: 3,
//                         decoration: InputDecoration(
//                           hintText: "Brief the Complaint",
//                           hintStyle: TextStyle(
//                               color: grey5454,
//                               fontWeight: wt400,
//                               fontSize: 14),
//                           border: OutlineInputBorder(
//                             borderSide: BorderSide.none,
//                             borderRadius: BorderRadius.circular(8.0),
//                           ),
//                         ),
//                       ),
//                     ),
//                     sizedBoxHT20,
//                     Row(
//                       children: [
//                         Expanded(
//                           child: SecondaryButton_Widget(
//                               text: 'Cancel',
//                               onPressed: () {
//                                 back(context);
//                               }),
//                         ),
//                         const SizedBox(width: 10),
//                         Expanded(
//                           child: Consumer<AdminProvider>(
//                               builder: (context5, value, child) {
//                                 return PrimaryButton_Widget(
//                                     text: 'Submit',
//                                     onPressed: () async {
//                                       bool isValid = true;
//                                       String errorMessage = 'Please fill in all required fields';
//
//                                       // Basic validation
//                                       if (selectedComplaints.isEmpty) {
//                                         isValid = false;
//                                       }
//
//                                       if (complaintDetailsController.text.isEmpty) {
//                                         isValid = false;
//                                       }
//
//                                       // Specific validations based on complaint type
//                                       if (isReplacementSelected && (selectedBottleType == null ||
//                                           selectedBottleType!.isEmpty || bottleCount == 0)) {
//                                         isValid = false;
//                                       }
//
//                                       if (isQualitySelected) {
//                                         if (selectedBottleType == null || selectedBottleType!.isEmpty) {
//                                           isValid = false;
//                                         }
//
//                                         if (selectedBottleType == 'Water Quality' &&
//                                             selectedWaterQualityIssues.isEmpty) {
//                                           isValid = false;
//                                           errorMessage = 'Please select at least one water quality issue';
//                                         }
//                                       }
//
//                                       if (!isValid) {
//                                         ScaffoldMessenger.of(context)
//                                             .showSnackBar(
//                                           SnackBar(
//                                             content: Text(errorMessage),
//                                             backgroundColor: Colors.red,
//                                           ),
//                                         );
//                                         return;
//                                       }
//
//                                       showDialog(
//                                         context: context,
//                                         barrierDismissible: false,
//                                         builder: (BuildContext context) {
//                                           return const Center(
//                                             child: CircularProgressIndicator(),
//                                           );
//                                         },
//                                       );
//
//                                       // Prepare data for submission
//                                       Map<String, dynamic> additionalData = {};
//
//                                       if (isWaterQualitySelected) {
//                                         additionalData['waterQualityIssues'] = selectedWaterQualityIssues;
//                                       }
//
//                                       // Add complaint to Firebase
//                                       await value.addCustomerComplaint(
//                                         customerId,
//                                        customerName,
//                                         selectedComplaints,
//                                         selectedBottleType!,
//                                         isReplacementSelected || (isQualitySelected && selectedBottleType != 'Water Quality')
//                                             ? bottleCount : 0,
//                                         complaintDetailsController.text,
//                                         additionalData: additionalData,
//                                       );
//
//                                       // Close loading dialog
//                                       // Navigator.pop(context);
//                                       //
//                                       // // Close complaint dialog
//
//
//                                       final prefs = await SharedPreferences.getInstance();
//                                       final userName = prefs.getString('userName') ?? "Unknown";
//                                       final userId = prefs.getString('userId') ?? "Unknown";
//                                       final userPhone = prefs.getString('phoneNumber') ?? "Unknown";
//                                       final region = prefs.getString('region') ?? "Unknown";
//                                       final regionId = prefs.getString('regionId') ?? "Unknown";
//                                       final route = prefs.getString('route')?? "";
//                                       SalesManProvider salesmanPro= Provider.of<SalesManProvider>(context,listen: false);
//                                       Servicerequestcontrollers provider= Provider.of<Servicerequestcontrollers>(context,listen: false);
//                                      await salesmanPro.fetchAssignedPendingTasks(regionId,route,'SALESMAN',userId);
//                                       // await provider.fetchPendingServiceRequests(route,regionId);
//                                       Navigator.pop(context);
//                                       Navigator.pop(context);
//                                       // provider.fetchReturnProductTask(widget.regionId,widget.route);
//                                       callNext(PendingTaskScreenForSalesMan(
//                                         addedById: userId,
//                                         addedbyName: userName,
//                                         addedbyPhone:userPhone,
//                                         addedRoute: route, region:region, regionId:regionId, taskId:'', fromWhere: 'SM',
//                                       ), context);
//                                       // Show success message
//                                       ScaffoldMessenger.of(context).showSnackBar(
//                                         const SnackBar(
//                                           content: Text(
//                                               'Complaint submitted successfully!'),
//                                           backgroundColor: Colors.green,
//                                         ),
//                                       );
//                                     });
//                               }),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       );
//     },
//   );
//
// }

Widget _buildSelectableComplaintType(BuildContext context, StateSetter setState,
    List<String> selectedComplaints, String complaint) {
  bool isSelected = selectedComplaints.contains(complaint);

  return InkWell(
    onTap: () {
      // setState(() {
      //   if (isSelected) {
      //     selectedComplaints.remove(complaint);
      //
      //   } else {
      //     selectedComplaints.add(complaint);
      //   }
      // });

      setState(() {
        if (isSelected) {
          selectedComplaints.clear(); // unselect if already selected
        } else {
          selectedComplaints
            ..clear() // clear previous selection
            ..add(complaint); // add the new one
        }
      });
    },
    // onTap: () {
    //   setState(() {
    //     if (isSelected) {
    //       selectedComplaints.remove(complaint);
    //     } else {
    //       selectedComplaints.add(complaint);
    //     }
    //   });
    // },
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
              border: Border.all(
                color: blue3F9D,
                width: 1,
              ),
              shape: BoxShape.circle,
              color: isSelected ? blue3F9D : Colors.transparent,
            ),
          )
        ],
      ),
    ),
  );
}

Widget _buildWaterQualityOption(BuildContext context, StateSetter setState,
    List<String> selectedIssues, String issue) {
  bool isSelected = selectedIssues.contains(issue);

  return InkWell(
    onTap: () {
      // setState(() {
      //   if (isSelected) {
      //     selectedIssues.remove(issue);
      //   } else {
      //     selectedIssues.add(issue);
      //   }
      // });

      setState(() {
        if (isSelected) {
          selectedIssues.clear(); // unselect if tapped again
        } else {
          selectedIssues
            ..clear() // remove old selection
            ..add(issue); // add only the new one
        }
      });
    },
    child: Container(
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
              border: Border.all(
                color: blue3F9D,
                width: 1,
              ),
              shape: BoxShape.circle,
              color: isSelected ? blue3F9D : Colors.transparent,
            ),
          )
        ],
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
          builder: (contextaa, setState) {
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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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

            Widget buildWaterQualityOption(String issue) {
              bool isSelected = selectedWaterQualityIssue == issue;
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
                          selectedWaterQualityIssue = issue;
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

            Widget buildBottleQualityOption(String issue) {
              bool isSelected = selectedBottleQualityIssue == issue;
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
                          selectedBottleQualityIssue = issue;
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

            Widget buildDeliveryProblemOption(String issue) {
              bool isSelected = selectedDeliveryProblem == issue;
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
                          selectedDeliveryProblem = issue;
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

            Widget buildSubscriptionIssueOption(String issue) {
              bool isSelected = selectedSubscriptionIssue == issue;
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
                          selectedSubscriptionIssue = issue;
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
            // bool isEquipmentIssueSelected = selectedComplaint == 'Equipment Issue';
            bool isSupportAgentSelected = selectedComplaint == 'Support Agent';
            bool isOtherSelected = selectedComplaint == 'Other';
            bool isWaterQualitySelected = selectedBottleType == 'Water Quality';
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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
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
                        buildSelectableComplaintType('Replacement'),
                        buildSelectableComplaintType('Other'),
                      ],
                    ),
                    if (isReplacementSelected || isQualitySelected) ...[
                      sizedBoxHT10,
                      const Text_Widget(
                          text: 'Select Replacement Product', fontSize: 11),
                      sizedBoxHT10,
                      if (customerData.fiveGallonBottle != null)
                        Column(
                          children: [
                            InkWell(
                              onTap: () {
                                setState(() {
                                  selectedBottleType = "Five Gallon Bottle";
                                  selectedBottleProductId =
                                      exe.fiveGallonList.isNotEmpty
                                          ? exe.fiveGallonList.first.productId
                                          : '';
                                  print(
                                      "productid,,,,,,,,,,,,,,,iiiii${exe.fiveGallonList.length}" +
                                          selectedBottleProductId);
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
                                      text: "Five Gallon Bottle",
                                      fontSize: 14,
                                      fontweight: wt400,
                                      color: black1111,
                                    ),
                                    const SizedBox(width: 8),
                                    Visibility(
                                      visible: selectedComplaint != 'Quality',
                                      child: Container(
                                        width: 16,
                                        height: 16,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              color: blue3F9D, width: 1),
                                          shape: BoxShape.circle,
                                          color: selectedBottleType ==
                                                  "Five Gallon Bottle"
                                              ? blue3F9D
                                              : Colors.transparent,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            sizedBoxHT10,
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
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
                                        if (bottleCount > 0) {
                                          bottleCount--;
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
                                                (customerData
                                                        .approvedFocBottles ??
                                                    0) +
                                                (customerData
                                                        .approvedMarketingFocBottles ??
                                                    0)) >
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
                        }).toList(),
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
                                  border: Border.all(color: blue3F9D, width: 1),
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
                                  border: Border.all(color: blue3F9D, width: 1),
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
                        buildWaterQualityOption('Taste'),
                        sizedBoxHT10,
                        buildWaterQualityOption('Odor'),
                        sizedBoxHT10,
                        buildWaterQualityOption('Contamination'),
                      ],
                      if (isBottleQualitySelected) ...[
                        sizedBoxHT10,
                        const Text_Widget(
                            text: 'Select Bottle Quality Issue', fontSize: 11),
                        sizedBoxHT10,
                        buildBottleQualityOption('Leakage'),
                        sizedBoxHT10,
                        buildBottleQualityOption('Damaged Bottle'),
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
                                  border: Border.all(color: blue3F9D, width: 1),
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
                                  border: Border.all(color: blue3F9D, width: 1),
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
                    //   const Text_Widget(text: 'Select Equipment Issue Type', fontSize: 11),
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
                    //       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                    //               border: Border.all(color: blue3F9D, width: 1),
                    //               shape: BoxShape.circle,
                    //               color: isCoolerProblemsSelected ? blue3F9D : Colors.transparent,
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
                    //       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                    //               border: Border.all(color: blue3F9D, width: 1),
                    //               shape: BoxShape.circle,
                    //               color: isBottleDispenserSelected ? blue3F9D : Colors.transparent,
                    //             ),
                    //           ),
                    //         ],
                    //       ),
                    //     ),
                    //   ),
                    //   if (isCoolerProblemsSelected) ...[
                    //     sizedBoxHT10,
                    //     const Text_Widget(text: 'Select Cooler Problem', fontSize: 11),
                    //     sizedBoxHT10,
                    //     buildCoolerProblemOption('not cooling'),
                    //     sizedBoxHT10,
                    //     buildCoolerProblemOption('leakage'),
                    //   ],
                    //   if (isBottleDispenserSelected) ...[
                    //     sizedBoxHT10,
                    //     const Text_Widget(text: 'Select Bottle Dispenser Issue', fontSize: 11),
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
                                  border: Border.all(color: blue3F9D, width: 1),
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
                                  border: Border.all(color: blue3F9D, width: 1),
                                  shape: BoxShape.circle,
                                  color:
                                      selectedBottleType == 'Issue Not Resolved'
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
                                  border: Border.all(color: blue3F9D, width: 1),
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
                                  border: Border.all(color: blue3F9D, width: 1),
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
                                  border: Border.all(color: blue3F9D, width: 1),
                                  shape: BoxShape.circle,
                                  color:
                                      selectedBottleType == 'Ignored Complaint'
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
                              color: grey5454, fontWeight: wt400, fontSize: 14),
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
                                  if (selectedComplaint.isEmpty) {
                                    isValid = false;
                                    errorMessage =
                                        'Please select a complaint type';
                                  }
                                  if (complaintDetailsController.text.isEmpty) {
                                    isValid = false;
                                    errorMessage =
                                        'Please enter complaint details';
                                  }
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
                                        selectedSalesmanBehaviorIssue.isEmpty) {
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
                                  //   if (selectedBottleType == null || selectedBottleType!.isEmpty) {
                                  //     isValid = false;
                                  //     errorMessage = 'Please select an equipment issue type';
                                  //   } else if (isCoolerProblemsSelected && selectedCoolerProblem.isEmpty) {
                                  //     isValid = false;
                                  //     errorMessage = 'Please select one cooler problem';
                                  //   } else if (isBottleDispenserSelected && selectedBottleDispenserIssueStr.isEmpty) {
                                  //     isValid = false;
                                  //     errorMessage = 'Please select one bottle dispenser issue';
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
                                    ScaffoldMessenger.of(context).showSnackBar(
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
                                    (isReplacementSelected || isQualitySelected)
                                        ? bottleCount
                                        : 0,
                                    selectedSubIssue!,
                                    complaintDetailsController.text,
                                    selectedBottleProductId,
                                    additionalData: additionalData,
                                    customerDataSalesMan: customerData,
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
