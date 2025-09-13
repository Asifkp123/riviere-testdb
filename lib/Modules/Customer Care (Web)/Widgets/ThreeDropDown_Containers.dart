import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../Controllers/CustomerCareWebMainProvider.dart';

class ThreeDropDown_Containers extends StatefulWidget {
  const ThreeDropDown_Containers({super.key});

  @override
  State<ThreeDropDown_Containers> createState() =>
      _ThreeDropDown_ContainersState();
}

class _ThreeDropDown_ContainersState extends State<ThreeDropDown_Containers> {
  bool _isDropdownVisible = false;

  void _toggleDropdown() {
    setState(() {
      _isDropdownVisible = !_isDropdownVisible;
    });
  }

  bool _isDropdownVisible1 = false;

  void _toggleDropdown1() {
    setState(() {
      _isDropdownVisible1 = !_isDropdownVisible1;
    });
  }

  bool _isDropdownVisible2 = false;

  void _toggleDropdown2() {
    setState(() {
      _isDropdownVisible2 = !_isDropdownVisible2;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [

        InkWell(
          onTap: _toggleDropdown1,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            // height: height / 14,
            width: width / 1.95,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.offline_bolt_sharp,
                          color: blue3F9D,
                        ),
                        sizedBoxWT5,
                        Text_Widget(
                          text: "Offers",
                          fontSize: font12,
                          fontweight: wt600,
                        )
                      ],
                    ),
                    CircleAvatar(
                      backgroundColor: blueF3FF,
                      radius: 12,
                      child: Icon(
                        Icons.keyboard_arrow_down,
                        color: blue3F9D,
                        size: 18,
                      ),
                    )
                  ],
                ),
                if (_isDropdownVisible1)
                  Consumer<CustomerCareWebMainProvider>(
                    builder: (context, provider, child) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: CarouselSlider(
                          options: CarouselOptions(
                            autoPlay: true,
                            aspectRatio: 3,
                            enlargeCenterPage: true,
                            viewportFraction: 0.4,
                          ),
                          items: provider.offerslList.map((offer) {
                            return Image.network(
                              "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${offer.offerImage}",
                              scale: 5,
                            );
                          }).toList(),
                        ),
                      );
                    },
                  ),

                ///addd som/////////////
              ],
            ),
          ),
        ),
        sizedBoxHT25,
        InkWell(
          onTap: _toggleDropdown2,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            // height: height / 14,
            width: width / 1.95,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.water_drop,
                          color: blue3F9D,
                        ),
                        sizedBoxWT5,
                        // _sectionHeader('Loading'),
                        Text_Widget(
                          text: "Water Combinations",
                          fontSize: font12,
                          fontweight: wt600,
                        )
                      ],
                    ),
                    CircleAvatar(
                      backgroundColor: blueF3FF,
                      radius: 12,
                      child: Icon(
                        Icons.keyboard_arrow_down,
                        color: blue3F9D,
                        size: 18,
                      ),
                    )
                  ],
                ),
                if (_isDropdownVisible2)
                  Column(
                    children: [
                      sizedBoxHT25,
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text_Widget(
                                      text: "Sodium",
                                      fontSize: font12,
                                      fontweight: wt700,
                                      color: black1111,
                                    ),
                                    sizedBoxWT3,
                                    Text_Widget(
                                      text: "Na",
                                      fontSize: font12,
                                      fontweight: wt400,
                                      color: blue8ED0,
                                    ),
                                  ],
                                ),
                                Text_Widget(
                                  text: "5mg/L",
                                  fontSize: font12,
                                  fontweight: wt700,
                                  color: black1111,
                                ),
                                Text_Widget(
                                  text:
                                      "Necessary for regulation of movements.",
                                  fontSize: font12,
                                  fontweight: wt400,
                                  color: grey5454,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      sizedBoxHT20,
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text_Widget(
                                      text: "Chloride",
                                      fontSize: font12,
                                      fontweight: wt700,
                                      color: black1111,
                                    ),
                                    sizedBoxWT3,
                                    Text_Widget(
                                      text: "Cl",
                                      fontSize: font12,
                                      fontweight: wt400,
                                      color: blue8ED0,
                                    ),
                                  ],
                                ),
                                Text_Widget(
                                  text: "45mg/L",
                                  fontSize: font12,
                                  fontweight: wt700,
                                  color: black1111,
                                ),
                                Text_Widget(
                                  text:
                                      "Promoting proper digestion as well effective regulation of\nstomach and intestinal acids.",
                                  fontSize: font12,
                                  fontweight: wt400,
                                  color: grey5454,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      sizedBoxHT20,
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text_Widget(
                                      text: "Calcium",
                                      fontSize: font12,
                                      fontweight: wt700,
                                      color: black1111,
                                    ),
                                    sizedBoxWT3,
                                    Text_Widget(
                                      text: "Ca",
                                      fontSize: font12,
                                      fontweight: wt400,
                                      color: blue8ED0,
                                    ),
                                  ],
                                ),
                                Text_Widget(
                                  text: "22mg/L",
                                  fontSize: font12,
                                  fontweight: wt700,
                                  color: black1111,
                                ),
                                Text_Widget(
                                  text:
                                      "Essential for bone development healthy teeth & Prevention of osteoporosis.\nBeneficial for proper nerve and muscular impulse helps in control stress.",
                                  fontSize: font12,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      sizedBoxHT20,
                      Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text_Widget(
                                      text: "Magnesium",
                                      fontSize: font12,
                                      fontweight: wt700,
                                      color: black1111,
                                    ),
                                    sizedBoxWT3,
                                    Text_Widget(
                                      text: "Mg",
                                      fontSize: font12,
                                      fontweight: wt400,
                                      color: blue8ED0,
                                    ),
                                  ],
                                ),
                                Text_Widget(
                                  text: "6mg/L",
                                  fontSize: font12,
                                  fontweight: wt700,
                                  color: black1111,
                                ),
                                Text_Widget(
                                  text:
                                      "Riviere is rich in magnesium, which is essential for our health.",
                                  fontSize: font12,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      sizedBoxHT20,
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      //   children: [
                          Container(
                            height: height / 23,
                            width: width / 5.7,
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(
                                color: black0000.withAlpha(20),
                              ),
                            ),
                            child: Center(
                                child: Text_Widget(
                              text:_isDropdownVisible2 ? "View Less" : "View More",
                              fontSize: font11,
                              fontweight: wt600,
                              color: blue3F9D,
                            )),
                          ),
                          // Container(
                          //   height: height / 23,
                          //   width: width / 5.7,
                          //   decoration: BoxDecoration(
                          //     color: blue3F9D,
                          //     borderRadius: BorderRadius.circular(25),
                          //   ),
                          //   child: Center(
                          //       child: Text_Widget(
                          //     text: "Add New Information  +",
                          //     fontSize: font11,
                          //     fontweight: wt600,
                          //     color: whiteFFFF,
                          //   )),
                          // ),
                      //   ],
                      // ),
                    ],
                  ),
              ],
            ),
          ),
        ),
        // sizedBoxHT25,
        // InkWell(
        //   onTap: _toggleDropdown,
        //   child: Container(
        //     padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        //     // height: height / 14,
        //     width: width / 1.95,
        //     decoration: BoxDecoration(
        //       color: whiteFFFF,
        //       borderRadius: BorderRadius.circular(20),
        //     ),
        //     child: Column(
        //       children: [
        //         Row(
        //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //           children: [
        //             Row(
        //               children: [
        //                 Icon(
        //                   Icons.info_rounded,
        //                   color: blue3F9D,
        //                 ),
        //                 sizedBoxWT5,
        //                 Text_Widget(
        //                   text: "Inforlsdmgn;ldkfmngmation",
        //                   fontSize: font12,
        //                   fontweight: wt600,
        //                 ),
        //               ],
        //             ),
        //             CircleAvatar(
        //               backgroundColor: blueF3FF,
        //               radius: 12,
        //               child: Icon(
        //                 _isDropdownVisible
        //                     ? Icons.keyboard_arrow_up
        //                     : Icons.keyboard_arrow_down,
        //                 color: blue3F9D,
        //                 size: 18,
        //               ),
        //             )
        //           ],
        //         ),
        //         if (_isDropdownVisible)
        //           Column(
        //             children: [
        //               sizedBoxHT25,
        //               Padding(
        //                 padding: const EdgeInsets.only(left: 25),
        //                 child: Row(
        //                   children: [
        //                     Column(
        //                       crossAxisAlignment: CrossAxisAlignment.start,
        //                       children: [
        //                         Text_Widget(
        //                           text: "Emergency Repairs",
        //                           fontSize: font12,
        //                           fontweight: wt700,
        //                           color: black1111,
        //                         ),
        //                         Text_Widget(
        //                           text: "Power outages affecting water systems",
        //                           fontSize: font12,
        //                           fontweight: wt400,
        //                           color: black1111,
        //                         ),
        //                         Text_Widget(
        //                           text: "06-07-2024  04:37 PM",
        //                           fontSize: font10,
        //                           fontweight: wt400,
        //                           color: grey5454,
        //                         ),
        //                       ],
        //                     ),
        //                   ],
        //                 ),
        //               ),
        //               sizedBoxHT20,
        //               Padding(
        //                 padding: const EdgeInsets.only(left: 25),
        //                 child: Row(
        //                   children: [
        //                     Column(
        //                       crossAxisAlignment: CrossAxisAlignment.start,
        //                       children: [
        //                         Text_Widget(
        //                           text: "Water Quality Assurance",
        //                           fontSize: font12,
        //                           fontweight: wt700,
        //                           color: black1111,
        //                         ),
        //                         Text_Widget(
        //                           text:
        //                           "Flushing systems and maintaining treatment facilities \nto ensure safe drinking water.",
        //                           fontSize: font12,
        //                           fontweight: wt400,
        //                           color: black1111,
        //                         ),
        //                         Text_Widget(
        //                           text: "06-07-2024  04:37 PM",
        //                           fontSize: font10,
        //                           fontweight: wt400,
        //                           color: grey5454,
        //                         ),
        //                       ],
        //                     ),
        //                   ],
        //                 ),
        //               ),
        //               sizedBoxHT20,
        //               Padding(
        //                 padding: const EdgeInsets.only(left: 25),
        //                 child: Row(
        //                   children: [
        //                     Column(
        //                       crossAxisAlignment: CrossAxisAlignment.start,
        //                       children: [
        //                         Text_Widget(
        //                           text: "System Upgrades",
        //                           fontSize: font12,
        //                           fontweight: wt700,
        //                           color: black1111,
        //                         ),
        //                         Text_Widget(
        //                           text:
        //                           "Enhancing our network with newer technology and expanded capacity.",
        //                           fontSize: font12,
        //                           fontweight: wt400,
        //                           color: black1111,
        //                         ),
        //                         Text_Widget(
        //                           text: "06-07-2024  04:37 PM",
        //                           fontSize: font10,
        //                           fontweight: wt400,
        //                           color: grey5454,
        //                         ),
        //                       ],
        //                     ),
        //                   ],
        //                 ),
        //               ),
        //               sizedBoxHT20,
        //               Row(
        //                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        //                 children: [
        //                   Container(
        //                     height: height / 23,
        //                     width: width / 5.7,
        //                     decoration: BoxDecoration(
        //                       color: whiteFFFF,
        //                       borderRadius: BorderRadius.circular(25),
        //                       border: Border.all(
        //                         color: black0000.withAlpha(20),
        //                       ),
        //                     ),
        //                     child: Center(
        //                         child: Text_Widget(
        //                           text: "View More",
        //                           fontSize: font11,
        //                           fontweight: wt600,
        //                           color: blue3F9D,
        //                         )),
        //                   ),
        //                   // Container(
        //                   //   height: height / 23,
        //                   //   width: width / 5.7,
        //                   //   decoration: BoxDecoration(
        //                   //     color: blue3F9D,
        //                   //     borderRadius: BorderRadius.circular(25),
        //                   //   ),
        //                   //   child: Center(
        //                   //       child: Text_Widget(
        //                   //     text: "Add New Information  +",
        //                   //     fontSize: font11,
        //                   //     fontweight: wt600,
        //                   //     color: whiteFFFF,
        //                   //   )),
        //                   // ),
        //                 ],
        //               ),
        //             ],
        //           ),
        //       ],
        //     ),
        //   ),
        // ),

      ],
    );
  }
}
