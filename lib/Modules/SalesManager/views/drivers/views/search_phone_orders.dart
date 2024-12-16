import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/create_phone_order.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class SearchPhoneOrders extends StatelessWidget {
  const SearchPhoneOrders({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: 'Phone Orders',
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            children: [
              SizedBox(
                height: height / 6,
              ),
              Center(
                  child: Image.asset(
                "assets/images/OBJECTS.png",
                scale: 5,
              )),
              sizedBoxHT15,
              TextField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.only(bottom: 11),
                  filled: true,
                  fillColor: whiteFFFF,
                  hintText: "Mobile Number or Customer ID",
                  hintStyle: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        fontSize: font14, fontWeight: wt400, color: grey5454),
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: grey9B9B,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              sizedBoxHT15,
              InkWell(
                onTap: () {
                  callNext(CreatePhoneOrder(), context);
                },
                child: Container(
                  width: width,
                  padding: EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    color: blue2C3F,
                  ),
                  child: Center(
                      child: Text_Widget(
                    text: "Search",
                    fontSize: 13,
                    fontweight: FontWeight.w500,
                    color: whiteFFFF,
                  )),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
