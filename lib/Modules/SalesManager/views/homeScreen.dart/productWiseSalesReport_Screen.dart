import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Salesman/views/salesReportScreen.dart/views/product_wise_sale_screen.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';

class ProductWiseSalesReportScreenForSalesManager extends StatelessWidget {
  ProductWiseSalesReportScreenForSalesManager({super.key});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Product wise sales Report",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Consumer<MainProvider>(builder: (context58, mainPro, _) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => mainPro.selectFromDate(context),
                      child: Container(
                        width: width / 2.25,
                        padding: const EdgeInsets.symmetric(
                            vertical: 13, horizontal: 16),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.calendar_month_outlined,
                              color: black1111,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            mainPro.selectedFromDateSalesManager != null
                                ? Text(DateFormat('dd/MM/yyyy').format(
                                    mainPro.selectedFromDateSalesManager!))
                                : Text("From Date",
                                    style: GoogleFonts.poppins(
                                      color: grey5454,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    )),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () => mainPro.selectToDate(context),
                      child: Container(
                        width: width / 2.25,
                        padding: const EdgeInsets.symmetric(
                            vertical: 13, horizontal: 16),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.calendar_month_outlined,
                              color: black1111,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            mainPro.selectedToDateSalesManager != null
                                ? Text(DateFormat('dd/MM/yyyy').format(
                                    mainPro.selectedToDateSalesManager!))
                                : Text("To Date",
                                    style: GoogleFonts.poppins(
                                      color: grey5454,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    )),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }),
              const SizedBox(height: 24,),

              Consumer<SalesManagerMainProvider>(
                  builder: (context57,salesReportPro,child) {
                    return !salesReportPro.productReportIsLoadingForSm?
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sizedBoxHT10,
                        Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Text_Widget(
                              text: 'Five Gallon Bottle',
                              fontSize: font13,
                              fontweight: wt600,
                              color: black1111,
                            )),
                        sizedBoxHT10,
                        Consumer<SalesManagerMainProvider >(
                            builder: (context23,salesReportPro,child) {
                              return OrderStatusCard1(
                                  text: "5 Gallon Bottle",
                                  productImage: 'assets/bottle_Img.png',
                                  count: salesReportPro.fiveGallonBottleCountForSm.toInt()
                              );
                            }
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10.0,top: 10),
                          child: Text(
                            "Pet Bottles",
                            style: TextStyle(
                                fontWeight: wt600, fontSize: font13, color: black1111),
                          ),
                        ),
                        sizedBoxHT5,
                        Consumer<SalesManagerMainProvider>(
                            builder: (context23,salesReportPro,child) {
                              return ListView.builder(
                                shrinkWrap: true,
                                itemCount: salesReportPro.productReportPetBottlesForSm.length,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context56, index) {
                                  var items=salesReportPro.productReportPetBottlesForSm[index];
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 5.0),
                                    child: OrderStatusCard1(
                                        text:items.productName,
                                        productImage:items.imageUrl,
                                        count: items.count),
                                  );
                                },
                              );
                            }
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10.0,top: 10),
                          child: Text(
                            "Accessories",
                            style: TextStyle(
                                fontWeight: wt600, fontSize: font13, color: black1111),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Consumer<SalesManagerMainProvider>(
                            builder: (context23,salesReportPro,child) {
                              return ListView.builder(
                                shrinkWrap: true,
                                itemCount:salesReportPro.productReportAccessoriesForSm.length,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context81, index) {
                                  var items=salesReportPro.productReportAccessoriesForSm[index];
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 5.0),
                                    child: OrderStatusCard1(
                                        text:items.productName,
                                        productImage:items.imageUrl,
                                        count: items.count),
                                  );
                                },
                              );
                            }
                        ),
                      ],
                    ):Center(child: Image.asset('assets/loading.gif', scale: 4.5,))  ;
                  }
              ),

            ],
          ),
        ),
      ),
    );
  }
}
