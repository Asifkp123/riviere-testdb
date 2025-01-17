import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/containerWidgets/circular_indicator_widget.dart';

class HorizontalGraphSection extends StatelessWidget {
  HorizontalGraphSection({super.key});
  List<String> productType = [
    'Building',
    'Customers',
    'Bottles',
    'Phone Orders',
    'PetBottles'
  ];
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final mainPro = Provider.of<MainProvider>(context);
    final provider = Provider.of<DashboardScreenControllerForGM>(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 13),
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
            onTap: () => provider.showRouteDetailScreen(),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              width: 484,
              height: 389,
              decoration: BoxDecoration(
                color: blue3F9D,
                image: const DecorationImage(
                  image: AssetImage("assets/images/sales_percentage_bg.png"),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "Today's \n",
                              style: GoogleFonts.inter(
                                color: whiteFFFF,
                                fontWeight: FontWeight.w400,
                                fontSize: 17,
                              ),
                            ),
                            TextSpan(
                              text: "Deliveries",
                              style: GoogleFonts.inter(
                                color: whiteFFFF,
                                fontWeight: FontWeight.w700,
                                fontSize: 17,
                              ),
                            ),
                          ],
                        ),
                      ),
                      RichText(
                        textAlign: TextAlign.end,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "16/11/2024\n",
                              style: GoogleFonts.inter(
                                color: whiteFFFF,
                                fontWeight: FontWeight.w400,
                                fontSize: 17,
                              ),
                            ),
                            TextSpan(
                              text: "Tuesday",
                              style: GoogleFonts.inter(
                                color: whiteFFFF,
                                fontWeight: FontWeight.w700,
                                fontSize: 17,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  sizedBoxHT15,
                  SizedBox(
                    height: 150,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CustomPaint(
                          size: const Size(290, 290),
                          painter: GaugePainter(mainPro.currentPercent),
                        ),
                        Positioned(
                          bottom: 4,
                          child: Text(
                            "${mainPro.currentPercent.toStringAsFixed(0)}%",
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 42,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 5),
                  SizedBox(
                    width: 340,
                    child: const Divider(
                      color: whiteF7F7,
                      height: 1,
                    ),
                  ),
                  const SizedBox(height: 35),

                  // Stats Row
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Total Column
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(width: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "Total",
                                    style: GoogleFonts.inter(
                                      color: greyDEDEDE,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        "assets/images/user-group.png",
                                        scale: 3.5,
                                      ),
                                      Text(
                                        "430",
                                        style: GoogleFonts.inter(
                                          color: whiteFFFF,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 25,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        "assets/images/water-gallon.png",
                                        scale: 3.5,
                                      ),
                                      Text(
                                        " 2250",
                                        style: GoogleFonts.inter(
                                          color: whiteFFFF,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 18,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Completed Column
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                "Completed",
                                style: GoogleFonts.inter(
                                  color: greyDEDEDE,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                "130",
                                style: GoogleFonts.inter(
                                  color: whiteFFFF,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 25,
                                ),
                              ),
                              Text(
                                "200",
                                style: GoogleFonts.inter(
                                  color: whiteFFFF,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 18,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Pending Column
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                "Pending",
                                style: GoogleFonts.inter(
                                  color: greyDEDEDE,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                "300",
                                style: GoogleFonts.inter(
                                  color: whiteFFFF,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 25,
                                ),
                              ),
                              Text(
                                "2050",
                                style: GoogleFonts.inter(
                                  color: whiteFFFF,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 18,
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
          SizedBox(
            width: 20,
          ),
          Expanded(
            child: Container(
              width: 400,
              // color: Colors.red,
              color: Colors.transparent,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Today's Overview",
                      style: GoogleFonts.inter(
                        color: black1111,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      )),
                  SizedBox(
                    height: 12,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 12,
                              width: 12,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: blueDBF3,
                                  border: Border.all(
                                      color: black0000.withOpacity(0.04),
                                      width: 1)),
                            ),
                            const SizedBox(
                              width: 3,
                            ),
                            Text("Total",
                                style: GoogleFonts.inter(
                                  color: grey5454,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                ))
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      SizedBox(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 12,
                              width: 12,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: green34C7,
                              ),
                            ),
                            const SizedBox(
                              width: 3,
                            ),
                            Text("Delivered",
                                style: GoogleFonts.inter(
                                  color: grey5454,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                ))
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      SizedBox(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 12,
                              width: 12,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: blue32AD,
                              ),
                            ),
                            const SizedBox(
                              width: 3,
                            ),
                            Text("Pending",
                                style: GoogleFonts.inter(
                                  color: grey5454,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                ))
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      SizedBox(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 12,
                              width: 12,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.red[400],
                              ),
                            ),
                            const SizedBox(
                              width: 3,
                            ),
                            Text("Cancelled",
                                style: GoogleFonts.inter(
                                  color: grey5454,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                ))
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Consumer<MainProvider>(
                    builder: (context, provider, _) {
                      return SizedBox(
                        child: ListView.separated(
                          separatorBuilder: (BuildContext context, int index) {
                            return const SizedBox(
                              height: 10,
                            );
                          },
                          itemCount: provider.progressBars.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: EdgeInsets
                              .zero, // Add this to remove default padding
                          itemBuilder: (context, index) {
                            final progressBarItem =
                                provider.progressBars[index];
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: width,
                                  height: 60,
                                  // padding:
                                  //     const EdgeInsets
                                  //         .symmetric(
                                  //         horizontal: 8,
                                  //         vertical: 10),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6),
                                      // color: Colors.yellow,
                                      color: Colors.transparent),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 80,
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          // mainAxisSize: MainAxisSize.min,
                                          children: [
                                            index == 0
                                                ? Image.asset(
                                                    "assets/images/buildings.png",
                                                    scale: 4.5,
                                                  )
                                                : index == 1
                                                    ? Image.asset(
                                                        "assets/images/user-group.png",
                                                        color: blue2C3F,
                                                        scale: 4.5,
                                                      )
                                                    : index == 2
                                                        ? Image.asset(
                                                            "assets/images/waterbottle.png",
                                                            scale: 4.5,
                                                          )
                                                        : index == 3
                                                            ? Image.asset(
                                                                "assets/images/orderbox.png",
                                                                scale: 4.5,
                                                              )
                                                            : Image.asset(
                                                                "assets/images/petBottle.png",
                                                                scale: 4.5,
                                                              ),
                                            Flexible(
                                              child: Text(
                                                productType[index],
                                                style: GoogleFonts.inter(
                                                  color: grey5454,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 10,
                                                ),
                                                overflow: TextOverflow.visible,
                                                maxLines: 1,
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      Expanded(
                                        flex: 78,
                                        child: Stack(
                                          children: [
                                            Container(
                                              width: width / 1.5,
                                              height: 26,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                                color: Colors.grey[300],
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                Expanded(
                                                  flex: progressBarItem
                                                      .percentage1
                                                      .toInt(),
                                                  child: Container(
                                                    height: 26,
                                                    decoration: BoxDecoration(
                                                      color: green34C7,
                                                      borderRadius: BorderRadius
                                                          .horizontal(
                                                        left: const Radius
                                                            .circular(4),
                                                        right: Radius.circular(
                                                          progressBarItem.percentage2 ==
                                                                      0 &&
                                                                  progressBarItem
                                                                          .percentage3 ==
                                                                      0
                                                              ? 4
                                                              : 0,
                                                        ),
                                                      ),
                                                    ),
                                                    child: Align(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      child: progressBarItem
                                                                  .percentage1 !=
                                                              0
                                                          ? Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      left: 3),
                                                              child: Text(
                                                                  "${progressBarItem.percentage1.toStringAsFixed(0)}",
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    color:
                                                                        whiteFFFF,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize:
                                                                        14,
                                                                  )),
                                                            )
                                                          : const SizedBox(),
                                                    ),
                                                  ),
                                                ),
                                                // Second Section
                                                Expanded(
                                                  flex: progressBarItem
                                                      .percentage2
                                                      .toInt(),
                                                  child: Container(
                                                    height: 26,
                                                    color: Colors.red.shade400,
                                                    child: Align(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      child: progressBarItem
                                                                  .percentage2 !=
                                                              0
                                                          ? Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      left: 3),
                                                              child: Text(
                                                                  "${progressBarItem.percentage2.toStringAsFixed(0)}",
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    color:
                                                                        whiteFFFF,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize:
                                                                        14,
                                                                  )),
                                                            )
                                                          : const SizedBox(),
                                                    ),
                                                  ),
                                                ),
                                                // Third Section
                                                Expanded(
                                                  flex: progressBarItem
                                                      .percentage3
                                                      .toInt(),
                                                  child: Container(
                                                    height: 26,
                                                    decoration: BoxDecoration(
                                                      color: blue32AD,
                                                      borderRadius: BorderRadius
                                                          .horizontal(
                                                        right: const Radius
                                                            .circular(4),
                                                        left: Radius.circular(
                                                          progressBarItem.percentage1 ==
                                                                      0 &&
                                                                  progressBarItem
                                                                          .percentage2 ==
                                                                      0
                                                              ? 4
                                                              : 0,
                                                        ),
                                                      ),
                                                    ),
                                                    child: Align(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      child: progressBarItem
                                                                  .percentage3 !=
                                                              0
                                                          ? Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      left: 3),
                                                              child: Text(
                                                                  "${progressBarItem.percentage3.toStringAsFixed(0)}",
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    color:
                                                                        whiteFFFF,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize:
                                                                        14,
                                                                  )),
                                                            )
                                                          : const SizedBox(),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 2),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            color: blueDBF3),
                                        child: Text("180",
                                            style: GoogleFonts.inter(
                                              color: black1111,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14,
                                            )),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class VerticalGraphSection extends StatelessWidget {
  VerticalGraphSection({super.key});
  List<String> productType = [
    'Building',
    'Customers',
    'Bottles',
    'Phone Orders',
    'PetBottles'
  ];
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final mainPro = Provider.of<MainProvider>(context);
    final provider = Provider.of<DashboardScreenControllerForGM>(context);
    return LayoutBuilder(
      builder: (context, BoxConstraints constrains) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 13),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: () {
                  provider.showRouteDetailScreen();
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  width: double.infinity,
                  height: constrains.maxWidth > 550
                      ? 550
                      : constrains.maxWidth > 450
                          ? 500
                          : 450,
                  decoration: BoxDecoration(
                    color: blue3F9D,
                    image: const DecorationImage(
                      image:
                          AssetImage("assets/images/sales_percentage_bg.png"),
                      fit: BoxFit.cover,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Today's \n",
                                  style: GoogleFonts.inter(
                                    color: whiteFFFF,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 17,
                                  ),
                                ),
                                TextSpan(
                                  text: "Deliveries",
                                  style: GoogleFonts.inter(
                                    color: whiteFFFF,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 17,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          RichText(
                            textAlign: TextAlign.end,
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "16/11/2024\n",
                                  style: GoogleFonts.inter(
                                    color: whiteFFFF,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 17,
                                  ),
                                ),
                                TextSpan(
                                  text: "Tuesday",
                                  style: GoogleFonts.inter(
                                    color: whiteFFFF,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 17,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      sizedBoxHT15,
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 30),
                        height: constrains.maxWidth > 550
                            ? 280
                            : constrains.maxWidth > 450
                                ? 240
                                : 180,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            CustomPaint(
                              size: const Size(510, 510),
                              painter: GaugePainter(mainPro.currentPercent),
                            ),
                            Positioned(
                              bottom: 4,
                              child: Text(
                                "${mainPro.currentPercent.toStringAsFixed(0)}%",
                                style: GoogleFonts.inter(
                                  color: Colors.white,
                                  fontSize: constrains.maxWidth > 550
                                      ? 50
                                      : constrains.maxWidth > 450
                                          ? 46
                                          : 42,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 5),
                      SizedBox(
                        width: 560,
                        child: const Divider(
                          color: whiteF7F7,
                          height: 1,
                        ),
                      ),
                      const SizedBox(height: 35),

                      // Stats Row
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            // Total Column
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const SizedBox(width: 8),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Total",
                                        style: GoogleFonts.inter(
                                          color: greyDEDEDE,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14,
                                        ),
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/images/user-group.png",
                                            scale: 3.5,
                                          ),
                                          Text(
                                            "430",
                                            style: GoogleFonts.inter(
                                              color: whiteFFFF,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 25,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/images/water-gallon.png",
                                            scale: 3.5,
                                          ),
                                          Text(
                                            " 2250",
                                            style: GoogleFonts.inter(
                                              color: whiteFFFF,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 18,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            // Completed Column
                            Expanded(
                              child: Column(
                                children: [
                                  Text(
                                    "Completed",
                                    style: GoogleFonts.inter(
                                      color: greyDEDEDE,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    "130",
                                    style: GoogleFonts.inter(
                                      color: whiteFFFF,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 25,
                                    ),
                                  ),
                                  Text(
                                    "200",
                                    style: GoogleFonts.inter(
                                      color: whiteFFFF,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Pending Column
                            Expanded(
                              child: Column(
                                children: [
                                  Text(
                                    "Pending",
                                    style: GoogleFonts.inter(
                                      color: greyDEDEDE,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    "300",
                                    style: GoogleFonts.inter(
                                      color: whiteFFFF,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 25,
                                    ),
                                  ),
                                  Text(
                                    "2050",
                                    style: GoogleFonts.inter(
                                      color: whiteFFFF,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 18,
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
              SizedBox(
                height: 20,
              ),
              Container(
                // color: Colors.red,
                color: Colors.transparent,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Today's Overview",
                        style: GoogleFonts.inter(
                          color: black1111,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        )),
                    SizedBox(
                      height: 12,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 12,
                                width: 12,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: blueDBF3,
                                    border: Border.all(
                                        color: black0000.withOpacity(0.04),
                                        width: 1)),
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              Text("Total",
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ))
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        SizedBox(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 12,
                                width: 12,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: green34C7,
                                ),
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              Text("Delivered",
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ))
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        SizedBox(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 12,
                                width: 12,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: blue32AD,
                                ),
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              Text("Pending",
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ))
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        SizedBox(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 12,
                                width: 12,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.red[400],
                                ),
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              Text("Cancelled",
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ))
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 12,
                    ),
                    Consumer<MainProvider>(
                      builder: (context, provider, _) {
                        return SizedBox(
                          child: ListView.separated(
                            separatorBuilder:
                                (BuildContext context, int index) {
                              return const SizedBox(
                                height: 10,
                              );
                            },
                            itemCount: provider.progressBars.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: EdgeInsets
                                .zero, // Add this to remove default padding
                            itemBuilder: (context, index) {
                              final progressBarItem =
                                  provider.progressBars[index];
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: width,
                                    height: 60,
                                    // padding:
                                    //     const EdgeInsets
                                    //         .symmetric(
                                    //         horizontal: 8,
                                    //         vertical: 10),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(6),
                                        // color: Colors.yellow,
                                        color: Colors.transparent),
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: 80,
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            // mainAxisSize: MainAxisSize.min,
                                            children: [
                                              index == 0
                                                  ? Image.asset(
                                                      "assets/images/buildings.png",
                                                      scale: 4.5,
                                                    )
                                                  : index == 1
                                                      ? Image.asset(
                                                          "assets/images/user-group.png",
                                                          color: blue2C3F,
                                                          scale: 4.5,
                                                        )
                                                      : index == 2
                                                          ? Image.asset(
                                                              "assets/images/waterbottle.png",
                                                              scale: 4.5,
                                                            )
                                                          : index == 3
                                                              ? Image.asset(
                                                                  "assets/images/orderbox.png",
                                                                  scale: 4.5,
                                                                )
                                                              : Image.asset(
                                                                  "assets/images/petBottle.png",
                                                                  scale: 4.5,
                                                                ),
                                              Flexible(
                                                child: Text(
                                                  productType[index],
                                                  style: GoogleFonts.inter(
                                                    color: grey5454,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 10,
                                                  ),
                                                  overflow:
                                                      TextOverflow.visible,
                                                  maxLines: 1,
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Expanded(
                                          flex: 78,
                                          child: Stack(
                                            children: [
                                              Container(
                                                width: width / 1.5,
                                                height: 26,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(4),
                                                  color: Colors.grey[300],
                                                ),
                                              ),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    flex: progressBarItem
                                                        .percentage1
                                                        .toInt(),
                                                    child: Container(
                                                      height: 26,
                                                      decoration: BoxDecoration(
                                                        color: green34C7,
                                                        borderRadius:
                                                            BorderRadius
                                                                .horizontal(
                                                          left: const Radius
                                                              .circular(4),
                                                          right:
                                                              Radius.circular(
                                                            progressBarItem.percentage2 ==
                                                                        0 &&
                                                                    progressBarItem
                                                                            .percentage3 ==
                                                                        0
                                                                ? 4
                                                                : 0,
                                                          ),
                                                        ),
                                                      ),
                                                      child: Align(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        child: progressBarItem
                                                                    .percentage1 !=
                                                                0
                                                            ? Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .only(
                                                                        left:
                                                                            3),
                                                                child: Text(
                                                                    "${progressBarItem.percentage1.toStringAsFixed(0)}",
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      color:
                                                                          whiteFFFF,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontSize:
                                                                          14,
                                                                    )),
                                                              )
                                                            : const SizedBox(),
                                                      ),
                                                    ),
                                                  ),
                                                  // Second Section
                                                  Expanded(
                                                    flex: progressBarItem
                                                        .percentage2
                                                        .toInt(),
                                                    child: Container(
                                                      height: 26,
                                                      color:
                                                          Colors.red.shade400,
                                                      child: Align(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        child: progressBarItem
                                                                    .percentage2 !=
                                                                0
                                                            ? Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .only(
                                                                        left:
                                                                            3),
                                                                child: Text(
                                                                    "${progressBarItem.percentage2.toStringAsFixed(0)}",
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      color:
                                                                          whiteFFFF,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontSize:
                                                                          14,
                                                                    )),
                                                              )
                                                            : const SizedBox(),
                                                      ),
                                                    ),
                                                  ),
                                                  // Third Section
                                                  Expanded(
                                                    flex: progressBarItem
                                                        .percentage3
                                                        .toInt(),
                                                    child: Container(
                                                      height: 26,
                                                      decoration: BoxDecoration(
                                                        color: blue32AD,
                                                        borderRadius:
                                                            BorderRadius
                                                                .horizontal(
                                                          right: const Radius
                                                              .circular(4),
                                                          left: Radius.circular(
                                                            progressBarItem.percentage1 ==
                                                                        0 &&
                                                                    progressBarItem
                                                                            .percentage2 ==
                                                                        0
                                                                ? 4
                                                                : 0,
                                                          ),
                                                        ),
                                                      ),
                                                      child: Align(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        child: progressBarItem
                                                                    .percentage3 !=
                                                                0
                                                            ? Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .only(
                                                                        left:
                                                                            3),
                                                                child: Text(
                                                                    "${progressBarItem.percentage3.toStringAsFixed(0)}",
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      color:
                                                                          whiteFFFF,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontSize:
                                                                          14,
                                                                    )),
                                                              )
                                                            : const SizedBox(),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 2),
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              color: blueDBF3),
                                          child: Text("180",
                                              style: GoogleFonts.inter(
                                                color: black1111,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 14,
                                              )),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
