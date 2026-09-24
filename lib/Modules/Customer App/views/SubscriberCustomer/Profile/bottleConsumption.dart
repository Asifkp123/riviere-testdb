import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/containerWidgets/Cancelled_delivered_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import 'package:provider/provider.dart';

import '../../../../Sales Executive/controller/serviceAgreementControllerForSE.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../Salesman/pdfGenerate/invoicePdfForSalesMan.dart';
import '../../../Customer Controller/CustomerApp Controller.dart';

class bottleConsumption extends StatefulWidget {
  final CustomerDetailsModel customerData;
  const bottleConsumption({super.key, required this.customerData});

  @override
  State<bottleConsumption> createState() => _bottleConsumptionState();
}

class _bottleConsumptionState extends State<bottleConsumption> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final custPro = Provider.of<CustomerProvider>(context, listen: false);
      if (custPro.inHandProductData.isEmpty) {
        custPro.loadInHandProductData(widget.customerData.customerId);
      }
      if (custPro.consumptionList.isEmpty) {
        custPro.fetchLast3ConsumptionHistory(widget.customerData.customerId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                  back(context);
                },
                icon: const Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
              centerTitle: true,
              title: Text(
                'Bottles Consumption',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor: Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    children: [
                      sizedBoxHT18,
                      Consumer<CustomerProvider>(
                        builder: (context, custPro, child) {
                          int inHandCount;
                          if (custPro.inHandProductData.containsKey('fiveGallonBottle') &&
                              custPro.inHandProductData['fiveGallonBottle']['totalFiveGallon'] != null) {
                            inHandCount = (custPro.inHandProductData['fiveGallonBottle']['totalFiveGallon'] as num).toInt();
                          } else {
                            inHandCount = widget.customerData.fiveGallonBottle.deposit +
                                widget.customerData.fiveGallonBottle.facility;
                          }

                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.1),
                                  spreadRadius: 1,
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total Bottles in Hand',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 26,
                                    fontWeight: wt600,
                                    color: black1111,
                                  ),
                                ),
                                Text(
                                  inHandCount.toString(),
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 22,
                                    fontWeight: wt700,
                                    color: blue2C3F,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      sizedBoxHT18,
                      Consumer<CustomerProvider>(
                        builder: (context, ccMainPro, child) {
                          if (ccMainPro.consumptionLoader) {
                            return const Center(
                              child: SizedBox(
                                width: 50,
                                height: 50,
                                child: CircularProgressIndicator(
                                  color: cl000000,
                                ),
                              ),
                            );
                          } else if (ccMainPro.consumptionList.isEmpty) {
                            return const Center(
                              child: Padding(
                                padding: EdgeInsets.all(20.0),
                                child: Text("No Consumption Found"),
                              ),
                            );
                          }
                          return ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: ccMainPro.consumptionList.length,
                            itemBuilder: (context, index) {
                              var item = ccMainPro.consumptionList[index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: InkWell(
                                  onTap: () {
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 20),
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Header Row
                                        // Row(
                                        //   children: [
                                        //     Column(
                                        //       crossAxisAlignment: CrossAxisAlignment.start,
                                        //       children: [
                                        //         Text_Widget(
                                        //           text: 'Sl.No ${index + 1}',
                                        //           fontSize: font14,
                                        //           fontweight: wt600,
                                        //         ),
                                        //         sizedBoxHT3,
                                        //         Text_Widget(
                                        //           text: outputDateTimeFormat.format(item.addedDate),
                                        //           fontSize: font10,
                                        //           fontweight: wt500,
                                        //           color: grey9B9B,
                                        //         ),
                                        //       ],
                                        //     ),
                                        //     Spacer(),
                                        //   ],
                                        // ),

                                        // sizedBoxHT5,

                                        // Filled Five Gallon Section
                                        if (item.filledFiveGallonCount != '0')
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                // 'Filled Five Gallon Bottle',
                                                'Water',
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 11,
                                                ),
                                              ),
                                              Text(
                                                "${item.filledFiveGallonCount}  |  ${double.parse(item.filledFiveGallonCount) * double.parse(item.customerPrice)} AED",
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ],
                                          ),

                                        sizedBoxHT5,

                                        // Products Section
                                        ...item.productModel.map((product) =>
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  product.productName,
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 11,
                                                  ),
                                                ),
                                                Text(
                                                  product.productPlan ==
                                                          'Facility'
                                                      ? '0 AED'
                                                      : '${(product.quantity * product.productPrice).toStringAsFixed(2)} AED',
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            )),

                                        sizedBoxHT5,
                                        if (item.bottleDeposit != 0)
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                // 'Filled Five Gallon Bottle',
                                                'Bottle Deposit',
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 11,
                                                ),
                                              ),
                                              Text(
                                                "${item.bottleDeposit.toInt()}  |  ${(item.fiveGallonBottle?['TOTAL_PRICE'] ?? 0).toString()} AED",
                                                style: GoogleFonts.poppins(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ],
                                          ),
                                        if (item.bottleDeposit != 0)    sizedBoxHT5,

                                        // Coupons Section
                                        ...item.couponData.map((coupon) => Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  coupon.name,
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 11,
                                                  ),
                                                ),
                                                Text(
                                                  "${coupon.price} AED",
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            )),
                                        sizedBoxHT10,
                                        Center(
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(21),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(0.1),
                                                  spreadRadius: 1,
                                                  blurRadius: 4,
                                                  offset: const Offset(0,
                                                      2), // changes position of shadow
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        sizedBoxHT10,
                                        Consumer2<SalesManProvider, ServiceAgreementProviderForSE>(
                                            builder: (ctx, salesmanPro, agreementPro, _) {
                                          final bool showDeliveryNote = !(widget.customerData.creditCustomerStatus == "PENDING" || widget.customerData.creditCustomerStatus.isEmpty);
                                          return TextButton.icon(
                                            onPressed: () {
                                              if (agreementPro.isGeneratePdf) {
                                                return;
                                              }
                                              agreementPro.isLoadingPdf(true);
                                              runOnce(
                                                () {
                                                  InvoicePdfExport.generateConsumptionInvoiceCA(
                                                    context: context,
                                                    customerData: widget.customerData,
                                                    billId: item.billId,
                                                    consumption: item,
                                                    showDeliveryNote: showDeliveryNote,
                                                  );
                                                },
                                              );
                                            },
                                            icon: const Icon(Icons.download, color: Color(0xFF3949AB)),
                                            label: Text(
                                              showDeliveryNote
                                                  ? 'Download Delivery Note'
                                                  : 'Download Invoice',
                                              style: const TextStyle(
                                                  color: Color(0xFF3949AB)),
                                            ),
                                          );
                                        }),
                                        // sizedBoxHT10,
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: "Total Amount",
                                              fontSize: font12,
                                              fontweight: wt600,
                                              color: black1111,
                                            ),
                                            Text_Widget(
                                              text: "${item.totalAmount} AED",
                                              fontSize: font12,
                                              fontweight: wt600,
                                              color: black1111,
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT10,
                                        Align(
                                          alignment: Alignment.centerRight,
                                          child: Text_Widget(
                                            text: outputDateTimeFormat
                                                .format(item.addedDate),
                                            fontSize: font10,
                                            fontweight: wt500,
                                            color: grey9B9B,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
