import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';

import '../../Login Screen/registrationScreen.dart';
import '../Home/views/HomeScreen/AccessoriesPageSubApp/AccessoriesPageSubApp.dart';
import 'package:shared_preferences/shared_preferences.dart';

class addToCartSubApp extends StatelessWidget {
  const addToCartSubApp({super.key});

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
              // leading: IconButton(
              //   onPressed: () {
              //     back(context);
              //   },
              //   icon: Icon(
              //     Icons.arrow_back_ios,
              //     size: 18,
              //   ),
              // ),
              automaticallyImplyLeading: false,
              centerTitle: true,
              title: Text(
                'Cart',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor:Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  // crossAxisAlignment: CrossAxisAlignment.center,
                  // mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: height * 0.15),
                    // Circle with cart icon
                    Center(
                      child: Container(
                        width: width/2.56,
                        height: height/5.6,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey.withOpacity(0.1),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.shopping_cart,
                            size: width/5.56,
                            color: Colors.blue[900],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    // Your Cart is Empty text
                    Text(
                      'Your Cart Is Empty',
                      style: GoogleFonts.poppins(
                        fontSize: width / 22,
                        fontWeight: wt600,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 12),
                    // Description text
                    Text(
                      'Looks like you haven t added any\n products to your cart yet.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: width / 28,
                        fontWeight: wt400,
                        color: Colors.black,
                        height: 1.5,
                      ),
                    ),
                    // SizedBox(height: 30),
                    // // Add Products button
                    // Consumer<CustomerProvider>(
                    //   builder: (context,custPro,_) {
                    //     return Container(
                    //       width: width * 0.5,
                    //       height: 45,
                    //       child: ElevatedButton(
                    //         onPressed: () async {
                    //           SharedPreferences prefs = await SharedPreferences.getInstance();
                    //           String? custId =  prefs.getString("customerId");
                    //           if (custId == null || custId.isEmpty) {
                    //             custPro.getAllRegions();
                    //             callNext(RegistrationscreenForCA(), context);
                    //           }
                    //           else{
                    //             callNext(AccessoriesPageSubApp(), context);
                    //           }
                    //
                    //         },
                    //         style: ElevatedButton.styleFrom(
                    //           backgroundColor: Colors.blue[900],
                    //           shape: RoundedRectangleBorder(
                    //             borderRadius: BorderRadius.circular(22),
                    //           ),
                    //           elevation: 0,
                    //         ),
                    //         child: Text(
                    //           'Add Products',
                    //           style: GoogleFonts.poppins(
                    //             fontSize: width / 26,
                    //             fontWeight: wt500,
                    //             color: Colors.white,
                    //           ),
                    //         ),
                    //       ),
                    //     );
                    //   }
                    // ),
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
