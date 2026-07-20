
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';
import '../../Customer Care (Web)/Controllers/pendingTasksProvider.dart';
import '../../Customer Care (Web)/views/PendingTasksForCustomerCare/pending_service_request.dart';
import '../../Customer Care (Web)/views/PendingTasksForCustomerCare/pending_task_existing_customer.dart';
import '../../Customer Care (Web)/views/PendingTasksForCustomerCare/pending_task_location_task_widget.dart';
import '../../Customer Care (Web)/views/PendingTasksForCustomerCare/pending_task_onvacations.dart';
import '../../Customer Care (Web)/views/PendingTasksForCustomerCare/pending_task_other_calls.dart';
import '../views/Pending tasks/AssignedToCallCenter/phoneOrders_For_AssignedTabs.dart';
import '../views/Pending tasks/AssignedToCallCenter/splitAccount_For_AssignedTabs.dart';
import '../views/Pending tasks/AssignedToCallCenter/ticketsRaised_For_AssignedTabs.dart';


class CustomTabsForAssignedToCallCenter extends StatelessWidget {

   const CustomTabsForAssignedToCallCenter({super.key,});

  @override
  Widget build(BuildContext context) {
    return CustomTabsContent(pendingTasksFrom: true,);
  }
}

class CustomTabsContent extends StatelessWidget {
  bool pendingTasksFrom;
  CustomTabsContent({super.key,required this.pendingTasksFrom});

  @override
  Widget build(BuildContext context) {
    final mainProvider = Provider.of<MainProvider>(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    PendingTasksProvider pendingProv=Provider.of<PendingTasksProvider>(context, listen: false);
    final List<TabInfo> _tabs = [

      TabInfo(
        label: "Tickets Raised",
        icon: "assets/web/images/ticketraisedicon.png",
        index: 0, count:pendingProv.ticketRaisedCount ,
      ),
       TabInfo(
        label: "Phone Orders",
        icon: "assets/images/phoneordericon.png",
        index: 1, count:pendingProv.phoneOrdersCount,
      ),
       TabInfo(
        label: "Location Shifted",
        icon: "assets/web/images/location icon.png",
        index: 2, count: pendingProv.locationShiftedCount,
      ),
       TabInfo(
        label: "On vacation",
        icon: "assets/web/images/on vacationicon.png",
        index: 3, count: pendingProv.onVacationCount,
      ),
    ];
    final List<TabInfo> _tabs1 = [


       TabInfo(
        label: "Existing Customers",
        icon: "assets/images/person.png",
        index: 4,count: pendingProv.existingCustomerCount
      ),
       TabInfo(
        label: "Split Account",
        icon: "assets/web/images/spliticon.png",
        index: 5,count: 0,
      ),
       TabInfo(
        label: "Other",
        icon: "assets/web/images/otherr.png",
        index: 6,count: pendingProv.otherCallCount
      ),
       TabInfo(
        label: "Service Request",
        icon: "assets/web/images/group_add.png",
        index: 7,count: pendingProv.serviceRequestCount
      ),
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Container(
                width: constraints.maxWidth,
                color: Colors.transparent,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: _tabs.map((tab) => Expanded(
                        child: Consumer<PendingTasksProvider>(
                          builder: (context5,customerPro,child) {
                            return _buildTab(
                              context: context,
                              label: tab.label,
                              image: tab.icon,
                              index: tab.index,
                              width: screenWidth, availableWidth: constraints.maxWidth / _tabs.length, itemCount:tab.count,
                            );
                          }
                        ),
                      )).toList(),
                    ),
                    sizedBoxHT10,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: _tabs1.map((tab) => Expanded(
                        child: _buildTab(
                          context: context,
                          label: tab.label,
                          image: tab.icon,
                          index: tab.index,
                          width: screenWidth, availableWidth: constraints.maxWidth / _tabs1.length, itemCount: tab.count,
                        ),
                      )).toList(),
                    ),
                    sizedBoxHT20,
                  ],
                ),
              ),
            );
          },
        ),

        // sizedBoxHT10,

        // Content Area
        Expanded(
          child: Container(
            constraints: BoxConstraints(
              minHeight: screenHeight * 0.4,
              maxHeight: screenHeight,
            ),
            child: _getContentForTab(mainProvider.selectedPageIndex,context),
          ),
        ),
      ],
    );
  }

  Widget _buildTab({
    required BuildContext context,
    required String label,
    required String image,
    required int index,
    required double width,
    required double availableWidth,
    required int itemCount,
    
  }) {
    final mainProvider = Provider.of<MainProvider>(context);


    TextStyle textStyle = TextStyle(
      fontSize: _calculateFontSize(width),
      color: mainProvider.selectedPageIndex == index
          ? whiteFFFF
          : grey5454,
      fontWeight: FontWeight.w400,
    );
    TextStyle textStyleForSmall = TextStyle(
      fontSize: _calculateFontSize(width),
      color: mainProvider.selectedPageIndex == index
          ? black1111
          : grey5454,
      fontWeight: FontWeight.w400,
    );

    return GestureDetector(
      onTap: () {
        print(index.toString()+"assdasdasdad");

        mainProvider.setPageIndex(index);
        _handleTabClick(context, index);
        mainProvider.setPageIndex(index);
      },
      child: Container(
        width: availableWidth,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          color: mainProvider.selectedPageIndex == index
              ? blue8ED0
              : whiteFFFF,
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
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              image,
              scale: width > 1200 ? 4 :width > 600 ? 8 : 18,
              color: mainProvider.selectedPageIndex == index
                  ? whiteFFFF
                  : grey5454,
            ),
            const SizedBox(width: 5),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: textStyle,
                ),
              ),
            ),
            sizedBoxWT5,
            if (pendingTasksFrom == true)
            Container(
             width: 31,
              height: 22,
              decoration: BoxDecoration(
                color: mainProvider.selectedPageIndex == index? whiteFFFF : whiteEBEB,
                borderRadius: BorderRadius.circular(18)
                
              ),
              child: Center(child: Text(itemCount.toString(),style: textStyleForSmall,)),
            )
          ],
        ),
      ),
    );
  }

  double _calculateFontSize(double screenWidth) {
    if (screenWidth > 1200) return 14;
    if (screenWidth > 800) return 12;
    if (screenWidth > 600) return 11;
    return 10;
  }
  double _calculateIconSize(double screenWidth) {
    if (screenWidth > 1200) return 18;
    if (screenWidth > 800) return 10;
    if (screenWidth > 600) return 8;
    return 10;
  }

  Widget _getContentForTab(int index,BuildContext context) {
    switch (index) {
      case 0:
        return   TicketsraisedForAssignedtabs();
      case 1:
        return PhoneordersForAssignedtabs();
      case 2:
        return  PendingTaskLocationTaskWidget();
      case 3:
        return PendingTaskOnvacations();
      case 4:
        return PendingTaskExistingCustomer();
      case 5:
        return splitAccountForAssignedTabs(context);
      case 6:
        return PendingTaskOtherCalls();
      case 7:
        return  PendingServiceRequest();
      default:
        return const Center(child: Text("No content available"));
    }
  }
}



class TabInfo {
  final String label;
  final String icon;
  final int index;
  final int count;

  const TabInfo({
    required this.label,
    required this.icon,
    required this.index,
    required this.count,
  });
}





void _handleTabClick(BuildContext context, int index) {
  final pendingTasksProvider = Provider.of<PendingTasksProvider>(context, listen: false);

  switch (index) {
    case 0:
      pendingTasksProvider.fetchInitalPendingTasks("TICKET",context);
      break;
    case 1:
      pendingTasksProvider.fetchInitalPendingTasks("PHONEORDER",context);
      break;
    case 2:
      pendingTasksProvider.fetchInitalPendingTasks("SHIFT_LOCATION",context);
      break;
    case 3:
      pendingTasksProvider.fetchInitalPendingTasks("MARK VACATION",context);
      break;
    case 4:
      pendingTasksProvider.fetchInitalPendingTasks("EXISTING CUSTOMER",context);
      break;
    case 5:
      pendingTasksProvider.fetchInitalPendingTasks("SPLIT ACCOUNT",context);
      break;
    case 6:
      pendingTasksProvider.fetchInitalPendingTasks("OTHERCALL",context);
      break;
    case 7:
      pendingTasksProvider.fetchInitalPendingTasks("SERVICE_REQUEST",context);
      break;
    default:
      print("Invalid index");
  }
}

