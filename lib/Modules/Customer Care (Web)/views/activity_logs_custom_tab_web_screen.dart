import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import 'activites_ticketraised_tab_screen_for_care.dart';
import 'activities_all_tab_screen_for_care.dart';
import 'activities_locationshifted_tab_screen_for_care.dart';
import 'activity_logs_deactivated_tab_screen.dart';
import 'activity_logs_onvacation_tab_screen.dart';
import 'activities_onvacation_tab_screen_for_care.dart';
import 'activities_pending_tab_screen_for_care.dart';
import 'activities_phoneorders_tab_screen_for_care.dart';
import 'activity_logs_locationshifted_tab_screen.dart';
import 'activity_logs_others_tab_screen.dart';
import 'activity_logs_ticketraised_tab_screen.dart';
import 'activity_logs_phoneorders_tab_screen.dart';

class ActivityLogsCustomTabWebScreen extends StatefulWidget {
  const ActivityLogsCustomTabWebScreen({super.key});

  @override
  State<ActivityLogsCustomTabWebScreen> createState() => _ActivityLogsCustomTabWebScreenState();
}

class _ActivityLogsCustomTabWebScreenState extends State<ActivityLogsCustomTabWebScreen> {
  int selectedTabIndex = 0;
  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,),
        child: Column(
          children: [
            sizedBoxHT16,
            Container(
              height: height/10,
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(30)
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Row(
                  children: [
                    const Icon(Icons.arrow_back_ios_new, color:grey4F4F,size: 15,),
                    const SizedBox(width: 10),
                    Text_Widget(text: "Activity Logs", fontSize: 14,fontweight: FontWeight.w600,color: black1111,)
                  ],
                ),
              ),
            ),
            sizedBoxHT16,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildTab(
                  iconsize: 3.5,
                  image: "assets/web/images/ticketraisedicon.png",
                  label: "Ticket Raised",
                  index: 0,
                ),
                _buildTab(
                  iconsize: 4,
                  image: "assets/images/phoneordericon.png",
                  label: "Phone Orders",
                  index: 1,
                ),
                _buildTab(
                  iconsize: 4,
                  image: "assets/web/images/location icon.png",
                  label: "Location Shifted",
                  index: 2,
                ),

                _buildTab(
                  iconsize: 4,
                  image: "assets/web/images/on vacationicon.png",
                  label: "Customers on Vacation",
                  index: 3,
                ),
                _buildTab(
                  iconsize: 4,
                  image: "assets/web/images/deactivatedicon.png",
                  label: "Deactivated Customers",
                  index: 4,
                ),
                _buildTab(
                  iconsize: 4,
                  image: "assets/web/images/otherr.png",
                  label: "Other",
                  index: 5,
                ),

              ],
            ),
            sizedBoxHT26,
            Expanded(
              child: IndexedStack(
                index: selectedTabIndex,
                children: [
                  TabContent(tabName: "Ticket Raised"),
                  TabContent(tabName: "Phone Orders"),
                  TabContent(tabName: "Location Shifted"),
                  TabContent(tabName: "Customers on Vacation"),
                  TabContent(tabName: "Deactivated Customers"),
                  TabContent(tabName: "Other"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTab({required String label, required int index, required String image ,required double iconsize,}) {
    var width =MediaQuery.of(context).size.width;
    var height =MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTabIndex = index;
        });
      },
      child: Container(
        height: height/17.5,
        width: width/6.8,
        decoration: BoxDecoration(
          color: selectedTabIndex == index ? blue8ED0: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 6,
              spreadRadius: -0.25,
              offset: const Offset(0, 4),
            ),
          ],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(image,scale: iconsize,color: selectedTabIndex == index ? Colors.white : grey5454,),
            sizedBoxWT5,
            Text(
              label,
              style: TextStyle(
                fontSize: width/105,
                color: selectedTabIndex == index ? Colors.white : grey5454,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TabContent extends StatelessWidget {
  final String tabName;

  TabContent({required this.tabName});
  ScrollController verticalScrollCT= ScrollController();

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    return tabName=="Ticket Raised"?ActivityLogTicketraisedTabScreen():
    tabName=="Phone Orders"?ActivityLogsPhoneordersTabScreen():
    tabName=="Location Shifted"?ActivityLogsLocationshiftedTabScreen():
    tabName=="Customers on Vacation"?ActivitiesLogsOnvacationTabScreen():
    tabName=="Deactivated Customers"?ActivityLogsDeactivatedTabScreen():
    tabName=="Other"?ActivityLogsOthersTabScreen():
    ActivitiesPendingTabScreenForCare();
    // ActivitiesAllTabScreenForCare();
  }
}
