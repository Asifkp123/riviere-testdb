import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';


class Product {
  final String image;
  final String text;
  final String count;
  final double amount;

  const Product({
    required this.image,
    required this.text,
    required this.count,
    required this.amount,
  });
}
final List<Product> petBottlesData = [
  const Product(
    image: 'assets/petBottles/petBottle.png',
    text: '220 ml x 1 Carton',
    count: '4000',
    amount: 2000,
  ),
  const Product(
    image: 'assets/petBottles/petBottle.png',
    text: '330 ml x 24 Pcs',
    count: '4000',
    amount: 2000,
  ),
  const Product(
    image: 'assets/petBottles/petBottle.png',
    text: '500 ml x 24 Pcs',
    count: '4000',
    amount: 2000,
  ),
  const Product(
    image: 'assets/petBottles/petBottle.png',
    text: '1.5 Ltr x 12 Pcs',
    count: '4000',
    amount: 2000,
  ),
];

final List<Product> accessoriesData = [
  const Product(
    image: 'assets/hot&Cool Dispenser.png',
    text: 'Hot & Cool Dispenser',
    count: '350',
    amount: 2000,
  ),
  const Product(
    image: 'assets/bottleRak.png',
    text: 'Bottle Rak',
    count: '350',
    amount: 2000,
  ),
  const Product(
    image: 'assets/icons/miniwaterdispenser.png',
    text: 'Mini Water Dispenser',
    count: '350',
    amount: 2000,
  ),
  const Product(
    image: 'assets/manual pump.png',
    text: 'Manual Pump',
    count: '350',
    amount: 2000,
  ),
  const Product(
    image: 'assets/Tissue.png',
    text: 'Tissue 1*5 150 double ply',
    count: '350',
    amount: 2000,
  ),
];




class ProductWiseSalesReport extends StatelessWidget {
  const ProductWiseSalesReport({super.key});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final provider = Provider.of<DashboardScreenControllerForBM>(context);

    return Consumer<BranchController>(builder: (context, branchValue, child) {
      return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                sizedBoxHT10,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 17),
                  child: Container(
                    height: 60,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                        color: Colors
                            .transparent, // Changed transparent to Colors.transparent
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: CupertinoColors.inactiveGray
                                .withOpacity(0.34))),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () {
                            provider.backToPreviousScreen();
                          },
                          child: Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                    color: CupertinoColors.inactiveGray
                                        .withOpacity(0.34)),
                                shape: BoxShape.circle),
                            child: Icon(
                              Icons.arrow_back_ios_new,
                              color: grey4F4F,
                              size: 16,
                            ),
                          ),
                        ),
                        sizedBoxWT15,
                        Expanded(
                          flex: 3,
                          child: Text_Widget(
                            text: "Product wise sales Report ",
                            fontSize: 18,
                            fontweight: FontWeight.w600,
                            color: black1111,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT10,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 17),
                  child: Container(
                    width: width,
                    height: height,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: CupertinoColors.inactiveGray.withOpacity(0.30),
                        width: 1,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  flex: 6,
                                  child: Container(
                                      height: 110,
                                      child: Expanded(
                                          child: HorizontalCalendar())),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Column(
                                    children: [
                                      InkWell(
                                        onTap: () => branchValue
                                            .fromeDatepickerForProductPage(
                                                context),
                                        child: Container(
                                          width: 150,
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 13, horizontal: 16),
                                          decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              border: Border.all(
                                                  color: CupertinoColors
                                                      .inactiveGray
                                                      .withOpacity(0.34),
                                                  width: 1)),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              branchValue.selectedFromDateProductPage !=
                                                      null
                                                  ? Text(DateFormat(
                                                          'dd/MM/yyyy')
                                                      .format(branchValue
                                                          .selectedFromDateProductPage!))
                                                  : Text("From Date",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: grey5454,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontSize: 14,
                                                      )),
                                              const Icon(
                                                Icons.calendar_month,
                                                color: grey5454,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      sizedBoxHT15,
                                      InkWell(
                                        onTap: () => branchValue
                                            .ToDatepickerForProductPage(
                                                context),
                                        child: Container(
                                          width: 150,
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 13, horizontal: 16),
                                          decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              border: Border.all(
                                                  color: CupertinoColors
                                                      .inactiveGray
                                                      .withOpacity(0.34),
                                                  width: 1)),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              branchValue.selectedToDateProductPage !=
                                                      null
                                                  ? Text(DateFormat(
                                                          'dd/MM/yyyy')
                                                      .format(branchValue
                                                          .selectedToDateProductPage!))
                                                  : Text("To Date",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color: grey5454,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontSize: 14,
                                                      )),
                                              const Icon(
                                                Icons.calendar_month,
                                                color: grey5454,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            sizedBoxHT18,
                            _buildMainContent(context, width, height),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ));
    });
  }
}


Widget _buildMainContent(BuildContext context, double width, double height) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      color: Colors.white,
      border: Border.all(color: const Color(0xFFEBEBEB)),
    ),
    child: Column(
      children: [
        // _buildDateSelection(context, width, height),
        const SizedBox(height: 20),
        _buildProductList(width, height),
      ],
    ),
  );
}

Widget _buildProductList(double width, double height) {
  return Container(
    padding: EdgeInsets.symmetric(
      horizontal: width / 80,
      vertical: width / 80,
    ),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: const Color(0xFFEBEBEB)),
    ),
    child: Column(
      children: [
        _buildProductSection(
          title: "Five Gallon Bottle",
          products: [
            const Product(
              image: 'assets/bottle_Img.png',
              text: 'Five Gallon Bottle',
              count: '2000',
              amount: 40000,
            ),
          ],
          width: width,
          height: height,
        ),
        const SizedBox(height: 15),
        _buildProductSection(
          title: "Pet Bottles",
          products: petBottlesData,
          width: width,
          height: height,
        ),
        const SizedBox(height: 15),
        _buildProductSection(
          title: "Accessories",
          products: accessoriesData,
          width: width,
          height: height,
        ),
      ],
    ),
  );
}
Widget _buildProductSection({
  required String title,
  required List<Product> products,
  required double width,
  required double height,
}) {
  return Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15),
      color: Colors.white,
      border: Border.all(color: const Color(0xFFEBEBEB)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(),
        const SizedBox(height: 10),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          itemBuilder: (context, index) => _buildProductRow(
            product: products[index],
            width: width,
            height: height,
          ),
        ),
      ],
    ),
  );
}
Widget _buildSectionHeader() {
  return Row(
    children: [
      Expanded(
        flex: 2,
        child: Text('Product',
            style: GoogleFonts.poppins(
              textStyle: const TextStyle(
                color: Color(0xFF545454),
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            )),
      ),
      Expanded(
        child: Center(
          child: Text('Quantity',
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  color: Color(0xFF545454),
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              )),
        ),
      ),
      Expanded(
        child: Align(
          alignment: Alignment.centerRight,
          child: Text('Amount',
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  color: Color(0xFF545454),
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              )),
        ),
      ),
    ],
  );
}
Widget _buildProductRow({
  required Product product,
  required double width,
  required double height,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        Expanded(
          flex: 2,
          child: Row(
            children: [
              _buildProductImage(
                product.image,
                width: width,
                height: height,
              ),
              Text(product.text,
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  )),
            ],
          ),
        ),
        Expanded(
          child: Center(
            child: Text(product.count,
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                )),
          ),
        ),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: Text('${product.amount.toStringAsFixed(0)} AED',
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                )),
          ),
        ),
      ],
    ),
  );
}

Widget _buildProductImage(
    String image, {
      required double width,
      required double height,
    }) {
  return Container(
    height: height / 19,
    width: width / 20,
    margin: const EdgeInsets.only(right: 10),
    padding: const EdgeInsets.all(6),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0D0D0D0D),
          blurRadius: 1,
          spreadRadius: 1,
        ),
      ],
      color: Colors.white,
    ),
    child: Image.asset(
      image,
      fit: BoxFit.contain,
    ),
  );
}

Widget _buildToggleButton(BuildContext context, int index, String text,
    {int? count}) {
  final generalController = Provider.of<BranchController>(context);
  final isSelected = generalController.selectedToggleIndex == index;

  return GestureDetector(
    onTap: () {
      generalController.updateToggleIndex(index);
    },
    child: Container(
      height: 45,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF3F51B5) : Colors.grey[100],
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: isSelected ? Colors.white : Colors.black,
              fontWeight: FontWeight.w400,
            ),
          ),
          // Display count only if it's selected
          if (isSelected && count != null) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                count.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ],
      ),
    ),
  );
}

