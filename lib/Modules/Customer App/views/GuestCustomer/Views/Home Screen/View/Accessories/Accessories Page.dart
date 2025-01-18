import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';

import 'Widget/Accessories List.dart';


class AccessoriesPage extends StatelessWidget {
  const AccessoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [

            SingleChildScrollView(
              child: Padding(
                padding:  EdgeInsets.symmetric(horizontal: 8),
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
                  Column(
                    children: [
                      sizedBoxHT15,
                      AccessoriesListWidget(context),
                    ],
                  ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
