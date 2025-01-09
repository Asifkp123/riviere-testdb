import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import 'cashier_routesearchscreen.dart';
import 'cashier_settlementreport.dart';

class CashierSearchscreen extends StatelessWidget {
  const CashierSearchscreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assets/images/webbg.png"), fit: BoxFit.cover)),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: whiteFFFF,
          actions: [
            Row(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Muhammed Naushad Para...",
                      style: GoogleFonts.poppins(
                        color: blue2C3F,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      "+971 2-8765432",
                      style: GoogleFonts.poppins(
                        color: grey5454,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  width: 5,
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 5),
                  child: Image.asset(
                    "assets/icons/prof.png",
                    scale: 5,
                  ),
                )
              ],
            )
          ],
        ),
        body: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                Container(
                  height: height / 13,
                  width: width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(30),
                        bottomLeft: Radius.circular(30),
                      ),
                      image: DecorationImage(
                          image: AssetImage("assets/images/bluebg.png"),
                          fit: BoxFit.cover)),
                  child: Center(
                    child: Text(
                      "Like water, great support should be clear, essential, and reach everyone who needs it.",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: width / 80,
                        color: whiteFFFF,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: height / 15,
                ),
                SizedBox(
                  width: width / 4.2,
                  height: height / 4,
                  child: Image.asset(
                    "assets/images/imagesplash.png",
                    scale: 5,
                  ),
                ),
                SizedBox(
                  height: height / 18,
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                  width: width / 2,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFF000000).withOpacity(0.1),
                        offset: Offset(0, 10),
                        blurRadius: 10,
                        spreadRadius: -2.5,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      sizedBoxWT10,
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Search Rout",
                            hintStyle: GoogleFonts.poppins(
                              fontWeight: FontWeight.w400,
                              fontSize: 15,
                              color: grey5454,
                            ),
                          ),
                        ),
                      ),
                      Container(
                          height: 40,
                          width: 150,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: blue2C3F,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () {
                                  callNext(CashierRoutesearchscreen(), context);
                                },
                                child: Text(
                                  "Search",
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 100,
                                    color: whiteFFFF,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Icon(
                                Icons.search_rounded,
                                color: whiteFFFF,
                                size: width / 100,
                              )
                            ],
                          )),
                    ],
                  ),
                ),
                SizedBox(
                  height: height / 25,
                ),
                InkWell(
                  onTap: () {
                    callNext(CashierSettlementreport(), context);
                  },
                  child: Container(
                      height: height / 20,
                      width: width / 8,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(9),
                          image: DecorationImage(
                              image: AssetImage("assets/images/settlebg.png"),
                              fit: BoxFit.cover)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.list_alt,
                            color: whiteFFFF,
                            size: width / 90,
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Text(
                            "Settlement Report",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              fontSize: width / 100,
                              color: whiteFFFF,
                            ),
                          ),
                        ],
                      )),
                ),
                SizedBox(
                  height: height / 8,
                ),
                SizedBox(
                  height: height / 8,
                  child: ListView.builder(
                      itemCount: 3,
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (BuildContext context, int index) {
                        return Stack(
                          children: [
                            Container(
                              padding: EdgeInsets.only(right: 20, top: 20),
                              child: Container(
                                width: width / 3.5,
                                height: height / 8,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                      image: AssetImage(
                                          "assets/images/waterbg.png"),
                                      fit: BoxFit.fill),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                // color: whiteFFFF,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "Root No :105 A",
                                          fontSize: width / 80,
                                          fontweight: wt500,
                                          color: black1111,
                                        ),
                                        Text_Widget(
                                          text:
                                              "Salesman :Sainul Abid,Muhammed Naushad",
                                          fontSize: width / 100,
                                          fontweight: wt400,
                                          color: black2129,
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                                right: 12,
                                top: 13,
                                child: Icon(
                                  Icons.cancel,
                                  color: blue8ED0,
                                )),
                          ],
                        );
                      }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
