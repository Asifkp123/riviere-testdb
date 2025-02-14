import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/calendarBox_Widget.dart';
import '../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../Widgets/containerWidgets/container_Widget.dart';
import '../../../../Widgets/filter_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';
import '../../widgets/maintenanceChargeDatePicker.dart';

class MaintenanceChargeScreen extends StatelessWidget {
  const MaintenanceChargeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final value = Provider.of<SalesExecutiveHomeScreenProvider>(context);

    if (value.datePickerMaintenanceChargeController.text.isEmpty) {
      value.datePickerMaintenanceChargeController.text =
          DateFormat('dd-MM-yyyy').format(value.maintenanceChargeDate);
    }

    final mediaQuery = MediaQuery.of(context);
    final height = mediaQuery.size.height;
    final width = mediaQuery.size.width;

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'Maintenance Charge',
        onBackPressed: () => Navigator.pop(context),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 6, horizontal: 14),
                child: SearchBar_Widget(
                  length: width,
                  label: "Search",
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    height: height / 18.7,
                    width: width / 1.3,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: TextField(
                      keyboardType: const TextInputType.numberWithOptions(),
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: font14,
                          color: black0000,
                        ),
                      ),
                      controller: value.datePickerMaintenanceChargeController,
                      //readOnly: true,
                      decoration: const InputDecoration(
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                      ),
                    ),
                  ),
                  Container(
                    height: height / 18,
                    width: width / 7.7,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: IconButton(
                      color: black0000,
                      icon: Icon(
                        Icons.calendar_month_outlined,
                        color: CupertinoColors.black,
                      ),
                      onPressed: () {
                        value.toggleMaintenanceChargeContainerVisibility();
                      },
                    ),
                  ),
                ],
              ),
              sizedBoxHT5,
              if (value.isMaintenanceChargeContainerVisible)
                MaintenancechargeDatepicker(),
              const Container_Widget(
                backgroundColor: greenf8c9,
                title: 'Maintenance Charge',
                paymentData: '170 AED',
                countData: '20',
                textColor: greenA500,
              ),
              const SizedBox(height: 10),
              _buildMaintenanceChargeList(),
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

  Widget _buildDatePickerRow(double height, double width) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: height / 18.7,
            width: width / 1.3,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: whiteFFFF,
            ),
            child: TextField(
              keyboardType: const TextInputType.numberWithOptions(),
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: font14,
                  color: black0000,
                ),
              ),
              controller: datePickerController,
              decoration: const InputDecoration(
                border: InputBorder.none,
              ),
            ),
          ),
          const CalenderBox_Widget(),
        ],
      ),
    );
  }

  Widget _buildMaintenanceChargeList() {
    return Consumer<MainProvider>(
      builder: (context, provider, child) {
        return ListView.builder(
          itemCount: 6,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return _buildMaintenanceChargeItem();
          },
        );
      },
    );
  }

  Widget _buildMaintenanceChargeItem() {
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
                    _buildInfoRow('assets/icons/power-service-report.png',
                        'Water Dispenser'),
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
              Text('5',
                  style: TextStyle(
                      color: black1111, fontSize: 13, fontWeight: wt400)),
              const SizedBox(width: 15),
              Image.asset('assets/images/bed.png', scale: 3.5),
              const SizedBox(width: 5),
              Text('306',
                  style: TextStyle(
                      color: black1111, fontSize: 13, fontWeight: wt400)),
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
