import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_inset_box_shadow/flutter_inset_box_shadow.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/AddStaffDialoge.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/agent_overView_dashboard_section.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/agent_overview_static_section.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/countCategoryContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/statistics_container.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/tableSection.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AgentOverviewScreenTwo extends StatefulWidget {
  AgentOverviewScreenTwo({
    super.key,
  });

  @override
  State<AgentOverviewScreenTwo> createState() => _AgentOverviewScreenTwoState();
}

class _AgentOverviewScreenTwoState extends State<AgentOverviewScreenTwo>
    with SingleTickerProviderStateMixin {
  late TabController tab2controller;

  final List<String> jobRoles = ['Job Role 1', 'Job Role 2', 'Job Role 3'];

  String selectedJobRole = 'Job Role 1';
  @override
  void initState() {
    super.initState();
    tab2controller = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    tab2controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: screenHeight * 0.08,
              padding: EdgeInsets.symmetric(
                horizontal: basePadding,
                vertical: basePadding,
              ),
              decoration: BoxDecoration(
                color: whiteF4F4,
                borderRadius: BorderRadius.circular((screenWidth / 1920) * 30),
              ),
              child: Padding(
                padding: EdgeInsets.only(left: basePadding),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Row(
                        children: [
                          IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.keyboard_arrow_left)),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text_Widget(
                              text: "Agent",
                              fontSize: 12.5,
                              fontweight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(flex: 8, child: SizedBox()),
                    Expanded(
                      flex: 2,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: whiteF4F4,
                            ),
                            BoxShadow(
                              offset: Offset(2, 2),
                              blurRadius: 15,
                              spreadRadius: 8,
                              color: Color.fromARGB(80, 0, 0, 0),
                              inset: true,
                            ),
                          ],
                        ),
                        child: TabBar(
                          controller: tab2controller,
                          indicatorSize: TabBarIndicatorSize.tab,
                          indicatorColor: Colors.transparent,
                          dividerColor: Colors.transparent,
                          labelColor: Colors.white,
                          //labelPadding: EdgeInsets.symmetric(vertical: 5),
                          labelStyle: TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w600),
                          indicator: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: blue8ED0,
                          ),
                          tabs: const [
                            Tab(
                              text: 'Dashboard',
                            ),
                            Tab(
                              text: 'Static',
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => AddStaffDialog(),
                        );
                      },
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 27, vertical: 12),
                        decoration: BoxDecoration(
                          color: blue3F9D,
                          borderRadius: BorderRadius.circular(35),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text_Widget(
                              text: "Add Staff +",
                              fontSize: 13,
                              fontweight: wt600,
                              color: whiteFFFF,
                            )
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 28,
            ),
            Flexible(
              child: TabBarView(
                controller: tab2controller,
                children: [
                  AgentOverviewDashboardSection(
                    showDatepicker: true,
                  ), // First tab content
                  AgentOverviewStaticSection(), // Second tab content
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
