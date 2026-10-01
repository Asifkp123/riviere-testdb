import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/my_functions.dart';
import '../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../models/SalesManPhoneOrderModel.dart';

class CompletedOrderDetailCard extends StatelessWidget {
  final String DeliveredTime, addedById, addedByName, addedByPhone, fromWhere;
  SalesManPhoneOrderModel customerData;
  CompletedOrderDetailCard(
      {super.key,
      required this.DeliveredTime,
      required this.customerData,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone,
      required this.fromWhere});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesManProvider>(builder: (context58, salesmanPro, child) {
      return InkWell(
        onTap: () async {
          if (fromWhere != 'BRANCH_MANAGER') {
            await salesmanPro.fetchPhoneOrderCompletedDetails(
              context,
              customerData.customerId,
              customerData.phoneOrderId,
              addedByPhone,
              addedById,
              addedByName,
            );
          }
        },
        child: Container(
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

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    height: 30,
                    decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(13)),
                    child: Row(
                      children: [
                        Image.asset("assets/icons/updateTimeIcon.png"),
                        sizedBoxWT5,
                        Center(
                          child: Text_Widget(
                            text:
                                "Delivered Time ${outputTimeFormat.format(customerData.dateTime)}",
                            fontSize: 10,
                            fontweight: FontWeight.w400,
                          ),
                        )
                      ],
                    ),
                  ) // height: height/100,)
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
                  customerData.isPetBottleCustomer == 'YES'
                      ? Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Image.asset(
                            'assets/petBottles/petBottleCustomerIcon.png',
                            scale: 27,
                          ),
                        )
                      : SizedBox(),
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
              Align(
                  alignment: Alignment.topLeft,
                  child: customerData.customerMessage != ''
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "Customer Message",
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
                            Expanded(
                              child: Text_Widget(
                                  text: customerData.customerMessage,
                                  fontSize: font14,
                                  fontweight: wt500,
                                  color: Colors.blueAccent),
                            ),
                          ],
                        )
                      : const SizedBox.shrink()),
            ],
          ),
        ),
      );
    });
  }
}
