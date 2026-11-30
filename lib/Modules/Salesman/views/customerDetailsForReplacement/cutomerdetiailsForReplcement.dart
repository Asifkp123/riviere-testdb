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
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../../Constants/fontSize.dart';
import '../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Driver/Provider/Driver_provider.dart';
import '../../../SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import '../../models/ticketPendingModel.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Modules/Sales%20Executive/Dialogs/showMarkVacationDialog.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';

class SalesDetailsContainer_Widget_forReplacement extends StatefulWidget {
  final TicketModelSm customerData;
  SalesDetailsContainer_Widget_forReplacement({
    super.key,
    required this.customerData,
  });

  @override
  State<SalesDetailsContainer_Widget_forReplacement> createState() => _SalesDetailsContainer_Widget_forReplacementState();
}

class _SalesDetailsContainer_Widget_forReplacementState extends State<SalesDetailsContainer_Widget_forReplacement> {
  @override
  void initState() {
    super.initState();

    print("📌 SalesDetailsContainer_Widget_forReplacement initState");
    print("Received damageItems: ${widget.customerData.damageItems?.length ?? 0}");
    print("Damage Items Content: ${widget.customerData.damageItems}");

    // Optional: Fresh fetch if needed
    // _loadFreshDamageItems();
  }
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Customer Details",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          finish(context);
        },
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Consumer<SalesManProvider>(builder: (context25, value, child) {
            return Column(
              children: [
                AnimatedContainer(
                  height: 300,
                  duration: const Duration(milliseconds: 300),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                                  padding: const EdgeInsets.only(
                                      top: 3, bottom: 3, left: 5),
                                  child: Text_Widget(
                                    text: widget.customerData.customerCategory,
                                    fontSize: font11,
                                    color: blue3F9D,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // SizedBox(
                          //   child: Row(
                          //     children: [
                          //
                          //       if (customerData.dndStatus == "YES")
                          //         const Icon(
                          //           Icons.remove_circle,
                          //           size: 13.5,
                          //           color: red30000,
                          //         ),
                          //
                          //       if (customerData.customerStatus == "VACATION")
                          //         CircleAvatar(
                          //           radius: 6,
                          //           backgroundColor: yellowD200,
                          //           child: Center(
                          //             child: Image.asset(
                          //               'assets/icons/markVacation_Img.png',
                          //               color: whiteFFFF,
                          //               fit: BoxFit.cover,
                          //               scale: 6,
                          //             ),
                          //           ),
                          //         ),
                          //     ],
                          //   ),
                          // ),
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
                                text: widget.customerData.buildingName,
                                fontSize: font14,
                                fontweight: wt500,
                                textOverflow: TextOverflow
                                    .ellipsis, // avoid text overflow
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text_Widget(
                                            text: widget.customerData
                                                    .roomNumber.isNotEmpty
                                                ? 'Room'
                                                : 'Floor',
                                            fontSize: font14,
                                            color: whiteFFFF,
                                            fontweight: wt500,
                                          ),
                                          Text_Widget(
                                            text:
                                                widget.customerData
                                                        .roomNumber.isNotEmpty
                                                    ? widget.customerData.roomNumber
                                                        .toString()
                                                    : widget.customerData.floor
                                                        .toString(),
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/icons/water_bottle.png",
                                            scale: 3.5,
                                          ),
                                          sizedBoxWT5,
                                          Text_Widget(
                                            text: widget.customerData.dsrBottles
                                                .toString(),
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
                                      color: const Color.fromARGB(
                                          125, 244, 244, 245),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 7, horizontal: 13),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                            text: widget.customerData.customerName,
                                            color: black0000,
                                            fontweight: wt500,
                                            fontSize: font13),
                                        sizedBoxHT5,
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text_Widget(
                                                  text: widget.customerData
                                                      .customerPhone,
                                                  fontSize: font13,
                                                  color: grey5A5A,
                                                ),
                                                Text_Widget(
                                                  // text: 'dummy',
                                                  text: widget.customerData.customerId,
                                                  fontSize: font13,
                                                  color: grey5A5A,
                                                )
                                              ],
                                            ),
                                            Text_Widget(
                                              text:
                                                  "${widget.customerData.customerPrice.toStringAsFixed(2)} AED",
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5, horizontal: 8),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            color: const Color.fromARGB(
                                                125, 244, 244, 245),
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
                                                text:
                                                    widget.customerData.buildingNumber,
                                                fontSize: font14,
                                                fontweight: wt500,
                                              ),
                                            ],
                                          ),
                                        ),

                                        widget.customerData.floor.isNotEmpty
                                            ? Container(
                                                margin: const EdgeInsets.only(
                                                    left: 10),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 5,
                                                        horizontal: 8),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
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
                                                      text: widget.customerData.floor
                                                          .toString(),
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
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            color: const Color.fromARGB(
                                                125, 244, 244, 245),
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
                                                text: widget.customerData.routeNumber,
                                                fontSize: font14,
                                                fontweight: wt500,
                                              ),
                                            ],
                                          ),
                                        ),

                                        // customerData.customerTaxCategory!.isNotEmpty?
                                        // Container(
                                        //   margin: const EdgeInsets.only(left: 10),
                                        //   padding: const EdgeInsets.symmetric(
                                        //       vertical: 5, horizontal: 8),
                                        //   decoration: BoxDecoration(
                                        //     borderRadius: BorderRadius.circular(12),
                                        //     color: const Color.fromARGB(125, 244, 244, 245),
                                        //   ),
                                        //   child: Row(
                                        //     children: [
                                        //       Image.asset(
                                        //         "assets/icons/tax.png",
                                        //         scale:30,
                                        //       ),
                                        //       const SizedBox(
                                        //         width: 2,
                                        //       ),
                                        //       Text_Widget(
                                        //         text: customerData.customerTaxCategory == "EXCLUDING"
                                        //             ? "EXCL VAT"
                                        //             : customerData.customerTaxCategory == "INCLUDING"
                                        //             ? "INC VAT"
                                        //             : "",
                                        //         fontSize: font14,
                                        //         fontweight: wt500,
                                        //       ),
                                        //
                                        //     ],
                                        //   ),
                                        // ):const SizedBox.shrink(),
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
                      Column(
                        children: [
                          sizedBoxHT10,
                          InkWell(
                            onTap: () async {
                              callNext(
                                  CustomerDetailsScreenReplacement(
                                      customerData: widget.customerData),
                                  context);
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                sizedBoxHT10,
                Container(
                  width: double.infinity,
                  // margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 3,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: widget.customerData.bottleType == 'Replacement'
                            ? "Replacement"
                            : 'Quality',
                        fontSize: font16,
                        fontweight: wt600,
                        color: blue3F9D,
                      ),
                      sizedBoxHT10,
                      Consumer<SalesManagerHomeScreenProvider>(
                        builder: (context, value, _) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text_Widget(
                                  text: widget.customerData.bottleType == 'Replacement'
                                      ? (widget.customerData.bottleType ?? 'N/A')
                                      : 'Five Gallon',
                                  fontSize: font14,
                                  fontweight: wt600,
                                  color: Colors.black,
                                ),
                              ),
                              Row(
                                children: [
                                  // IconButton(
                                  //   icon: Icon(Icons.remove_circle_outline, color: blue3F9D),
                                  //   onPressed: () {
                                  //     value.decrementBottleCount();
                                  //   },
                                  // ),
                                  Text_Widget(
                                    text: widget.customerData.bottleType == 'Replacement'
                                        ? value.bottleCount.toString()
                                        : widget.customerData.replacementBottleCount.toString(),
                                    fontSize: font16,
                                    fontweight: wt600,
                                    color: Colors.black,
                                  ),
                                  // IconButton(
                                  //   icon: Icon(Icons.add_circle_outline, color: blue3F9D),
                                  //   onPressed: () {
                                  //     value.incrementBottleCount();
                                  //   },
                                  // ),
                                ],
                              ),
                            ],
                          );
                        },
                      ),
                      if (widget.customerData.subIssue.isNotEmpty &&
                          widget.customerData.subIssue != '-') ...[
                        sizedBoxHT5,
                        Text_Widget(
                          text: widget.customerData.subIssue,
                          fontSize: font13,
                          fontweight: wt500,
                          color: Colors.black87,
                        ),
                      ],
                      if (widget.customerData.subDetailsIssue.isNotEmpty &&
                          widget.customerData.subDetailsIssue != '-') ...[
                        sizedBoxHT5,
                        Text_Widget(
                          text: widget.customerData.subDetailsIssue,
                          fontSize: font13,
                          fontweight: wt500,
                          color: Colors.black87,
                        ),
                      ],
                      if (widget.customerData.complaintBrief.isNotEmpty &&
                          widget.customerData.complaintBrief != '-') ...[
                        sizedBoxHT5,
                        Text_Widget(
                          text: widget.customerData.complaintBrief,
                          fontSize: font12,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                      ],
                      sizedBoxHT12,
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Text_Widget(
                          text: DateFormat('dd MMM yyyy, hh:mm a').format(
                            widget.customerData.addedDate is DateTime
                                ? widget.customerData.addedDate as DateTime
                                : (DateTime.tryParse(
                                        widget.customerData.addedDate?.toString() ??
                                            '') ??
                                    DateTime.now()),
                          ),
                          fontSize: font12,
                          color: grey9B9B,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Consumer<SalesManagerHomeScreenProvider>(
          builder: (context, value, _) {
            return Container(
              margin: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  sizedBoxWT10,
                  Expanded(
                    child: PrimaryButton_Widget(
                      height: 34,
                      text: widget.customerData.bottleType == 'Replacement'
                          ? 'Replace'
                          : 'Quality Issue',
                      fontSize: 13,
                      onPressed: () async {
                        print('======== CONFIRM BUTTON PRESSED ========');
                        print('addedBy raw: ${widget.customerData.addedBy}');

                        print('callType: ${widget.customerData.callType}');
                        print('damageItems from model: ${widget.customerData.damageItems}');
                        print('DAMAGE_ITEMS in toMap: ${widget.customerData.toMap()['DAMAGE_ITEMS']}');
                        print('========================================');
                        showDialog(
                          context: context,
                          builder: (BuildContext dialogContext) {
                            return AlertDialog(
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              title: Text_Widget(
                                text: widget.customerData.bottleType == 'Replacement'
                                    ? 'Confirm Replace'
                                    : 'Confirm Quality Issue',
                                fontSize: font16,
                                fontweight: wt600,
                                color: Colors.black,
                              ),
                              content: Text_Widget(
                                text: widget.customerData.bottleType == 'Replacement'
                                    ? 'Are you sure you want to approve this replacement with ${value.bottleCount} bottles?'
                                    : 'Are you sure you want to approve this Quality Issue with ${value.bottleCount} bottles?',
                                fontSize: font14,
                                color: grey9B9B,
                              ),
                              actions: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: SecondaryButton_Widget(
                                        // width: 150,
                                        height: 34,
                                        onPressed: () {
                                          Navigator.of(dialogContext)
                                              .pop(); // Close dialog
                                        },
                                        text: 'Cancel',
                                        fontSize: 13,
                                      ),
                                    ),
                                    sizedBoxWT10,
                                    Expanded(
                                      child: Consumer2<DriverProvider,
                                              SalesManProvider>(
                                          builder:
                                              (context2, value, sale, child) {
                                        return PrimaryButton_Widget(
                                          height: 34,
                                          // width: 150,
                                          text: 'Confirm',
                                          fontSize: 13,

                                          onPressed: () async {
                                            final addedBy = widget.customerData.addedBy
                                                    ?.trim()
                                                    .toLowerCase() ??
                                                '';
                                            final isCustomerCareOrSalesman =
                                                addedBy.contains('salesman') ||
                                                    addedBy.contains(
                                                        'customer care');

                                            print(
                                                '======== CONFIRM BUTTON PRESSED ========');
                                            print(
                                                'addedBy raw: ${widget.customerData.addedBy}');
                                            print('addedBy cleaned: $addedBy');
                                            print(
                                                'isCustomerCareOrSalesman: $isCustomerCareOrSalesman');
                                            print(
                                                'bottleType: ${widget.customerData.bottleType}');
                                            print(
                                                'bottleCount: ${widget.customerData.bottleCount}');
                                            print(
                                                'docId: ${widget.customerData.docId}');
                                            print(
                                                'routeNumber: ${widget.customerData.routeNumber}');
                                            print(
                                                'regionId: ${widget.customerData.regionId}');
                                            print(
                                                'addedById: ${widget.customerData.addedById}');
                                            print(
                                                '========================================');
                                            print('======== CONFIRM BUTTON PRESSED ========');
                                            print('addedBy raw: ${widget.customerData.addedBy}');
// ... existing prints same ...

// ↓ NEW prints add ↓
                                            print('callType: ${widget.customerData.callType}');
                                            print('damageItems from model: ${widget.customerData.damageItems}');
                                            print('DAMAGE_ITEMS in toMap: ${widget.customerData.toMap()['DAMAGE_ITEMS']}');
                                            print('========================================');
                                            if (isCustomerCareOrSalesman) {
                                              print(
                                                  '✅ Branch: Salesman / Customer Care');

                                              SharedPreferences prefs =
                                                  await SharedPreferences
                                                      .getInstance();
                                              List<String>? routeIdList = prefs
                                                  .getStringList('routeId');
                                              String routeId = (routeIdList !=
                                                          null &&
                                                      routeIdList.isNotEmpty)
                                                  ? routeIdList.first
                                                  : '';

                                              print(
                                                  'routeId from prefs: $routeId');
                                              print(
                                                  'bottleType check (Five Gallon Bottle?): ${widget.customerData.bottleType == "Five Gallon Bottle"}');
                                              final hasDamageItems = widget.customerData.damageItems != null &&
                                                  widget.customerData.damageItems!.isNotEmpty;
                                              await sale.updateReplacementStatus(
                                                  widget.customerData.docId);
                                              print(
                                                  '✅ updateReplacementStatus called');
                                              if (hasDamageItems) {
                                                print(
                                                    '✅ addReplacementDamageAdd calling...');
                                                print(
                                                    '   count: ${widget.customerData.bottleCount!.toInt()}');
                                                print(
                                                    '   ticketId: ${widget.customerData.docId}');
                                                print(
                                                    '   routeNumber: ${widget.customerData.routeNumber}');
                                                print(
                                                    '   regionId: ${widget.customerData.regionId}');
                                                print('   routeId: $routeId');
                                                print(
                                                    '   customerData map: ${widget.customerData.toMap()}');

                                                value.addReplacementDamageAdd(
                                                  count: widget.customerData
                                                      .bottleCount!
                                                      .toInt(),
                                                  ticketId: widget.customerData.docId,
                                                  routeNumber:
                                                      widget.customerData.routeNumber,
                                                  regionId:
                                                      widget.customerData.regionId,
                                                  routeId: routeId,
                                                  customerData:
                                                      widget.customerData.toMap(),
                                                  context: context,
                                                );
                                                print(
                                                    '✅ addReplacementDamageAdd called successfully');
                                              } else {
                                                print(
                                                    '❌ bottleType is NOT Five Gallon Bottle — skipping addReplacementDamageAdd');
                                              }

                                              Navigator.of(context).pop();
                                              Navigator.of(context).pop();
                                            } else {
                                              print(
                                                  '✅ Branch: Sales Executive');

                                              await sale.updateReplacementStatus(
                                                  widget.customerData.docId);
                                              print(
                                                  '✅ updateReplacementStatus called');
                                              if (widget.customerData.bottleType ==
                                                      "Five Gallon Bottle" ||
                                                  widget.customerData.bottleType ==
                                                      "5 Gallon Bottle") {
                                                print(
                                                    '✅ addReplacementDamageAddExecutive calling...');
                                                print(
                                                    '   count: ${widget.customerData.bottleCount!.toInt()}');
                                                print(
                                                    '   ticketId: ${widget.customerData.docId}');
                                                print(
                                                    '   routeNumber: ${widget.customerData.routeNumber}');
                                                print(
                                                    '   regionId: ${widget.customerData.regionId}');
                                                print(
                                                    '   staffId: ${widget.customerData.addedById}');

                                                value
                                                    .addReplacementDamageAddExecutive(
                                                  count: widget.customerData
                                                      .bottleCount!
                                                      .toInt(),
                                                  ticketId: widget.customerData.docId,
                                                  routeNumber:
                                                      widget.customerData.routeNumber,
                                                  regionId:
                                                      widget.customerData.regionId,
                                                  staffId:
                                                      widget.customerData.addedById!,
                                                  context: context,
                                                  customerData:
                                                      widget.customerData.toMap(),
                                                );
                                                print(
                                                    '✅ addReplacementDamageAddExecutive called successfully');
                                              } else {
                                                print(
                                                    '❌ bottleType is NOT Five Gallon Bottle — skipping addReplacementDamageAddExecutive');
                                              }

                                              Navigator.of(context).pop();
                                              Navigator.of(context).pop();
                                            }
                                          },
                                        );
                                      }),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class CustomerDetailsScreenReplacement extends StatelessWidget {
  final TicketModelSm customerData;
  CustomerDetailsScreenReplacement({
    super.key,
    required this.customerData,
  });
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
          back(context);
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
                                    // Padding(
                                    //   padding: const EdgeInsets.only(left: 2),
                                    //   child: Text_Widget(
                                    //     text: customerData.classification,
                                    //     fontSize: font10,
                                    //     color: blue3F9D,
                                    //   ),
                                    // )
                                  ],
                                ),
                              ),
                            ],
                          ),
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
                                    text: customerData!.customerStatus,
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
                                  Consumer<SalesManagerHomeScreenProvider>(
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
                                    // launchMaps(customerData.latitude,
                                    //     customerData.longitude);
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
                                    text: customerData.routeNumber,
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
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // SizedBox(
                                //   child: Column(
                                //     crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //       sizedBoxHT10,
                                //       Text_Widget(
                                //           text: "Service Day",
                                //           color: grey9B9B,
                                //           fontSize: font12),
                                //       sizedBoxHT5,
                                //       // Text_Widget(
                                //       //     text:
                                //       //     customerData.serviceDay,
                                //       //     fontSize: font14),
                                //     ],
                                //   ),
                                // ),

                                SizedBox(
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
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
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
                                          text: customerData.customerWhatsapp
                                              .toString(),
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: width / 4.5,
                                ),
                                // SizedBox(
                                //   child: Column(
                                //     crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //       sizedBoxHT10,
                                //       Text_Widget(
                                //           text: "Next Service Date",
                                //           color: grey9B9B,
                                //           fontSize: font12),
                                //       sizedBoxHT5,
                                //       Text_Widget(
                                //           text: customerData.lastServiceDate != null
                                //               ? DateFormat('dd MMM yyyy').format(customerData.lastServiceDate!.add(const Duration(days: 7)))
                                //               : '', fontSize: font14),
                                //     ],
                                //   ),
                                // )
                              ],
                            ),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Email ID",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: (customerData.emailId ?? '').isEmpty
                                    ? 'Nil'
                                    : customerData.emailId!,
                                fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Building Location",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.buildingLocation ?? '',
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
                                // SizedBox(
                                //   child: Column(
                                //     crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //       sizedBoxHT10,
                                //       Text_Widget(
                                //           text: "Salesman",
                                //           color: grey9B9B,
                                //           fontSize: font12),
                                //       sizedBoxHT5,
                                //       Text_Widget(
                                //           text: customerData.addedByType?.toLowerCase()=='salesman'?customerData.addedByName:"NIL",
                                //           fontSize: font14),
                                //     ],
                                //   ),
                                // ),
                                // SizedBox(
                                //   child: Column(
                                //     crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //       sizedBoxHT10,
                                //       Text_Widget(
                                //           text: "Sales Executive",
                                //           color: grey9B9B,
                                //           fontSize: font12),
                                //       sizedBoxHT5,
                                //       Text_Widget(
                                //           text: customerData.addedByType?.toLowerCase()=='sales executive'?customerData.addedByName:"NIL",
                                //           fontSize: font14),
                                //     ],
                                //   ),
                                // )
                              ],
                            ),
                            // sizedBoxHT10,
                            // Text_Widget(
                            //     text: "Previous Supplier",
                            //     color: grey9B9B,
                            //     fontSize: font12),
                            // sizedBoxHT5,
                            // Text_Widget(
                            //     text: customerData.previousSupplier.isEmpty?'Nil':customerData.previousSupplier,
                            //     fontSize: font14),
                            // sizedBoxHT10,
                            Text_Widget(
                                text: "Remarks",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: (customerData.remarks ?? '').isEmpty
                                    ? 'Nil'
                                    : customerData.remarks!,
                                fontSize: font14),
                          ],
                        ),

                      InkWell(
                        onTap: () {
                          value.toggle(); // Toggle function from provider
                        },
                        child: Container(
                            margin: EdgeInsets.symmetric(vertical: 8),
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
            ],
          ),
        ),
      ),
    );
  }
}
