import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/my_functions.dart';
import '../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../models/SalesManPhoneOrderModel.dart';

class CancelledOrderDetailCard extends StatelessWidget {
  SalesManPhoneOrderModel customerData;
  String fromWhere;
  String userDesignation;
  CancelledOrderDetailCard({
    super.key,
    required this.customerData,
    this.fromWhere = '',
    this.userDesignation = '',
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    bool isSalesExecutive = fromWhere.toUpperCase() == 'SALES_EXECUTIVE' ||
        fromWhere.toUpperCase() == 'SALES EXECUTIVE' ||
        userDesignation.toUpperCase() == 'SALES EXECUTIVE' ||
        userDesignation.toUpperCase() == 'SALES_EXECUTIVE';

    bool isOrderAssignedToRoute = customerData.assignedRoute.trim().isNotEmpty &&
        customerData.assignedRoute.trim() != 'None' &&
        customerData.assignedRoute.trim() != 'Unassigned';

    return Container(
      width: width / 1.08,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text_Widget(
              text: "Cancelled Reason",
              fontSize: 10,
              fontweight: FontWeight.w400,
              color: grey5454,
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Text_Widget(
              text: customerData.cancelReason,
              fontSize: 11,
              fontweight: FontWeight.w400,
              color: redF0303,
            ),
          ),
          sizedBoxHT5,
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
                        text: customerData.customerCategory,
                        fontSize: font11,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                ),
              ),
              customerData.isPetBottleCustomer == 'YES'
                  ? sizedBoxWT3
                  : SizedBox(),
              customerData.isPetBottleCustomer == 'YES'
                  ? Image.asset(
                      'assets/petBottles/petBottleCustomerIcon.png',
                      scale: 27,
                    )
                  : SizedBox()

              // RescheduleDeliveryButton(phoneOrderId: customerData.phoneOrderId,)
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
          ),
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
                    )),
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
        ],
      ),
    );
  }
}

class RescheduledOrderCard extends StatelessWidget {
  SalesManPhoneOrderModel customerData;
  String fromWhere;
  String userDesignation;
  RescheduledOrderCard({
    super.key,
    required this.customerData,
    this.fromWhere = '',
    this.userDesignation = '',
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    bool isSalesExecutive = fromWhere.toUpperCase() == 'SALES_EXECUTIVE' ||
        fromWhere.toUpperCase() == 'SALES EXECUTIVE' ||
        userDesignation.toUpperCase() == 'SALES EXECUTIVE' ||
        userDesignation.toUpperCase() == 'SALES_EXECUTIVE';

    bool isOrderAssignedToRoute = customerData.assignedRoute.trim().isNotEmpty &&
        customerData.assignedRoute.trim() != 'None' &&
        customerData.assignedRoute.trim() != 'Unassigned';

    return Container(
      width: width / 1.08,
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
                        text: customerData.customerCategory,
                        fontSize: font11,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                ),
              ),
              customerData.isPetBottleCustomer == 'YES'
                  ? sizedBoxWT3
                  : SizedBox(),
              customerData.isPetBottleCustomer == 'YES'
                  ? Image.asset(
                      'assets/petBottles/petBottleCustomerIcon.png',
                      scale: 27,
                    )
                  : SizedBox()

              // RescheduleDeliveryButton(phoneOrderId: customerData.phoneOrderId,)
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
          ),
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
                    )),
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
          sizedBoxHT8,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text_Widget(
                  text: customerData.rescheduleRemark,
                  // text: 'hi yasar ',
                  fontSize: 11,
                  fontweight: FontWeight.w400,
                  color: redF0303,
                ),
              ),
              Text_Widget(
                text: outputDateFormat.format(customerData.rescheduleDate),
                fontSize: 12,
                fontweight: FontWeight.w500,
                color: grey5454,
              ),
            ],
          ),
          sizedBoxHT8,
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
        ],
      ),
    );
  }
}
