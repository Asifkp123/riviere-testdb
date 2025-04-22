import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/activityLogsProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../activites_ticketraised_tab_screen_for_care.dart';
import '../activities_locationshifted_tab_screen_for_care.dart';
import '../activities_phoneorders_tab_screen_for_care.dart';
import 'activityLogLocationShiftScreen.dart';
import 'activityLogOnVacation.dart';
import 'activityLogsPhoneOrder.dart';
import 'activyLogsTicketRised.dart';

class Activitylogsscreen extends StatefulWidget {
  const Activitylogsscreen({super.key});

  @override
  State<Activitylogsscreen> createState() =>
      _ActivitiesCustomTabCareWebState();
}

class _ActivitiesCustomTabCareWebState
    extends State<Activitylogsscreen> {
  int selectedTabIndex = 0;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
        ),
        child: Consumer<ActivityLogsProvider>(
          builder: (context,carePro,child) {
            return Column(
              children: [
                sizedBoxHT16,
                Container(
                  height: height / 10,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                      color: whiteFFFF, borderRadius: BorderRadius.circular(30)),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: Row(
                      children: [
                        InkWell(
                            onTap: () {
                              back(context);
                            },
                            child: const Icon(
                              Icons.arrow_back_ios_new,
                              color: grey4F4F,
                              size: 15,
                            )),
                        const SizedBox(width: 10),
                        const Text_Widget(
                          text: "Activity Logs",
                          fontSize: 14,
                          fontweight: FontWeight.w600,
                          color: black1111,
                        )
                      ],
                    ),
                  ),
                ),
                sizedBoxHT16,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // _buildTab(
                    //   iconsize: 3,
                    //   image: "assets/images/clear_all.png",
                    //   label: "All",
                    //   index: 0,
                    // ),
                    // _buildTab(
                    //   iconsize: 4,
                    //   image: "assets/images/pending_actions.png",
                    //   label: "Pending",
                    //   index: 0, ontap: () {
                    //     print("Pending tapped");
                    //   carePro.fetchActivityRegions();
                    //   carePro.fetchInitalActivities("Pending");                },
                    // ),
                    _buildTab(
                      iconsize: 4,
                      image: "assets/images/ticketraisedicon.png",
                      label: "Tickets Raised",
                      index: 0,
                      ontap: () {
                        print("Tapppppppp");
                        carePro.fetchActivityRegions();
                        carePro.applyInitalActivityLogs("TICKET");
                      },
                    ),
                    _buildTab(
                      iconsize: 4,
                      image: "assets/images/phoneordericon.png",
                      label: "Phone Orders",
                      index: 1, ontap: () {
                      carePro.fetchActivityRegions();
                      carePro.applyInitalActivityLogs("PHONEORDER");
                    },
                    ),
                    _buildTab(
                        iconsize: 4,
                        image: "assets/images/location icon.png",
                        label: "Location Shifted",
                        index: 2,
                        ontap: () {
                          carePro.fetchActivityRegions();
                          carePro.applyInitalActivityLogs("SHIFT_LOCATION");
                        }
                    ),
                    _buildTab(
                      ontap: () {
                        carePro.fetchActivityRegions();
                        carePro.applyInitalActivityLogs("MARK VACATION");
                      },
                      iconsize: 4,
                      image: "assets/images/on vacationicon.png",
                      label: "On vacation",
                      index: 3,
                    ),
                    // _buildTab(
                    //   ontap: () {
                    //     // carePro.fetchActivityRegions();
                    //     carePro.applyInitalActivityLogs("SPLITACCOUNT");
                    //   },
                    //   iconsize: 4,
                    //   image: "assets/images/spliticon.png",
                    //   label: "Split Account",
                    //   index: 4,
                    // ),
                    _buildTab(
                        iconsize: 4,
                        image: "assets/images/otherr.png",
                        label: "Other",
                        index: 5,
                        ontap: () {
                          carePro.applyInitalActivityLogs("OTHERCALL");
                        }
                    ),
                    // _buildTab(
                    //     iconsize: 4,
                    //     image: "assets/images/group_add.png",
                    //     label: "New Customer",
                    //     index: 6,
                    //     ontap: () {
                    //       print("Clciked new customer");
                    //       carePro.applyInitalActivityLogs("NEW CUSTOMER");
                    //     }
                    // ),
                    // _buildTab(
                    //     iconsize: 4,
                    //     image: "assets/images/person.png",
                    //     label: "Existing Customer",
                    //     index: 7,
                    //     ontap: () {
                    //       carePro.applyInitalActivityLogs("EXISTING CUSTOMER");
                    //     }
                    // ),

                    _buildTab(
                        iconsize: 4,
                        image: "assets/images/power-service (1).png",
                        label: "Service Request",
                        index: 8,
                        ontap: () {
                          carePro.applyInitalActivityLogs("SERVICE_REQUEST");
                        }
                    ),
                    // _buildTab(
                    //     iconsize: 4,
                    //     image: "assets/images/group_add.png",
                    //     label: "New Connection",
                    //     index: 9,
                    //     ontap: () {
                    //       carePro.applyInitalActivityLogs("NEW_CONNECTION");
                    //     }
                    // ),
                  ],
                ),
                sizedBoxHT26,
                Expanded(
                  child: IndexedStack(
                    index: selectedTabIndex,
                    children: [
                      // TabContent(tabName: "All"),
                      // TabContent(tabName: "Pending"),
                      TabContent(tabName: "Tickets Raised"),
                      TabContent(tabName: "Phone Orders"),
                      TabContent(tabName: "Location Shifted"),
                      TabContent(tabName: "On vacation"),
                      // TabContent(tabName: "Split Account"),
                      TabContent(tabName: "Other"),
                      // TabContent(tabName: "New Customer"),
                      // TabContent(tabName: "Existing Customer"),
                      TabContent(tabName: "Service Request"),
                      // TabContent(tabName: "New Connection"),
                    ],
                  ),
                ),
              ],
            );
          }
        ),
      ),
    );
  }

  Widget _buildTab({
    required String label,
    required int index,
    required String image,
    required double iconsize,
    required Function() ontap,
  }) {
    var width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTabIndex = index;
          print("kjlsmdkasx00");
          ontap();


        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selectedTabIndex == index ? blue8ED0 : Colors.white,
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
        child: Row(
          children: [
            Image.asset(
              image,
              scale: iconsize,
              color: selectedTabIndex == index ? Colors.white : grey5454,
            ),
            sizedBoxWT5,
            Text(
              label,
              style: TextStyle(
                fontSize: width / 105,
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
  ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    print(tabName+"ppppppp");
    return
      // tabName == "All"
      //   ? ActivitiesAllTabScreenForCare()
      //   :
      // tabName == "Pending"
      //       ? ActivitiesPendingTabScreenForCare()
      //
      //
      //
      //       :


      ///asif
      tabName == "Tickets Raised"
          ? ActivityLogsTicketRisedScreen()
          : tabName == "Phone Orders"
          ? Activitylogsphoneorder()
          : tabName == "Location Shifted"
          ? ActivityLogLocationShiftScreen()
          : tabName == "On vacation"
          ? ActivityLogOnVacation():
      SizedBox();
          // : tabName == "Split Account"
          // ? ActivitiesSplitaccountTabScreenForCare()
          // : tabName == "Other"
          // ? ActivitiesOtherTabScreenForCare()
          // : tabName == "New Customer"
          // ? ActivitiesNewcustomerTabScreenForCare()
          // : tabName == "Existing Customer"
          // ? ActivitiesExistingTabScreenForCare()
          // : tabName == "Service Request"
          // ? ActivityServicerequestTabScreenForCare()
          // : tabName == "New Connection"
          // ? ActivityNewConnectionTabScreenForCare();
        //   :
        // :ActivitesTicketraisedTabScreenForCare();
    ///asif

    // : ActivitiesAllTabScreenForCare();
  }
}
