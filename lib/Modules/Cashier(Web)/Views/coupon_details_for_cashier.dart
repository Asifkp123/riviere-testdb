import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../Controllers/casher_controller.dart';

// ignore: must_be_immutable
class CouponDetailsForCashier extends StatelessWidget {
  CouponDetailsForCashier({super.key});

  List<String> couponColumns1 = ['Collected Coupons', 'Total'];
  List<List<dynamic>> couponRows1 = [
    [
      [
        'C31001',
        'C31001',
        'C31001',
        'C31001',
        'C31001',
        'C31001',
        'C31001',
        'C31001',
        'C31001',
        'C31001',
        'C31001',
        'C31001',
        'C31001',
        'C31001',
        'C31001',
        'C31001'
      ],
      '100'
    ],
  ];

  List<String> couponColumns = ['Coupon Books', 'Sold Coupon Books', 'Total'];
  List<List<dynamic>> couponRows = [
    [
      'Coupon 375 AED',
      ['A10001', 'A10001', 'A10001', 'A10001', 'A10001', 'A10001'],
      '6'
    ],
    [
      'Coupon 320 AED',
      ['A10001', 'A10001', 'A10001', 'A10001', 'A10001', 'A10001', 'A10001'],
      '7'
    ],
    [
      'Coupon 160 AED',
      ['A10001', 'A10001', 'A10001', 'A10001'],
      '4'
    ],
    [
      'Coupon 65 AED',
      [
        'A10001',
        'A10001',
        'A10001',
        'A10001',
        'A10001',
        'A10001',
      ],
      '6'
    ],
    ['Total Coupons', '', '25'],
  ];

  List<String> couponColumns2 = [
    'Coupon Books',
    'Allocated Coupon Books',
    'In Hand'
  ];
  List<List<dynamic>> couponRows2 = [
    [
      'Coupon 375 AED',
      [
        'B20002',
        'B20002',
        'B20002',
        'B20002',
        'A10001',
        'A10001',
        'B20005',
        'B20005',
        'B20006',
        'B20006'
      ],
      '4'
    ],
    [
      'Coupon 320 AED',
      [
        'C30003',
        'C30003',
        'C30003',
        'C30003',
        'C30003',
        'B20002',
        'B20002',
        'B20002',
        'B20002',
        'B20002'
      ],
      '2'
    ],
    [
      'Coupon 160 AED',
      [
        'D40004',
        'D40004',
        'D40004',
        'C30003',
        'C30003',
        'C30003',
        'B20005',
        'B20005',
        'B20005',
        'B20006',
        'B20006',
        'B20006'
      ],
      '4'
    ],
    [
      'Coupon 65 AED',
      [
        'E50005',
        'E50005',
        'E50005',
        'E50005',
        'D40004',
        'D40004',
        'D40004',
        'D40004',
        'D40004',
        'D40004'
      ],
      '3'
    ],
    ['Total Coupons', '', '13'],
  ];
  List<String> customerName = ['Rahman Khan', 'Rashid'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              sizedBoxHT20,
              ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Column(
                    children: [
                      _buildUserInfoRow(customerName[index], index),
                      const Divider(color: grey9B9B, indent: 0, endIndent: 5),
                      Consumer<CashierProvider>(
                        builder: (context, visibilityProvider, child) {
                          return visibilityProvider.isVisible(index)
                              ? Column(
                                  children: [
                                    _buildDataTable(couponColumns1, couponRows1,
                                        true, context),
                                    const SizedBox(height: 20),
                                    _buildDataTable(couponColumns, couponRows,
                                        false, context),
                                    const SizedBox(height: 20),
                                    _buildDataTable(couponColumns2, couponRows2,
                                        false, context),
                                  ],
                                )
                              : const SizedBox();
                        },
                      ),
                    ],
                  ),
                ),
                separatorBuilder: (context, index) => sizedBoxHT20,
                itemCount: customerName.length,
              ),
              sizedBoxHT20,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () => back(context),
          child: const Icon(Icons.arrow_back_ios_new, size: 18),
        ),
        sizedBoxWT5,
        Text_Widget(
          text: 'Coupon Details',
          fontSize: 18,
          fontweight: wt500,
          color: black1111,
        ),
        const Spacer(),
        _buildDatePicker(),
      ],
    );
  }

  Widget _buildDatePicker() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: grey9B9B),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            offset: const Offset(0, 4),
            blurRadius: 8,
            spreadRadius: -2,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Consumer<CashierProvider>(builder: (context, dateProvider, child) {
            return InkWell(
              onTap: () async {
                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2101),
                );
                if (pickedDate != null) {
                  String formattedDate =
                      "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
                  dateProvider.selectDate(formattedDate);
                }
              },
              child: Text(
                dateProvider.selectedDate.isEmpty
                    ? 'Select Date'
                    : dateProvider.selectedDate,
                style:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
              ),
            );
          }),
          sizedBoxWT5,
          Container(color: grey9B9B, width: 1, height: 20),
          sizedBoxWT5,
          const Icon(Icons.calendar_month),
        ],
      ),
    );
  }

  Widget _buildUserInfoRow(String name, int index) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Text_Widget(text: name, fontSize: 16, fontweight: wt500),
        ),
        Expanded(
          flex: 1,
          child: Text_Widget(
            text: 'Salesman',
            fontSize: 16,
            fontweight: wt400,
            color: grey5454,
          ),
        ),
        Expanded(
          flex: 1,
          child: Text_Widget(
            text: 'Emp ID: 524158',
            fontSize: 16,
            fontweight: wt400,
            color: grey5454,
          ),
        ),
        Expanded(
          flex: 1,
          child: Align(
            alignment: Alignment.centerRight,
            child: Consumer<CashierProvider>(
                builder: (context, visibilityProvider, child) {
              return GestureDetector(
                onTap: () {
                  visibilityProvider.toggleVisibility(index);
                },
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: greyEBEB,
                  ),
                  padding: const EdgeInsets.all(8),
                  child: Icon(
                    visibilityProvider.isVisible(index)
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    size: 20,
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildDataTable(List<String> columns, List<List<dynamic>> rows,
      bool isCouponRow2, BuildContext context) {
    Map<int, TableColumnWidth> getColumnWidths() {
      if (columns == couponColumns1) {
        return {
          0: const FlexColumnWidth(8),
          1: const FlexColumnWidth(1),
        };
      } else {
        return {
          0: const FlexColumnWidth(2),
          1: const FlexColumnWidth(6),
          2: const FlexColumnWidth(1),
        };
      }
    }

    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFFDADADA),
          width: 0.5,
        ),
      ),
      child: Table(
        columnWidths: getColumnWidths(),
        border: const TableBorder(
          verticalInside: BorderSide(
            color: greyDADA,
            width: 0.5,
          ),
        ),
        children: [
          TableRow(
            decoration: const BoxDecoration(
              color: blueF3FF,
            ),
            children: columns.map((column) {
              return _buildTableCell(column, font14, wt500, black1111);
            }).toList(),
          ),
          ...rows.map(
              (row) => _buildTableRow(row, isCouponRow2, columns, context)),
        ],
      ),
    );
  }

  TableRow _buildTableRow(List<dynamic> row, bool isCouponRow2,
      List<String> columns, BuildContext context) {
    return TableRow(
      decoration: BoxDecoration(
        color: row[0] == 'Total Coupons' ? const Color(0xFFF5F5F5) : null,
        border: const Border(
          top: BorderSide(
            color: greyDADA,
            width: 0.5,
          ),
        ),
      ),
      children: row.asMap().entries.map((entry) {
        return _buildTableCellContent(
            entry.value, isCouponRow2, columns, entry.key, context);
      }).toList(),
    );
  }

  Widget _buildTableCell(
      String text, double fontSize, FontWeight fontWeight, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Text_Widget(
        text: text,
        fontSize: fontSize,
        fontweight: fontWeight,
        color: color,
      ),
    );
  }

  Widget _buildTableCellContent(dynamic cell, bool isCouponRow2,
      List<String> columns, int columnIndex, BuildContext context) {
    bool isAllocatedCouponColumn = columns.contains('Allocated Coupon Books') &&
        columnIndex == 1 &&
        cell is List;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      child: cell is List
          ? Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ...(cell as List<String>).map((code) {
                          return Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: isCouponRow2
                                    ? const Color(0xFFFFE2E0)
                                    : const Color(0xFFD7F4DE),
                                borderRadius: BorderRadius.circular(2),
                              ),
                              child: Text_Widget(
                                text: code,
                                fontSize: font12,
                                fontweight: wt500,
                                color: black1111,
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
                if (isAllocatedCouponColumn)
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: GestureDetector(
                      onTap: () {
                        showAllocatedCouponDialog(context);
                      },
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: blueF3FF,
                          border: Border.all(color: blue3F9D),
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/finantialManager/couponbooksale.png',
                            scale: 4,
                            color: blue3F9D,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            )
          : Text_Widget(
              text: cell.toString(),
              fontSize: font14,
              fontweight: wt500,
              color: black1111,
            ),
    );
  }

  void showAllocatedCouponDialog(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF7F7,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Consumer<CashierProvider>(
            builder: (context, couponSelectionProvider, child) {
              return Container(
                width: width / 2,
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                decoration: BoxDecoration(
                  color: whiteF7F7,
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Allocate Coupon Books',
                            fontSize: font16,
                            fontweight: wt500,
                            color: black1111,
                          ),
                          GestureDetector(
                            onTap: () {
                              back(context);
                            },
                            child: Container(
                              width: 30,
                              height: 30,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: whiteEBEB,
                              ),
                              child: const Icon(
                                Icons.clear,
                                color: grey5454,
                                size: 10,
                              ),
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          border: Border.all(color: grey9B9B),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: TextField(
                          textAlign: TextAlign.start,
                          decoration: InputDecoration(
                            hintText: 'Search Coupon Book number',
                            hintStyle: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                fontWeight: wt400,
                                fontSize: 14,
                                color: grey5454,
                              ),
                            ),
                            border: InputBorder.none,
                            prefixIcon: const Icon(
                              Icons.search,
                              color: black1111,
                              size: 21,
                            ),
                            contentPadding:
                                const EdgeInsets.symmetric(vertical: 10),
                          ),
                        ),
                      ),
                      sizedBoxHT10,
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 6,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                          childAspectRatio: 3.5,
                        ),
                        itemCount: 24,
                        itemBuilder: (context, index) {
                          String couponCode = 'CODE-${index + 1}';
                          bool isSelected = couponSelectionProvider
                              .selectedCoupons
                              .contains(couponCode);

                          return GestureDetector(
                            onTap: () {
                              couponSelectionProvider
                                  .toggleCouponSelection(couponCode);
                            },
                            child: Container(
                              padding: const EdgeInsets.only(left: 2, right: 2),
                              decoration: BoxDecoration(
                                color: isSelected ? greenF4DE : greyEBEB,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Center(
                                child: Text_Widget(
                                  text: couponCode,
                                  fontSize: font16,
                                  fontweight: wt500,
                                  color: black1111,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      sizedBoxHT20,
                      Row(
                        children: [
                          Expanded(
                            child: SecondaryButton_Widget(
                              text: 'Clear',
                              onPressed: () {
                                couponSelectionProvider.clearSelection();
                                Navigator.pop(context);
                              },
                            ),
                          ),
                          sizedBoxWT10,
                          Expanded(
                            child: PrimaryButton_Widget(
                              text: 'Allocate',
                              onPressed: () {
                                showSelectCouponDialog(context,
                                    couponSelectionProvider.selectedCoupons);
                              },
                            ),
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

  void showSelectCouponDialog(
      BuildContext context, List<String> selectedCoupons) {
    var width = MediaQuery.of(context).size.width;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF7F7,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Container(
            width: width / 2,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
            decoration: BoxDecoration(
              color: whiteF7F7,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          back(context);
                        },
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: whiteEBEB,
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            color: grey5454,
                            size: 10,
                          ),
                        ),
                      ),
                      Text_Widget(
                        text: 'Selected Coupon Books',
                        fontSize: font16,
                        fontweight: wt500,
                        color: black1111,
                      ),
                      GestureDetector(
                        onTap: () {
                          back(context);
                        },
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: whiteEBEB,
                          ),
                          child: const Icon(Icons.clear,
                              color: grey5454, size: 10),
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 6,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      childAspectRatio: 3.5,
                    ),
                    itemCount: selectedCoupons.length,
                    itemBuilder: (context, index) {
                      String couponCode = selectedCoupons[index];

                      return Container(
                        padding: const EdgeInsets.only(left: 2, right: 2),
                        decoration: BoxDecoration(
                          color: greenF4DE,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Center(
                          child: Text_Widget(
                            text: couponCode,
                            fontSize: font16,
                            fontweight: wt500,
                            color: black1111,
                          ),
                        ),
                      );
                    },
                  ),
                  sizedBoxHT20,
                  Row(
                    children: [
                      Expanded(
                        child: SecondaryButton_Widget(
                          text: 'Back',
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                      ),
                      sizedBoxWT10,
                      Expanded(
                        child: PrimaryButton_Widget(
                          text: 'Confirm',
                          onPressed: () {
                            callNext(CouponDetailsForCashier(), context);
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
