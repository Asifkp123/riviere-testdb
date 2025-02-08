import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Admin(web)/views/routes/product_wise_sales_report_for_admin.dart';
import '../../../../General Manager(Web)/Views/Sales/Driver GM/Widget/Damaged Container.dart';
import '../Sales Executives/Widgets/Pending cards.dart';
import '../Sales Executives/Widgets/cards.dart';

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

class DriverViewVacation extends StatefulWidget {
  const DriverViewVacation({super.key});

  @override
  State<DriverViewVacation> createState() =>
      _SalesExecutiveview_VacationState();
}

class _SalesExecutiveview_VacationState extends State<DriverViewVacation> {
  List<String> names = [
    "Muhammed Irfan",
    "Muhammed Irfan",
    "Muhammed Irfan",
    "Muhammed Irfan",
    "Muhammed Irfan",
    "Muhammed Irfan",
    "Muhammed Irfan",
  ];

  int selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    String selectedCategory = "Inventory Out";
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<BranchController>(builder: (context, branchValue, child) {
      return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                sizedBoxHT16,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 17),
                  child: Container(
                    height: 65,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                        color: Colors.transparent,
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
                          child: Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: Container(
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(
                                        color: CupertinoColors.inactiveGray
                                            .withOpacity(0.34)),
                                    shape: BoxShape.circle),
                                child: IconButton(
                                  icon: Center(
                                    child: Icon(
                                      Icons.arrow_back_ios_new,
                                      color: grey4F4F,
                                      size: 16,
                                    ),
                                  ),
                                  onPressed: () {
                                    provider.backToPreviousScreen();
                                  },
                                )),
                          ),
                        ),
                        sizedBoxWT15,
                        Text_Widget(
                          text: "Driver",
                          fontSize: 18,
                          fontweight: FontWeight.w600,
                          color: black1111,
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT13,
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Container(
                    width: width,
                    height: height,
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: CupertinoColors.inactiveGray
                                .withOpacity(0.34))),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // view container...............
                            sizedBoxHT16,
                            SizedBox(
                              height: 180,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Left Profile Container
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      width: 650,
                                      decoration: BoxDecoration(
                                        color: Colors.transparent,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: CupertinoColors.inactiveGray
                                                .withOpacity(0.34)),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 15),
                                        child: Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  height: 85,
                                                  width: 85,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                    image: DecorationImage(
                                                      image: AssetImage(
                                                          "assets/images/personimg.png"),
                                                      fit: BoxFit.fill,
                                                    ),
                                                  ),
                                                ),
                                                sizedBoxWT5,
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Text_Widget(
                                                            text: "Rehnman Ali",
                                                            fontSize: 14,
                                                            fontweight:
                                                                FontWeight.w500,
                                                            color: black1111,
                                                          ),
                                                          InkWell(
                                                            onTap: () {},
                                                            child: Image.asset(
                                                              "assets/images/edits.png",
                                                              scale: 4,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      RichText(
                                                        text: TextSpan(
                                                          children: [
                                                            TextSpan(
                                                              text: "EMP ID ",
                                                              style: GoogleFonts
                                                                  .poppins(
                                                                fontSize: 10,
                                                                color: grey5454,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                            TextSpan(
                                                              text: "1030",
                                                              style: GoogleFonts
                                                                  .poppins(
                                                                fontSize: 12,
                                                                color: blue008E,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      sizedBoxHT3,
                                                      Text_Widget(
                                                        text: "055 7483347",
                                                        fontSize: 10,
                                                        fontweight:
                                                            FontWeight.w400,
                                                        color: grey5454,
                                                      ),
                                                      sizedBoxHT3,
                                                      Text_Widget(
                                                        text:
                                                            "EID 784 9876 1234567 1",
                                                        fontSize: 10,
                                                        fontweight:
                                                            FontWeight.w400,
                                                        color: grey5454,
                                                      ),
                                                      sizedBoxHT3,
                                                      RichText(
                                                        text: TextSpan(
                                                          style: TextStyle(
                                                            fontSize: 10,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            color: Colors.grey,
                                                          ),
                                                          children: [
                                                            TextSpan(
                                                              text: "Start : ",
                                                              style: TextStyle(
                                                                fontSize: 11,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                                color:
                                                                    Colors.grey,
                                                              ),
                                                            ),
                                                            TextSpan(
                                                              text: "01-2-2014",
                                                              style: TextStyle(
                                                                fontSize: 13,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                                color: Colors
                                                                    .black,
                                                              ),
                                                            ),
                                                            TextSpan(
                                                              text: " End : ",
                                                              style: TextStyle(
                                                                fontSize: 11,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                                color:
                                                                    Colors.grey,
                                                              ),
                                                            ),
                                                            TextSpan(
                                                              text:
                                                                  "04-12-2024",
                                                              style: TextStyle(
                                                                fontSize: 13,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                                color: Colors
                                                                    .black,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Container(
                                                  height: 20,
                                                  width: 100,
                                                  decoration: BoxDecoration(
                                                    color: Colors.yellow
                                                        .withOpacity(0.30),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            17),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      'On Vacation',
                                                      style: TextStyle(
                                                        color: Color(0xF49E01)
                                                            .withOpacity(1),
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 11,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Row(
                                                    children: [
                                                      const Spacer(),
                                                      Image.asset(
                                                        'assets/whatsAppButton.png',
                                                        scale: 2.8,
                                                      ),
                                                      const SizedBox(width: 5),
                                                      Image.asset(
                                                        'assets/callButton.png',
                                                        scale: 2.8,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 40),
                                  // Right Side Containers
                                  Expanded(
                                      flex: 1,
                                      child: GridView(
                                        shrinkWrap: true,
                                        gridDelegate:
                                            SliverGridDelegateWithFixedCrossAxisCount(
                                                crossAxisCount: 2,
                                                mainAxisExtent: 80,
                                                crossAxisSpacing: 10,
                                                mainAxisSpacing: 10),
                                        children: [
                                          buildColumn(
                                              "Sales Report",
                                              "assets/icons/report.png",
                                              double.infinity,
                                              context,
                                              () {}),
                                          buildColumn(
                                              "Customers",
                                              "assets/icons/report.png",
                                              double.infinity,
                                              context,
                                              () {}),
                                          buildColumn(
                                              "Phone Orders",
                                              "assets/icons/phoneorder.png",
                                              double.infinity,
                                              context,
                                              () {}),
                                        ],
                                      )),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                Expanded(
                                  flex: 4,
                                  child: Container(
                                      height: 110,
                                      child: Expanded(
                                          child: HorizontalCalendar())),
                                ),
                                SizedBox(
                                  width: 23,
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Column(
                                    children: [
                                      InkWell(
                                        onTap: () => branchValue
                                            .fromDatePickerDriverBM(context),
                                        child: Container(
                                          // width: 170,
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
                                              branchValue.selectedFromDateDriverBM !=
                                                      null
                                                  ? Text(DateFormat(
                                                          'dd/MM/yyyy')
                                                      .format(branchValue
                                                          .selectedFromDateDriverBM!))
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
                                            .toDatePickerDriverBM(context),
                                        child: Container(
                                          // width: 170,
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
                                              branchValue.selectedToDateDriverBM !=
                                                      null
                                                  ? Text(DateFormat(
                                                          'dd/MM/yyyy')
                                                      .format(branchValue
                                                          .selectedToDateDriverBM!))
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
                            Bottlestatus_GM_Widget(
                                showDamagedSection: true,
                                title: '5 Gallon Bottles - 50',
                                filledCount: '30',
                                emptyCount: '20',
                                damagedCount: '0'),
                            sizedBoxHT18,

                            _buildMainContent(context, width, height),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ));
    });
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
          // _buildProductSection(
          //   title: "Five Gallon Bottle",
          //   products: [
          //     const Product(
          //       image: 'assets/bottle_Img.png',
          //       text: 'Five Gallon Bottle',
          //       count: '2000',
          //       amount: 40000,
          //     ),
          //   ],
          //   width: width,
          //   height: height,
          // ),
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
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
}
