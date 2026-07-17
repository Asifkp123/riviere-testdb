import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/myColors.dart';

class WebLoginscreen extends StatelessWidget {
  const WebLoginscreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: width / 4.2,
                height: height / 4,
                child: Image.asset(
                  "assets/images/imagesplash.png",
                  scale: 5,
                ),
              ),
              SizedBox(
                width: width / 8,
              ),
              Container(
                height: height / 2,
                width: width / 3.3,
                padding: EdgeInsets.only(
                    top: width / 35,
                    bottom: width / 60,
                    left: width / 35,
                    right: width / 35),
                decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: black0000.withOpacity(0.1),
                        offset: const Offset(4, 2),
                        spreadRadius: 0,
                        blurRadius: 11.1,
                      )
                    ]),
                child: Column(
                  children: [
                    Text(
                      "Welcome !",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w300,
                        fontSize: width / 45,
                        color: black2129,
                      ),
                    ),
                    Text(
                      "LLog in with your Username and Password",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w400,
                        fontSize: width / 125,
                        color: black2129,
                      ),
                    ),
                    SizedBox(
                      height: height / 26,
                    ),
                    Container(
                      height: height / 15,
                      width: width / 4.5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: greyF4F4,
                      ),
                      child: TextFormField(
                        cursorColor: black2129,
                        style: GoogleFonts.roboto(
                          color: black1B1F,
                          fontWeight: FontWeight.w400,
                          fontSize: width / 115,
                        ),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: width / 150, vertical: width / 100),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          labelText: "Username",
                          labelStyle: GoogleFonts.inter(
                            color: grey5454,
                            fontWeight: FontWeight.w400,
                            fontSize: width / 125,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: height / 45,
                    ),
                    Container(
                      height: height / 15,
                      width: width / 4.5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: greyF4F4,
                      ),
                      child: TextFormField(
                        cursorColor: black2129,
                        style: GoogleFonts.roboto(
                          color: black1B1F,
                          fontWeight: FontWeight.w400,
                          fontSize: width / 115,
                        ),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: width / 150, vertical: width / 100),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          labelText: "Password",
                          labelStyle: GoogleFonts.inter(
                            color: grey5454,
                            fontWeight: FontWeight.w400,
                            fontSize: width / 125,
                          ),
                          suffixIcon: Image.asset(
                            "assets/web/icons/hidepass.png",
                            scale: 5,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: height / 19,
                    ),
                    Container(
                      height: height / 17,
                      width: width / 4.5,
                      decoration: BoxDecoration(
                          color: blue2C3F,
                          borderRadius: BorderRadius.circular(42)),
                      child: Center(
                        child: Text(
                          "Login",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: width / 90,
                            color: whiteFFFF,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
