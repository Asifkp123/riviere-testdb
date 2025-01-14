import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import '../../../../GuestCustomer/Views/Home Screen/View/Accessories/Widget/Accessories List.dart';
import 'AccessoriesListWidgetLogInApp.dart';


class AccessoriesPageLogInApp extends StatelessWidget {
  const AccessoriesPageLogInApp({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'Accessories',
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontWeight: wt500,
              fontSize: width / 22.83,
            ),
          ),
          backgroundColor:Colors.grey.withOpacity(0.10),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new,
              color: Colors.black,
              size: 18,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                sizedBoxHT20,
                AccessoriesListWidgetLogInApp(context),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
