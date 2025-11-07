
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../Salesman/views/homeScreen/views/InvoiceScreen.dart';

class CorporateCustomerInvoiceScreen extends StatelessWidget {
  final CustomerDetailsModel customerData;
  String billId;
   CorporateCustomerInvoiceScreen({super.key, required this.customerData,required this.billId,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body:SizedBox(
      child:    AspectRatio(
        aspectRatio: 1 / 1.41,
        child: Container(
          width: double.infinity,
          padding:
          const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
          decoration: const BoxDecoration(
            color: Colors.white, // Background color of the container
            boxShadow: [
              BoxShadow(
                color:
                Color(0x1A000000), // Matches #0000001A
                offset: Offset(
                    0, 0), // No horizontal or vertical offset
                blurRadius: 6, // Creates a 6px blur
                spreadRadius: 0, // No spread
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Tax Invoice",
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: Colors.black,
                          fontWeight: FontWeight.w800,
                        ),
                      ),

                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Image.asset(
                        "assets/images/Logo.png",
                        scale: 4,
                      ),
                      const SizedBox(
                        height: 2,
                      ),
                      Text(
                        "Mineral-Water",
                        style: GoogleFonts.inter(
                          fontSize: 8,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        "Desalination & Filling Factory ",
                        style: GoogleFonts.inter(
                          fontSize: 8,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        "Toll Free 800 50005",
                        style: GoogleFonts.inter(
                          fontSize: 8,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        "E-mail: info@rivierewater.com",
                        style: GoogleFonts.inter(
                          fontSize: 8,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        'TRN: 100264623800003',
                        style:
                        GoogleFonts.inter(
                          fontSize: 8,
                          color: Colors.black,
                          fontWeight:
                          FontWeight.w400,
                        ),
                      ),

                    ],
                  ),
                ],
              ),
              sizedBoxHT3,
              Divider(
                color: grey9B9B.withOpacity(0.5),
              ),
              sizedBoxHT5,
              /// bill to and invoice details row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Bill to container
                  Expanded(
                    flex: 3,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: grey9B9B.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Bill to:",
                            style: GoogleFonts.inter(
                              fontSize: 9,
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          sizedBoxHT3,
                          Consumer<SalesManProvider>(
                              builder: (context34, salesmanPro, child) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      customerData.customerName,
                                      style: GoogleFonts.inter(
                                        fontSize: 9,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      "${customerData.buildingName}, ${customerData.buildingNumber}",
                                      style: GoogleFonts.inter(
                                        fontSize: 9,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      "TEL: ${customerData.customerPhone}",
                                      style: GoogleFonts.inter(
                                        fontSize: 9,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      "${customerData.region}, ${customerData.route}",
                                      style: GoogleFonts.inter(
                                        fontSize: 9,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      "${customerData.location}, ${customerData.mainRoad}",
                                      style: GoogleFonts.inter(
                                        fontSize: 9,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      "TRN : ${customerData.trnNumber}",
                                      style: GoogleFonts.inter(
                                        fontSize: 9,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                );
                              }),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Date and Invoice Number table
                  Expanded(
                    flex: 2,
                    child: Consumer<SalesManProvider>(
                        builder: (context34, salesmanPro, child) {
                          return Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: grey9B9B.withOpacity(0.3),
                                    width: 1,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    // Header row
                                    Container(
                                      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                                      decoration: BoxDecoration(
                                        color: grey9B9B.withOpacity(0.1),
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(5),
                                          topRight: Radius.circular(5),
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              "Date",
                                              style: GoogleFonts.inter(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              "Invoice Number",
                                              textAlign: TextAlign.right,
                                              style: GoogleFonts.inter(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Value row
                                    Container(
                                      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              outputDateFormat.format(DateTime.now()),
                                              style: GoogleFonts.inter(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              '${customerData.route}_$billId',
                                              textAlign: TextAlign.right,
                                              style: GoogleFonts.inter(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        }),
                  ),
                ],
              ),
              sizedBoxHT10,
              Container(
                padding: const EdgeInsets.all(1),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    border:Border.all(color: grey.shade300)
                ),
                child:Consumer<SalesManProvider>(
                    builder: (context53, salesManPro, child) {
                      List<SalesTableItem> tableItems = [];
                      // Calculate water quantity excluding coupon payments
                      int waterQuantityForInvoice = salesManPro.dsrSaleCount;
                      if (salesManPro.selectedPaymentTypes.contains("Coupon")) {
                        // Subtract coupon quantity from total water count
                        waterQuantityForInvoice = salesManPro.dsrSaleCount - salesManPro.numberOfCoupons;
                      }

                      if (waterQuantityForInvoice > 0) {
                        tableItems.add(
                          SalesTableItem(
                            itemName: 'Water',
                            saleType: 'Sale',
                            price: customerData.customerPrice,
                            quantity: waterQuantityForInvoice,
                            amount: customerData.customerPrice * waterQuantityForInvoice,
                          ),
                        );
                      }
                      if (salesManPro.soldFocBottles > 0) {
                        tableItems.add(
                          SalesTableItem(
                            itemName: 'FOC Water',
                            saleType: 'Facility',
                            price: 0.0,
                            quantity: salesManPro.soldFocBottles,
                            amount:0.0,
                          ),
                        );
                      }
                      for (var item in salesManPro.getSelectedProductsItems()) {
                        tableItems.add(
                          SalesTableItem(
                            itemName: item.productName,
                            saleType: "Sale",
                            price: item.price,
                            quantity: item.salesCount,
                            amount: item.price * item.salesCount,
                          ),
                        );
                      }
                      /// coupons
                      for (var item in salesManPro.couponsDataList.where((item) => item.isSelected)) {
                        tableItems.add(
                          SalesTableItem(
                            itemName: item.couponName,
                            saleType: "Sale",
                            price: item.couponPrice.toDouble(),
                            quantity:1,
                            amount:item.couponPrice.toDouble(),
                          ),
                        );
                      }
                      for (var item in salesManPro.getSelectedExtraAgreementItems()) {
                        if(item.plans=="Sale"){
                          tableItems.add(
                            SalesTableItem(
                              itemName: item.productName,
                              saleType: item.plans,
                              price: item.plans == "Sale" ? item.price : 0,
                              quantity: item.salesCount,
                              amount: item.plans == "Sale" ? item.price * item.salesCount : 0,
                            ),
                          );
                        }
                      }
                      double invoiceTotalAmount = tableItems.fold(0.0, (price, item) => price +item.amount);
                      // if (salesManPro.fiveGallonReturnDeposit != 0) {
                      //   tableItems.add(
                      //     SalesTableItem(
                      //       itemName: 'Five Gallon',
                      //       saleType: 'Deposit',
                      //       price: customerData.fiveGallonBottle.depositPrice,
                      //       quantity: salesManPro.fiveGallonReturnDeposit,
                      //       amount: salesManPro.fiveGallonReturnDeposit * customerData.fiveGallonBottle.depositPrice,
                      //     ),
                      //   );
                      // }
                      // if (salesManPro.fiveGallonReturnFacility != 0) {
                      //   tableItems.add(
                      //     SalesTableItem(
                      //       itemName: 'Five Gallon',
                      //       saleType: 'Facility',
                      //       price: 0,
                      //       quantity: salesManPro.fiveGallonReturnFacility,
                      //       amount: 0,
                      //     ),
                      //   );
                      // }
                      // Add return agreement items
                      // for (var item in salesManPro.getSelectedReturnAgreementItems()) {
                      //   tableItems.add(
                      //     SalesTableItem(
                      //       itemName: item.productName,
                      //       saleType: 'Facility',
                      //       price: 0,
                      //       quantity: item.salesCount,
                      //       amount: 0,
                      //     ),
                      //   );
                      // }
                      //lost agreement container
                      // if (salesManPro.fiveGallonLostDeposit != 0) {
                      //   tableItems.add(
                      //     SalesTableItem(
                      //       itemName: 'Five Gallon',
                      //       saleType: 'Deposit',
                      //       price: customerData.fiveGallonBottle.depositPrice,
                      //       quantity: salesmanPro.fiveGallonLostDeposit,
                      //       amount: 0,
                      //     ),
                      //   );
                      // }
                      // if (salesManPro.fiveGallonLostFacility != 0) {
                      //   tableItems.add(
                      //     SalesTableItem(
                      //       itemName: 'Five Gallon',
                      //       saleType: 'Facility',
                      //       price: 0,
                      //       quantity: salesmanPro.fiveGallonLostFacility,
                      //       amount: salesManPro.fiveGallonLostFacility*customerData.fiveGallonBottle.depositPrice,
                      //     ),
                      //   );
                      // }
                      // for (var item in salesManPro.getSelectedLostAgreementItems()) {
                      //   tableItems.add(
                      //     SalesTableItem(
                      //       itemName: item.productName,
                      //       saleType: 'Facility',
                      //       price: item.price,
                      //       quantity: item.salesCount,
                      //       amount: item.price*item.salesCount,
                      //     ),
                      //   );
                      // }
                      // if( salesmanPro.isCancelAgreement=="YES"){
                      // if (customerData.fiveGallonBottle.deposit != 0) {
                      //   tableItems.add(
                      //     SalesTableItem(
                      //       itemName: 'Five Gallon',
                      //       saleType: 'Deposit',
                      //       price: customerData.fiveGallonBottle.depositPrice,
                      //       quantity: customerData.fiveGallonBottle.deposit,
                      //       amount: (customerData.fiveGallonBottle.deposit*customerData.fiveGallonBottle.depositPrice),
                      //     ),
                      //   );
                      // }
                      // if (customerData.fiveGallonBottle.facility != 0) {
                      //   tableItems.add(
                      //     SalesTableItem(
                      //       itemName: 'Five Gallon',
                      //       saleType: 'Facility',
                      //       price: 0,
                      //       quantity: customerData.fiveGallonBottle.facility,
                      //       amount: 0,
                      //     ),
                      //   );
                      // }
                      // for (var item in salesManPro.getSelectedCancelAgreementItems(customerData)) {
                      //   tableItems.add(
                      //     SalesTableItem(
                      //       itemName: '${item.productName}',
                      //       saleType: 'Facility',
                      //       price: item.price,
                      //       quantity: item.quantity,
                      //       amount:0,
                      //     ),
                      //   );
                      // }

                      // }
                      return Column(
                        children: [
                          SizedBox(
                            width: double.infinity,
                            child:Consumer<SalesManProvider>(
                                builder: (context53, salesManPro, child) {
                                  if (tableItems.isEmpty) {
                                    return const SizedBox.shrink();
                                  }
                                  return DataTable(
                                    columnSpacing: 6,
                                    horizontalMargin: 3,
                                    dataRowMinHeight: 7,
                                    dataRowMaxHeight: 18,
                                    headingRowColor: MaterialStateColor.resolveWith(
                                          (states) => whiteFFFF,
                                    ),
                                    dividerThickness: 1.01,
                                    showBottomBorder: true,
                                    headingRowHeight: 20,
                                    columns: <DataColumn>[
                                      DataColumn(
                                        label: Text(
                                          "Sl No",
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          "Description",
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          "Quantity",
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          "Unit Price",
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          "Gross Amt.",
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          "VAT",
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          "VAT Amt.",
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          "Net Amount",
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                    ],
                                    rows: [
                                      ...tableItems.asMap().entries.map((entry) {
                                        int index = entry.key;
                                        var item = entry.value;
                                        double quantity = item.quantity.toDouble();
                                        double rate = item.price;

                                        // Calculate unitPrice based on tax category
                                        double unitPrice;
                                        if (customerData.customerTaxCategory == "INCLUDING") {
                                          // Rate includes VAT, extract base price
                                          unitPrice = rate / 1.05;
                                        } else {
                                          // Rate is base price (EXCLUDING)
                                          unitPrice = rate;
                                        }

                                        double grossAmount = quantity * unitPrice;
                                        double vatPercentage = 5.0;
                                        double vatAmount = grossAmount * (vatPercentage / 100);
                                        double netAmount = grossAmount + vatAmount;

                                        return DataRow(
                                          cells: [
                                            DataCell(
                                              Text(
                                                '${index + 1}',
                                                textAlign: TextAlign.center,
                                                style: GoogleFonts.inter(
                                                  fontSize: 6.5,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                            DataCell(
                                              Text(
                                                '${item.itemName} (${item.saleType})',
                                                textAlign: TextAlign.start,
                                                style: GoogleFonts.inter(
                                                  fontSize: 6.5,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                            DataCell(
                                              Text(
                                                '${quantity.toStringAsFixed(0)}',
                                                textAlign: TextAlign.center,
                                                style: GoogleFonts.inter(
                                                  fontSize: 6.5,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                            DataCell(
                                              Text(
                                                unitPrice.toStringAsFixed(2),
                                                textAlign: TextAlign.center,
                                                style: GoogleFonts.inter(
                                                  fontSize: 6.5,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                            DataCell(
                                              Text(
                                                grossAmount.toStringAsFixed(2),
                                                textAlign: TextAlign.center,
                                                style: GoogleFonts.inter(
                                                  fontSize: 6.5,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                            DataCell(
                                              Text(
                                                '${vatPercentage.toStringAsFixed(0)}%',
                                                textAlign: TextAlign.center,
                                                style: GoogleFonts.inter(
                                                  fontSize: 6.5,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                            DataCell(
                                              Text(
                                                vatAmount.toStringAsFixed(2),
                                                textAlign: TextAlign.center,
                                                style: GoogleFonts.inter(
                                                  fontSize: 6.5,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                            DataCell(
                                              Text(
                                                netAmount.toStringAsFixed(2),
                                                textAlign: TextAlign.center,
                                                style: GoogleFonts.inter(
                                                  fontSize: 6.5,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      }).toList(),
                                      // Subtotal Row
                                      DataRow(
                                        cells: [
                                          DataCell(Text('')),
                                          DataCell(
                                            Text(
                                              'Subtotal',
                                              textAlign: TextAlign.end,
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                          DataCell(Text('')),
                                          DataCell(Text('')),
                                          DataCell(
                                            Text(
                                              tableItems.fold<double>(0.0, (sum, item) {
                                                double quantity = item.quantity.toDouble();
                                                double rate = item.price;

                                                // Calculate unitPrice based on tax category
                                                double unitPrice;
                                                if (customerData.customerTaxCategory == "INCLUDING") {
                                                  unitPrice = rate / 1.05;
                                                } else {
                                                  unitPrice = rate;
                                                }

                                                return sum + (quantity * unitPrice);
                                              }).toStringAsFixed(2),
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.inter(
                                                fontSize: 6.5,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                          DataCell(Text('')),
                                          DataCell(
                                            Text(
                                              tableItems.fold<double>(0.0, (sum, item) {
                                                double quantity = item.quantity.toDouble();
                                                double rate = item.price;

                                                // Calculate unitPrice based on tax category
                                                double unitPrice;
                                                if (customerData.customerTaxCategory == "INCLUDING") {
                                                  unitPrice = rate / 1.05;
                                                } else {
                                                  unitPrice = rate;
                                                }

                                                double grossAmount = quantity * unitPrice;
                                                return sum + (grossAmount * 0.05);
                                              }).toStringAsFixed(2),
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.inter(
                                                fontSize: 6.5,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                          DataCell(
                                            Text(
                                              tableItems.fold<double>(0.0, (sum, item) {
                                                double quantity = item.quantity.toDouble();
                                                double rate = item.price;

                                                // Calculate unitPrice based on tax category
                                                double unitPrice;
                                                if (customerData.customerTaxCategory == "INCLUDING") {
                                                  unitPrice = rate / 1.05;
                                                } else {
                                                  unitPrice = rate;
                                                }

                                                double grossAmount = quantity * unitPrice;
                                                double vatAmount = grossAmount * 0.05;
                                                return sum + (grossAmount + vatAmount);
                                              }).toStringAsFixed(2),
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.inter(
                                                fontSize: 6.5,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w800,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  );
                                }
                            ),
                          ),
                          sizedBoxHT10,
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "Total Amount",
                                        style: GoogleFonts.inter(
                                          fontSize: 9,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      TextSpan(
                                        text: ":     ",
                                        style: GoogleFonts.inter(
                                          fontSize: 9,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      TextSpan(
                                        text: "${tableItems.fold<double>(0.0, (sum, item) {
                                          double quantity = item.quantity.toDouble();
                                          double rate = item.price;
                                          double unitPrice = customerData.customerTaxCategory == "INCLUDING"
                                              ? rate / 1.05
                                              : rate;
                                          double grossAmount = quantity * unitPrice;
                                          double vatAmount = grossAmount * 0.05;
                                          return sum + (grossAmount + vatAmount);
                                        }).toStringAsFixed(2)} AED",

                                        style: GoogleFonts.inter(
                                          fontSize: 9,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                        ],
                      );
                    }
                ),
              ),
              const Spacer(),
              Center(
                child: Text(
                  "Thank you",
                  style: GoogleFonts.inter(
                    fontSize: 7,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ) );
  }
}
