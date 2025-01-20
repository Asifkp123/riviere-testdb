import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';

import '../../../../../GuestCustomer/Views/Home Screen/View/Accessories/Widget/Accessories List.dart';
import 'AccessoriesListWidgetSubApp.dart';
class AccessoriesPageSubApp extends StatelessWidget {
  const AccessoriesPageSubApp({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      
      body: SafeArea(
        child: Column(
          children: [
           AppBar(
              scrolledUnderElevation: 0,
              centerTitle: true,
              title: Text(
                'Accessories',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: 18,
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
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    children: [
                      sizedBoxHT10,
                      AccessoriesListWidgetSubApp(context),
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
