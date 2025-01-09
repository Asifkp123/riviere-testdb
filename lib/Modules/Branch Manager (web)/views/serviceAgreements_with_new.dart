import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:flutter/cupertino.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/inventoryControllers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/serviceAgreementControllers.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../Admin(web)/views/manageNotificationScreen/manageNotificationsScreee.dart';
import '../../SalesManager/Widgets/custom_autocomplete_search.dart';

class ServiceAgreementsWithNew extends StatelessWidget {
  const ServiceAgreementsWithNew({super.key});

  @override
  Widget build(BuildContext context) {
    // Create a ValueNotifier to track the expanded index
    ValueNotifier<int> expandedIndex = ValueNotifier<int>(-1);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              sizedBoxHT20,
              Consumer<ServiceArgmntController>(
                  builder: (context, servicePro, child) {
                return Row(
                  children: [
                    Container(
                      width: width / 2.3,
                      height: height / 17,
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: whiteEBEB),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(
                                  0, 4), // Changes position of shadow
                            ),
                          ]),
                      child: TextField(
                        decoration: InputDecoration(
                          prefixIcon:
                              Icon(Icons.search, color: grey9B9B, size: 20),
                          hintText: "Search Customer ",
                          hintStyle: TextStyle(color: grey9B9B, fontSize: 16),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 0, horizontal: 16),
                          alignLabelWithHint: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),

                    sizedBoxWT20,
                    Expanded(
                      child: Container(
                        width: width / 9.3,
                        height: height / 17,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: whiteEBEB),
                          boxShadow: [
                            //   BoxShadow(
                            //     color: whiteEBEB,
                            //     blurRadius: 4,
                            //     offset: const Offset(0, 2),
                            //   ),
                            BoxShadow(
                              color: whiteEBEB,
                              blurRadius: 6,
                              spreadRadius: -0.25,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text_Widget(
                              text: "Route 109",
                              fontSize: 14,
                              fontweight: FontWeight.w500,
                              color: grey5454,
                            ),
                            SizedBox(width: 8),
                            Icon(Icons.keyboard_arrow_down_outlined,
                                color: Colors.black, size: width / 70),
                          ],
                        ),
                      ),
                    ),
                    // SingleChildScrollView(
                    //   child: Column(
                    //     children: [
                    //       Expanded(
                    //         child: Container(
                    //           height: height / 20,
                    //           width: 300,
                    //           decoration: BoxDecoration(
                    //             borderRadius: BorderRadius.circular(12),
                    //             color: Colors.white,
                    //             border: Border.all(color: whiteEBEB),
                    //             boxShadow: [
                    //               BoxShadow(
                    //                 color: whiteEBEB,
                    //                 blurRadius: 6,
                    //                 spreadRadius: -0.25,
                    //                 offset: const Offset(0, 4),
                    //               ),
                    //             ],
                    //           ),
                    //           child: CustomAutocomplete(
                    //             showTitle: false,
                    //             title: "",
                    //             hintText: "Route 109",
                    //             hintTextWeight: FontWeight.w500,
                    //             hintTextSize: 14,
                    //             hintTextColor: black5454,
                    //             options: const [
                    //               'All',
                    //               'Route 109',
                    //             ],
                    //             onSelected: (String selection) {},
                    //             borderRadius: 12,
                    //             borderColor: whiteEBEB,
                    //           ),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),


                    sizedBoxWT20,
                    Expanded(
                      child: SizedBox(
                        width: 300,
                        // Fixed width for FromDate
                        height:height/17,
                        child: InkWell(
                          onTap: () {
                            servicePro.selectFromDate(context);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white,
                              border: Border.all(color: whiteEBEB),
                                boxShadow: [
                                      // BoxShadow(
                                      //   color: whiteEBEB,
                                      //   blurRadius: 4,
                                      //   offset: const Offset(0, 2),
                                      // ),
                                      BoxShadow(
                                        color: whiteEBEB,
                                        blurRadius: 6,
                                        spreadRadius: -0.25,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.calendar_month_outlined,
                                    color: Colors.black, size: 18),
                                SizedBox(width: 5),
                                Text(
                                  "From Date",
                                  // inventoryPro.formattedSelectedToDate,
                                  style: TextStyle(fontSize: 15),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    sizedBoxWT20,
                    Expanded(
                      child: SizedBox(
                        width: 300,
                        // Fixed width for FromDate
                        height:height/17,
                        child: InkWell(
                          onTap: () {
                            servicePro.selectToDate(context);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white,
                              border: Border.all(color: whiteEBEB),
                              boxShadow: [
                                // BoxShadow(
                                //   color: whiteEBEB,
                                //   blurRadius: 4,
                                //   offset: const Offset(0, 2),
                                // ),
                                BoxShadow(
                                  color: whiteEBEB,
                                  blurRadius: 6,
                                  spreadRadius: -0.25,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.calendar_month_outlined,
                                    color: Colors.black, size: 18),
                                SizedBox(width: 5),
                                Text(
                                  "To Date",
                                  // inventoryPro.formattedSelectedToDate,
                                  style: TextStyle(fontSize: 15),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }),
              sizedBoxHT25,
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: width / 4.25,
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
                  sizedBoxWT10,
                  Container(
                    width: width / 4.25,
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
                                  )),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
              sizedBoxHT15,
              ValueListenableBuilder<int>(
                  valueListenable: expandedIndex,
                  builder: (context, _expandedIndex, child) {
                    return MasonryGridView.count(
                      shrinkWrap: true,
                      crossAxisCount: 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      itemCount: 6,
                      itemBuilder: (context, index) {
                        bool isExpanded = _expandedIndex == index;

                        return GestureDetector(
                          onTap: () {
                            // Update the expanded index
                            expandedIndex.value = isExpanded ? -1 : index;
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: whiteEBEB),
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                            ),
                            padding: const EdgeInsets.all(8.0),
                            // height: isExpanded ? 300 : 120, // Expanded/Collapsed heights
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Five Gallon Bottle",
                                      style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.blue),
                                    ),
                                    Text(
                                      "6.5 AED / Bottle",
                                      style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.blue),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: "Facilities",
                                      fontSize: 14,
                                      fontweight: FontWeight.w600,
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          '2',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black),
                                        ),
                                        const SizedBox(width: 10),
                                        const Text(" | ",
                                            style:
                                                TextStyle(color: Colors.grey)),
                                        const SizedBox(width: 5),
                                        Text(
                                          '13 AED',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                // const SizedBox(height: 10),
                                if (isExpanded) // Show expanded content conditionally

                                  Column(
                                    children: [
                                      sizedBoxHT10,
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/images/user.png",
                                            scale: 4,
                                          ),
                                          SizedBox(
                                            width: 5,
                                          ),
                                          Text_Widget(
                                            text: "Rahman Ali",
                                            fontSize: font12,
                                            color: Colors.black,
                                          )
                                        ],
                                      ),
                                      Divider(
                                        color: Colors.grey,
                                        endIndent: 3,
                                        indent: 3,
                                        thickness: 0.5,
                                      ),
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/images/user 2.png",
                                            scale: 3,
                                          ),
                                          SizedBox(
                                            width: 5,
                                          ),
                                          Text_Widget(
                                            text: "Muhammed Irfan",
                                            fontSize: font12,
                                            color: Colors.black,
                                          )
                                        ],
                                      ),
                                      sizedBoxHT5,
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.call_outlined,
                                            size: 18,
                                          ),
                                          SizedBox(
                                            width: 5,
                                          ),
                                          Text_Widget(
                                            text: "7896755432",
                                            fontSize: font12,
                                            color: Colors.black,
                                          )
                                        ],
                                      ),
                                      sizedBoxHT5,
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/images/corporate_fare.png",
                                            scale: 3,
                                          ),
                                          SizedBox(
                                            width: 5,
                                          ),
                                          Text_Widget(
                                            text: "Shadiya building - 101 A",
                                            fontSize: font12,
                                            color: Colors.black,
                                            fontweight: wt400,
                                          )
                                        ],
                                      ),
                                      sizedBoxHT5,
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceAround,
                                            children: [
                                              Row(
                                                children: [
                                                  Image.asset(
                                                    "assets/icons/emptyGallonBottleNew.png",
                                                    scale: 8,
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Text_Widget(
                                                    text: "2",
                                                    fontSize: font12,
                                                    color: Colors.black,
                                                    fontweight: wt400,
                                                  )
                                                ],
                                              ),
                                              SizedBox(
                                                width: 4,
                                              ),
                                              Row(
                                                children: [
                                                  Image.asset(
                                                    "assets/images/iconservice.png",
                                                    scale: 4,
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Text_Widget(
                                                    text: "5",
                                                    fontSize: font12,
                                                    color: Colors.black,
                                                    fontweight: wt400,
                                                  )
                                                ],
                                              ),
                                              SizedBox(
                                                width: 4,
                                              ),
                                              Row(
                                                children: [
                                                  Image.asset(
                                                    "assets/images/bed.png",
                                                    scale: 4,
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Text_Widget(
                                                    text: "306",
                                                    fontSize: font12,
                                                    color: Colors.black,
                                                    fontweight: wt400,
                                                  )
                                                ],
                                              ),
                                              SizedBox(
                                                width: 4,
                                              ),
                                              Row(
                                                children: [
                                                  Image.asset(
                                                    "assets/images/location.png",
                                                    scale: 4,
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Text_Widget(
                                                    text: "Ajman",
                                                    fontSize: font12,
                                                    color: Colors.black,
                                                    fontweight: wt400,
                                                  )
                                                ],
                                              ),
                                              SizedBox(
                                                width: 4,
                                              ),
                                              Row(
                                                children: [
                                                  Image.asset(
                                                    "assets/images/Frame 15893.png",
                                                    scale: 4,
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Text_Widget(
                                                    text: "109",
                                                    fontSize: font12,
                                                    color: Colors.black,
                                                    fontweight: wt400,
                                                  )
                                                ],
                                              ),
                                            ],
                                          ),
                                          // sizedBoxWT50,
                                          Text_Widget(
                                            text: "05-07-2024",
                                            fontSize: font12,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                        ],
                                      ),
                                      sizedBoxHT16,
                                      Container(
                                        height: height / 19,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                              color: Colors.black, width: 0.5),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/images/export.png",
                                              scale: 3,
                                            ),
                                            SizedBox(
                                              width: 7,
                                            ),
                                            Text_Widget(
                                              text: "Agrement PDF",
                                              fontSize: 13,
                                              fontweight: wt500,
                                            )
                                          ],
                                        ),
                                      )
                                    ],
                                  ),

                                Center(
                                  child: Container(
                                    width: width / 8,
                                    margin: const EdgeInsets.only(top: 8),
                                    padding: const EdgeInsets.all(4),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      color: Colors.grey.shade300,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          isExpanded
                                              ? 'Show Less'
                                              : 'Show More',
                                          style: TextStyle(
                                              fontSize: 9,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black),
                                        ),
                                        Icon(
                                          isExpanded
                                              ? Icons.keyboard_arrow_up_outlined
                                              : Icons
                                                  .keyboard_arrow_down_outlined,
                                          size: 15,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  })
            ],
          ),
        ),
      ),
    );
  }
}

///
// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontSize.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
// import '../../../Constants/fontWeights.dart';
// import '../../../Constants/myColors.dart';
//
// class ServiceAgreements extends StatelessWidget {
//   const ServiceAgreements({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     bool isExpanded=false;
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(10),
//           child: Column(
//             children: [
//               sizedBoxHT20,
//               Row(
//                 children: [
//
//                   Container(
//                     width: width / 2.3,
//                        height: height / 17,
//
//                     decoration: BoxDecoration(
//                       color: whiteFFFF,
//                             borderRadius: BorderRadius.circular(10),
//                             border: Border.all(color: Color(0xFF9B9B9B)),
//                     ),
//                     child: TextField(
//                       decoration: InputDecoration(
//                         prefixIcon: Icon(Icons.search, color: grey9B9B, size: 20),
//                         hintText: "Search Customer ",
//                         hintStyle: TextStyle(color: grey9B9B, fontSize: 16),
//                         filled: true,
//                         fillColor: Colors.white,
//                         contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
//                         alignLabelWithHint: true,
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(30),
//                           borderSide: BorderSide.none,
//                         ),
//                       ),
//                     ),
//                   ),
//
//                   sizedBoxWT20,
//                   Expanded(
//                     child: Container(
//                       width: width / 9.3,
//                       height: height / 17,
//                       decoration: BoxDecoration(
//                         color: whiteFFFF,
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(color: Color(0xFF9B9B9B)),
//                         boxShadow: [
//                           BoxShadow(
//                             color: whiteEBEB,
//                             blurRadius: 4,
//                             offset: const Offset(0, 2),
//                           ),
//                           BoxShadow(
//                             color: whiteEBEB,
//                             blurRadius: 6,
//                             spreadRadius: -0.25,
//                             offset: const Offset(0, 4),
//                           ),
//                         ],
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         children: [
//                           Text_Widget(
//                             text: "Route 109",
//                             fontSize: width / 118,
//                             fontweight: FontWeight.w500,
//                           ),
//                           SizedBox(width: 8),
//                           Icon(Icons.keyboard_arrow_down_outlined,
//                               color: Colors.black, size: width / 70),
//                         ],
//                       ),
//                     ),
//                   ),
//                   sizedBoxWT20,
//                   Expanded(
//                     child: Container(
//                       width: width / 9.3,
//                       height: height / 17,
//                       decoration: BoxDecoration(
//                         color: whiteFFFF,
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(color: Color(0xFF9B9B9B)),
//                         boxShadow: [
//                           BoxShadow(
//                             color: whiteEBEB,
//                             blurRadius: 4,
//                             offset: const Offset(0, 2),
//                           ),
//                           BoxShadow(
//                             color: whiteEBEB,
//                             blurRadius: 6,
//                             spreadRadius: -0.25,
//                             offset: const Offset(0, 4),
//                           ),
//                         ],
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(Icons.calendar_month_outlined,
//                               color: Colors.black, size: width / 70),
//                           SizedBox(width: 8),
//                           Text_Widget(
//                             text: "From Date",
//                             fontSize: width / 118,
//                             fontweight: FontWeight.w500,
//                           )
//                         ],
//                       ),
//                     ),
//                   ),
//                   sizedBoxWT20,
//                   Expanded(
//                     child: Container(
//                       width: width / 9.3,
//                       height: height / 17,
//                       decoration: BoxDecoration(
//                         color: whiteFFFF,
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(color: Color(0xFF9B9B9B)),
//                         boxShadow: [
//                           BoxShadow(
//                             color: whiteEBEB,
//                             blurRadius: 4,
//                             offset: const Offset(0, 2),
//                           ),
//                           BoxShadow(
//                             color: whiteEBEB,
//                             blurRadius: 6,
//                             spreadRadius: -0.25,
//                             offset: const Offset(0, 4),
//                           ),
//                         ],
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(Icons.calendar_month_outlined,
//                               color: Colors.black, size: width / 70),
//                           SizedBox(width: 8),
//                           Text_Widget(
//                             text: "To Date",
//                             fontSize: width / 118,
//                             fontweight: FontWeight.w500,
//                           )
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               sizedBoxHT25,
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   Container(
//                     width: width / 4.95,
//                     padding: EdgeInsets.all(width / 91.42),
//                     decoration: BoxDecoration(
//                         color: blueDAEE,
//                         borderRadius: BorderRadius.circular(width / 128)),
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Image.asset(
//                           "assets/icons/user-group.png",
//                           width: width / 38.78,
//                           height: width / 38.78,
//                           color: blue008E,
//                         ),
//                         sizedBoxWT10,
//                         Flexible(
//                           // Added Flexible
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text("4",
//                                   overflow: TextOverflow.ellipsis,
//                                   style: GoogleFonts.inter(
//                                     color: black1111,
//                                     fontWeight: FontWeight.w600,
//                                     fontSize: width / 80,
//                                   )),
//                               Text("Customers",
//                                   overflow: TextOverflow.ellipsis,
//                                   style: GoogleFonts.inter(
//                                     color: grey5454,
//                                     fontWeight: FontWeight.w500,
//                                     fontSize: width / 142.22,
//                                   )),
//                             ],
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                   sizedBoxWT10,
//                   Container(
//                     width: width / 4.95,
//                     padding: EdgeInsets.all(width / 91.42),
//                     decoration: BoxDecoration(
//                         color: blueDAEE,
//                         borderRadius: BorderRadius.circular(width / 128)),
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Image.asset(
//                           "assets/icons/emptyGallonBottleNew.png",
//                           width: width / 38.78,
//                           height: width / 38.78,
//                           color: blue008E,
//                         ),
//                         sizedBoxWT10,
//                         Flexible(
//                           // Added Flexible
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text("8",
//                                   overflow: TextOverflow.ellipsis,
//                                   style: GoogleFonts.inter(
//                                     color: black1111,
//                                     fontWeight: FontWeight.w600,
//                                     fontSize: width / 80,
//                                   )),
//                               Text("5 Gallon Bottles",
//                                   overflow: TextOverflow.ellipsis,
//                                   style: GoogleFonts.inter(
//                                     color: grey5454,
//                                     fontWeight: FontWeight.w500,
//                                     fontSize: width / 142.22,
//                                   )),
//                             ],
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               sizedBoxHT10,
//
//               Row(
//
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Expanded(
//                     child: Column(
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.only(bottom: 8.0),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                 color: whiteEBEB,
//
//                               ),
//
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Text_Widget(
//                                           text: "Five Gallon Bottle",
//                                           fontSize: font14,
//                                           fontweight: wt500,
//                                           color: blue3F9D),
//                                       Text_Widget(
//                                           text: "6.5 AED / Bottle",
//                                           fontSize: font14,
//                                           fontweight: wt500,
//                                           color: blue3F9D),
//                                     ],
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 6),
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Text_Widget(
//                                             text: "Deposit",
//                                             fontSize: font14,
//                                             fontweight: wt600,
//                                             color: Colors.black),
//
//
//
//                                         if(isExpanded)//Display this section when expanded
//                                         Column(
//                                           children: [
//                                             Row(
//                                               children: [
//                                                 Text_Widget(
//                                                     text: '2',
//                                                     fontSize: font14,
//                                                     fontweight: wt600,
//                                                     color: Colors.black),
//                                                 SizedBox(
//                                                   width: 10,
//                                                 ),
//                                                 const Text(" | ",
//                                                     style: TextStyle(color: Colors.grey)),
//                                                 SizedBox(
//                                                   width: 5,
//                                                 ),
//                                                 Text_Widget(
//                                                     text: '13 AED',
//                                                     fontSize: font14,
//                                                     fontweight: wt600,
//                                                     color: Colors.black),
//                                               ],
//                                             ),
//
//                                             sizedBoxHT10,
//                                             Row(
//                                               children: [
//                                                 Image.asset(
//                                                   "assets/images/user.png",
//                                                   scale: 4,
//                                                 ),
//                                                 SizedBox(
//                                                   width: 5,
//                                                 ),
//                                                 Text_Widget(
//                                                   text: "Rahman Ali",
//                                                   fontSize: font12,
//                                                   color: Colors.black,
//                                                 )
//                                               ],
//                                             ),
//                                             Divider(
//                                               color: Colors.grey,
//                                               endIndent: 3,
//                                               indent: 3,
//                                               thickness: 0.5,
//                                             ),
//                                             Row(
//                                               children: [
//                                                 Image.asset(
//                                                   "assets/images/user 2.png",
//                                                   scale: 3,
//                                                 ),
//                                                 SizedBox(
//                                                   width: 5,
//                                                 ),
//                                                 Text_Widget(
//                                                   text: "Muhammed Irfan",
//                                                   fontSize: font12,
//                                                   color: Colors.black,
//                                                 )
//                                               ],
//                                             ),
//                                             sizedBoxHT5,
//                                             Row(
//                                               children: [
//                                                 Icon(
//                                                   Icons.call_outlined,
//                                                   size: 18,
//                                                 ),
//                                                 SizedBox(
//                                                   width: 5,
//                                                 ),
//                                                 Text_Widget(
//                                                   text: "7896755432",
//                                                   fontSize: font12,
//                                                   color: Colors.black,
//                                                 )
//                                               ],
//                                             ),
//                                             sizedBoxHT5,
//                                             Row(
//                                               children: [
//                                                 Image.asset(
//                                                   "assets/images/corporate_fare.png",
//                                                   scale: 3,
//                                                 ),
//                                                 SizedBox(
//                                                   width: 5,
//                                                 ),
//                                                 Text_Widget(
//                                                   text: "Shadiya building - 101 A",
//                                                   fontSize: font12,
//                                                   color: Colors.black,
//                                                   fontweight: wt400,
//                                                 )
//                                               ],
//                                             ),
//                                             sizedBoxHT5,
//                                             Row(
//                                               children: [
//                                                 Row(
//                                                   children: [
//                                                     Image.asset(
//                                                       "assets/icons/emptyGallonBottleNew.png",
//                                                       scale: 8,
//                                                     ),
//                                                     SizedBox(
//                                                       width: 5,
//                                                     ),
//                                                     Text_Widget(
//                                                       text: "2",
//                                                       fontSize: font12,
//                                                       color: Colors.black,
//                                                       fontweight: wt400,
//                                                     )
//                                                   ],
//                                                 ),
//                                                 sizedBoxWT20,
//                                                 Row(
//                                                   children: [
//                                                     Image.asset(
//                                                       "assets/images/iconservice.png",
//                                                       scale: 4,
//                                                     ),
//                                                     SizedBox(
//                                                       width: 5,
//                                                     ),
//                                                     Text_Widget(
//                                                       text: "5",
//                                                       fontSize: font12,
//                                                       color: Colors.black,
//                                                       fontweight: wt400,
//                                                     )
//                                                   ],
//                                                 ),
//                                                 sizedBoxWT20,
//                                                 Row(
//                                                   children: [
//                                                     Image.asset(
//                                                       "assets/images/bed.png",
//                                                       scale: 4,
//                                                     ),
//                                                     SizedBox(
//                                                       width: 5,
//                                                     ),
//                                                     Text_Widget(
//                                                       text: "306",
//                                                       fontSize: font12,
//                                                       color: Colors.black,
//                                                       fontweight: wt400,
//                                                     )
//                                                   ],
//                                                 ),
//                                                 sizedBoxWT20,
//                                                 Row(
//                                                   children: [
//                                                     Image.asset(
//                                                       "assets/images/location.png",
//                                                       scale: 4,
//                                                     ),
//                                                     SizedBox(
//                                                       width: 5,
//                                                     ),
//                                                     Text_Widget(
//                                                       text: "Ajman",
//                                                       fontSize: font12,
//                                                       color: Colors.black,
//                                                       fontweight: wt400,
//                                                     )
//                                                   ],
//                                                 ),
//                                                 sizedBoxWT20,
//                                                 Expanded(
//                                                   child: Row(
//                                                     children: [
//                                                       Image.asset(
//                                                         "assets/images/Frame 15893.png",
//                                                         scale: 4,
//                                                       ),
//                                                       SizedBox(
//                                                         width: 5,
//                                                       ),
//                                                       Text_Widget(
//                                                         text: "109",
//                                                         fontSize: font12,
//                                                         color: Colors.black,
//                                                         fontweight: wt400,
//                                                       )
//                                                     ],
//                                                   ),
//                                                 ),
//                                                 sizedBoxWT50,
//                                                 Expanded(
//                                                   child: Text_Widget(
//                                                     text: "05-07-2024",
//                                                     fontSize: font12,
//                                                     fontweight: wt400,
//                                                     color: black1111,
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                             sizedBoxHT16,
//                                             Container(
//                                               height: height / 19,
//                                               decoration: BoxDecoration(
//                                                 color: Colors.white,
//                                                 borderRadius: BorderRadius.circular(10),
//                                                 border: Border.all(
//                                                     color: Colors.black, width: 0.5),
//                                               ),
//                                               child: Row(
//                                                 mainAxisAlignment: MainAxisAlignment.center,
//                                                 children: [
//                                                   Image.asset(
//                                                     "assets/images/export.png",
//                                                     scale: 3,
//                                                   ),
//                                                   SizedBox(
//                                                     width: 7,
//                                                   ),
//                                                   Text_Widget(
//                                                     text: "Agrement PDF",
//                                                     fontSize: 13,
//                                                     fontweight: wt500,
//                                                   )
//                                                 ],
//                                               ),
//                                             )
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   // Expanded content
//
//
//                                   sizedBoxHT10,
//                                   GestureDetector(
//                                     onTap: () {
//                                       isExpanded=!isExpanded;
//                                     },
//                                     child: Center(
//                                       child: Container(
//                                           margin: EdgeInsets.only(top: 8),
//                                           padding: const EdgeInsets.all(4),
//                                           width: width / 1.2,
//                                           alignment: Alignment.center,
//                                           decoration: BoxDecoration(
//                                             borderRadius: BorderRadius.circular(16),
//                                             color: whitebar,
//                                           ),
//                                           child: Row(mainAxisAlignment: MainAxisAlignment.center,
//                                             children: [
//                                               Text(isExpanded ? 'Show Less' : 'Show More',),
//                                               // Text_Widget(
//                                               //   isExpanded ? 'Show Less' : 'Show More',
//                                               //   fontSize: font9,
//                                               //   color: Colors.black,
//                                               //   fontweight: wt500,
//                                               // ),
//                                               Icon(isExpanded?Icons.keyboard_arrow_up_outlined:Icons.keyboard_arrow_down_outlined,
//                                                   color: Colors.black,
//                                                 size: 16,
//                                               ),
//                                             ],
//                                           )),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//
//                         sizedBoxWT20,
//                         Padding(
//                           padding: const EdgeInsets.only(bottom: 8.0),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                 color: whiteEBEB,
//
//                               ),
//
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Text_Widget(
//                                           text: "Five Gallon Bottle",
//                                           fontSize: font14,
//                                           fontweight: wt500,
//                                           color: blue3F9D),
//                                       Text_Widget(
//                                           text: "6.5 AED / Bottle",
//                                           fontSize: font14,
//                                           fontweight: wt500,
//                                           color: blue3F9D),
//                                     ],
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 6),
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Text_Widget(
//                                             text: "Facilities",
//                                             fontSize: font14,
//                                             fontweight: wt600,
//                                             color: Colors.black),
//                                         Row(
//                                           children: [
//                                             Text_Widget(
//                                                 text: '2',
//                                                 fontSize: font14,
//                                                 fontweight: wt600,
//                                                 color: Colors.black),
//                                             SizedBox(
//                                               width: 10,
//                                             ),
//                                             const Text(" | ",
//                                                 style: TextStyle(color: Colors.grey)),
//                                             SizedBox(
//                                               width: 5,
//                                             ),
//                                             Text_Widget(
//                                                 text: '13 AED',
//                                                 fontSize: font14,
//                                                 fontweight: wt600,
//                                                 color: Colors.black),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   // Expanded content
//
//                                   sizedBoxHT10,
//                                   Center(
//                                     child: Container(
//                                         margin: EdgeInsets.only(top: 8),
//                                         padding: const EdgeInsets.all(4),
//                                         width: width / 1.2,
//                                         alignment: Alignment.center,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(16),
//                                           color: whitebar,
//                                         ),
//                                         child: Row(mainAxisAlignment: MainAxisAlignment.center,
//                                           children: [
//                                             Text_Widget(
//                                               text:
//                                               // value.isExpanded
//                                               //     ?
//                                               'Show More',
//                                               //     :
//                                               // 'Show More',
//                                               fontSize: font9,
//                                               color: Colors.black,
//                                               fontweight: wt500,
//                                             ),
//                                             Icon(Icons.keyboard_arrow_down_outlined,
//                                               color: Colors.black,
//                                               size: 16,
//                                             ),
//                                           ],
//                                         )),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//
//
//                       ],
//                     ),
//                   ),
//                   sizedBoxWT10,
//                   Expanded(
//                     child: Column(
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.only(bottom: 8.0),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                 color: whiteEBEB,
//
//                               ),
//
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Text_Widget(
//                                           text: "Five Gallon Bottle",
//                                           fontSize: font14,
//                                           fontweight: wt500,
//                                           color: blue3F9D),
//                                       Text_Widget(
//                                           text: "6.5 AED / Bottle",
//                                           fontSize: font14,
//                                           fontweight: wt500,
//                                           color: blue3F9D),
//                                     ],
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 6),
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Text_Widget(
//                                             text: "Facilities",
//                                             fontSize: font14,
//                                             fontweight: wt600,
//                                             color: Colors.black),
//                                         Row(
//                                           children: [
//                                             Text_Widget(
//                                                 text: '2',
//                                                 fontSize: font14,
//                                                 fontweight: wt600,
//                                                 color: Colors.black),
//                                             SizedBox(
//                                               width: 10,
//                                             ),
//                                             const Text(" | ",
//                                                 style: TextStyle(color: Colors.grey)),
//                                             SizedBox(
//                                               width: 5,
//                                             ),
//                                             Text_Widget(
//                                                 text: '13 AED',
//                                                 fontSize: font14,
//                                                 fontweight: wt600,
//                                                 color: Colors.black),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   // Expanded content
//
//                                   sizedBoxHT10,
//                                   Center(
//                                     child: Container(
//                                         margin: EdgeInsets.only(top: 8),
//                                         padding: const EdgeInsets.all(4),
//                                         width: width / 1.2,
//                                         alignment: Alignment.center,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(16),
//                                           color: whitebar,
//                                         ),
//                                         child: Text_Widget(
//                                           text:
//                                           // value.isExpanded
//                                           //     ?
//                                               'Show Less',
//                                           //     :
//                                           // 'Show More',
//                                           fontSize: font9,
//                                           color: Colors.black,
//                                           fontweight: wt500,
//                                         )
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                         sizedBoxWT20,
//                         Padding(
//                           padding: const EdgeInsets.only(bottom: 8.0),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                 color: whiteEBEB,
//
//                               ),
//
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Text_Widget(
//                                           text: "Five Gallon Bottle",
//                                           fontSize: font14,
//                                           fontweight: wt500,
//                                           color: blue3F9D),
//                                       Text_Widget(
//                                           text: "6.5 AED / Bottle",
//                                           fontSize: font14,
//                                           fontweight: wt500,
//                                           color: blue3F9D),
//                                     ],
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 6),
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Text_Widget(
//                                             text: "Facilities",
//                                             fontSize: font14,
//                                             fontweight: wt600,
//                                             color: Colors.black),
//                                         Row(
//                                           children: [
//                                             Text_Widget(
//                                                 text: '2',
//                                                 fontSize: font14,
//                                                 fontweight: wt600,
//                                                 color: Colors.black),
//                                             SizedBox(
//                                               width: 10,
//                                             ),
//                                             const Text(" | ",
//                                                 style: TextStyle(color: Colors.grey)),
//                                             SizedBox(
//                                               width: 5,
//                                             ),
//                                             Text_Widget(
//                                                 text: '13 AED',
//                                                 fontSize: font14,
//                                                 fontweight: wt600,
//                                                 color: Colors.black),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   // Expanded content
//
//                                   sizedBoxHT10,
//                                   Center(
//                                     child: Container(
//                                         margin: EdgeInsets.only(top: 8),
//                                         padding: const EdgeInsets.all(4),
//                                         width: width / 1.2,
//                                         alignment: Alignment.center,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(16),
//                                           color: whitebar,
//                                         ),
//                                         child: Text_Widget(
//                                           text:
//                                           // value.isExpanded
//                                           //     ?
//                                               'Show Less',
//                                           //     :
//                                           // 'Show More',
//                                           fontSize: font9,
//                                           color: Colors.black,
//                                           fontweight: wt500,
//                                         )),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//
//               Row(
//
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Expanded(
//                     child: Column(
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.only(bottom: 8.0),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                 color: whiteEBEB,
//
//                               ),
//
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Text_Widget(
//                                           text: "Five Gallon Bottle",
//                                           fontSize: font14,
//                                           fontweight: wt500,
//                                           color: blue3F9D),
//                                       Text_Widget(
//                                           text: "6.5 AED / Bottle",
//                                           fontSize: font14,
//                                           fontweight: wt500,
//                                           color: blue3F9D),
//                                     ],
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 6),
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Text_Widget(
//                                             text: "Deposit",
//                                             fontSize: font14,
//                                             fontweight: wt600,
//                                             color: Colors.black),
//                                         Row(
//                                           children: [
//                                             Text_Widget(
//                                                 text: '2',
//                                                 fontSize: font14,
//                                                 fontweight: wt600,
//                                                 color: Colors.black),
//                                             SizedBox(
//                                               width: 10,
//                                             ),
//                                             const Text(" | ",
//                                                 style: TextStyle(color: Colors.grey)),
//                                             SizedBox(
//                                               width: 5,
//                                             ),
//                                             Text_Widget(
//                                                 text: '13 AED',
//                                                 fontSize: font14,
//                                                 fontweight: wt600,
//                                                 color: Colors.black),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   // Expanded content
//
//                                     Column(
//                                       children: [
//                                         sizedBoxHT10,
//                                         Row(
//                                           children: [
//                                             Image.asset(
//                                               "assets/images/user.png",
//                                               scale: 4,
//                                             ),
//                                             SizedBox(
//                                               width: 5,
//                                             ),
//                                             Text_Widget(
//                                               text: "Rahman Ali",
//                                               fontSize: font12,
//                                               color: Colors.black,
//                                             )
//                                           ],
//                                         ),
//                                         Divider(
//                                           color: Colors.grey,
//                                           endIndent: 3,
//                                           indent: 3,
//                                           thickness: 0.5,
//                                         ),
//                                         Row(
//                                           children: [
//                                             Image.asset(
//                                               "assets/images/user 2.png",
//                                               scale: 3,
//                                             ),
//                                             SizedBox(
//                                               width: 5,
//                                             ),
//                                             Text_Widget(
//                                               text: "Muhammed Irfan",
//                                               fontSize: font12,
//                                               color: Colors.black,
//                                             )
//                                           ],
//                                         ),
//                                         sizedBoxHT5,
//                                         Row(
//                                           children: [
//                                             Icon(
//                                               Icons.call_outlined,
//                                               size: 18,
//                                             ),
//                                             SizedBox(
//                                               width: 5,
//                                             ),
//                                             Text_Widget(
//                                               text: "7896755432",
//                                               fontSize: font12,
//                                               color: Colors.black,
//                                             )
//                                           ],
//                                         ),
//                                         sizedBoxHT5,
//                                         Row(
//                                           children: [
//                                             Image.asset(
//                                               "assets/images/corporate_fare.png",
//                                               scale: 3,
//                                             ),
//                                             SizedBox(
//                                               width: 5,
//                                             ),
//                                             Text_Widget(
//                                               text: "Shadiya building - 101 A",
//                                               fontSize: font12,
//                                               color: Colors.black,
//                                               fontweight: wt400,
//                                             )
//                                           ],
//                                         ),
//                                         sizedBoxHT5,
//                                         Row(
//                                           children: [
//                                             Row(
//                                               children: [
//                                                 Image.asset(
//                                                   "assets/icons/emptyGallonBottleNew.png",
//                                                   scale: 8,
//                                                 ),
//                                                 SizedBox(
//                                                   width: 5,
//                                                 ),
//                                                 Text_Widget(
//                                                   text: "2",
//                                                   fontSize: font12,
//                                                   color: Colors.black,
//                                                   fontweight: wt400,
//                                                 )
//                                               ],
//                                             ),
//                                             sizedBoxWT20,
//                                             Row(
//                                               children: [
//                                                 Image.asset(
//                                                   "assets/images/iconservice.png",
//                                                   scale: 4,
//                                                 ),
//                                                 SizedBox(
//                                                   width: 5,
//                                                 ),
//                                                 Text_Widget(
//                                                   text: "5",
//                                                   fontSize: font12,
//                                                   color: Colors.black,
//                                                   fontweight: wt400,
//                                                 )
//                                               ],
//                                             ),
//                                             sizedBoxWT20,
//                                             Row(
//                                               children: [
//                                                 Image.asset(
//                                                   "assets/images/bed.png",
//                                                   scale: 4,
//                                                 ),
//                                                 SizedBox(
//                                                   width: 5,
//                                                 ),
//                                                 Text_Widget(
//                                                   text: "306",
//                                                   fontSize: font12,
//                                                   color: Colors.black,
//                                                   fontweight: wt400,
//                                                 )
//                                               ],
//                                             ),
//                                            sizedBoxWT20,
//                                             Row(
//                                               children: [
//                                                 Image.asset(
//                                                   "assets/images/location.png",
//                                                   scale: 4,
//                                                 ),
//                                                 SizedBox(
//                                                   width: 5,
//                                                 ),
//                                                 Text_Widget(
//                                                   text: "Ajman",
//                                                   fontSize: font12,
//                                                   color: Colors.black,
//                                                   fontweight: wt400,
//                                                 )
//                                               ],
//                                             ),
//                                             sizedBoxWT20,
//                                             Expanded(
//                                               child: Row(
//                                                 children: [
//                                                   Image.asset(
//                                                     "assets/images/Frame 15893.png",
//                                                     scale: 4,
//                                                   ),
//                                                   SizedBox(
//                                                     width: 5,
//                                                   ),
//                                                   Text_Widget(
//                                                     text: "109",
//                                                     fontSize: font12,
//                                                     color: Colors.black,
//                                                     fontweight: wt400,
//                                                   )
//                                                 ],
//                                               ),
//                                             ),
//                                             sizedBoxWT50,
//                                             Expanded(
//                                               child: Text_Widget(
//                                                 text: "05-07-2024",
//                                                 fontSize: font12,
//                                                 fontweight: wt400,
//                                                 color: black1111,
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                         sizedBoxHT16,
//                                         Container(
//                                           height: height / 19,
//                                           decoration: BoxDecoration(
//                                             color: Colors.white,
//                                             borderRadius: BorderRadius.circular(10),
//                                             border: Border.all(
//                                                 color: Colors.black, width: 0.5),
//                                           ),
//                                           child: Row(
//                                             mainAxisAlignment: MainAxisAlignment.center,
//                                             children: [
//                                               Image.asset(
//                                                 "assets/images/export.png",
//                                                 scale: 3,
//                                               ),
//                                               SizedBox(
//                                                 width: 7,
//                                               ),
//                                               Text_Widget(
//                                                 text: "Agrement PDF",
//                                                 fontSize: 13,
//                                                 fontweight: wt500,
//                                               )
//                                             ],
//                                           ),
//                                         )
//                                       ],
//                                     ),
//                                   sizedBoxHT10,
//                                   Center(
//                                     child: Container(
//                                         margin: EdgeInsets.only(top: 8),
//                                         padding: const EdgeInsets.all(4),
//                                         width: width / 1.2,
//                                         alignment: Alignment.center,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(16),
//                                           color: whitebar,
//                                         ),
//                                         child: Row(mainAxisAlignment: MainAxisAlignment.center,
//                                           children: [
//                                             Text_Widget(
//                                               text:
//                                               // value.isExpanded
//                                               //     ?
//                                                   'Show Less',
//                                               //     :
//                                               // 'Show More',
//                                               fontSize: font9,
//                                               color: Colors.black,
//                                               fontweight: wt500,
//                                             ),
//                                             Icon(Icons.keyboard_arrow_down_outlined,
//                                                 color: Colors.black,
//                                               size: 16,
//                                             ),
//                                           ],
//                                         )),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                         sizedBoxWT20,
//                         Padding(
//                           padding: const EdgeInsets.only(bottom: 8.0),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                 color: whiteEBEB,
//
//                               ),
//
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Text_Widget(
//                                           text: "Five Gallon Bottle",
//                                           fontSize: font14,
//                                           fontweight: wt500,
//                                           color: blue3F9D),
//                                       Text_Widget(
//                                           text: "6.5 AED / Bottle",
//                                           fontSize: font14,
//                                           fontweight: wt500,
//                                           color: blue3F9D),
//                                     ],
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 6),
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Text_Widget(
//                                             text: "Facilities",
//                                             fontSize: font14,
//                                             fontweight: wt600,
//                                             color: Colors.black),
//                                         Row(
//                                           children: [
//                                             Text_Widget(
//                                                 text: '2',
//                                                 fontSize: font14,
//                                                 fontweight: wt600,
//                                                 color: Colors.black),
//                                             SizedBox(
//                                               width: 10,
//                                             ),
//                                             const Text(" | ",
//                                                 style: TextStyle(color: Colors.grey)),
//                                             SizedBox(
//                                               width: 5,
//                                             ),
//                                             Text_Widget(
//                                                 text: '13 AED',
//                                                 fontSize: font14,
//                                                 fontweight: wt600,
//                                                 color: Colors.black),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   // Expanded content
//
//                                   sizedBoxHT10,
//                                   Center(
//                                     child: Container(
//                                         margin: EdgeInsets.only(top: 8),
//                                         padding: const EdgeInsets.all(4),
//                                         width: width / 1.2,
//                                         alignment: Alignment.center,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(16),
//                                           color: whitebar,
//                                         ),
//                                         child: Row(mainAxisAlignment: MainAxisAlignment.center,
//                                           children: [
//                                             Text_Widget(
//                                               text:
//                                               // value.isExpanded
//                                               //     ?
//                                               'Show More',
//                                               //     :
//                                               // 'Show More',
//                                               fontSize: font9,
//                                               color: Colors.black,
//                                               fontweight: wt500,
//                                             ),
//                                             Icon(Icons.keyboard_arrow_down_outlined,
//                                               color: Colors.black,
//                                               size: 16,
//                                             ),
//                                           ],
//                                         )),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//
//
//                       ],
//                     ),
//                   ),
//                   sizedBoxWT10,
//                   Expanded(
//                     child: Column(
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.only(bottom: 8.0),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                 color: whiteEBEB,
//
//                               ),
//
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Text_Widget(
//                                           text: "Five Gallon Bottle",
//                                           fontSize: font14,
//                                           fontweight: wt500,
//                                           color: blue3F9D),
//                                       Text_Widget(
//                                           text: "6.5 AED / Bottle",
//                                           fontSize: font14,
//                                           fontweight: wt500,
//                                           color: blue3F9D),
//                                     ],
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 6),
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Text_Widget(
//                                             text: "Facilities",
//                                             fontSize: font14,
//                                             fontweight: wt600,
//                                             color: Colors.black),
//                                         Row(
//                                           children: [
//                                             Text_Widget(
//                                                 text: '2',
//                                                 fontSize: font14,
//                                                 fontweight: wt600,
//                                                 color: Colors.black),
//                                             SizedBox(
//                                               width: 10,
//                                             ),
//                                             const Text(" | ",
//                                                 style: TextStyle(color: Colors.grey)),
//                                             SizedBox(
//                                               width: 5,
//                                             ),
//                                             Text_Widget(
//                                                 text: '13 AED',
//                                                 fontSize: font14,
//                                                 fontweight: wt600,
//                                                 color: Colors.black),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   // Expanded content
//
//                                   sizedBoxHT10,
//                                   Center(
//                                     child: Container(
//                                         margin: EdgeInsets.only(top: 8),
//                                         padding: const EdgeInsets.all(4),
//                                         width: width / 1.2,
//                                         alignment: Alignment.center,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(16),
//                                           color: whitebar,
//                                         ),
//                                         child: Text_Widget(
//                                           text:
//                                           // value.isExpanded
//                                           //     ?
//                                               'Show Less',
//                                           //     :
//                                           // 'Show More',
//                                           fontSize: font9,
//                                           color: Colors.black,
//                                           fontweight: wt500,
//                                         )
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                         sizedBoxWT20,
//                         Padding(
//                           padding: const EdgeInsets.only(bottom: 8.0),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                 color: whiteEBEB,
//
//                               ),
//
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Text_Widget(
//                                           text: "Five Gallon Bottle",
//                                           fontSize: font14,
//                                           fontweight: wt500,
//                                           color: blue3F9D),
//                                       Text_Widget(
//                                           text: "6.5 AED / Bottle",
//                                           fontSize: font14,
//                                           fontweight: wt500,
//                                           color: blue3F9D),
//                                     ],
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 6),
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Text_Widget(
//                                             text: "Facilities",
//                                             fontSize: font14,
//                                             fontweight: wt600,
//                                             color: Colors.black),
//                                         Row(
//                                           children: [
//                                             Text_Widget(
//                                                 text: '2',
//                                                 fontSize: font14,
//                                                 fontweight: wt600,
//                                                 color: Colors.black),
//                                             SizedBox(
//                                               width: 10,
//                                             ),
//                                             const Text(" | ",
//                                                 style: TextStyle(color: Colors.grey)),
//                                             SizedBox(
//                                               width: 5,
//                                             ),
//                                             Text_Widget(
//                                                 text: '13 AED',
//                                                 fontSize: font14,
//                                                 fontweight: wt600,
//                                                 color: Colors.black),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   // Expanded content
//
//                                   sizedBoxHT10,
//                                   Center(
//                                     child: Container(
//                                         margin: EdgeInsets.only(top: 8),
//                                         padding: const EdgeInsets.all(4),
//                                         width: width / 1.2,
//                                         alignment: Alignment.center,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(16),
//                                           color: whitebar,
//                                         ),
//                                         child: Text_Widget(
//                                           text:
//                                           // value.isExpanded
//                                           //     ?
//                                               'Show Less',
//                                           //     :
//                                           // 'Show More',
//                                           fontSize: font9,
//                                           color: Colors.black,
//                                           fontweight: wt500,
//                                         )),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//
//               GridView.builder(
//                 itemCount: 2,
//                 physics: ScrollPhysics(),
//                 shrinkWrap: true,
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                   crossAxisSpacing: 50,
//                   childAspectRatio: 10
//                 ),
//                 itemBuilder: (context, index) {
//                   return Padding(
//                     padding: const EdgeInsets.only(bottom: 8.0),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         border: Border.all(
//                           color: whiteEBEB,
//
//                         ),
//
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text_Widget(
//                                     text: "Five Gallon Bottle",
//                                     fontSize: font14,
//                                     fontweight: wt500,
//                                     color: blue3F9D),
//                                 Text_Widget(
//                                     text: "6.5 AED / Bottle",
//                                     fontSize: font14,
//                                     fontweight: wt500,
//                                     color: blue3F9D),
//                               ],
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.only(top: 6),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text_Widget(
//                                       text: "Facilities",
//                                       fontSize: font14,
//                                       fontweight: wt600,
//                                       color: Colors.black),
//                                   Row(
//                                     children: [
//                                       Text_Widget(
//                                           text: '2',
//                                           fontSize: font14,
//                                           fontweight: wt600,
//                                           color: Colors.black),
//                                       SizedBox(
//                                         width: 10,
//                                       ),
//                                       const Text(" | ",
//                                           style: TextStyle(color: Colors.grey)),
//                                       SizedBox(
//                                         width: 5,
//                                       ),
//                                       Text_Widget(
//                                           text: '13 AED',
//                                           fontSize: font14,
//                                           fontweight: wt600,
//                                           color: Colors.black),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             // Expanded content
//
//                             sizedBoxHT10,
//                             Center(
//                               child: Container(
//                                   margin: EdgeInsets.only(top: 8),
//                                   padding: const EdgeInsets.all(4),
//                                   width: width / 1.2,
//                                   alignment: Alignment.center,
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(16),
//                                     color: whitebar,
//                                   ),
//                                   child: Text_Widget(
//                                     text:
//                                     // value.isExpanded
//                                     //     ?
//                                     'Show Less',
//                                     //     :
//                                     // 'Show More',
//                                     fontSize: font9,
//                                     color: Colors.black,
//                                     fontweight: wt500,
//                                   )),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
