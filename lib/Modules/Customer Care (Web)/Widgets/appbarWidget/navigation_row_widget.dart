import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTaskProviderNew.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTasksProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activities_custom_tab_care_web.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pendingTasksHomeFor_CustomerCare.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/active_customers_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/callLoggs/call_loggs.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/service_agremen_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/addNewCustomer.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Providers/ServiceAgrementProvider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/add_customer.dart';
import 'package:riviere/Modules/Sales Executive/controller/salesExecutiveProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../views/AdvancedSearch.dart';
import '../../views/activityLogs/activities_new_structure/activities_new_structure_dashboard.dart';
import '../../views/pendingTaskNewSctructure/pending_tasks_new_dashboard.dart';
import '../showDialogs/order_trace_roadmap_dialog.dart';
import '../Container/Information_TransparentContainer.dart';
import '../Container/Offers_TransparentContainer.dart';
import '../Container/waterCombinations_TransparentContainer.dart';

class NavigationRowWidget extends StatelessWidget {
  final Color backgroundColor;
  final Color selectedItemColor;
  final Color unselectedItemColor;
  final Color textColor;
  final String? brandName;
  final TextStyle? brandTextStyle;
  final String? selectedPage;
  final EdgeInsetsGeometry? padding;
  final double? brandSpacing;
  final double? height;
  final String? from;


  const NavigationRowWidget({
    super.key,
    required this.backgroundColor,
    this.selectedItemColor = Colors.white,
    this.unselectedItemColor = Colors.white70,
    this.textColor = Colors.white,
    this.brandName = "Rivière",
    this.brandTextStyle,
    this.selectedPage,
    this.padding,
    this.brandSpacing = 40,
    this.height,
    this.from
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, carePro, child) {
        if (carePro.isReadOnly) {
          return const SizedBox.shrink();
        }
        // Determine background color based on 'from' parameter
        Color bgColor = backgroundColor;
        DecorationImage? bgImage;
        
        // if (from == 'home') {
        //   bgColor = const Color(0xFF122CB1);
        //   // bgImage = const DecorationImage(
        //   //   image: AssetImage("assets/web/waterImageAppBar.png"),
        //   //   fit: BoxFit.fill,
        //   // );
        // } else if (from == 'Table') {
        //   bgColor = Colors.white;
        //   bgImage = null;
        // }
        
        return SizedBox(
          width: double.infinity,
          height: 60,
          child: Container(
            decoration: BoxDecoration(
              color: bgColor,
              image: bgImage,
            ),
            padding: padding ?? const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
            children: [
              // Brand Section

              from == 'home'
                  ? MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (context) =>
                                const OrderTraceRoadmapDialog(),
                          );
                        },
                        child: Image.asset(
                          "assets/riviere.png",
                          scale: 3,
                          color: Colors.white,
                        ),
                      ),
                    )
                  : const SizedBox(),
              from == 'home'? SizedBox(
                // width: MediaQuery.of(context).size.width * 0.18,
                width :20
              ): SizedBox(
                // width: MediaQuery.of(context).size.width * 0.10,
              ),
              // Navigation Items
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minWidth: constraints.maxWidth),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                    // Activities
                    _buildNavigationItem(
                      context: context,
                      label: "Activities",

                      icon:"assets/web/customer_care/activites_icon.png" ,
                      isSelected: selectedPage == "Activities",
                      from: from ?? 'home',
                      onTap: ()  {
                        // carePro.fetchActivityRegions();
                        carePro.selectCategoryListing();
                        callNext(const ActivitiesNewStructure(), context);
                        // carePro.fetchInitalActivities("TICKET");
                        carePro.fetchInitalActivities("PHONEORDER");
                        // carePro.fetchAgentsData("",context);
                        // carePro. selectedTabIndex = 0;
                        // carePro.isActivityFilterActive = false;
                        // callNext(const ActivitiesCustomTabCareWeb(), context);

                        Future.microtask(() {
                          // carePro.fetchAllActivitiesPhoneOrderCount();
                          carePro.fetchTicketCounts();
                          // carePro.fetchAllActivitiesTicketRaisedCount();
                          carePro.fetchAllActivitiesCount();
                        });
                      },
                    ),

                    // Pending Task
                    Consumer3<MainProvider,PendingTasksProvider,PendingTaskProviderNew>(
                        builder: (context1,mainPro,pendingTaskPro,pendingTaskProNew,child) {
                        return _buildNavigationItem(
                          context: context,
                          from: from ?? 'home',

                          label: "Pending Task",
                          icon: "assets/web/customer_care/pending_tasks_icon.png",
                          isSelected: selectedPage == "Pending Task",
                          onTap: () async {
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (BuildContext context) {
                                return Center(
                                  child: Image.asset(
                                    'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                    height: 300,
                                    width: 300,
                                  ),
                                );
                              },
                            );
                            // Reset filters
                            pendingTaskPro.isPendingTskFilterActive = false;
                            carePro.fetchAgentsData("",context);

                            await pendingTaskPro.getPendingTasksHeaderCount();
                            await pendingTaskPro.fetchAllStatusCounts(); // Fetch all status counts for dashboard

                            // Trigger initial data fetch
                            await pendingTaskProNew.selectCategory('All', context);

                            // Navigate to dashboard
                            if (context.mounted) {
                              Navigator.of(context)
                                  .pop(); // Close loading dialog
                              callNext(
                                  const PendingTasksDashboard(),
                                  context);
                            }                          },
                          showBadge: pendingTaskPro.totalallCount > 0,
                          badgeCount: pendingTaskPro.totalallCount,
                        );
                      }
                    ),

                    // Chats
                    // _buildNavigationItem(
                    //   from: from ?? 'home',
                    //
                    //   context: context,
                    //   label: "Chats",
                    //   icon: Icons.chat_bubble_outline,
                    //   isSelected: selectedPage == "Chats",
                    //   onTap: () {
                    //     // Add chat navigation logic here
                    //   },
                    // ),

                    // Customers
                    Consumer<CustomerCareWebMainProvider>(
                      builder: (context1, val, child) {
                        return _buildNavigationItem(
                          from: from ?? 'home',

                          context: context,
                          label: "Customers",
                          icon:"assets/web/customer_care/customers_icon.png",
                          isSelected: selectedPage == "Customers",
                          onTap: () {
                            val.resetFilters();
                            val.clearDateFilters();
                            val.resetActiveCusFilter();
                            val.refreshCustomers();
                            val.isActiveCustomerFilterBool = false;
                            callNext(ActiveCustomersScreen(), context);
                          },
                        );
                      }
                    ),

                    // Add Customer
                    Consumer<SalesExecutiveProvider>(
                      builder: (context26, salesProvider, child) {
                        return _buildNavigationItem(
                          from: from ?? 'home',

                          context: context,
                          label: "Add Customer",
                          icon: "assets/web/customer_care/add_customer_icon.png",
                          isSelected: selectedPage == "Add Customer",
                          onTap: () async {
                            callNext(const AddNewCustomerScreen(), context);
                          },
                        );
                      }
                    ),

                    // Agreements
                    Consumer<ServiceAgreementProvider>(
                      builder: (context, servicePro, child) {
                        return _buildNavigationItem(
                          from: from ?? 'home',

                          context: context,
                          label: "Agreements",
                          icon: "assets/web/customer_care/agreements_icon.png",
                          isSelected: selectedPage == "Agreements",
                          onTap: () async {
                            servicePro.resetPendingFilters();
                            servicePro.fetchActivityRegions();
                            servicePro.initializeTabOptions(context, 'home');
                            servicePro.fetchCountOfTotalAgreements("ALL", 'home', context);
                            servicePro.fetchInitalPendingTasks("ALL", 'home', context);
                            servicePro.isAgreementFilterBool = false;
                            callNext(const ServiceAgremenScreen(fromWhere: 'home'), context);
                          },
                        );
                      }
                    ),

                    // Call Logs
                    // _buildNavigationItem(
                    //   from: from ?? 'home',
                    //   context: context,
                    //   label: "Call Logs",
                    //   icon: "assets/web/customer_care/call_logs_icon.png",
                    //   isSelected: selectedPage == "Call Logs",
                    //   onTap: () {
                    //     callNext(CallLoggs(fromWhere: 'home'), context);
                    //   },
                    // ),
                    // Water Combinations
                    Consumer<AdminProvider>(
                      builder: (context,adminPro,child) {
                        return _buildNavigationItem(
                          from: from ?? 'home',
                          context: context,
                          label: "Compositions",
                          icon: "assets/web/customer_care/watercombination_image.png",
                          isSelected: selectedPage == "Water Combinations",
                          onTap: () async{
                            context
                                .read<CustomerCareWebMainProvider>()
                                .getOffersForCC();
                           await  adminPro.fetchCompositions();
                            showGeneralDialog(
                              barrierLabel: "Label",
                              barrierDismissible: true,
                              barrierColor: Colors.black.withOpacity(0.5),
                              transitionDuration:
                              const Duration(milliseconds: 700),
                              context: context,
                              pageBuilder: (context, anim1, anim2) {
                                return const Align(
                                  alignment: Alignment.bottomCenter,
                                  child:
                                  waterCombinations_TransparentContainer(),
                                );
                              },
                              transitionBuilder:
                                  (context, anim1, anim2, child) {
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
                        );
                      }
                    ),  // Call Logs
                    _buildNavigationItem(
                      from: from ?? 'home',
                      context: context,
                      label: "Offers",
                      icon: "assets/web/icons/offers.png",
                      isSelected: selectedPage == "Offers",
                      onTap: () {
                        context
                            .read<CustomerCareWebMainProvider>()
                            .getOffersForCC();
                        showGeneralDialog(
                          barrierLabel: "Label",
                          barrierDismissible: true,
                          barrierColor: Colors.black.withOpacity(0.5),
                          transitionDuration:
                          const Duration(milliseconds: 700),
                          context: context,
                          pageBuilder: (context, anim1, anim2) {
                            return const Align(
                              alignment: Alignment.bottomCenter,
                              child: Offers_TransparentContainer(),
                            );
                          },
                          transitionBuilder:
                              (context, anim1, anim2, child) {
                            return SlideTransition(
                              position: Tween(
                                  begin: const Offset(0, 1),
                                  end: const Offset(0, 0))
                                  .animate(anim1),
                              child: child,
                            );
                          },
                        );

                        // showDialog(
                        //   context: context,
                        //   builder: (context) {
                        //     return Information_TransparentContainer();
                        //   },
                        // );
                      },
                    ),
                    // notification
                    _buildNavigationItem(
                      from: from ?? 'home',
                      context: context,
                      label: "Notification",
                      icon: "assets/web/storeManager/notification-01.png",
                      isSelected: selectedPage == "Notification",
                      onTap: () async {
                        await context
                            .read<CustomerCareWebMainProvider>()
                            .fetchNotifications();
                        showGeneralDialog(
                          barrierLabel: "Label",
                          barrierDismissible: true,
                          barrierColor: Colors.black.withOpacity(0.5),
                          transitionDuration:
                          const Duration(milliseconds: 700),
                          context: context,
                          pageBuilder: (context, anim1, anim2) {
                            return const Align(
                              alignment: Alignment.bottomCenter,
                              child: Information_TransparentContainer(),
                            );
                          },
                          transitionBuilder:
                              (context, anim1, anim2, child) {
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
                    ),
                   from=='home'? Tooltip(
                      message: "F2 - Advanced Search",
                      waitDuration: Duration(milliseconds: 300),
                      child: InkWell(
                        onTap: () {
                          final careProRead = context
                              .read<CustomerCareWebMainProvider>();
                          careProRead.loadMoreCount = 10;
                          clearProValues(context);
                          careProRead.setDeliveryDayName(null,
                              -1); // Reset to null to show hint
                          careProRead.toggleRegion(
                              '', ''); // Reset to empty strings
                          // _customerFormData.emiratesController.clear(); // Clear the controller
                          // _customerMessageController.clear();
                          callNext(const AdvancedSearch(), context);
                        },
                        child: Container(
                          height: height,
                          decoration: BoxDecoration(
                              color: blueF3FF,
                              borderRadius:
                              BorderRadius.circular(12)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  "assets/web/icons/AdvancedSearch.png",
                                  scale: 5.5,
                                ),
                                sizedBoxWT8,
                                Text_Widget(
                                  text: "Advanced Search",
                                  fontSize: font14,
                                  fontweight: wt700,
                                  color: blue3F9D,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ):const SizedBox(width: 0,),
                  ],
                ),
              ),
            );
          },
        ),
      ),
            ],
            ),
          ),
        );
      }
    );
  }

  Widget _buildNavigationItem({
    required BuildContext context,
    required String label,
    required String icon,
    required bool isSelected,
    required VoidCallback onTap,
    required String from,

    bool showBadge = false,
    int? badgeCount,
  }) {
    // Determine colors based on 'from' parameter
    Color itemColor;
    if (from == 'home') {
      // Home: white for both selected and unselected
      itemColor = Colors.white;
    } else if (from == 'Table') {
      // Table: blue if selected, grey if unselected
      itemColor = isSelected ? blue3598 : Colors.grey;
    } else {
      // Default fallback
      itemColor = isSelected ? selectedItemColor : unselectedItemColor;
    }
    
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            icon,
            color: itemColor,
            width: 19,
            height: 19,

          ),
          SizedBox(width: 8),
          
          Text(
            label,
            style: GoogleFonts.poppins(
              color: itemColor,
              fontSize: 15,
              fontWeight:  FontWeight.w400,
            ),
          ),
          if (showBadge && badgeCount != null && badgeCount > 0)
            Container(
              margin: EdgeInsets.only(left: 8),
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '$badgeCount',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
