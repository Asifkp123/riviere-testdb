import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Sales%20Executive/activity_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/customers_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/phoneOrder_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/sales_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/serviceAgreements_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/Dialogs/showMarkVacationDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/Dialogs/showShiftLocationDialog.dart';
import 'package:riviere/Modules/Salesman/widgets/coupone_section_in_customer_details.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Constants/my_functions.dart';
import '../../Providers/MainProvider.dart';
import '../../Widgets/TextFormField_Widget.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import '../Admin(web)/controllers/admin_controllers.dart';
import '../SalesManager/views/Customers/views/Customer HomeScreen/Customer Details/CustomerDetails_Activity.dart';
import '../Salesman/Dialogs/markVacation.dart';
import '../Salesman/Dialogs/shiftCustomerLocation.dart';
import '../Salesman/controllers/customerDetailScreenController.dart';
import '../Salesman/views/customerScreen/views/customerDetailsScreen/in_hand_product_for_salesman.dart';
import '../Salesman/views/customerScreen/views/customerDetailsScreen/phoneOrdersScreen_ForSalesman.dart';
import '../Salesman/views/customerScreen/views/customerDetailsScreen/salesScreen_ForSalesman.dart';
import 'Dialogs/deactivateCustomersDialog.dart';
import 'controller/serviceAgreementControllerForSE.dart';
import 'inhand_products_for_executive.dart';
import 'models/EnquiryModel.dart';
import 'models/customerDetailsModel.dart';

class CustomerDetailsScreen extends StatelessWidget {
  CustomerDetailsModel? data;
  String addedById;
  String addedByName;
  String addedByPhone;
  String fromWhere;

  CustomerDetailsScreen({super.key, this.data,  required this.addedById,required this.addedByName,required this.addedByPhone,required this.fromWhere});

  int selectedindex = 0;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Customer Details ',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Consumer2<MainProvider,SalesExecutiveProvider>(builder: (context, value, v10,child) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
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
                        mainAxisAlignment: MainAxisAlignment.start,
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
                          const SizedBox(
                            width: 10,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: data!.customerName,
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: data!.customerPhone,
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
                                        text: data!.classification,
                                        fontSize: font10,
                                        color: blue3F9D,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Consumer<SalesExecutiveProvider>(
                            builder: (context, value, child) {
                              if (value.isEditFOC) return SizedBox();

                              return IconTextButton_Widget(
                                image: 'assets/icons/edit_Icon.png',
                                label: 'Edit',
                                onPressed: () {
                                  value.setFoc( data!.approvedFocBottles.toString());

                                  value.toggleFOCEdit(true);
                                },
                                backgroundColor: blue8ED0,
                                iconColor: whiteFFFF,
                                width: 70,
                                height: 30,
                                borderRadius: 4,
                              );
                            },
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Container(
                              margin: const EdgeInsets.only(top: 16),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 11, horizontal: 5),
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
                                    text: data!.customerStatus,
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
                            flex: 1,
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
                                  Consumer<CustomerDetailsProvider>(
                                      builder: (context58, cPro, _) {
                                    return Text_Widget(
                                      text: cPro.weeklyAverage.toString(),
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
                                    text: data!.buildingName, fontSize: font14),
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
                                    text: data!.buildingNumber,
                                    fontSize: font14),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Consumer<SalesExecutiveProvider>(
                        builder: (context, value4, child) {
                          if (!value4.isEditFOC) return SizedBox();

                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 3,
                                child: TextFormField_Widget(
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly
                                  ],
                                  keyboardType: TextInputType.number,
                                  controller: value4.enquiryCustomerFOCBottleCt,
                                  title: "FOC Bottles",
                                  onChanged: (String value) {
                                    value4.fetchBottlePriceCalculation(value);
                                  },
                                  validator: (value) {
                                    return null;
                                  },
                                ),
                              ),
                              SizedBox(width: 15),
                              Consumer<SalesExecutiveProvider>(
                                builder: (context, value, child) {
                                  if (!value.isEditFOC) return const SizedBox();

                                  return Expanded(
                                    flex: 1,
                                    child: Column(
                                      children: [
                                        const SizedBox(height: 30),
                                        value.isSavingFOC
                                            ? const SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.blue,
                                          ),
                                        ):IconTextButton_Widget(
                                          label: value.isSavingFOC ? '' : 'Save',
                                          onPressed: () async {
                                            final foc = int.tryParse(value.enquiryCustomerFOCBottleCt.text) ?? 0;

                                            if (foc <= 0) {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                const SnackBar(
                                                  content: Text('Please enter FOC bottle count'),
                                                  backgroundColor: Colors.red,
                                                ),
                                              );
                                              return;
                                            }

                                            if (foc == data!.approvedFocBottles) {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                const SnackBar(
                                                  content: Text('This FOC bottle count is already approved'),
                                                  backgroundColor: Colors.orange,
                                                  duration: Duration(seconds: 2),
                                                ),
                                              );
                                              return;
                                            }
                                            await value.saveFocBottleDetails(
                                              context: context,
                                              customerId: data!.customerId,
                                              enquiryId: data!.enquiryId,
                                              userName: addedByName,
                                              userPhone: addedByPhone,
                                              userId: addedById,
                                              initialFoc: data!.approvedFocBottles,
                                              initialMfoc: data!.approvedMarketingFocBottles ?? 0,
                                              initialPrice: data!.customerPrice,
                                            );

                                            // ✅ Then close edit mode
                                            value.toggleFOCEdit(false);
                                          },
                                          backgroundColor: blue8ED0,
                                          iconColor: whiteFFFF,
                                          width: 70,
                                          height: 40,
                                          borderRadius: 4,
                                          image: 'assets/icons/edit_Icon.png',
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ],
                          );
                        },
                      ),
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
                                    text: data!.region, fontSize: font14),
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
                                    text: data!.route, fontSize: font14),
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
                                    text: data!.floor, fontSize: font14),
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
                                    text: data!.roomNumber, fontSize: font14),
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Bottle Price",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: "${data!.customerPrice.toStringAsFixed(2)} AED",
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Customer ID",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: data!.customerId ?? "Nil",
                                          fontSize: font14),
                                    ],
                                  ),
                                )
                              ],
                            ),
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
                                          text: "Service Day",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: data!.serviceDay,
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Next Service Date",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          // text: "12/12/2024",
                                          text: calculateNextServiceDate(),
                                          fontSize: font14),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            sizedBoxHT10,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: data!.customerPhoneNumbers.length > 1
                                  ? data!.customerPhoneNumbers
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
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
                            sizedBoxHT10,
                            Text_Widget(
                                text: "WhatsApp Number",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: data!.whatsappNumber, fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Email ID",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: data!.email.isNotEmpty
                                    ? data!.email
                                    : "NIL",
                                fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Location",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(text: data!.location, fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Building Location",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            if (data!.classification == "Corporate Customer")
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(
                                                text: "Credit Limit",
                                                color: grey9B9B,
                                                fontSize: font12),
                                            sizedBoxHT5,
                                            Text_Widget(
                                                text: data!.creditLimit,
                                                fontSize: font14),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(
                                                text: "Payment Mode",
                                                color: grey9B9B,
                                                fontSize: font12),
                                            sizedBoxHT5,
                                            Text_Widget(
                                                text: data!.paymentMode,
                                                fontSize: font14),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                  sizedBoxHT10,
                                  Text_Widget(
                                      text: "Payment Terms",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(
                                      text: data!.paymentTerm,
                                      fontSize: font14),
                                  sizedBoxHT10,
                                ],
                              ),
                            sizedBoxHT5,
                            Text_Widget(
                                text: data!.buildingLocation.isNotEmpty
                                    ? data!.buildingLocation
                                    : "Nil",
                                fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Street Name",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: data!.streetName, fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Main Road",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(text: data!.mainRoad, fontSize: font14),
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
                                          text: "N/A", fontSize: font14),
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
                                          text: data!.addedByName,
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
                                text: data!.previousSupplier, fontSize: font14),
                            if (int.tryParse(v10.enquiryCustomerFOCBottleCt.text) !=(data!.approvedFocBottles)) Column(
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
                                  text: v10.enquiryCustomerFOCBottleCt.text,
                                  fontSize: font14,
                                ),

                              ],
                            ),
                            if (data!.approvedFocBottles > 0)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  sizedBoxHT10,
                                  Text_Widget(
                                      text: "Total FOC Bottles",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  // Text_Widget(
                                  //     text: data!.focBottlesCount.toString(), fontSize: font14),
                                  Text_Widget(
                                      text: data!.approvedFocBottles != 0
                                          ? data!.approvedFocBottles.toString()
                                          : data!.focBottlesCount.toString(),
                                      fontSize: font14),
                                ],
                              ),
                            data!.classification == "Corporate Customer"
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Credit Customer",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: data!.isCreditCustomer,
                                          fontSize: font14),
                                    ],
                                  )
                                : SizedBox(),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Remarks",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(text: data!.remarks, fontSize: font14),
                          ],
                        ),

                      Align(
                        alignment: Alignment.center,
                        child: InkWell(
                            onTap: () {
                              value.toggle(); // Toggle function from provider
                            },
                            child: Container(
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              height: height / 20,
                              width: width / 1,
                              decoration: BoxDecoration(
                                  color: whiteF7F7,
                                  borderRadius: BorderRadius.circular(10)),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/images/foldIcon.png",
                                      scale: 4,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text: value.isExpanded
                                          ? "View Less"
                                          : "View More",
                                      fontSize: 16,
                                      color: blue3F9D,
                                      fontweight: wt500,
                                      // textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            )

                            // Container(
                            //     margin: EdgeInsets.symmetric(vertical: 8),
                            //     padding: const EdgeInsets.all(5),
                            //     width: width / 1.2,
                            //     alignment: Alignment.center,
                            //     decoration: BoxDecoration(
                            //       borderRadius: BorderRadius.circular(8),
                            //       color: greyF4F5,
                            //     ),
                            //     child: Row(
                            //       mainAxisAlignment: MainAxisAlignment.center,
                            //       children: [
                            //         value.isExpanded
                            //             ? Image.asset(
                            //                 'assets/icons/compactModeIcon.png',
                            //                 scale: 3,
                            //                 color: blue3F9D,
                            //               )
                            //             : Image.asset(
                            //                 'assets/icons/ExpandModeIcon.png',
                            //                 scale: 3,
                            //                 color: blue3F9D,
                            //               ),
                            //         sizedBoxWT5,
                            //         Text_Widget(
                            //           text: value.isExpanded ? 'Compact' : 'Expand',
                            //           fontSize: font16,
                            //           color: blue3F9D,
                            //         ),
                            //       ],
                            //     )),
                            ),
                      ),
                    ],
                  ),
                );
              }),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Consumer<CustomerDetailsProvider>(
                          builder: (context25, customerPro, child) {
                        return InkWell(
                          onTap: () {
                            customerPro
                                .fetchCustomerActivities(data!.customerId);
                            callNext(CustomerDetailsActivity(), context);

                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //       builder: (context) => ActivityScreen()),
                            // );
                          },
                          child: Container(
                            padding: const EdgeInsets.only(left: 15),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: "Activity",
                                  fontSize: font14,
                                ),
                                const Spacer(),
                                const Padding(
                                  padding: EdgeInsets.all(10),
                                  child: Icon(
                                    Icons.navigate_next_outlined,
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                    sizedBoxWT8,
                    Expanded(
                      child: Consumer<CustomerDetailsProvider>(
                          builder: (context25, customerPro, child) {
                        return InkWell(
                          onTap: () {
                            DateTime day = DateTime.now();
                            DateTime firstDate =
                                DateTime(day.year, day.month, day.day);
                            DateTime endDate = DateTime(
                                day.year, day.month, day.day, 23, 59, 59, 999);
                            customerPro.setSalesFromDate(day);
                            customerPro.setSalesToDate(day);
                            customerPro.fetchSalesForCustomer(
                                data!.customerId ?? "", firstDate, endDate);
                            callNext(
                                SalesScreenForSalesman(
                                  customerId: data!.customerId ?? "",
                                ),
                                context);
                          },
                          child: Container(
                            padding: const EdgeInsets.only(left: 15),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: "Sales",
                                  fontSize: font14,
                                ),
                                const Spacer(),
                                const Padding(
                                  padding: EdgeInsets.all(10),
                                  child: Icon(
                                    Icons.navigate_next_outlined,
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
              sizedBoxHT8,
             Container(
                padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: CustomerDetailsCoupons(
                  couponsData: data!.coupons,
                ),
              ),
              
              sizedBoxHT8,
              Consumer<CustomerDetailsProvider>(
                  builder: (context25, customerPro, child) {
                return InkWell(
                  onTap: () {
                    DateTime day = DateTime.now();
                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                    DateTime endDate =
                        DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                    customerPro.fetchPhoneOrdersForCustomer(
                        data!.customerId, firstDate, endDate);
                    customerPro.defaultPhoneOrderDate(day);
                    callNext(
                        PhoneOrderScreenForSalesman(
                          customerId: data!.customerId,
                        ),
                        context);
                  },
                  // onTap: () => Navigator.push(
                  //     context,
                  //     MaterialPageRoute(
                  //       builder: (context) => PhoneOrderScreen(),
                  //     )),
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

              /// yasar commented
              // Consumer<CustomerDetailsProvider>(
              //   builder: (context21,customerPro,child) {
              //     return InkWell(
              //       onTap: () async {
              //         customerPro.clearLocationFormFields(context);
              //           final prefs = await SharedPreferences.getInstance();
              //           String? loginUserId = prefs.getString('userId');
              //           String? loginUserName = prefs.getString('userName');
              //           String?loginPhoneNumber = prefs.getString('phoneNumber');
              //           callNext(
              //               ShiftLocationForSalesMan(
              //                 customerId: data!.customerId,
              //                 regionId: data!.regionId,
              //                 addedById: loginUserId!,
              //                 addedByName: loginUserName!,
              //                 addedByPhone:loginPhoneNumber!,
              //                 addedByType: "SALES_EXECUTIVE",
              //               ),
              //               context);
              //           // showShiftLocationDialog(context);
              //         // showShiftLocationDialog(context);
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
              //               backgroundColor: blueFAFC,
              //               child: ImageIcon(
              //                   AssetImage('assets/icons/shiftCustomer_Icon.png'),
              //                   color: blueC6E1,
              //                   size: 20),
              //             ),
              //             sizedBoxWT10,
              //             Text_Widget(
              //               text: "Shift Customer",
              //               fontSize: font14,
              //             ),
              //             const Spacer(),
              //             IconButton(
              //               onPressed: (){},
              //               icon: const Icon(
              //                 Icons.navigate_next_outlined,
              //               ),
              //             ),
              //           ],
              //         ),
              //       ),
              //     );
              //   }
              // ),

              // InkWell(
              //   onTap: () {
              //     showDeactivateCustomersDialog(context);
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
              //           backgroundColor: redDE6E6,
              //           child: ImageIcon(
              //               AssetImage(
              //                   'assets/icons/deactivateCustomer_Icon.png'),
              //               color: red70000,
              //               size: 20),
              //         ),
              //         sizedBoxWT10,
              //         Text_Widget(
              //           text: "Deactivate Customer",
              //           fontSize: font14,
              //         ),
              //         const Spacer(),
              //         IconButton(
              //           onPressed: () => showDeactivateCustomersDialog(context),
              //           icon: Icon(
              //             Icons.navigate_next_outlined,
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              ///mark vacations
              Visibility(
                visible: fromWhere != 'BRANCH_MANAGER' &&
                    fromWhere != 'SalesManager',
                child: InkWell(
                  onTap: () {
                    showMarkVacationForSMDialog(context, data!);
                    // showMarkVacationDialog(context);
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
                          backgroundColor: yellowFBE6,
                          child: ImageIcon(
                              AssetImage('assets/icons/markVacation_Img.png'),
                              color: yellowD300,
                              size: 20),
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: "Mark Vacation",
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
                ),
              ),

              ///service agreement
              Consumer<ServiceAgreementProviderForSE>(
                  builder: (context55, serviceProvider, child) {
                return InkWell(
                  onTap: () {
                    serviceProvider.fetchServiceAgreementsForCustomer(
                        data!.customerId, "NEW");
                    callNext(
                        ServiceAgreementsScreen(
                          customerId: data!.customerId,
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
                          text: "Service Agreements",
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
                    customerPro.loadInHandProductData(data!.customerId);
                    callNext(const InHandProductForSalesman(), context);
                    // callNext(const InhandProductsForExecutive(), context);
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
              Visibility(
                visible: fromWhere != 'BRANCH_MANAGER' &&
                    fromWhere != 'SalesManager',
                child: InkWell(
                  onTap: () {
                    showRegisterComplaintDialog(
                      context,
                      data!,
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
                          backgroundColor: violet00DA,
                          child: ImageIcon(
                              AssetImage('assets/images/complaints.png'),
                              color: violet100DA,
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
                ),
              ),
              sizedBoxHT10,
            ],
          ),
        ),
      ),
    );
  }

  String calculateNextServiceDate() {
    try {
      DateTime now = DateTime.now();
      String serviceDayLower = data!.serviceDay.toLowerCase();
      Map<String, int> dayMap = {
        'monday': 1,
        'tuesday': 2,
        'wednesday': 3,
        'thursday': 4,
        'friday': 5,
        'saturday': 6,
        'sunday': 7,
      };

      int? targetWeekday = dayMap[serviceDayLower];
      if (targetWeekday == null) {
        return "Invalid service day";
      }
      int currentWeekday = now.weekday;
      int daysUntilTarget = (targetWeekday - currentWeekday) % 7;
      if (daysUntilTarget == 0) daysUntilTarget = 7;
      DateTime nextServiceDate = now.add(Duration(days: daysUntilTarget));
      return "${nextServiceDate.day.toString().padLeft(2, '0')}/${nextServiceDate.month.toString().padLeft(2, '0')}/${nextServiceDate.year}";
    } catch (e) {
      return "Date calculation error";
    }
  }

  void showRegisterComplaintDialog(
      BuildContext context, CustomerDetailsModel customerData) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final exe = Provider.of<SalesExecutiveProvider>(context, listen: false);
    String selectedBottleProductId = "";
    List<String> selectedComplaints = [];
    List<String> selectedWaterQualityIssues = [];
    List<String> selectedBottleQualityIssues = [];
    List<String> selectedDeliveryProblems = [];
    List<String> selectedSalesmanBehavior = [];
    List<String> selectedSubscriptionIssues = [];
    List<String> selectedCoolerProblems = [];
    List<String> selectedBottleDispenserIssue = [];
    int bottleCount = 0;
    String? selectedBottleType = '';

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
              bool isReplacementSelected =
                  selectedComplaints.contains('Replacement');
              bool isQualitySelected = selectedComplaints.contains('Quality');
              bool isServiceSelected =
                  selectedComplaints.contains('Service Issue');
              bool isEquipmentIssueSelected =
                  selectedComplaints.contains('Equipment Issue');
              bool isSupportAgentSelected =
                  selectedComplaints.contains('Support Agent');
              bool isOtherSelected = selectedComplaints.contains('Other');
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
                          _buildSelectableComplaintType(
                              context, setState, selectedComplaints, 'Quality'),
                          _buildSelectableComplaintType(context, setState,
                              selectedComplaints, 'Service Issue'),
                          _buildSelectableComplaintType(context, setState,
                              selectedComplaints, 'Equipment Issue'),
                          _buildSelectableComplaintType(context, setState,
                              selectedComplaints, 'Support Agent'),
                          _buildSelectableComplaintType(context, setState,
                              selectedComplaints, 'Replacement'),
                          _buildSelectableComplaintType(
                              context, setState, selectedComplaints, 'Other'),
                        ],
                      ),

                      if (isReplacementSelected) ...[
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
                                    print("productid,,,,,,,,,,,,,,," +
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
                                      Container(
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
                                          bottleCount++;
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
                              // Clear water quality issues when toggling off
                              if (selectedBottleType != 'Water Quality') {
                                selectedWaterQualityIssues.clear();
                              }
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
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType == 'Water Quality'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Bottle Quality';
                              // Clear water quality issues when toggling off
                              if (selectedBottleType != 'Bottle Quality') {
                                selectedBottleQualityIssues.clear();
                              }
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
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color:
                                        selectedBottleType == 'Bottle Quality'
                                            ? blue3F9D
                                            : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),

                        // Water Quality specific issues - only show when Water Quality is selected
                        if (isWaterQualitySelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Water Quality Issues',
                              fontSize: 11),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedWaterQualityIssues, 'Taste'),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedWaterQualityIssues, 'Odor'),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedWaterQualityIssues, 'Contamination'),
                        ],
                        if (isBottleQualitySelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Bottle Quality Issues',
                              fontSize: 11),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedBottleQualityIssues, 'Leakage'),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedBottleQualityIssues, 'Damaged Bottle'),
                        ],
                      ],

                      if (isServiceSelected) ...[
                        sizedBoxHT10,
                        const Text_Widget(
                            text: 'Select Service issue', fontSize: 11),
                        sizedBoxHT10,
                        Container(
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
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedBottleType = 'Delivery Problems';
                                    // Clear water quality issues when toggling off
                                    if (selectedBottleType !=
                                        'Delivery Problems') {
                                      selectedDeliveryProblems.clear();
                                    }
                                  });
                                },
                                child: Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Delivery Problems'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        sizedBoxHT10,
                        Container(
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
                                text: 'Salesman Behavior',
                                fontSize: 14,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              const SizedBox(width: 8),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedBottleType = 'Salesman Behavior';
                                    if (selectedBottleType !=
                                        'Salesman Behavior') {
                                      selectedSalesmanBehavior.clear();
                                    }
                                  });
                                },
                                child: Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Salesman Behavior'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        sizedBoxHT10,
                        Container(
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
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedBottleType = 'Subscription Issues';
                                    if (selectedBottleType !=
                                        'Subscription Issues') {
                                      selectedSubscriptionIssues.clear();
                                    }
                                  });
                                },
                                child: Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Subscription Issues'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        if (isDeliveryProblemsSelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Delivery Problems Issues',
                              fontSize: 11),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedDeliveryProblems, 'late delivery'),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedDeliveryProblems, 'missed delivery'),
                          sizedBoxHT10,
                        ],
                        if (isSalesmanBehaviorSelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Salesman Behavior Issues',
                              fontSize: 11),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedSalesmanBehavior, 'rude behavior'),
                          sizedBoxHT10,
                          _buildWaterQualityOption(
                              context,
                              setState,
                              selectedSalesmanBehavior,
                              'incorrect order handling'),
                          sizedBoxHT10,
                        ],
                        if (isSubscriptionIssuesSelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Subscription Issues Issues',
                              fontSize: 11),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedSubscriptionIssues, 'incorrect billing'),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedSubscriptionIssues, 'plan mismatch'),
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
                              // Clear water quality issues when toggling off
                              if (selectedBottleType != 'Cooler Problems') {
                                selectedCoolerProblems.clear();
                              }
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
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color:
                                        selectedBottleType == 'Cooler Problems'
                                            ? blue3F9D
                                            : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Bottle Dispenser Issues';
                              // Clear water quality issues when toggling off
                              if (selectedBottleType !=
                                  'Bottle Dispenser Issues') {
                                selectedBottleDispenserIssue.clear();
                              }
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
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Bottle Dispenser Issues'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),

                        // Water Quality specific issues - only show when Water Quality is selected
                        if (isCoolerProblemsSelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Cooler Problems', fontSize: 11),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedCoolerProblems, 'not cooling'),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedCoolerProblems, 'leakage'),
                        ],
                        if (isBottleDispenserSelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Bottle Dispenser Issues',
                              fontSize: 11),
                          sizedBoxHT10,
                          _buildWaterQualityOption(
                              context,
                              setState,
                              selectedBottleDispenserIssue,
                              'malfunctioning parts'),
                          sizedBoxHT10,
                          _buildWaterQualityOption(
                              context,
                              setState,
                              selectedBottleDispenserIssue,
                              'not dispensing water'),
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
                              // Clear water quality issues when toggling off
                              if (selectedBottleType != 'Rude Behavior') {
                                // selectedCoolerProblems.clear();
                              }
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
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType == 'Rude Behavior'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Issue Not Resolved';
                              // Clear water quality issues when toggling off
                              if (selectedBottleType != 'Issue Not Resolved') {
                                // selectedBottleDispenserIssue.clear();
                              }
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
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Issue Not Resolved'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Delayed Response';
                              // Clear water quality issues when toggling off
                              if (selectedBottleType != 'Delayed Response') {
                                // selectedBottleDispenserIssue.clear();
                              }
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
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color:
                                        selectedBottleType == 'Delayed Response'
                                            ? blue3F9D
                                            : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Gave Incorrect Information';
                              // Clear water quality issues when toggling off
                              if (selectedBottleType !=
                                  'Gave Incorrect Information') {
                                // selectedBottleDispenserIssue.clear();
                              }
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
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Gave Incorrect Information'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Ignored Complaint';
                              // Clear water quality issues when toggling off
                              if (selectedBottleType != 'Ignored Complaint') {
                                // selectedBottleDispenserIssue.clear();
                              }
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
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Ignored Complaint'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ],

                      // if (isOtherSelected) ...[
                      //   sizedBoxHT10,
                      //   const Text_Widget(
                      //       text: 'Any additional complaints that do not fit into the above categories.', fontSize: 11),
                      //
                      // ],
                      // Only show bottle count if needed
                      // if (isReplacementSelected) ...[
                      //   sizedBoxHT10,
                      //   InkWell(
                      //     onTap: () {
                      //       setState(() {
                      //         if (bottleCount > 0) {
                      //           bottleCount--;
                      //         }
                      //       });
                      //     },
                      //     child: Container(
                      //       padding: const EdgeInsets.symmetric(
                      //           horizontal: 10, vertical: 10),
                      //       decoration: BoxDecoration(
                      //         color: whiteFFFF,
                      //         borderRadius: BorderRadius.circular(8),
                      //       ),
                      //       child: Row(
                      //         children: [
                      //           Text_Widget(
                      //             text: 'Bottle Count',
                      //             fontSize: 14,
                      //             fontweight: wt400,
                      //             color: black1111,
                      //           ),
                      //           const Spacer(),
                      //           Container(
                      //             height: 30,
                      //             width: 30,
                      //             decoration: const BoxDecoration(
                      //               color: blueF3FF,
                      //               shape: BoxShape.circle,
                      //             ),
                      //             child: Icon(Icons.remove, size: 20),
                      //           ),
                      //           const SizedBox(
                      //             width: 8,
                      //           ),
                      //           Text_Widget(
                      //             text: '$bottleCount',
                      //             fontSize: 17,
                      //             fontweight: wt400,
                      //             color: black1111,
                      //           ),
                      //           const SizedBox(
                      //             width: 8,
                      //           ),
                      //           GestureDetector(
                      //             onTap: () {
                      //               setState(() {
                      //                 bottleCount++;
                      //               });
                      //             },
                      //             child: Container(
                      //               height: 30,
                      //               width: 30,
                      //               decoration: const BoxDecoration(
                      //                 color: blueF3FF,
                      //                 shape: BoxShape.circle,
                      //               ),
                      //               child: Icon(Icons.add),
                      //             ),
                      //           ),
                      //         ],
                      //       ),
                      //     ),
                      //   ),
                      // ],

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
                            child: Consumer<AdminProvider>(
                                builder: (context, value, child) {
                              return PrimaryButton_Widget(
                                  text: 'Submit',
                                  onPressed: () async {
                                    bool isValid = true;
                                    String errorMessage =
                                        'Please fill in all required fields';

                                    // Basic validation
                                    if (selectedComplaints.isEmpty) {
                                      isValid = false;
                                    }

                                    if (complaintDetailsController
                                        .text.isEmpty) {
                                      isValid = false;
                                    }

                                    // Specific validations based on complaint type
                                    if (isReplacementSelected &&
                                        (selectedBottleType == null ||
                                            selectedBottleType!.isEmpty ||
                                            bottleCount == 0)) {
                                      isValid = false;
                                    }

                                    if (isQualitySelected) {
                                      if (selectedBottleType == null ||
                                          selectedBottleType!.isEmpty) {
                                        isValid = false;
                                      }

                                      if (selectedBottleType ==
                                              'Water Quality' &&
                                          selectedWaterQualityIssues.isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select at least one water quality issue';
                                      }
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

                                    // Prepare data for submission
                                    Map<String, dynamic> additionalData = {};

                                    if (isWaterQualitySelected) {
                                      additionalData['waterQualityIssues'] =
                                          selectedWaterQualityIssues;
                                    }

                                    // Add complaint to Firebase...
                                    value.addCustomerComplaint(
                                      data!.customerId,
                                      data!.customerName,
                                      selectedComplaints,
                                      selectedBottleType!,
                                      isReplacementSelected ||
                                              (isQualitySelected &&
                                                  selectedBottleType !=
                                                      'Water Quality')
                                          ? bottleCount
                                          : 0,
                                      '', // mainSubIssue
                                      complaintDetailsController.text,
                                      selectedBottleProductId,
                                      additionalData: additionalData,
                                      customerDataSalesMan: data!,
                                    );

                                    // Close loading dialog
                                    Navigator.pop(context);

                                    // Close complaint dialog
                                    Navigator.pop(context);

                                    // Show success message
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

  Widget _buildSelectableComplaintType(BuildContext context,
      StateSetter setState, List<String> selectedComplaints, String complaint) {
    bool isSelected = selectedComplaints.contains(complaint);

    return InkWell(
      onTap: () {
        setState(() {
          if (isSelected) {
            selectedComplaints.remove(complaint);
          } else {
            selectedComplaints.add(complaint);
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
        setState(() {
          if (isSelected) {
            selectedIssues.remove(issue);
          } else {
            selectedIssues.add(issue);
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

  // void showRegisterComplaintDialog(BuildContext context) {
  //   var height = MediaQuery
  //       .of(context)
  //       .size
  //       .height;
  //   var width = MediaQuery
  //       .of(context)
  //       .size
  //       .width;
  //
  //   List<String> selectedComplaints = [];
  //   List<String> selectedWaterQualityIssues = [];
  //   List<String> selectedBottleQualityIssues = [];
  //   List<String> selectedDeliveryProblems = [];
  //   List<String> selectedSalesmanBehavior = [];
  //   List<String> selectedSubscriptionIssues = [];
  //   List<String> selectedCoolerProblems = [];
  //   List<String> selectedBottleDispenserIssue = [];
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
  //             bool isReplacementSelected = selectedComplaints.contains(
  //                 'Replacement');
  //             bool isQualitySelected = selectedComplaints.contains('Quality');
  //             bool isServiceSelected = selectedComplaints.contains(
  //                 'Service Issue');
  //             bool isEquipmentIssueSelected = selectedComplaints.contains(
  //                 'Equipment Issue');
  //             bool isSupportAgentSelected = selectedComplaints.contains(
  //                 'Support Agent');
  //             bool isOtherSelected = selectedComplaints.contains('Other');
  //             bool isWaterQualitySelected = selectedBottleType ==
  //                 'Water Quality';
  //             bool isBottleQualitySelected = selectedBottleType ==
  //                 'Bottle Quality';
  //             bool isDeliveryProblemsSelected = selectedBottleType ==
  //                 'Delivery Problems';
  //             bool isSalesmanBehaviorSelected = selectedBottleType ==
  //                 'Salesman Behavior';
  //             bool isSubscriptionIssuesSelected = selectedBottleType ==
  //                 'Subscription Issues';
  //             bool isCoolerProblemsSelected = selectedBottleType ==
  //                 'Cooler Problems';
  //             bool isBottleDispenserSelected = selectedBottleType ==
  //                 'Bottle Dispenser Issues';
  //
  //
  //             return Container(
  //               width: width,
  //               padding: const EdgeInsets.symmetric(
  //                   horizontal: 16, vertical: 20),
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
  //                         _buildSelectableComplaintType(
  //                             context, setState, selectedComplaints, 'Quality'),
  //                         _buildSelectableComplaintType(
  //                             context, setState, selectedComplaints,
  //                             'Service Issue'),
  //                         _buildSelectableComplaintType(
  //                             context, setState, selectedComplaints,
  //                             'Equipment Issue'),
  //                         _buildSelectableComplaintType(
  //                             context, setState, selectedComplaints,
  //                             'Support Agent'),
  //                         _buildSelectableComplaintType(
  //                             context, setState, selectedComplaints,
  //                             'Replacement'),
  //                         _buildSelectableComplaintType(
  //                             context, setState, selectedComplaints, 'Other'),
  //                       ],
  //                     ),
  //
  //                     if (isReplacementSelected) ...[
  //                       sizedBoxHT10,
  //                       const Text_Widget(
  //                           text: 'Select Replacement Product', fontSize: 11),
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
  //                               text: '5 Gallon Bottle',
  //                               fontSize: 14,
  //                               fontweight: wt400,
  //                               color: black1111,
  //                             ),
  //                             const SizedBox(width: 8),
  //                             GestureDetector(
  //                               onTap: () {
  //                                 setState(() {
  //                                   selectedBottleType = '5 Gallon Bottle';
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
  //                                   selectedBottleType == '5 Gallon Bottle'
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
  //                               text: 'Hot & Cool Dispenser',
  //                               fontSize: 14,
  //                               fontweight: wt400,
  //                               color: black1111,
  //                             ),
  //                             const SizedBox(width: 8),
  //                             GestureDetector(
  //                               onTap: () {
  //                                 setState(() {
  //                                   selectedBottleType = 'Hot & Cool Dispenser';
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
  //                                       'Hot & Cool Dispenser'
  //                                       ? blue3F9D
  //                                       : Colors.transparent,
  //                                 ),
  //                               ),
  //                             )
  //                           ],
  //                         ),
  //                       ),
  //                     ],
  //
  //                     if (isQualitySelected) ...[
  //                       sizedBoxHT10,
  //                       const Text_Widget(
  //                           text: 'Select Quality Issue Type', fontSize: 11),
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
  //                               text: 'Water Quality',
  //                               fontSize: 14,
  //                               fontweight: wt400,
  //                               color: black1111,
  //                             ),
  //                             const SizedBox(width: 8),
  //                             GestureDetector(
  //                               onTap: () {
  //                                 setState(() {
  //                                   selectedBottleType = 'Water Quality';
  //                                   // Clear water quality issues when toggling off
  //                                   if (selectedBottleType != 'Water Quality') {
  //                                     selectedWaterQualityIssues.clear();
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
  //                                   selectedBottleType == 'Water Quality'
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
  //                               text: 'Bottle Quality',
  //                               fontSize: 14,
  //                               fontweight: wt400,
  //                               color: black1111,
  //                             ),
  //                             const SizedBox(width: 8),
  //                             GestureDetector(
  //                               onTap: () {
  //                                 setState(() {
  //                                   selectedBottleType = 'Bottle Quality';
  //                                   // Clear water quality issues when toggling off
  //                                   if (selectedBottleType !=
  //                                       'Bottle Quality') {
  //                                     selectedBottleQualityIssues.clear();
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
  //                                   selectedBottleType == 'Bottle Quality'
  //                                       ? blue3F9D
  //                                       : Colors.transparent,
  //                                 ),
  //                               ),
  //                             )
  //                           ],
  //                         ),
  //                       ),
  //
  //                       // Water Quality specific issues - only show when Water Quality is selected
  //                       if (isWaterQualitySelected) ...[
  //                         sizedBoxHT10,
  //                         const Text_Widget(
  //                             text: 'Select Water Quality Issues',
  //                             fontSize: 11),
  //                         sizedBoxHT10,
  //                         _buildWaterQualityOption(
  //                             context, setState, selectedWaterQualityIssues,
  //                             'Taste'),
  //                         sizedBoxHT10,
  //                         _buildWaterQualityOption(
  //                             context, setState, selectedWaterQualityIssues,
  //                             'Odor'),
  //                         sizedBoxHT10,
  //                         _buildWaterQualityOption(
  //                             context, setState, selectedWaterQualityIssues,
  //                             'Contamination'),
  //                       ],
  //                       if (isBottleQualitySelected) ...[
  //                         sizedBoxHT10,
  //                         const Text_Widget(
  //                             text: 'Select Bottle Quality Issues',
  //                             fontSize: 11),
  //                         sizedBoxHT10,
  //                         _buildWaterQualityOption(
  //                             context, setState, selectedBottleQualityIssues,
  //                             'Leakage'),
  //                         sizedBoxHT10,
  //                         _buildWaterQualityOption(
  //                             context, setState, selectedBottleQualityIssues,
  //                             'Damaged Bottle'),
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
  //                                   if (selectedBottleType !=
  //                                       'Delivery Problems') {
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
  //                                   if (selectedBottleType !=
  //                                       'Salesman Behavior') {
  //                                     selectedSalesmanBehavior.clear();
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
  //                                   if (selectedBottleType !=
  //                                       'Subscription Issues') {
  //                                     selectedSubscriptionIssues.clear();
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
  //                             text: 'Select Delivery Problems Issues',
  //                             fontSize: 11),
  //                         sizedBoxHT10,
  //                         _buildWaterQualityOption(
  //                             context, setState, selectedDeliveryProblems,
  //                             'late delivery'),
  //                         sizedBoxHT10,
  //                         _buildWaterQualityOption(
  //                             context, setState, selectedDeliveryProblems,
  //                             'missed delivery'),
  //                         sizedBoxHT10,
  //                       ],
  //
  //                       if (isSalesmanBehaviorSelected) ...[
  //                         sizedBoxHT10,
  //                         const Text_Widget(
  //                             text: 'Select Salesman Behavior Issues',
  //                             fontSize: 11),
  //                         sizedBoxHT10,
  //                         _buildWaterQualityOption(
  //                             context, setState, selectedSalesmanBehavior,
  //                             'rude behavior'),
  //                         sizedBoxHT10,
  //                         _buildWaterQualityOption(
  //                             context, setState, selectedSalesmanBehavior,
  //                             'incorrect order handling'),
  //                         sizedBoxHT10,
  //                       ],
  //                       if (isSubscriptionIssuesSelected) ...[
  //                         sizedBoxHT10,
  //                         const Text_Widget(
  //                             text: 'Select Subscription Issues Issues',
  //                             fontSize: 11),
  //                         sizedBoxHT10,
  //                         _buildWaterQualityOption(
  //                             context, setState, selectedSubscriptionIssues,
  //                             'incorrect billing'),
  //                         sizedBoxHT10,
  //                         _buildWaterQualityOption(
  //                             context, setState, selectedSubscriptionIssues,
  //                             'plan mismatch'),
  //                         sizedBoxHT10,
  //                       ],
  //                     ],
  //
  //                     if (isEquipmentIssueSelected) ...[
  //                       sizedBoxHT10,
  //                       const Text_Widget(
  //                           text: 'Select Equipment Issue Type', fontSize: 11),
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
  //                               text: 'Cooler Problems',
  //                               fontSize: 14,
  //                               fontweight: wt400,
  //                               color: black1111,
  //                             ),
  //                             const SizedBox(width: 8),
  //                             GestureDetector(
  //                               onTap: () {
  //                                 setState(() {
  //                                   selectedBottleType = 'Cooler Problems';
  //                                   // Clear water quality issues when toggling off
  //                                   if (selectedBottleType !=
  //                                       'Cooler Problems') {
  //                                     selectedCoolerProblems.clear();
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
  //                                   selectedBottleType == 'Cooler Problems'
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
  //                               text: 'Bottle Dispenser Issues',
  //                               fontSize: 14,
  //                               fontweight: wt400,
  //                               color: black1111,
  //                             ),
  //                             const SizedBox(width: 8),
  //                             GestureDetector(
  //                               onTap: () {
  //                                 setState(() {
  //                                   selectedBottleType =
  //                                   'Bottle Dispenser Issues';
  //                                   // Clear water quality issues when toggling off
  //                                   if (selectedBottleType !=
  //                                       'Bottle Dispenser Issues') {
  //                                     selectedBottleDispenserIssue.clear();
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
  //                                   selectedBottleType ==
  //                                       'Bottle Dispenser Issues'
  //                                       ? blue3F9D
  //                                       : Colors.transparent,
  //                                 ),
  //                               ),
  //                             )
  //                           ],
  //                         ),
  //                       ),
  //
  //                       // Water Quality specific issues - only show when Water Quality is selected
  //                       if (isCoolerProblemsSelected) ...[
  //                         sizedBoxHT10,
  //                         const Text_Widget(
  //                             text: 'Select Cooler Problems', fontSize: 11),
  //                         sizedBoxHT10,
  //                         _buildWaterQualityOption(
  //                             context, setState, selectedCoolerProblems,
  //                             'not cooling'),
  //                         sizedBoxHT10,
  //                         _buildWaterQualityOption(
  //                             context, setState, selectedCoolerProblems,
  //                             'leakage'),
  //
  //                       ],
  //                       if (isBottleDispenserSelected) ...[
  //                         sizedBoxHT10,
  //                         const Text_Widget(
  //                             text: 'Select Bottle Dispenser Issues',
  //                             fontSize: 11),
  //                         sizedBoxHT10,
  //                         _buildWaterQualityOption(
  //                             context, setState, selectedBottleDispenserIssue,
  //                             'malfunctioning parts'),
  //                         sizedBoxHT10,
  //                         _buildWaterQualityOption(
  //                             context, setState, selectedBottleDispenserIssue,
  //                             'not dispensing water'),
  //
  //                       ],
  //                     ],
  //
  //                     if (isSupportAgentSelected) ...[
  //                       sizedBoxHT10,
  //                       const Text_Widget(
  //                           text: 'Select Support Agent Type', fontSize: 11),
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
  //                               text: 'Rude Behavior',
  //                               fontSize: 14,
  //                               fontweight: wt400,
  //                               color: black1111,
  //                             ),
  //                             const SizedBox(width: 8),
  //                             GestureDetector(
  //                               onTap: () {
  //                                 setState(() {
  //                                   selectedBottleType = 'Rude Behavior';
  //                                   // Clear water quality issues when toggling off
  //                                   if (selectedBottleType != 'Rude Behavior') {
  //                                     // selectedCoolerProblems.clear();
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
  //                                   selectedBottleType == 'Rude Behavior'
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
  //                               text: 'Issue Not Resolved',
  //                               fontSize: 14,
  //                               fontweight: wt400,
  //                               color: black1111,
  //                             ),
  //                             const SizedBox(width: 8),
  //                             GestureDetector(
  //                               onTap: () {
  //                                 setState(() {
  //                                   selectedBottleType = 'Issue Not Resolved';
  //                                   // Clear water quality issues when toggling off
  //                                   if (selectedBottleType !=
  //                                       'Issue Not Resolved') {
  //                                     // selectedBottleDispenserIssue.clear();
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
  //                                   selectedBottleType == 'Issue Not Resolved'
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
  //                               text: 'Delayed Response',
  //                               fontSize: 14,
  //                               fontweight: wt400,
  //                               color: black1111,
  //                             ),
  //                             const SizedBox(width: 8),
  //                             GestureDetector(
  //                               onTap: () {
  //                                 setState(() {
  //                                   selectedBottleType = 'Delayed Response';
  //                                   // Clear water quality issues when toggling off
  //                                   if (selectedBottleType !=
  //                                       'Delayed Response') {
  //                                     // selectedBottleDispenserIssue.clear();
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
  //                                   selectedBottleType == 'Delayed Response'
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
  //                               text: 'Gave Incorrect Information',
  //                               fontSize: 14,
  //                               fontweight: wt400,
  //                               color: black1111,
  //                             ),
  //                             const SizedBox(width: 8),
  //                             GestureDetector(
  //                               onTap: () {
  //                                 setState(() {
  //                                   selectedBottleType =
  //                                   'Gave Incorrect Information';
  //                                   // Clear water quality issues when toggling off
  //                                   if (selectedBottleType !=
  //                                       'Gave Incorrect Information') {
  //                                     // selectedBottleDispenserIssue.clear();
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
  //                                   selectedBottleType ==
  //                                       'Gave Incorrect Information'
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
  //                               text: 'Ignored Complaint',
  //                               fontSize: 14,
  //                               fontweight: wt400,
  //                               color: black1111,
  //                             ),
  //                             const SizedBox(width: 8),
  //                             GestureDetector(
  //                               onTap: () {
  //                                 setState(() {
  //                                   selectedBottleType = 'Ignored Complaint';
  //                                   // Clear water quality issues when toggling off
  //                                   if (selectedBottleType !=
  //                                       'Ignored Complaint') {
  //                                     // selectedBottleDispenserIssue.clear();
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
  //                                   selectedBottleType == 'Ignored Complaint'
  //                                       ? blue3F9D
  //                                       : Colors.transparent,
  //                                 ),
  //                               ),
  //                             )
  //                           ],
  //                         ),
  //                       ),
  //                     ],
  //
  //                     if (isOtherSelected) ...[
  //                       sizedBoxHT10,
  //                       const Text_Widget(
  //                           text: 'Any additional complaints that do not fit into the above categories.',
  //                           fontSize: 11),
  //
  //                     ],
  //                     // Only show bottle count if needed
  //                     if (isReplacementSelected) ...[
  //                       sizedBoxHT10,
  //                       Container(
  //                         padding: const EdgeInsets.symmetric(
  //                             horizontal: 10, vertical: 10),
  //                         decoration: BoxDecoration(
  //                           color: whiteFFFF,
  //                           borderRadius: BorderRadius.circular(8),
  //                         ),
  //                         child: Row(
  //                           children: [
  //                             Text_Widget(
  //                               text: 'Bottle Count',
  //                               fontSize: 14,
  //                               fontweight: wt400,
  //                               color: black1111,
  //                             ),
  //                             const Spacer(),
  //                             GestureDetector(
  //                               onTap: () {
  //                                 setState(() {
  //                                   if (bottleCount > 0) {
  //                                     bottleCount--;
  //                                   }
  //                                 });
  //                               },
  //                               child: Container(
  //                                 height: 30,
  //                                 width: 30,
  //                                 decoration: const BoxDecoration(
  //                                   color: blueF3FF,
  //                                   shape: BoxShape.circle,
  //                                 ),
  //                                 child: Icon(Icons.remove, size: 20),
  //                               ),
  //                             ),
  //                             const SizedBox(
  //                               width: 8,
  //                             ),
  //                             Text_Widget(
  //                               text: '$bottleCount',
  //                               fontSize: 17,
  //                               fontweight: wt400,
  //                               color: black1111,
  //                             ),
  //                             const SizedBox(
  //                               width: 8,
  //                             ),
  //                             GestureDetector(
  //                               onTap: () {
  //                                 setState(() {
  //                                   bottleCount++;
  //                                 });
  //                               },
  //                               child: Container(
  //                                 height: 30,
  //                                 width: 30,
  //                                 decoration: const BoxDecoration(
  //                                   color: blueF3FF,
  //                                   shape: BoxShape.circle,
  //                                 ),
  //                                 child: Icon(Icons.add),
  //                               ),
  //                             ),
  //                           ],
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
  //                               builder: (context, value, child) {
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
  //                                       if (complaintDetailsController.text
  //                                           .isEmpty) {
  //                                         isValid = false;
  //                                       }
  //
  //                                       // Specific validations based on complaint type
  //                                       if (isReplacementSelected &&
  //                                           (selectedBottleType == null ||
  //                                               selectedBottleType!.isEmpty ||
  //                                               bottleCount == 0)) {
  //                                         isValid = false;
  //                                       }
  //
  //                                       if (isQualitySelected) {
  //                                         if (selectedBottleType == null ||
  //                                             selectedBottleType!.isEmpty) {
  //                                           isValid = false;
  //                                         }
  //
  //                                         if (selectedBottleType ==
  //                                             'Water Quality' &&
  //                                             selectedWaterQualityIssues
  //                                                 .isEmpty) {
  //                                           isValid = false;
  //                                           errorMessage =
  //                                           'Please select at least one water quality issue';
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
  //                                       Map<String, dynamic> additionalData = {
  //                                       };
  //
  //                                       if (isWaterQualitySelected) {
  //                                         additionalData['waterQualityIssues'] =
  //                                             selectedWaterQualityIssues;
  //                                       }
  //
  //                                       // Add complaint to Firebase
  //                                       value.addCustomerComplaint(
  //                                         data!.customerId,
  //                                         data!.customerName,
  //                                         selectedComplaints,
  //                                         selectedBottleType!,
  //                                         isReplacementSelected ||
  //                                             (isQualitySelected &&
  //                                                 selectedBottleType !=
  //                                                     'Water Quality')
  //                                             ? bottleCount : 0,
  //                                         complaintDetailsController.text,
  //                                         additionalData: additionalData,
  //                                       );
  //
  //                                       // Close loading dialog
  //                                       Navigator.pop(context);
  //
  //                                       // Close complaint dialog
  //                                       Navigator.pop(context);
  //
  //                                       // Show success message
  //                                       ScaffoldMessenger.of(context)
  //                                           .showSnackBar(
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
  // }
  //
  // Widget _buildWaterQualityOption(BuildContext context,
  //     StateSetter setState, List<String> selectedIssues, String issue) {
  //   bool isSelected = selectedIssues.contains(issue);
  //
  //   return Container(
  //     width: MediaQuery
  //         .of(context)
  //         .size
  //         .width,
  //     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.circular(14),
  //       color: whiteFFFF,
  //     ),
  //     child: Row(
  //       mainAxisSize: MainAxisSize.min,
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         Text_Widget(
  //           text: issue,
  //           fontSize: 14,
  //           fontweight: wt400,
  //           color: black1111,
  //         ),
  //         const SizedBox(width: 8),
  //         GestureDetector(
  //           onTap: () {
  //             setState(() {
  //               if (isSelected) {
  //                 selectedIssues.remove(issue);
  //               } else {
  //                 selectedIssues.add(issue);
  //               }
  //             });
  //           },
  //           child: Container(
  //             width: 16,
  //             height: 16,
  //             decoration: BoxDecoration(
  //               border: Border.all(
  //                 color: blue3F9D,
  //                 width: 1,
  //               ),
  //               shape: BoxShape.circle,
  //               color: isSelected ? blue3F9D : Colors.transparent,
  //             ),
  //           ),
  //         )
  //       ],
  //     ),
  //   );
  // }
  //
  // Widget _buildSelectableComplaintType(BuildContext context,
  //     StateSetter setState, List<String> selectedComplaints, String complaint) {
  //   bool isSelected = selectedComplaints.contains(complaint);
  //
  //   return InkWell(
  //     onTap: () {
  //       setState(() {
  //         if (isSelected) {
  //           selectedComplaints.remove(complaint);
  //         } else {
  //           selectedComplaints.add(complaint);
  //         }
  //       });
  //     },
  //     child: Container(
  //       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
  //       decoration: BoxDecoration(
  //         borderRadius: BorderRadius.circular(14),
  //         color: whiteFFFF,
  //       ),
  //       child: Row(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           Text_Widget(
  //             text: complaint,
  //             fontSize: 14,
  //             fontweight: wt400,
  //             color: black1111,
  //           ),
  //           const SizedBox(width: 8),
  //           GestureDetector(
  //             onTap: () {
  //               setState(() {
  //                 if (isSelected) {
  //                   selectedComplaints.remove(complaint);
  //                 } else {
  //                   selectedComplaints.add(complaint);
  //                 }
  //               });
  //             },
  //             child: Container(
  //               width: 16,
  //               height: 16,
  //               decoration: BoxDecoration(
  //                 border: Border.all(
  //                   color: blue3F9D,
  //                   width: 1,
  //                 ),
  //                 shape: BoxShape.circle,
  //                 color: isSelected ? blue3F9D : Colors.transparent,
  //               ),
  //             ),
  //           )
  //         ],
  //       ),
  //     ),
  //   );
  // }
}
