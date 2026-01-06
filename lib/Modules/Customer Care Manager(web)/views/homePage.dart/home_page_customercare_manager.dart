import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/customerCareManagerDashboardProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/views/agent_overview_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/views/ticketOverview.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/buttonContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customTabBar.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/information_Transperent_Container_CCManager.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/offers_Transperent_Container_CCManager.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/water_Transperent_Container_CCManager.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePageForCustomerCareManager extends StatefulWidget {
  const HomePageForCustomerCareManager({super.key});

  @override
  State<HomePageForCustomerCareManager> createState() =>
      _HomePageForCustomerCareManagerState();
}

class _HomePageForCustomerCareManagerState
    extends State<HomePageForCustomerCareManager>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _userName = '';
  String _userPhone = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this); // 2 tabs
    _loadUserDetails();
    // Initialize dashboard counts
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final dashboardProvider = Provider.of<CustomerCareManagerDashboardProvider>(context, listen: false);
      dashboardProvider.fetchAllDashboardCounts();
    });
  }

  Future<void> _loadUserDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString('user_name') ?? 'Unknown';
      _userPhone = prefs.getString('phone') ?? 'Unknown';
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 44.5, right: 44.5, bottom: 44.5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Top Header
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 35, vertical: 26),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                          height: 55,
                          child: Image.asset("assets/rivier_new.png")),
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text_Widget(
                                text: _userName.length > 20 ? "${_userName.substring(0, 20)}..." : _userName,
                                fontSize: font14,
                                color: const Color(0xFF122CB1),
                                fontweight: wt600,
                              ),
                              Text_Widget(
                                text: _userPhone,
                                fontSize: font14,
                                color: grey5454,
                                fontweight: wt600,
                              ),
                            ],
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          const CircleAvatar(
                            radius: 18,
                            backgroundImage: AssetImage('assets/person.png'),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
              // const SizedBox(
              //   height: 18.75,
              // ),
              // Water Themed Header
              Container(
                //width:
                height: 60,
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(27),
                        bottomRight: Radius.circular(27)),
                    // color: blue3F9D,
                    color: Color(0xFF122CB1),
                    image: DecorationImage(
                      image: AssetImage("assets/waterImageAppBar.png"),
                      fit: BoxFit.fill,
                    )),
                child: Center(
                  child: Text_Widget(
                    text:
                        "Like water, great support should be clear, essential, and reach everyone who needs it.",
                    fontSize: font27,
                    fontweight: wt600,
                    color: whiteFFFF,
                  ),
                ),
              ),
              const SizedBox(
                height: 40,
              ),
              // Tab Bar
              CustomTabbar(controller: _tabController),
              const SizedBox(
                height: 40,
              ),
              // Tab View
              SizedBox(
                height: MediaQuery.of(context).size.height+200, // Fixed height,
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    const Ticketoverview(), // First tab content
                    AgentOverviewScreen(),

                    // Second tab content
                  ],
                ),
              ),

              SizedBox(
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
                            transitionDuration: const Duration(milliseconds: 700),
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
                            image: "assets/icons/offer.png", buttonName: "Offers"),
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
                            transitionDuration: const Duration(milliseconds: 700),
                            context: context,
                            pageBuilder: (context, anim1, anim2) {
                              return const Align(
                                alignment: Alignment.bottomCenter,
                                child: Information_TransparentContainerCCManager(),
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
                            image: "assets/icons/info.png",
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
                            transitionDuration: const Duration(milliseconds: 700),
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

            ],
          ),
        ),
      ),
      // bottomNavigationBar: Padding(
      //   padding: const EdgeInsets.only(left: 44.5, right: 44.5, bottom: 35),
      //   child: SizedBox(
      //     height: 80,
      //     child: Row(
      //       children: [
      //         Expanded(
      //           child: InkWell(
      //             onTap: () {
      //               showGeneralDialog(
      //                 barrierLabel: "Label",
      //                 barrierDismissible: true,
      //                 barrierColor: Colors.black.withOpacity(0.7),
      //                 transitionDuration: const Duration(milliseconds: 700),
      //                 context: context,
      //                 pageBuilder: (context, anim1, anim2) {
      //                   return const Align(
      //                     alignment: Alignment.bottomCenter,
      //                     child: Offers_TransparentContainerCCManager(),
      //                   );
      //                 },
      //                 transitionBuilder: (context, anim1, anim2, child) {
      //                   return SlideTransition(
      //                     position: Tween(
      //                             begin: const Offset(0, 1),
      //                             end: const Offset(0, 0))
      //                         .animate(anim1),
      //                     child: child,
      //                   );
      //                 },
      //               );
      //             },
      //             child: const Buttoncontainer1(
      //                 image: "assets/icons/offer.png", buttonName: "Offers"),
      //           ),
      //         ),
      //         const SizedBox(width: 35),
      //         Expanded(
      //           child: InkWell(
      //             onTap: () {
      //               showGeneralDialog(
      //                 barrierLabel: "Label",
      //                 barrierDismissible: true,
      //                 barrierColor: Colors.black.withOpacity(0.7),
      //                 transitionDuration: const Duration(milliseconds: 700),
      //                 context: context,
      //                 pageBuilder: (context, anim1, anim2) {
      //                   return const Align(
      //                     alignment: Alignment.bottomCenter,
      //                     child: Information_TransparentContainerCCManager(),
      //                   );
      //                 },
      //                 transitionBuilder: (context, anim1, anim2, child) {
      //                   return SlideTransition(
      //                     position: Tween(
      //                             begin: const Offset(0, 1),
      //                             end: const Offset(0, 0))
      //                         .animate(anim1),
      //                     child: child,
      //                   );
      //                 },
      //               );
      //             },
      //             child: const Buttoncontainer1(
      //                 image: "assets/icons/info.png",
      //                 buttonName: "informations"),
      //           ),
      //         ),
      //         const SizedBox(width: 35),
      //         Expanded(
      //           child: InkWell(
      //             onTap: () {
      //               showGeneralDialog(
      //                 barrierLabel: "Label",
      //                 barrierDismissible: true,
      //                 barrierColor: Colors.black.withOpacity(0.7),
      //                 transitionDuration: const Duration(milliseconds: 700),
      //                 context: context,
      //                 pageBuilder: (context, anim1, anim2) {
      //                   return const Align(
      //                     alignment: Alignment.bottomCenter,
      //                     child:
      //                         waterCombinations_TransparentContainerCCManager(),
      //                   );
      //                 },
      //                 transitionBuilder: (context, anim1, anim2, child) {
      //                   return SlideTransition(
      //                     position: Tween(
      //                             begin: const Offset(0, 1),
      //                             end: const Offset(0, 0))
      //                         .animate(anim1),
      //                     child: child,
      //                   );
      //                 },
      //               );
      //             },
      //             child: const Buttoncontainer1(
      //                 image: "assets/icons/water.png",
      //                 buttonName: "Water Combinations"),
      //           ),
      //         ),
      //       ],
      //     ),
      //   ),
      // ),
    );
  }
}
