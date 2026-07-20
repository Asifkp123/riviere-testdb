import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Providers/branch_manager_provider.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/views/agentOverViewScreenTwo.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class DashboardScreenForCMR extends StatelessWidget {
  const DashboardScreenForCMR({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    final bmPro = Provider.of<BranchManagerProvider>(context);
    return Scaffold(
      body: Container(
        color: whiteFFFF,
        padding: EdgeInsets.all(16),
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0.0),
              child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  decoration: BoxDecoration(
                      color: const Color(0xFFEBEBEB),
                      borderRadius: BorderRadius.circular(26)),
                  child: TextFormField(
                    decoration: InputDecoration(
                        // contentPadding: EdgeInsets.all(16),
                        hintStyle: const TextStyle(
                            fontSize: 12.5, fontWeight: FontWeight.w400),
                        hintText: 'Mobile Number or Customer ID',
                        border: InputBorder.none,
                        suffixIcon: Container(
                          width: 103,
                          decoration: BoxDecoration(
                              color: blue3F9D,
                              borderRadius: BorderRadius.circular(25)),
                          padding: const EdgeInsets.symmetric(horizontal: 17),
                          child: const Row(
                            children: [
                              Text_Widget(
                                text: "Search",
                                fontSize: 12.5,
                                fontweight: FontWeight.w500,
                                color: whiteFFFF,
                              ),
                              Icon(
                                Icons.search,
                                size: 18,
                                color: whiteFFFF,
                              )
                            ],
                          ),
                        )),
                  )),
            ),
            const SizedBox(
              height: 18,
            ),
            InkWell(
              onTap: () {
                provider.showTotalRaisedTicketsScreen();
                //  callNext(TicketsRaisedScreen(), context);
              },
              child: const CategoryContainer(
                completedVisibility: false,
                scale: 4,
                iconColor: Color(0xFFED5802),
                cancelledVisibility: false,
                deleverdVisibility: true,
                pendingVisibility: true,
                totalVisibility: true,
                cancelledCount: 0,
                deliveredCount: 600,
                pendingCount: 200,
                categoryTitle: 'Total Raised Tickets',
                iconBgColor: Color.fromARGB(26, 219, 128, 0),
                iconImg: 'assets/web/icons/ticket.png',
                totalCount: 800,
              ),
            ),
            const SizedBox(
              height: 18,
            ),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      provider.showAgentDetailsScreen();
                      //  callNext(AgentOverviewScreenTwo(), context);
                    },
                    child: const CategoryContainer(
                      completedVisibility: true,
                      scale: 1.2,
                      iconColor: blue8ED0,
                      cancelledVisibility: false,
                      deleverdVisibility: false,
                      pendingVisibility: true,
                      totalVisibility: true,
                      cancelledCount: 100,
                      deliveredCount: 5,
                      pendingCount: 2,
                      categoryTitle: 'Telephone Support gents',
                      iconBgColor: Color.fromARGB(31, 0, 142, 208),
                      iconImg: 'assets/icons/customers_Icon.png',
                      totalCount: 50,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 35,
                ),
                Expanded(
                  child: InkWell(
                    onTap: () {
                      provider.showAgentDetailsScreen();
                    },
                    child: const CategoryContainer(
                      completedVisibility: true,
                      scale: 1.2,
                      iconColor: blue8ED0,
                      cancelledVisibility: false,
                      deleverdVisibility: false,
                      pendingVisibility: true,
                      totalVisibility: true,
                      cancelledCount: 100,
                      deliveredCount: 5,
                      pendingCount: 2,
                      categoryTitle: 'Watti Support Agents',
                      iconBgColor: Color.fromARGB(31, 0, 142, 208),
                      iconImg: 'assets/icons/customers_Icon.png',
                      totalCount: 50,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 8,
            ),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text_Widget(
                text: "Today’s Overview",
                fontSize: 20,
                fontweight: FontWeight.w600,
              ),
            ),
            const SizedBox(
              height: 18,
            ),
            LayoutBuilder(
              builder: (context, constraints) {
                // Determine the number of columns based on the available width
                var crossAxisCount;
                if (constraints.maxWidth < 1080) {
                  crossAxisCount = 1; // 1 column for small screens
                } else {
                  crossAxisCount = 2; // 2 columns for medium screens
                }
                return GridView(
                  shrinkWrap: true, physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      mainAxisExtent: 130),
                  // Spacing between columns
                  // childAspectRatio: 3 / 2, // Aspect ratio for the grid items
                  children: [
                    InkWell(
                      onTap: () => provider.showPhoneOrderScreenCMR(),
                      child: const CategoryContainer(
                        completedVisibility: false,
                        scale: 0.8,
                        iconColor: blue66FF,
                        cancelledVisibility: true,
                        deleverdVisibility: true,
                        pendingVisibility: true,
                        totalVisibility: true,
                        cancelledCount: 2,
                        deliveredCount: 60,
                        pendingCount: 22,
                        categoryTitle: 'Phone Orders',
                        iconBgColor: Color.fromARGB(20, 0, 102, 255),
                        iconImg: 'assets/icons/order.png',
                        totalCount: 600,
                      ),
                    ),
                    InkWell(
                      onTap: () => provider.showLocationShiftedScreen(),
                      child: const CategoryContainer(
                        completedVisibility: true,
                        scale: 1,
                        iconColor: Color(0xFF00C6E1),
                        cancelledVisibility: false,
                        deleverdVisibility: false,
                        pendingVisibility: true,
                        totalVisibility: true,
                        cancelledCount: 100,
                        deliveredCount: 2,
                        pendingCount: 8,
                        categoryTitle: 'Location Shifted Customers',
                        iconBgColor: Color.fromARGB(28, 0, 199, 225),
                        iconImg: 'assets/icons/shiftCustomer_Icon.png',
                        totalCount: 10,
                      ),
                    ),
                    InkWell(
                      onTap: () => provider.showPendingTaskScreen(),
                      child: const CategoryContainer(
                        completedVisibility: false,
                        scale: 1,
                        iconColor: Color(0xFFF49E01),
                        cancelledVisibility: false,
                        deleverdVisibility: true,
                        pendingVisibility: true,
                        totalVisibility: true,
                        cancelledCount: 100,
                        deliveredCount: 80,
                        pendingCount: 22,
                        categoryTitle: 'Pending Task',
                        iconBgColor: Color.fromARGB(51, 219, 211, 0),
                        iconImg: 'assets/web/icons/pendingTask.png',
                        totalCount: 102,
                      ),
                    ),
                    InkWell(
                      onTap: () => provider.showNewCustomerCMRScreen(),
                      child: const CategoryContainer(
                        completedVisibility: false,
                        iconColor: blue3F9D,
                        cancelledVisibility: false,
                        deleverdVisibility: false,
                        pendingVisibility: false,
                        totalVisibility: true,
                        cancelledCount: 100,
                        deliveredCount: 100,
                        pendingCount: 100,
                        categoryTitle: 'New Customers',
                        iconBgColor: Color.fromARGB(22, 44, 63, 157),
                        iconImg: 'assets/web/icons/group_add.png',
                        totalCount: 50,
                      ),
                    ),
                    InkWell(
                      onTap: () => provider.showOtherCallScreen(),
                      child: const CategoryContainer(
                        completedVisibility: false,
                        iconColor: black0000,
                        cancelledVisibility: false,
                        deleverdVisibility: false,
                        pendingVisibility: false,
                        totalVisibility: true,
                        cancelledCount: 100,
                        deliveredCount: 100,
                        pendingCount: 100,
                        categoryTitle: 'Other Call',
                        iconBgColor: Color.fromARGB(20, 112, 112, 112),
                        iconImg: 'assets/web/icons/more.png',
                        totalCount: 50,
                      ),
                    ),
                    InkWell(
                      // onTap: () => provider.showCustomerOnvacationScreen(),
                      onTap: (){
                        provider.showCustomerOnvacationScreen();
                      },
                      child: const CategoryContainer(
                        completedVisibility: false,
                        scale: 1,
                        iconColor: Color(0xFFDBD300),
                        cancelledVisibility: false,
                        deleverdVisibility: false,
                        pendingVisibility: false,
                        totalVisibility: true,
                        cancelledCount: 100,
                        deliveredCount: 100,
                        pendingCount: 100,
                        categoryTitle: 'Customer on Vacation',
                        iconBgColor: Color.fromARGB(40, 219, 212, 0),
                        iconImg: 'assets/icons/markVacation_Img.png',
                        totalCount: 20,
                      ),
                    ),
                    InkWell(
                      onTap: () => provider.showExistingCustomerScreen(),
                      child: const CategoryContainer(
                        completedVisibility: false,
                        iconColor: Color(0xFFB11F9F),
                        cancelledVisibility: false,
                        deleverdVisibility: false,
                        pendingVisibility: false,
                        totalVisibility: true,
                        cancelledCount: 100,
                        deliveredCount: 100,
                        pendingCount: 100,
                        categoryTitle: 'Existing Customer',
                        iconBgColor: Color(0xFFF8E9F6),
                        iconImg: 'assets/icons/person.png',
                        totalCount: 4,
                      ),
                    ),
                    InkWell(
                      onTap: () => provider.showSplitAccountScreen(),
                      child: const CategoryContainer(
                        completedVisibility: false,
                        scale: 1,
                        iconColor: Color(0xFF200DED),
                        cancelledVisibility: false,
                        deleverdVisibility: false,
                        pendingVisibility: false,
                        totalVisibility: true,
                        cancelledCount: 100,
                        deliveredCount: 100,
                        pendingCount: 100,
                        categoryTitle: 'Split Account',
                        iconBgColor: Color(0xFFEEECFE),
                        iconImg: 'assets/web/icons/doubleArrow.png',
                        totalCount: 2,
                      ),
                    ),
                  ],
                );
              },
            ),
            SizedBox(
              height: 18,
            ),
            Padding(
              padding:
                  const EdgeInsets.only(left: 44.5, right: 44.5, bottom: 35),
              child: SizedBox(
                height: 80,
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          showGeneralDialog(
                            barrierLabel: "Label",
                            barrierDismissible: true,
                            barrierColor: Colors.black.withOpacity(0.7),
                            transitionDuration:
                                const Duration(milliseconds: 700),
                            context: context,
                            pageBuilder: (context, anim1, anim2) {
                              return const Align(
                                alignment: Alignment.bottomCenter,
                                child: Offers_TransparentContainerCCManager(),
                              );
                            },
                            transitionBuilder: (context, anim1, anim2, child) {
                              return SlideTransition(
                                position: Tween(
                                        begin: const Offset(0, 1),
                                        end: const Offset(0, 0))
                                    .animate(anim1),
                                child: child,
                              );
                            },
                          );
                        },
                        child: const Buttoncontainer1(
                            image: "assets/web/icons/offer.png",
                            buttonName: "Offers"),
                      ),
                    ),
                    const SizedBox(width: 35),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          showGeneralDialog(
                            barrierLabel: "Label",
                            barrierDismissible: true,
                            barrierColor: Colors.black.withOpacity(0.7),
                            transitionDuration:
                                const Duration(milliseconds: 700),
                            context: context,
                            pageBuilder: (context, anim1, anim2) {
                              return const Align(
                                alignment: Alignment.bottomCenter,
                                child:
                                    Information_TransparentContainerCCManager(),
                              );
                            },
                            transitionBuilder: (context, anim1, anim2, child) {
                              return SlideTransition(
                                position: Tween(
                                        begin: const Offset(0, 1),
                                        end: const Offset(0, 0))
                                    .animate(anim1),
                                child: child,
                              );
                            },
                          );
                        },
                        child: const Buttoncontainer1(
                            image: "assets/web/icons/info.png",
                            buttonName: "informations"),
                      ),
                    ),
                    const SizedBox(width: 35),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          showGeneralDialog(
                            barrierLabel: "Label",
                            barrierDismissible: true,
                            barrierColor: Colors.black.withOpacity(0.7),
                            transitionDuration:
                                const Duration(milliseconds: 700),
                            context: context,
                            pageBuilder: (context, anim1, anim2) {
                              return const Align(
                                alignment: Alignment.bottomCenter,
                                child:
                                    waterCombinations_TransparentContainerCCManager(),
                              );
                            },
                            transitionBuilder: (context, anim1, anim2, child) {
                              return SlideTransition(
                                position: Tween(
                                        begin: const Offset(0, 1),
                                        end: const Offset(0, 0))
                                    .animate(anim1),
                                child: child,
                              );
                            },
                          );
                        },
                        child: const Buttoncontainer1(
                            image: "assets/icons/water.png",
                            buttonName: "Water Combinations"),
                      ),
                    ),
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

class Offers_TransparentContainerCCManager extends StatelessWidget {
  const Offers_TransparentContainerCCManager({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // list of images
    List<String> imgList = [
      'assets/web/offers_10Gallon.png',
      'assets/web/offers_8Gallon.png',
      'assets/web/offers_8Gallon.png',
      'assets/web/offers_5Gallon.png',
      'assets/web/offers_1Gallon.png',
      'assets/web/offers_1Gallon.png',
    ];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: grey5454.withOpacity(.7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset(
                    "assets/web/icons/offer.png",
                    color: whiteFFFF,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: "Offers",
                    fontSize: font24,
                    fontweight: wt600,
                    color: whiteFFFF,
                  )
                ],
              ),
              InkWell(
                onTap: () {
                  back(context);
                },
                child: CircleAvatar(
                  backgroundColor: grey.withOpacity(0.2),
                  radius: 17,
                  child: Icon(
                    Icons.close,
                    color: whiteFFFF,
                    size: 17,
                  ),
                ),
              )
            ],
          ),
          sizedBoxHT20,
          sizedBoxHT5,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Container(
                  height: height / 26,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    color: blue8ED0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        color: whiteFFFF,
                        size: 14,
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Dubai",
                        fontSize: font10,
                        fontweight: wt400,
                        color: whiteFFFF,
                      )
                    ],
                  ),
                ),
              ),
              sizedBoxWT5,
              Expanded(
                child: Container(
                  height: height / 26,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        color: grey5454,
                        size: 14,
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Abu Dhabi",
                        fontSize: font10,
                        fontweight: wt400,
                        color: grey5454,
                      )
                    ],
                  ),
                ),
              ),
              sizedBoxWT5,
              Expanded(
                child: Container(
                  height: height / 26,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        color: grey5454,
                        size: 14,
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Al Ain",
                        fontSize: font10,
                        fontweight: wt400,
                        color: grey5454,
                      )
                    ],
                  ),
                ),
              ),
              sizedBoxWT5,
              Expanded(
                child: Container(
                  height: height / 26,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        color: grey5454,
                        size: 14,
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Sharjah",
                        fontSize: font10,
                        fontweight: wt400,
                        color: grey5454,
                      )
                    ],
                  ),
                ),
              ),
              sizedBoxWT5,
              Expanded(
                child: Container(
                  height: height / 26,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        color: grey5454,
                        size: 14,
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Ajman",
                        fontSize: font10,
                        fontweight: wt400,
                        color: grey5454,
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
          sizedBoxHT20,
          Row(
            children: [
              Expanded(
                child: Container(
                  child: Image.asset(
                    'assets/web/offers_10Gallon.png',
                    scale: 4,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  child: Image.asset(
                    'assets/web/offers_8Gallon.png',
                    scale: 4,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  child: Image.asset(
                    'assets/web/offers_8Gallon.png',
                    scale: 4,
                  ),
                ),
              )
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  child: Image.asset(
                    'assets/web/offers_5Gallon.png',
                    scale: 4,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  child: Image.asset(
                    'assets/web/offers_1Gallon.png',
                    scale: 4,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  child: Image.asset(
                    'assets/web/offers_1Gallon.png',
                    scale: 4,
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

class Buttoncontainer1 extends StatelessWidget {
  const Buttoncontainer1(
      {super.key, required this.image, required this.buttonName});
  final String image;
  final String buttonName;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 26),
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1), // Shadow color
          spreadRadius: 2, // Spread radius
          blurRadius: 5, // Blur radius
          offset: Offset(0, 1), // Changes the position of the shadow
        ),
      ], color: whiteFFFF, borderRadius: BorderRadius.circular(26)),
      child: Center(
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Image.asset(
            image,
            color: blue3F9D,
          ),
          sizedBoxWT10,
          Text_Widget(
            text: buttonName,
            fontSize: 14,
            color: black0000,
            fontweight: FontWeight.w600,
          )
        ]),
      ),
    );
  }
}

class CategoryContainer extends StatelessWidget {
  const CategoryContainer({
    super.key,
    required this.iconBgColor,
    required this.iconImg,
    required this.categoryTitle,
    this.totalCount,
    this.deliveredCount,
    this.pendingCount,
    this.cancelledCount,
    required this.deleverdVisibility,
    required this.totalVisibility,
    required this.cancelledVisibility,
    required this.pendingVisibility,
    this.scale,
    required this.iconColor,
    required this.completedVisibility,
  });

  final Color iconColor;
  final Color iconBgColor;
  final String iconImg;
  final String categoryTitle;
  final int? totalCount;
  final int? deliveredCount;
  final int? pendingCount;
  final bool deleverdVisibility;
  final bool totalVisibility;
  final double? scale;
  final bool completedVisibility;
  final bool cancelledVisibility;
  final bool pendingVisibility;
  final int? cancelledCount;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Adjust padding and spacing based on the available width
        double horizontalPadding = constraints.maxWidth * 0.05;
        double avatarRadius = math.min(
            constraints.maxWidth * 0.08, 36); // Max avatar radius is 36
        double iconSpacing = constraints.maxWidth * 0.07;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5.0),
          child: Container(
            padding: EdgeInsets.symmetric(
              vertical: 20,
              horizontal: horizontalPadding,
            ),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  'assets/icons/FrameBg1.png',
                ),
                fit: BoxFit.fill,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: Offset(0, 1),
                ),
              ],
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(27),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: avatarRadius,
                  backgroundColor: iconBgColor,
                  child: Image.asset(
                    iconImg,
                    scale: scale ?? 1,
                    color: iconColor,
                  ),
                ),
                SizedBox(width: iconSpacing),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: categoryTitle,
                        fontSize: math.min(constraints.maxWidth * 0.04, 14),
                        fontweight: FontWeight.w400,
                        color: grey5454,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          if (totalVisibility)
                            buildStatColumn(
                              'Total',
                              totalCount?.toString() ?? '0',
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFF0596FD),
                                  Color(0xFF007FE6),
                                  Color(0xFF0075E1),
                                ],
                              ),
                              constraints: constraints,
                            ),
                          if (deleverdVisibility)
                            buildStatColumn(
                              'Delivered',
                              deliveredCount?.toString() ?? '0',
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFF00CF75),
                                  Color(0xFF00BC5E),
                                  Color(0xFF009E2D),
                                ],
                              ),
                              constraints: constraints,
                            ),
                          if (completedVisibility)
                            buildStatColumn(
                              'Completed',
                              deliveredCount?.toString() ?? '0',
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFF00CF75),
                                  Color(0xFF00BC5E),
                                  Color(0xFF009E2D),
                                ],
                              ),
                              constraints: constraints,
                            ),
                          if (pendingVisibility)
                            buildStatColumn(
                              'Pending',
                              pendingCount?.toString() ?? '0',
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFFF8BA00),
                                  Color(0xFFF6A900),
                                  Color(0xFFF29200),
                                ],
                              ),
                              constraints: constraints,
                            ),
                          if (cancelledVisibility)
                            buildStatColumn(
                              'Cancelled',
                              cancelledCount?.toString() ?? '0',
                              gradient: LinearGradient(
                                colors: [Colors.red, Colors.red, Colors.red],
                              ),
                              constraints: constraints,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_right,
                  color: grey5454,
                  size: constraints.maxWidth * 0.034,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildStatColumn(String label, String value,
      {required Gradient gradient, required BoxConstraints constraints}) {
    double fontSize = math.min(constraints.maxWidth * 0.08, 32);
    double labelFontSize = math.min(constraints.maxWidth * 0.035, 14);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Column(
        children: [
          ShaderMask(
            shaderCallback: (bounds) => gradient.createShader(bounds),
            child: Text_Widget(
              text: value,
              fontSize: fontSize,
              fontweight: FontWeight.w700,
              color: whiteFFFF,
            ),
          ),
          ShaderMask(
            shaderCallback: (bounds) => gradient.createShader(bounds),
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: labelFontSize,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class waterCombinations_TransparentContainerCCManager extends StatelessWidget {
  const waterCombinations_TransparentContainerCCManager({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: grey5454.withOpacity(.7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.water_drop,
                    color: whiteFFFF,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: "Water Combinations",
                    fontSize: font24,
                    fontweight: wt600,
                    color: whiteFFFF,
                  )
                ],
              ),
              InkWell(
                onTap: () {
                  back(context);
                },
                child: CircleAvatar(
                  backgroundColor: grey.withOpacity(.2),
                  radius: 17,
                  child: Icon(
                    Icons.close,
                    color: whiteFFFF,
                    size: 17,
                  ),
                ),
              )
            ],
          ),
          sizedBoxHT20,
          Column(
            children: [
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
                              color: whiteFFFF,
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
                          color: whiteFFFF,
                        ),
                        Text_Widget(
                          text: "Necessary for regulation of movements.",
                          fontSize: font12,
                          fontweight: wt400,
                          color: whiteFFFF,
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
                              color: whiteFFFF,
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
                          color: whiteFFFF,
                        ),
                        Text_Widget(
                          text:
                              "Promoting proper digestion as well effective regulation of\nstomach and intestinal acids.",
                          fontSize: font10,
                          fontweight: wt400,
                          color: whiteFFFF,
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
                              color: whiteFFFF,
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
                          color: whiteFFFF,
                        ),
                        Text_Widget(
                          text:
                              "Essential for bone development healthy teeth & Prevention of osteoporosis. Beneficial for proper nerve and muscular impulse helps in control stress.",
                          fontSize: font10,
                          fontweight: wt400,
                          color: whiteFFFF,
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
                              color: whiteFFFF,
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
                          color: whiteFFFF,
                        ),
                        Text_Widget(
                          text:
                              "Riviere is rich in magnesium, which is essential for our health.",
                          fontSize: font10,
                          fontweight: wt400,
                          color: whiteFFFF,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class Information_TransparentContainerCCManager extends StatelessWidget {
  const Information_TransparentContainerCCManager({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: grey5454.withOpacity(.7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.info,
                    color: whiteFFFF,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: "Information",
                    fontSize: font24,
                    fontweight: wt600,
                    color: whiteFFFF,
                  )
                ],
              ),
              InkWell(
                onTap: () {
                  back(context);
                },
                child: CircleAvatar(
                  backgroundColor: grey.withOpacity(.2),
                  radius: 17,
                  child: Icon(
                    Icons.close,
                    color: whiteFFFF,
                    size: 17,
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: 29,
          ),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "Emergency Repairs",
                              fontSize: font12,
                              fontweight: wt700,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "Power outages affecting water systems",
                              fontSize: font11,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "06-07-2024  04:37 PM",
                              fontSize: font9,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 29,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "Water Quality Assurance",
                              fontSize: font12,
                              fontweight: wt700,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text:
                                  "Flushing systems and maintaining treatment facilities \nto ensure safe drinking water.",
                              fontSize: font11,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "06-07-2024  04:37 PM",
                              fontSize: font9,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 29,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "System Upgrades",
                              fontSize: font12,
                              fontweight: wt700,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text:
                                  "Enhancing our network with newer technology and expanded capacity.",
                              fontSize: font11,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "06-07-2024  04:37 PM",
                              fontSize: font9,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 29,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "System Upgrades",
                              fontSize: font12,
                              fontweight: wt700,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text:
                                  "Enhancing our network with newer technology and expanded capacity.",
                              fontSize: font11,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "06-07-2024  04:37 PM",
                              fontSize: font9,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              sizedBoxWT40,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "Emergency Repairs",
                              fontSize: font12,
                              fontweight: wt700,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "Power outages affecting water systems",
                              fontSize: font11,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "06-07-2024  04:37 PM",
                              fontSize: font9,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 29,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "Water Quality Assurance",
                              fontSize: font12,
                              fontweight: wt700,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text:
                                  "Flushing systems and maintaining treatment facilities \nto ensure safe drinking water.",
                              fontSize: font11,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "06-07-2024  04:37 PM",
                              fontSize: font9,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 29,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "System Upgrades",
                              fontSize: font12,
                              fontweight: wt700,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text:
                                  "Enhancing our network with newer technology and expanded capacity.",
                              fontSize: font11,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "06-07-2024  04:37 PM",
                              fontSize: font9,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 29,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "System Upgrades",
                              fontSize: font12,
                              fontweight: wt700,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text:
                                  "Enhancing our network with newer technology and expanded capacity.",
                              fontSize: font11,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "06-07-2024  04:37 PM",
                              fontSize: font9,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          sizedBoxHT27,
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AddInformationDialog();
                      },
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    decoration: BoxDecoration(
                      color: blue3F9D,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Center(
                        child: Text_Widget(
                      text: "Add New Information +",
                      fontSize: font14,
                      fontweight: wt600,
                      color: whiteFFFF,
                    )),
                  ),
                ),
              ),
              SizedBox(
                width: 10,
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Center(
                      child: Row(
                    children: [
                      // SwitchDemo(),
                      Text_Widget(
                        text: "View More",
                        fontSize: font14,
                        fontweight: wt600,
                        color: blue3F9D,
                      ),
                    ],
                  )),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class AddInformationDialog extends StatelessWidget {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final List<String> notificationOptions = ["Customers", "Employees", "All"];
  String selectedNotification = "Customers";

  AddInformationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: SizedBox(
          width: 300,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  Text(
                    "Add New Information",
                    style: TextStyle(
                      fontSize: 22.0,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.0),

              // Dropdown for Notification To
              Text(
                "Notification to",
                style: TextStyle(fontSize: 12, fontWeight: wt400, color: grey),
              ),
              SizedBox(height: 8.0),
              DropdownButtonFormField<String>(
                value: selectedNotification,
                items: notificationOptions.map((String option) {
                  return DropdownMenuItem<String>(
                    value: option,
                    child: Text(option),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    selectedNotification = newValue;
                  }
                },
                decoration: InputDecoration(
                  filled: true, // Enable filling
                  fillColor: whiteEBEB,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide.none),
                ),
              ),
              SizedBox(height: 16.0),

              // Title Field
              Text(
                "Title",
                style: TextStyle(fontSize: 12, fontWeight: wt400, color: grey),
              ),
              SizedBox(height: 8.0),
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  hintText: "Offer",
                  hintStyle: TextStyle(
                      fontSize: 14, fontWeight: wt400, color: black1111),
                  filled: true, // Enable filling
                  fillColor: whiteEBEB,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide.none),
                ),
              ),
              SizedBox(height: 16.0),

              // Description Field
              Text(
                "Description",
                style: TextStyle(fontSize: 12, fontWeight: wt400, color: grey),
              ),
              SizedBox(height: 8.0),
              TextField(
                controller: descriptionController,
                maxLines: 2,
                decoration: InputDecoration(
                  hintText: "Demo Description",
                  hintStyle: TextStyle(
                      fontSize: 14, fontWeight: wt400, color: black1111),

                  filled: true, // Enable filling
                  fillColor: whiteEBEB,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide.none),
                ),
              ),
              SizedBox(height: 24.0),

              // Save Button
              Container(
                padding: EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: blue3F9D,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                    child: Text_Widget(
                  text: "Save",
                  fontSize: font19,
                  fontweight: wt500,
                  color: whiteFFFF,
                )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
