import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';



Widget ExcessgbuildListWidget(
    BuildContext context,
    BranchController branchValue, List<String> numbers) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
        children: [
          sizedBoxHT20,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Container(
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
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("6",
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
                              Text(
                                "5 Gallon Bottles",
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
          Padding(
              padding: EdgeInsets.only(right: 88),
              child: SizedBox(
                height: height,
                child: MasonryGridView(
                  gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  ),
                  children: List.generate(8, (index){
                    return Column(
                      children: [
                        sizedBoxHT15,
                        Container(
                          width: 540,
                          height: 120,
                          decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: CupertinoColors.inactiveGray.withOpacity(0.34)
                              )
                          ),
                          child: Padding(
                            padding:  EdgeInsets.symmetric(horizontal: 9,vertical: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Image.asset("assets/icons/routeIcon.png",scale: 3,),
                                    sizedBoxWT8,
                                    Text("Route 106",
                                      style: GoogleFonts.poppins(
                                          fontSize: font13,
                                          color: Colors.black,
                                          fontWeight: wt600
                                      ),
                                    ),
                                  ],
                                ),
                                sizedBoxHT5,
                                Text("23/08/2025",
                                  style: GoogleFonts.poppins(
                                      fontSize: font13,
                                      color: Colors.grey.withOpacity(1),
                                      fontWeight: wt300
                                  ),
                                ),
                                sizedBoxHT5,
                                Divider(
                                  color: Colors.grey.withOpacity(0.56),
                                  thickness: 1,
                                  indent: 5,
                                  endIndent: 5,
                                ),
                                sizedBoxHT5,
                                Row(
                                  children: [
                                    Text("Filled Five Gallon Bottle",
                                      style: GoogleFonts.poppins(
                                          fontSize: font13,
                                          color: Colors.black,
                                          fontWeight: wt400
                                      ),
                                    ),
                                    Spacer(),
                                    Text(numbers[index],
                                      style: GoogleFonts.poppins(
                                        fontSize: font14,
                                        color: Colors.black,
                                        fontWeight: wt400,
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  }
                  ),
                ),
              )
          )
        ],
    ),
  );

}