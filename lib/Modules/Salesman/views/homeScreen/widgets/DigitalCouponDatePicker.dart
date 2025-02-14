import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import '../../../../Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';

class DigitalCouponSale_DatePicker extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final value = Provider.of<SalesExecutiveHomeScreenProvider>(context);
    double width = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            InkWell(
              onTap: () {
                value.updateDigitalCouponSalesToCurrentMonth();
                value.toggleDigitalCouponSalesContainerVisibility();
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Container(
                  padding: EdgeInsets.only(top: 5, bottom: 10),
                  width: double.infinity,
                  child: Text(
                    'Current Month',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ),
            // sizedBoxHT10,
            Divider(
              color: Colors.grey,
              thickness: 0.2,
              indent: 0,
              endIndent: 0,
            ),
            // sizedBoxHT10,
            InkWell(
              onTap: () {
                value.updateDigitalCouponSalesToLastMonth();
                value.toggleDigitalCouponSalesContainerVisibility();
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Container(
                  padding: EdgeInsets.only(top: 10, bottom: 15),
                  width: double.infinity,
                  child: Text(
                    'Last Month',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ),
            // sizedBoxHT10,
            Divider(
              color: Colors.grey,
              thickness: 0.2,
              indent: 0,
              endIndent: 0,
            ),
            // sizedBoxHT10,
            InkWell(
              onTap: () async {
                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: value.digitalCouponSalesDate,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (pickedDate != null) {
                  value.updateDigitalCouponSalesDate(pickedDate);
                }
                value.toggleDigitalCouponSalesContainerVisibility();
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Container(
                  padding: EdgeInsets.only(top: 5, bottom: 10),
                  width: double.infinity,
                  child: Text(
                    'Select Date',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                    ),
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
