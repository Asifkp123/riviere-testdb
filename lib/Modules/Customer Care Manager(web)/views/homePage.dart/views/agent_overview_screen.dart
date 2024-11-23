import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_inset_box_shadow/flutter_inset_box_shadow.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/agent_overView_dashboard_section.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/agent_overview_static_section.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/countCategoryContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/statistics_container.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/tableSection.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AgentOverviewScreen extends StatefulWidget {
  AgentOverviewScreen({
    super.key,
  });

  @override
  State<AgentOverviewScreen> createState() => _AgentOverviewScreenState();
}

class _AgentOverviewScreenState extends State<AgentOverviewScreen>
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
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              flex: 2,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text_Widget(
                  text: "Today's Agents Overview",
                  fontSize: 20,
                  fontweight: FontWeight.w600,
                ),
              ),
            ),
            Expanded(flex: 6, child: SizedBox()),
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
                  labelPadding: EdgeInsets.symmetric(vertical: 5),
                  labelStyle:
                      TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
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
          ],
        ),
        SizedBox(
          height: 28,
        ),
        Flexible(
          child: TabBarView(
            controller: tab2controller,
            children: [
              AgentOverviewDashboardSection(
                showDatepicker: false,
              ), // First tab content
              AgentOverviewStaticSection(), // Second tab content
            ],
          ),
        ),
      ],
    );
  }
}
