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


// top side page widget
Widget MissingbuildListWidget(BuildContext context, BranchController branchValue) {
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
        sizedBoxHT15,
        Padding(
          padding: EdgeInsets.only(right: 77),
          child: SizedBox(
            height: height,
            child: MasonryGridView(
              mainAxisSpacing: 14,
              gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              children: List.generate(5, (index) {
                return Column(
                  children: [
                    Container(
                      // width: 540,
                      // height: 170,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: CupertinoColors.inactiveGray.withOpacity(0.34),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 9, vertical: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/icons/routeIcon.png",
                                  scale: 3,
                                ),
                                sizedBoxWT8,
                                Text(
                                  "Route 106",
                                  style: GoogleFonts.poppins(
                                    fontSize: font13,
                                    color: Colors.black,
                                    fontWeight: wt600,
                                  ),
                                ),
                                Spacer(),
                                if (branchValue.isAdjusted[index]) Spacer(),
                                if (branchValue.isAdjusted[index])
                                  Container(
                                    child: RichText(
                                      text: TextSpan(
                                        style: GoogleFonts.poppins(
                                          fontSize: font13,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: "60 AED ",
                                            style: TextStyle(color: Colors.green),
                                          ),
                                          TextSpan(
                                            text: "- ",
                                            style: TextStyle(color: Colors.black),
                                          ),
                                          TextSpan(
                                            text: "40 AED ",
                                            style: TextStyle(color: Colors.red),
                                          ),
                                          TextSpan(
                                            text: "= ",
                                            style: TextStyle(color: Colors.black),
                                          ),
                                          TextSpan(
                                            text: "20 AED",
                                            style: TextStyle(color: Colors.black),
                                          ),
                                        ],
                                      ),
                                      // overflow: TextOverflow.ellipsis,
                                    ),
                                  )
                                else
                                  RichText(
                                    text: TextSpan(
                                      style: GoogleFonts.poppins(
                                        fontSize: font13,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: "40 AED",
                                          style: TextStyle(color: Colors.red),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                            sizedBoxHT5,
                            Text(
                              "23/08/2025",
                              style: GoogleFonts.poppins(
                                fontSize: font13,
                                color: Colors.grey.withOpacity(1),
                                fontWeight: wt300,
                              ),
                            ),
                            sizedBoxHT5,
                            if (branchValue.isAdjusted[index])
                              Container(
                                width: 500,
                                height: 37,
                                decoration: BoxDecoration(
                                  color: Color(0xEBEBEB).withOpacity(1),
                                  borderRadius: BorderRadius.circular(17),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  "Adjusted",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              )
                            else
                              Container(
                                width: 535,
                                height: 95,
                                color: Colors.transparent,
                                child: Column(
                                  children: [
                                    Divider(
                                      color: Colors.grey.withOpacity(0.56),
                                      thickness: 1,
                                      indent: 5,
                                      endIndent: 5,
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Flexible(
                                          child: Text(
                                            "Filled Five Gallon Bottle",
                                            style: GoogleFonts.poppins(
                                              fontSize: font13,
                                              color: Colors.black,
                                              fontWeight: wt400,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Spacer(),
                                        Center(
                                          child: Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.center,
                                            children: [
                                              SizedBox(
                                                width: 30,
                                                height: 30,
                                                child: IconButton(
                                                  padding: EdgeInsets.zero,
                                                  constraints: BoxConstraints(),
                                                  onPressed: () =>
                                                      branchValue.decrement(index),
                                                  icon: Center(child: Icon(Icons.remove)),
                                                  color: Colors.black,
                                                  style: ButtonStyle(
                                                    backgroundColor:
                                                    MaterialStateProperty.all(
                                                        Color(0xffDBF3FF)),
                                                    shape: MaterialStateProperty.all(
                                                      CircleBorder(),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 20),
                                              Text(
                                                branchValue.values[index].toString(),
                                                style: TextStyle(
                                                    fontSize: font16, fontWeight: wt400),
                                              ),
                                              SizedBox(width: 20),
                                              SizedBox(
                                                width: 30,
                                                height: 30,
                                                child: IconButton(
                                                  padding: EdgeInsets.zero,
                                                  constraints: BoxConstraints(),
                                                  onPressed: () =>
                                                      branchValue.increment(index),
                                                  icon: Icon(Icons.add),
                                                  color: Colors.black,
                                                  style: ButtonStyle(
                                                    backgroundColor:
                                                    MaterialStateProperty.all(
                                                        Color(0xffDBF3FF)),
                                                    shape: MaterialStateProperty.all(
                                                      CircleBorder(),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Center(
                                      child: InkWell(
                                        onTap: () => branchValue.markAsAdjusted(index),
                                        child: Container(
                                          width: 500,
                                          height: 37,
                                          decoration: BoxDecoration(
                                            color: Color(0xff008ED0).withOpacity(1),
                                            borderRadius: BorderRadius.circular(17),
                                          ),
                                          alignment: Alignment.center,
                                          child: Text(
                                            "Send Approval Request",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: wt400,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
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
                );
              }),
            ),
          ),
        ),
      ],
    ),
  );
}
