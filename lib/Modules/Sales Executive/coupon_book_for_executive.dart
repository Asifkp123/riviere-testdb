import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/reportsSalesReportScreen_ForDriver.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Providers/MainProvider.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/containerWidgets/container_Widget.dart';
import '../../Widgets/filter_Widget.dart';
import '../../Widgets/searchBar_Widget.dart';
import '../Salesman/widgets/couponBookSaleDatePicker.dart';
import 'controller/salesExecutiveHomeScreenProvider.dart';

class CouponBookForExecutive extends StatelessWidget {
  const CouponBookForExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        fontSize: 16,
        backgroundColor: whiteFFFF,
        fontWeight: wt600,
        title: 'Coupon Book Sale',
        onBackPressed: () => Navigator.pop(context),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: SizedBox(
                  height: 45,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: SearchBar_Widget_SalseReport(
                          label: "Search ",
                          // length: width / 1.3,
                        ),
                      ),
                      sizedBoxWT5,
                      SizedBox(
                        height: 45,
                        child: CalenderBoxWithDate_Widget_CouponBookSale(
                          iconColor: blue3F9D,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Container_Widget(
                backgroundColor: violetC9F8,
                title: 'Coupon Book Sale',
                paymentData: '365 AED',
                countData: '3',
                textColor: violet13A2,
              ),
              const SizedBox(height: 10),
              _buildCouponBookSaleList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchAndFilterRow(double width) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SearchBar_Widget(length: width / 1.3),
          Filter_Widget(onPressed: () {}),
        ],
      ),
    );
  }

  Widget _buildDatePickerRow(
      double height, double width, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 2,
                child: SearchBar_Widget_SalseReport(
                  label: "Search ",
                  // length: width / 1.3,
                ),
              ),
              sizedBoxWT5,
              SizedBox(
                height: 50,
                child: CalenderBoxWithDate_Widget_CouponBookSale(
                  iconColor: blue3F9D,
                ),
              ),
            ],
          ),
          sizedBoxHT5,
          if (Provider.of<SalesExecutiveHomeScreenProvider>(context)
              .isCouponsBookSaleContainerVisible)
            CouponsBookSale_DatePicker(),
        ],
      ),
    );
  }

  Widget _buildCouponBookSaleList() {
    return Consumer<MainProvider>(
      builder: (context, provider, child) {
        return ListView.builder(
          itemCount: 6,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return _buildCouponBookSaleItem();
          },
        );
      },
    );
  }

  Widget _buildCouponBookSaleItem() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Image.asset('assets/icons/person2_Icon.png',
                            scale: 3.5),
                        const SizedBox(width: 5),
                        Text(
                          'Muhammed Irfan',
                          style: GoogleFonts.poppins(
                            fontWeight: wt500,
                            fontSize: 13,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '13 AED',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT8,
                    _buildInfoRow('assets/icons/call.png', '055 748 3347'),
                    sizedBoxHT8,
                    _buildInfoRow('assets/icons/buildingblackicon.png',
                        'Shadiya Building - 101 A'),
                    sizedBoxHT8,
                    _buildInfoRow('assets/icons/coupan.png', 'Coupon 365 AED'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Image.asset('assets/icons/Frame 15909.png', scale: 3.5),
              const SizedBox(width: 5),
              Text(
                '5',
                style: TextStyle(
                    color: black1111, fontSize: 13, fontWeight: wt400),
              ),
              const SizedBox(width: 15),
              Image.asset('assets/images/bed.png', scale: 3.5),
              const SizedBox(width: 5),
              Text(
                '306',
                style: TextStyle(
                    color: black1111, fontSize: 13, fontWeight: wt400),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '12-08-2024 12:40 PM',
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String iconPath, String text) {
    return Row(
      children: [
        Image.asset(iconPath, scale: 3.5),
        const SizedBox(width: 5),
        Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: black1111,
            fontWeight: wt400,
          ),
        ),
      ],
    );
  }
}

class CalenderBoxWithDate_Widget_CouponBookSale extends StatelessWidget {
  final Color? iconColor;
  const CalenderBoxWithDate_Widget_CouponBookSale({super.key, this.iconColor});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var datePickerController =
        Provider.of<CreatephoneorderscreenProvider>(context)
            .datePickerControllerCouponsBookSale;

    // Set default date as today's date
    if (datePickerController.text.isEmpty) {
      datePickerController.text =
          DateFormat('dd-MM-yyyy').format(DateTime.now());
    }

    return Container(
      height: height / 18.7,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: whiteFFFF,
      ),
      child: Consumer<CreatephoneorderscreenProvider>(
          builder: (context1, value, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (value.isDateTextVisible)
              Container(
                padding: EdgeInsets.only(left: 8),
                constraints: BoxConstraints(
                  minWidth: 80,
                  maxWidth: 83,
                ),
                child: Text(
                  datePickerController.text,
                  style: const TextStyle(
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    package: 'google_fonts',
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: InkWell(
                  onTap: () => _onTapFunction(context),
                  child: Icon(Icons.calendar_month_outlined, color: iconColor)),
            ),
          ],
        );
      }),
    );
  }

  void _onTapFunction(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      lastDate: DateTime.now(),
      firstDate: DateTime(2015),
      initialDate: DateTime.now(),
    );

    if (pickedDate != null) {
      Provider.of<CreatephoneorderscreenProvider>(context, listen: false)
          .updateDateCouponsBookSale(
              DateFormat('dd-MM-yyyy').format(pickedDate));
    }
  }
}
