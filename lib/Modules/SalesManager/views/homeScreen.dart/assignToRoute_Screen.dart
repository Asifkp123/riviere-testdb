import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/salesManager_Alert_Screen.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';

class AssignToRouteScreen extends StatelessWidget {
  const AssignToRouteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Assign To Route",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                child: ListView.separated(
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(
                      height: 10,
                    );
                  },
                  itemCount: 10,
                  shrinkWrap: true,
                  physics: ScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Progress Bar for each item
                        Container(
                          width: width,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 16),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: whiteFFFF),
                          child: Row(
                            children: [
                              Container(
                                // height:30,
                                // width:30,
                                padding: EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color: blue008E.withOpacity(0.15),
                                  shape: BoxShape.circle,
                                ),
                                child: Image.asset(
                                  "assets/images/routeimg.png",
                                  scale: 4,
                                ),
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Text("Route 102",
                                  style: GoogleFonts.inter(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                  )),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: whiteFFFF,
        shape: CircularNotchedRectangle(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: (){

              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Container(
                  width: width/2.25,
                  // padding: EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: whiteF4F4,
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(color: blue2C3F,width: 0.5)
                  ),
                  child: Center(
                    child: Text("Cancel",
                        style: GoogleFonts.poppins(
                          color: blue2C3F,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        )
                    ),
                  )
                ),
              ),
            ),
            SizedBox(width: 5,),

            InkWell(
              onTap: (){
                assignSuccessAlertDialog(context);
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Container(
                  width: width/2.25,
                  // padding: EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: blue2C3F
                  ),
                  child: Center(
                    child: Text("Assign",
                        style: GoogleFonts.poppins(
                          color: whiteFFFF,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        )
                    ),
                  )
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
