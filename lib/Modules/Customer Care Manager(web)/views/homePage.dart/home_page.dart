import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/Information_TransparentContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/Offers_TransparentContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/waterCombinations_TransparentContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/views/agent_overview_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/views/ticketOverview.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/buttonContainer.dart';

import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/customTabBar.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/information_Transperent_Container_CCManager.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/offers_Transperent_Container_CCManager.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/water_Transperent_Container_CCManager.dart';

import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this); // 2 tabs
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
                padding: EdgeInsets.symmetric(horizontal: 35, vertical: 26),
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
                                text: 'Muhammed Naushad Para...',
                                fontSize: font14,
                                color: blue3F9D,
                                fontweight: wt600,
                              ),
                              Text_Widget(
                                text: '+971 2-8765432',
                                fontSize: font14,
                                color: grey5454,
                                fontweight: wt600,
                              ),
                            ],
                          ),
                          SizedBox(
                            width: 8,
                          ),
                          CircleAvatar(
                            radius: 15,
                            backgroundImage: AssetImage('assets/person.png'),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 18.75,
              ),
              // Water Themed Header
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 25),
                decoration: BoxDecoration(
                  color: blue3F9D,
                  image: DecorationImage(
                      fit: BoxFit.fill,
                      image: AssetImage("assets/waterBgImg1.png")),
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(26.79),
                      bottomRight: Radius.circular(26.79)),
                ),
                child: Center(
                  child: Text_Widget(
                    text:
                        "Like water, great support should be clear, essential, and reach everyone who needs it.",
                    fontSize: 16,
                    color: whiteFFFF,
                  ),
                ),
              ),
              SizedBox(
                height: 40,
              ),
              // Tab Bar
              CustomTabbar(controller: _tabController),
              SizedBox(
                height: 40,
              ),
              // Tab View

              SizedBox(
                height: MediaQuery.of(context).size.height, // Fixed height,
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    Ticketoverview(), // First tab content
                    AgentOverviewScreen(), // Second tab content
                  ],
                ),
              ),

              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        showGeneralDialog(
                          barrierLabel: "Label",
                          barrierDismissible: true,
                          barrierColor: Colors.black.withOpacity(0.7),
                          transitionDuration: Duration(milliseconds: 700),
                          context: context,
                          pageBuilder: (context, anim1, anim2) {
                            return Align(
                              alignment: Alignment.bottomCenter,
                              child: Offers_TransparentContainerCCManager(),
                            );
                          },
                          transitionBuilder: (context, anim1, anim2, child) {
                            return SlideTransition(
                              position:
                                  Tween(begin: Offset(0, 1), end: Offset(0, 0))
                                      .animate(anim1),
                              child: child,
                            );
                          },
                        );
                      },
                      child: Buttoncontainer1(
                          image: "assets/icons/offer.png",
                          buttonName: "Offers"),
                    ),
                  ),
                  SizedBox(width: 35),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        showGeneralDialog(
                          barrierLabel: "Label",
                          barrierDismissible: true,
                          barrierColor: Colors.black.withOpacity(0.7),
                          transitionDuration: Duration(milliseconds: 700),
                          context: context,
                          pageBuilder: (context, anim1, anim2) {
                            return Align(
                              alignment: Alignment.bottomCenter,
                              child:
                                  Information_TransparentContainerCCManager(),
                            );
                          },
                          transitionBuilder: (context, anim1, anim2, child) {
                            return SlideTransition(
                              position:
                                  Tween(begin: Offset(0, 1), end: Offset(0, 0))
                                      .animate(anim1),
                              child: child,
                            );
                          },
                        );
                      },
                      child: Buttoncontainer1(
                          image: "assets/icons/info.png",
                          buttonName: "informations"),
                    ),
                  ),
                  SizedBox(width: 35),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        showGeneralDialog(
                          barrierLabel: "Label",
                          barrierDismissible: true,
                          barrierColor: Colors.black.withOpacity(0.7),
                          transitionDuration: Duration(milliseconds: 700),
                          context: context,
                          pageBuilder: (context, anim1, anim2) {
                            return Align(
                              alignment: Alignment.bottomCenter,
                              child:
                                  waterCombinations_TransparentContainerCCManager(),
                            );
                          },
                          transitionBuilder: (context, anim1, anim2, child) {
                            return SlideTransition(
                              position:
                                  Tween(begin: Offset(0, 1), end: Offset(0, 0))
                                      .animate(anim1),
                              child: child,
                            );
                          },
                        );
                      },
                      child: Buttoncontainer1(
                          image: "assets/icons/water.png",
                          buttonName: "Water Combinations"),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
