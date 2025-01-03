import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
class Missingpage extends StatelessWidget {
  const Missingpage({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(body:
    SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          sizedBoxHT20,
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: width / 4.95,
                    padding: EdgeInsets.all(width / 91.42),
                    decoration: BoxDecoration(
                        color: blueDAEE,
                        borderRadius: BorderRadius.circular(width / 128)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/icons/user-group.png",
                          width: width / 38.78,
                          height: width / 38.78,
                          color: blue008E,
                        ),
                        sizedBoxWT10,
                        Flexible(
                          // Added Flexible
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("4",
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.inter(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: width / 80,
                                  )),
                              Text("Customers",
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 142.22,
                                  )),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  sizedBoxWT20,
                  Container(
                    width: width / 4.95,
                    padding: EdgeInsets.all(width / 91.42),
                    decoration: BoxDecoration(
                        color: blueDAEE,
                        borderRadius: BorderRadius.circular(width / 128)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/icons/emptyGallonBottleNew.png",
                          width: width / 38.78,
                          height: width / 38.78,
                          color: blue008E,
                        ),
                        sizedBoxWT10,
                        Flexible(
                          // Added Flexible
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("8",
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.inter(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: width / 80,
                                  )),
                              Text("5 Gallon Bottles",
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.inter(
                                  color: grey5454,
                                  fontWeight: FontWeight.w500,
                                  fontSize: width / 142.22,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

        ],
      ),
    )
    );
  }
}
