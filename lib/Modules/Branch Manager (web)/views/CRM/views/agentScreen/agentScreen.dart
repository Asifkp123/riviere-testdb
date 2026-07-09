import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:ant_design_flutter/ant_design_flutter.dart' hide Colors;
import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:ant_design_flutter/ant_design_flutter.dart' hide Colors, Icon, Icons, Scaffold;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/agentScreen/widgets/AgentOverViewStaticsection.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/agentScreen/widgets/addStaffDialog.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/agentScreen/widgets/agentOverViewDashboardSectionForCRM.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AgentScreen extends StatefulWidget {
  const AgentScreen({super.key});

  @override
  State<AgentScreen> createState() => _AgentScreenState();
}

class _AgentScreenState extends State<AgentScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    Provider.of<DashboardScreenProviderForBM>(context, listen: false)
        .initTabController(this);
  }

  @override
  void dispose() {
    Provider.of<DashboardScreenProviderForBM>(context, listen: false)
        .disposeTabController();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context);

    return Container(
      padding: EdgeInsets.all(10),
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            //height: 0,
            padding: EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              border: Border.all(color: greyF4F5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: EdgeInsets.only(left: 10),
              child: Row(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: whiteFFFF,
                        child: Center(
                          child: IconButton(
                              onPressed: () {
                                provider.backToPreviousScreen();
                              },
                              icon: Icon(Icons.keyboard_arrow_left)),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: "Agent",
                          fontSize: 18,
                          fontweight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Container(
                    height: 50,
                    width: 350,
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
                      controller: provider.tabController,
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicatorColor: Colors.transparent,
                      dividerColor: Colors.transparent,
                      labelColor: Colors.white,
                      labelPadding: const EdgeInsets.symmetric(vertical: 5),
                      labelStyle: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.w500),
                      indicator: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Colors.blue,
                      ),
                      tabs: const [
                        Tab(text: 'Dashboard'),
                        Tab(text: 'Static'),
                      ],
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
                      height: 50,
                      padding: EdgeInsets.symmetric(horizontal: 27),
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
          const SizedBox(height: 28),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                border: Border.all(color: greyF4F5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: TabBarView(
                physics: NeverScrollableScrollPhysics(),
                controller: provider.tabController,
                children: [
                  AgentOverviewDashboardSectionForCRM(showDatepicker: false),
                  const AgentOverviewStaticSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
