import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/customerCareManagerDashboardProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/Customers_on_vacation.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/ExistingCustomerManager.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/Other_calls.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/Pending%20tasks/pending_task_homeScreen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/pending_task_new_structure_for_customer_care_manager.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/PhoneOrdersforCustomerCareManager.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/views/agentOverViewScreenTwo.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/location_shifted_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/newCustomers.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/split_account_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/tickets_raised_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/categoryContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTasksProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Providers/MainProvider.dart';
import '../../../../Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import '../../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../../Customer Care (Web)/Controllers/pendingTaskProviderNew.dart';
import '../../../../Customer Care (Web)/Controllers/pendingTasksProvider.dart';
import '../../../../Customer Care (Web)/utils/SearchCustomerWidget.dart';
import '../../../../Customer Care (Web)/views/activityLogs/activities_new_structure/activities_new_structure_dashboard_manager.dart';
import '../../../../Customer Care (Web)/views/widgets/searchCustomerForCustomerCaremanager.dart';

class Ticketoverview extends StatelessWidget {
  const Ticketoverview({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Searchcustomerforcustomercaremanager(),
        const SizedBox(
          height: 40,
        ),
        Row(
          children: [
            Expanded(
              child: Consumer<CustomerCareManagerDashboardProvider>(
                builder: (context, dashboardProvider, child) {
                  return InkWell(
                    onTap: () {
                      // callNext(TicketsRaisedScreen(), context);
                      callNext(const ActivitiesNewStructureDashboardManager(isReadOnly: true, initialCategory: 'Tickets Raised'), context);
                    },
                    child: CategoryContainer(
                      completedVisibility: true,
                      scale: 4,
                      iconColor: const Color(0xFFED5802),
                      cancelledVisibility: false,
                      deleverdVisibility: false,
                      pendingVisibility: true,
                      totalVisibility: true,
                      cancelledCount: 0,
                      deliveredCount: dashboardProvider.ticketRaised_CompletedCount,
                      pendingCount: dashboardProvider.ticketRaised_PendingCount,
                      categoryTitle: 'Total Raised Tickets',
                      iconBgColor: const Color.fromARGB(26, 219, 128, 0),
                      iconImg: 'assets/web/icons/ticket.png',
                      totalCount: dashboardProvider.ticketRaised_TotalCount,
                      completedLabel: 'Resolved',
                    ),
                  );
                },
              ),
            ),
            const SizedBox(
              width: 35,
            ),
            Expanded(
              child: Consumer<CustomerCareManagerDashboardProvider>(
                builder: (context, dashboardProvider, child) {
                  return InkWell(
                    onTap: () {
                      callNext(AgentOverviewScreenTwo(), context);
                    },
                    child: CategoryContainer(
                      completedVisibility: true,
                      scale: 1.2,
                      iconColor: blue8ED0,
                      cancelledVisibility: false,
                      deleverdVisibility: false,
                      pendingVisibility: true,
                      totalVisibility: true,
                      cancelledCount: 0,
                      deliveredCount: dashboardProvider.agents_CompletedCount,
                      pendingCount: dashboardProvider.agents_PendingCount,
                      categoryTitle: 'Agents',
                      iconBgColor: const Color.fromARGB(31, 0, 142, 208),
                      iconImg: 'assets/icons/customers_Icon.png',
                      totalCount: dashboardProvider.agents_TotalCount,
                    ),
                  );
                },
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
                Consumer<CustomerCareManagerDashboardProvider>(
                  builder: (context, dashboardProvider, child) {
                    return InkWell(
                      onTap: () => callNext(
                          const ActivitiesNewStructureDashboardManager(isReadOnly: true, initialCategory: 'Phoneorder'), context),
                      child: CategoryContainer(
                        completedVisibility: false,
                        scale: 0.8,
                        iconColor: blue66FF,
                        cancelledVisibility: true,
                        deleverdVisibility: true,
                        pendingVisibility: true,
                        totalVisibility: true,
                        cancelledCount: dashboardProvider.phoneOrders_CancelledCount,
                        deliveredCount: dashboardProvider.phoneOrders_DeliveredCount,
                        pendingCount: dashboardProvider.phoneOrders_PendingCount,
                        rescheduledCount: dashboardProvider.phoneOrders_RescheduledCount,
                        rescheduledVisibility: true,
                        categoryTitle: 'Phone Orders',
                        iconBgColor: const Color.fromARGB(20, 0, 102, 255),
                        iconImg: 'assets/icons/order.png',
                        totalCount: dashboardProvider.phoneOrders_TotalCount,
                      ),
                    );
                  },
                ),
                Consumer<CustomerCareManagerDashboardProvider>(
                  builder: (context, dashboardProvider, child) {
                    return InkWell(
                      onTap: () => callNext(const ActivitiesNewStructureDashboardManager(isReadOnly: true, initialCategory: 'Location shifted'), context),
                      child: CategoryContainer(
                        completedVisibility: true,
                        scale: 1,
                        iconColor: const Color(0xFF00C6E1),
                        cancelledVisibility: false,
                        deleverdVisibility: false,
                        pendingVisibility: true,
                        totalVisibility: true,
                        cancelledCount: 0,
                        deliveredCount: dashboardProvider.locationShifted_CompletedCount,
                        pendingCount: dashboardProvider.locationShifted_PendingCount,
                        rescheduledCount: dashboardProvider.locationShifted_RescheduledCount,
                        rescheduledVisibility: true,
                        categoryTitle: 'Location Shifted Customers',
                        iconBgColor: const Color.fromARGB(28, 0, 199, 225),
                        iconImg: 'assets/icons/shiftCustomer_Icon.png',
                        totalCount: dashboardProvider.locationShifted_TotalCount,
                      ),
                    );
                  },
                ),
                Consumer<CustomerCareManagerDashboardProvider>(
                  builder: (context, dashboardProvider, child) {
                    return Consumer4<CustomerCareWebMainProvider,MainProvider,PendingTasksProvider,PendingTaskProviderNew>(
                      builder: (context1,carePro,mainPro,pendingTaskPro,pendingTaskProNew,child) {
                        return InkWell(
                          // onTap: () => callNext(const PendingTaskNewStructureForCustomerCareManager(), context),
                          onTap: () async {

                            pendingTaskPro.isPendingTskFilterActive = false;
                            carePro.fetchAgentsData("",context);

                            await pendingTaskPro.getPendingTasksHeaderCount();
                            await pendingTaskPro.fetchAllStatusCounts(); // Fetch all status counts for dashboard

                            // Trigger initial data fetch
                            await pendingTaskProNew.selectCategory('All', context);

                            // Navigate to dashboard
                            callNext(const PendingTaskNewStructureForCustomerCareManager(), context);


                          },
                          child: CategoryContainer(
                            completedVisibility: true,
                            completedLabel: 'Completed',
                            scale: 1,
                            iconColor: const Color(0xFFF49E01),
                            cancelledVisibility: false,
                            deleverdVisibility: false,
                            pendingVisibility: true,
                            attendingVisibility: true,
                            totalVisibility: true,
                            cancelledCount: 0,
                            deliveredCount: dashboardProvider.pendingTask_CompletedCount,
                            pendingCount: dashboardProvider.pendingTask_PendingCount,
                            attendingCount: dashboardProvider.pendingTask_AttendingCount,
                            categoryTitle: 'Pending Task',
                            iconBgColor: const Color.fromARGB(51, 219, 211, 0),
                            iconImg: 'assets/web/icons/pendingTask.png',
                            totalCount: dashboardProvider.pendingTask_TotalCount,
                          ),
                        );
                      },
                    );
                  },
                ),
                Consumer<CustomerCareManagerDashboardProvider>(
                  builder: (context, dashboardProvider, child) {
                    return InkWell(
                      onTap: () => callNext(const ActivitiesNewStructureDashboardManager(isReadOnly: true, initialCategory: 'New customers'), context),
                      child: CategoryContainer(
                        completedVisibility: true,
                        iconColor: blue3F9D,
                        cancelledVisibility: false,
                        deleverdVisibility: false,
                        pendingVisibility: true,
                        rescheduledVisibility: true,
                        totalVisibility: true,
                        cancelledCount: 0,
                        deliveredCount: dashboardProvider.newCustomers_ActiveCount,
                        pendingCount: dashboardProvider.newCustomers_PendingCount,
                        rescheduledCount: dashboardProvider.newCustomers_RescheduledCount,
                        categoryTitle: 'New Customers',
                        iconBgColor: const Color.fromARGB(22, 44, 63, 157),
                        iconImg: 'assets/web/icons/group_add.png',
                        totalCount: dashboardProvider.newCustomers_TotalCount,
                      ),
                    );
                  },
                ),
                Consumer<CustomerCareManagerDashboardProvider>(
                  builder: (context, dashboardProvider, child) {
                    return InkWell(
                      onTap: () => callNext(const ActivitiesNewStructureDashboardManager(isReadOnly: true, initialCategory: 'Other call'), context),
                      child: CategoryContainer(
                        completedVisibility: true,
                        iconColor: black0000,
                        cancelledVisibility: false,
                        deleverdVisibility: false,
                        pendingVisibility: true,
                        rescheduledVisibility: true,
                        totalVisibility: true,
                        cancelledCount: 0,
                        deliveredCount: dashboardProvider.otherCall_CompletedCount,
                        pendingCount: dashboardProvider.otherCall_PendingCount,
                        rescheduledCount: dashboardProvider.otherCall_RescheduledCount,
                        categoryTitle: 'Other Call',
                        iconBgColor: const Color.fromARGB(20, 112, 112, 112),
                        iconImg: 'assets/web/icons/more.png',
                        totalCount: dashboardProvider.otherCall_TotalCount,
                      ),
                    );
                  },
                ),
                Consumer<CustomerCareManagerDashboardProvider>(
                  builder: (context, dashboardProvider, child) {
                    return InkWell(
                      onTap: () => callNext(const ActivitiesNewStructureDashboardManager(isReadOnly: true, initialCategory: 'Customer on vacation'), context),
                      child: CategoryContainer(
                        completedVisibility: false,
                        scale: 1,
                        iconColor: const Color(0xFFDBD300),
                        cancelledVisibility: false,
                        deleverdVisibility: false,
                        pendingVisibility: false,
                        totalVisibility: true,
                        cancelledCount: 0,
                        deliveredCount: 0,
                        pendingCount: 0,
                        categoryTitle: 'Customer on Vacation',
                        iconBgColor: const Color.fromARGB(40, 219, 212, 0),
                        iconImg: 'assets/icons/markVacation_Img.png',
                        totalCount: dashboardProvider.vacation_TotalCount,
                      ),
                    );
                  },
                ),
                Consumer<CustomerCareManagerDashboardProvider>(
                  builder: (context, dashboardProvider, child) {
                    return InkWell(
                      onTap: () =>
                          callNext(const ActivitiesNewStructureDashboardManager(isReadOnly: true, initialCategory: 'Existing customer'), context),
                      child: CategoryContainer(
                        completedVisibility: true,
                        iconColor: const Color(0xFFB11F9F),
                        cancelledVisibility: false,
                        deleverdVisibility: false,
                        pendingVisibility: true,
                        rescheduledVisibility: true,
                        totalVisibility: true,
                        cancelledCount: 0,
                        deliveredCount: dashboardProvider.existingCustomer_CompletedCount,
                        pendingCount: dashboardProvider.existingCustomer_PendingCount,
                        rescheduledCount: dashboardProvider.existingCustomer_RescheduledCount,
                        categoryTitle: 'Existing Customer',
                        iconBgColor: const Color(0xFFF8E9F6),
                        iconImg: 'assets/icons/person.png',
                        totalCount: dashboardProvider.existingCustomer_TotalCount,
                      ),
                    );
                  },
                ),
                // InkWell(
                //   onTap: () => callNext(SplitAccountScreen(), context),
                //   child: const CategoryContainer(
                //     completedVisibility: false,
                //     scale: 1,
                //     iconColor: Color(0xFF200DED),
                //     cancelledVisibility: false,
                //     deleverdVisibility: false,
                //     pendingVisibility: false,
                //     totalVisibility: true,
                //     cancelledCount: 100,
                //     deliveredCount: 100,
                //     pendingCount: 100,
                //     categoryTitle: 'Split Account',
                //     iconBgColor: Color(0xFFEEECFE),
                //     iconImg: 'assets/web/icons/doubleArrow.png',
                //     totalCount: 2,
                //   ),
                // ),
              ],
            );
          },
        )
      ],
    );
  }
}
