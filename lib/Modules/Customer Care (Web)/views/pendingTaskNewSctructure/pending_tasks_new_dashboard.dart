import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activityLogs/activities_new_structure/activities_new_structure_dashboard.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import '../../modalClass/activityModel.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart' as myColors;
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/pendingTaskProviderNew.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../../Widgets/appbarWidget/navigation_row_widget.dart';
import '../HomeScreen_CustomerCare.dart';
import '../PendingTasksForCustomerCare/loadMoreForPendingTask.dart';
import '../Pending_task_CC_new_design/callType_description_widgets.dart';

// Data model for pending tasks
class PendingTask {
  final String id;
  final String type;
  final String title;
  final String assignee;
  final String date;
  final String time;
  final String status;
  final String description;
  final Map<String, String> details;

  PendingTask({
    required this.id,
    required this.type,
    required this.title,
    required this.assignee,
    required this.date,
    required this.time,
    required this.status,
    required this.description,
    required this.details,
  });
}

// Main Pending Tasks Dashboard
class PendingTasksDashboard extends StatefulWidget {
  const PendingTasksDashboard({super.key});

  @override
  State<PendingTasksDashboard> createState() => _PendingTasksDashboardState();
}

class _PendingTasksDashboardState extends State<PendingTasksDashboard> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // Set today's date as default date filter when opening for all call types
      final pendPro =
          Provider.of<PendingTasksProvider>(context, listen: false);
      final pendProNew =
          Provider.of<PendingTaskProviderNew>(context, listen: false);

      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      pendPro.setActivityAllDate(
        DateRangePickerSelectionChangedArgs(
          PickerDateRange(today, today),
        ),
      );
      pendPro.fetchInitalPendingTasks(pendProNew.selectedCategory, context);
      pendPro.fetchAllStatusCounts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return const PendingTasksScreen();
  }
}

class PendingTasksScreen extends StatelessWidget {
  const PendingTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Row(
        children: [
          // Left Sidebar
          const LeftSidebar(),
          // Main Content
          Consumer<PendingTaskProviderNew>(
              builder: (context1, provider, child) {
            return ValueListenableBuilder<String>(
              valueListenable: provider.thisPage,
              builder: (context, pageValue, child) {
                return Expanded(
                  child: Column(
                    children: [
                      pageValue == 'listing'
                          ? const SizedBox(
                              height: 60,
                              child: NavigationRowWidget(
                                backgroundColor: Colors.transparent,
                                selectedItemColor: Colors.white,
                                unselectedItemColor: Colors.white70,
                                textColor: Colors.white,
                                brandName: "Rivière",
                                selectedPage: "Pending Task",
                                padding: EdgeInsets.symmetric(
                                    horizontal: 30, vertical: 15),
                                brandSpacing: 50,
                                from: "Table",
                              ),
                            )
                          : const SizedBox(),
                      pageValue == 'listing'
                          ? Expanded(
                              child: Column(
                                children: [
                                  // Top Header
                                  const TopHeader(),
                                  // Status Summary Bar
                                  // Main Content Area
                                  Expanded(
                                    child: Container(
                                      margin: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                         boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.1),
                                            spreadRadius: 1,
                                            blurRadius: 4,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: const TasksListPanel(),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : const Expanded(
                              child: PendingTaskCallTypeDescription())],
                  ),
                );
              },
            );
          }),
        ],
      ),
    );
  }
}

// Left Sidebar
class LeftSidebar extends StatelessWidget {
  const LeftSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PendingTaskProviderNew>(
      builder: (context, provider, child) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          width: provider.isCollapsed ? 100 : 250,
          color: Colors.black,
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(),
                child: Row(
                  children: [
                    // Back icon - fade out when collapsed
                    AnimatedOpacity(
                      duration: const Duration(milliseconds: 300),
                      opacity: 1,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        // width: provider.isCollapsed ? 0 : 20,
                        child: InkWell(
                            onTap: () {
                              if (provider.thisPage.value == 'listing') {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        HomeScreen_CustomerCare(), // 👈 Replace with your page
                                  ),
                                  (route) =>
                                      false, // removes all previous routes
                                );
                              } else {
                                provider.changeThisPageValue('listing');
                              }
                            },
                            child: const Icon(Icons.arrow_back,
                                color: Colors.white, size: 20)),
                      ),
                    ),

                    // Spacing
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: provider.isCollapsed ? 0 : 12,
                    ),
                    // Title text with fade transition
                    Expanded(
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 300),
                        opacity: provider.isCollapsed ? 0 : 1,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          child: provider.isCollapsed
                              ? const SizedBox.shrink()
                              : Text(
                                  'Pending Task',
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),
                    ),
                    // Collapse button
                    ValueListenableBuilder<String>(
                      valueListenable: provider.thisPage,
                      builder: (context, pageValue, child) {
                        return pageValue == 'listing'
                            ? GestureDetector(
                                onTap: () => provider.toggleCollapse(),
                                child: Container(
                                  height: 34,
                                  width: 34,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: const Color(0xFFF2F2F2),
                                  ),
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: AnimatedRotation(
                                        turns: provider.isCollapsed ? 0.5 : 0,
                                        duration:
                                            const Duration(milliseconds: 300),
                                        child: Image.asset(
                                            'assets/web/menucollapse.png'),
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            : const SizedBox.shrink();
                      },
                    ),
                  ],
                ),
              ),
              // Menu Items
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  children: [
                    Consumer<PendingTasksProvider>(
                        builder: (context, pendingTasksProvider, child) {
                      return _buildMenuItem(
                        icon: "assets/icons/all.png",
                        title: 'All',
                        count: pendingTasksProvider.totalallCount,
                        isSelected: provider.selectedCategory == 'All',
                        onTap: ()  =>
                             provider.selectCategory('All', context),
                      );
                    }),

                    // Consumer<PendingTasksProvider>(
                    //     builder: (context, pendingTasksProvider, child) {
                    //   return _buildMenuItem(
                    //     icon: "assets/web/icons/pendingTaskSupport.png",
                    //     title: 'Assigned to Call Centre',
                    //     count: 0,
                    //     // pendingTasksProvider.totalAssignToCallCenterCount,
                    //     isSelected: provider.selectedCategory ==
                    //         'Assigned to Call Centre',
                    //     // onTap: () async => await provider.selectCategory('Assigned to Call Centre', context),
                    //     onTap: () => {},
                    //   );
                    // }),
                    const Divider(height: 2),

                    Selector2<PendingTasksProvider, PendingTaskProviderNew,
                        Map<String, dynamic>>(
                      selector: (_, p1, p2) => {
                        "count": p1.getCountForCallType('PHONEORDER'),
                        "selected": p2.selectedCategory,
                      },
                      builder: (context, data, child) {
                        final p2 = Provider.of<PendingTaskProviderNew>(
                          context,
                          listen: false,
                        );

                        return _buildMenuItem(
                          icon: "assets/web/icons/phoneoRDERbLACKcOLOR.png",
                          title: 'Phone Orders',
                          count: data["count"],
                          isSelected: data["selected"] == 'Phone Orders',
                          onTap: () {
                            p2.selectCategory('Phone Orders', context);
                          },
                          onTapExtra: () {
                            final carePro =
                                context.read<CustomerCareWebMainProvider>();
                            carePro.clearActivityController();
                            carePro.resetAndFetchActivities(
                                carePro.selectedCategory);
                          },
                        );
                      },
                    ),

                    Consumer<PendingTasksProvider>(
                        builder: (context, pendingTasksProvider, child) {
                      return _buildMenuItem(
                        icon: "assets/web/icons/ticket.png",
                        title: 'Tickets Raised',
                        count:
                            pendingTasksProvider.getCountForCallType('TICKET'),
                        isSelected:
                            provider.selectedCategory == 'Tickets Raised',
                        onTap: ()  =>  provider.selectCategory(
                            'Tickets Raised', context),
                        onTapExtra: () {
                          final carePro =
                              context.read<CustomerCareWebMainProvider>();
                          carePro.clearActivityController();
                          carePro.resetAndFetchActivities(
                              carePro.selectedCategory);
                        },
                      );
                    }),
                    Consumer<PendingTasksProvider>(
                        builder: (context, pendingTasksProvider, child) {
                      return _buildMenuItem(
                        icon: "assets/web/icons/locationShiftedBlbColor.jpg",
                        title: 'Shift Location',
                        count: pendingTasksProvider
                            .getCountForCallType('SHIFT_LOCATION'),
                        isSelected:
                            provider.selectedCategory == 'Location Shifted',
                        onTap: ()  =>  provider.selectCategory(
                            'Location Shifted', context),
                        onTapExtra: () {
                          final carePro =
                              context.read<CustomerCareWebMainProvider>();
                          carePro.clearActivityController();
                          carePro.resetAndFetchActivities(
                              carePro.selectedCategory);
                        },
                      );
                    }),
                    Consumer<PendingTasksProvider>(
                        builder: (context, pendingTasksProvider, child) {
                      return _buildMenuItem(
                        icon: "assets/icons/return_product_img.png",
                        title: 'Return Product',
                        count: pendingTasksProvider
                            .getCountForCallType('PRODUCT RETURN'),
                        isSelected:
                            provider.selectedCategory == 'Return Product',
                        onTap: ()  =>  provider.selectCategory(
                            'Return Product', context),
                        onTapExtra: () {
                          final carePro =
                              context.read<CustomerCareWebMainProvider>();
                          carePro.clearActivityController();
                          carePro.resetAndFetchActivities(
                              carePro.selectedCategory);
                        },
                      );
                    }),
                    Consumer<PendingTasksProvider>(
                        builder: (context, pendingTasksProvider, child) {
                      return _buildMenuItem(
                        icon: "assets/web/icons/serviceBlKcOLORIcons.jpg",
                        title: 'Service Request',
                        count: pendingTasksProvider
                            .getCountForCallType('SERVICE_REQUEST'),
                        isSelected:
                            provider.selectedCategory == 'Service Request',
                        onTap: ()  =>  provider.selectCategory(
                            'Service Request', context),
                        onTapExtra: () {
                          final carePro =
                              context.read<CustomerCareWebMainProvider>();
                          carePro.clearActivityController();
                          carePro.resetAndFetchActivities(
                              carePro.selectedCategory);
                        },
                      );
                    }),
                    Consumer<PendingTasksProvider>(
                        builder: (context, pendingTasksProvider, child) {
                      return _buildMenuItem(
                        icon: "assets/icons/newCustomerBlkColor.png",
                        title: 'New Customer',
                        count: pendingTasksProvider
                            .getCountForCallType('NEW CUSTOMER'),
                        isSelected: provider.selectedCategory == 'New Customer',
                        onTap: ()  =>  provider.selectCategory(
                            'New Customer', context),
                        onTapExtra: () {
                          final carePro =
                              context.read<CustomerCareWebMainProvider>();
                          carePro.clearActivityController();
                          carePro.resetAndFetchActivities(
                              carePro.selectedCategory);
                        },
                      );
                    }),
                    Consumer<PendingTasksProvider>(
                        builder: (context, pendingTasksProvider, child) {
                      return _buildMenuItem(
                        icon: "assets/icons/newCustomerBlkColor.png",
                        title: 'Existing Customer',
                        count: pendingTasksProvider
                            .getCountForCallType('EXISTING CUSTOMER'),
                        isSelected: provider.selectedCategory == 'Existing Customer',
                        onTap: ()  =>  provider.selectCategory(
                            'Existing Customer', context),
                        onTapExtra: () {
                          final carePro =
                              context.read<CustomerCareWebMainProvider>();
                          carePro.clearActivityController();
                          carePro.resetAndFetchActivities(
                              carePro.selectedCategory);
                        },
                      );
                    }),
                    Consumer<PendingTasksProvider>(
                        builder: (context, pendingTasksProvider, child) {
                      return _buildMenuItem(
                        icon: "assets/web/icons/newCusBlkColor.jpg",
                        title: 'New Connection',
                        count: pendingTasksProvider
                            .getCountForCallType('NEW_CONNECTION'),
                        isSelected:
                            provider.selectedCategory == 'New Connection',
                        onTap: ()  =>  provider.selectCategory(
                            'New Connection', context),
                        onTapExtra: () {
                          final carePro =
                              context.read<CustomerCareWebMainProvider>();
                          carePro.clearActivityController();
                          carePro.resetAndFetchActivities(
                              carePro.selectedCategory);
                        },
                      );
                    }),
                    Consumer<PendingTasksProvider>(
                        builder: (context, pendingTasksProvider, child) {
                      return _buildMenuItem(
                        icon: "assets/web/icons/otherIconBlkColor.png",
                        title: 'Other',
                        count: pendingTasksProvider
                            .getCountForCallType('OTHERCALL'),
                        isSelected: provider.selectedCategory == 'Other',
                        onTap: ()  =>
                             provider.selectCategory('Other', context),
                        onTapExtra: () {
                          final carePro =
                              context.read<CustomerCareWebMainProvider>();
                          carePro.clearActivityController();
                          carePro.resetAndFetchActivities(
                              carePro.selectedCategory);
                        },
                      );
                    }),
                    // _buildMenuItem(
                    //   icon: "assets/icons/all.png",
                    //   title: 'Split Account',
                    //   count: 10,
                    //   isSelected: provider.selectedCategory == 'Split Account',
                    //   onTap: () => provider.selectCategory('Split Account'),
                    // ),
                    Consumer<PendingTasksProvider>(
                        builder: (context, pendingTasksProvider, child) {
                      return _buildMenuItem(
                        icon: "assets/icons/call.png",
                        title: 'Call Back',
                        count: pendingTasksProvider
                            .getCountForCallType('CALL_BACK'),
                        isSelected: provider.selectedCategory == 'Call Back',
                        onTap: ()  =>
                             provider.selectCategory('Call Back', context),
                        onTapExtra: () {
                          final carePro =
                              context.read<CustomerCareWebMainProvider>();
                          carePro.clearActivityController();
                          carePro.resetAndFetchActivities(
                              carePro.selectedCategory);
                        },
                      );
                    }),
                    Consumer<PendingTasksProvider>(
                        builder: (context, pendingTasksProvider, child) {
                      return _buildMenuItem(
                        icon: "assets/icons/canceldsricon.png",
                        title: 'Cancelled Orders',
                        count: pendingTasksProvider
                            .getCountForCallType('Cancelled'),
                        isSelected:
                            provider.selectedCategory == 'Cancelled Orders',
                        onTap: ()  =>  provider.selectCategory(
                            'Cancelled Orders', context),
                        onTapExtra: () {
                          final carePro =
                              context.read<CustomerCareWebMainProvider>();
                          carePro.clearActivityController();
                          carePro.resetAndFetchActivities(
                              carePro.selectedCategory);
                        },
                      );
                    }),
                    Consumer<PendingTasksProvider>(
                        builder: (context, pendingTasksProvider, child) {
                      return _buildMenuItem(
                        icon: "assets/web/icons/reschedule.png",
                        title: 'Rescheduled Orders',
                        count: pendingTasksProvider
                            .getCountForCallType('Rescheduled'),
                        isSelected:
                            provider.selectedCategory == 'Rescheduled Orders',
                        onTap: ()  =>  provider.selectCategory(
                            'Rescheduled Orders', context),
                        onTapExtra: () {
                          final carePro =
                              context.read<CustomerCareWebMainProvider>();
                          carePro.clearActivityController();
                          carePro.resetAndFetchActivities(
                              carePro.selectedCategory);
                        },
                      );
                    }),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMenuItem({
    required String icon,
    required String title,
    required int count,
    bool isSelected = false,
    required VoidCallback onTap,
    VoidCallback? onTapExtra,
  }) {
    return Consumer<PendingTaskProviderNew>(
      builder: (context, provider, child) {
        return InkWell(
          onTap: () {
            onTap();
            onTapExtra?.call();
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            width: provider.isCollapsed ? 104 : 210,
            height: 45,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            padding:
                EdgeInsets.symmetric(horizontal: provider.isCollapsed ? 8 : 8),
            decoration: BoxDecoration(
              color: isSelected ? Colors.blue[600] : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Icon (always visible)
                Image.asset(
                  icon,
                  width: 20,
                  height: 20,
                  color: isSelected ? Colors.white : Colors.white,
                ),
                // Spacing
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: provider.isCollapsed ? 8 : 8,
                ),

                // Title text with fade transition
                if (!provider.isCollapsed)
                  Expanded(
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 300),
                      opacity: provider.isCollapsed ? 0 : 1,
                      child: Text(
                        title,
                        style: GoogleFonts.poppins(
                          color: isSelected ? Colors.white : Colors.white,
                          fontSize: 13,
                          fontWeight:
                              isSelected ? FontWeight.w400 : FontWeight.normal,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),

                // Spacer when collapsed
                if (provider.isCollapsed && !isSelected)
                  const Expanded(child: SizedBox()),

                // Count (always visible)
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: provider.isCollapsed ? 4 : 6,
                      vertical: provider.isCollapsed ? 1 : 2,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.grey : Colors.grey,
                      borderRadius:
                          BorderRadius.circular(provider.isCollapsed ? 8 : 10),
                      // border: Border.all(
                      //   color: isSelected ? Colors.red[300]! : Colors.red[200]!,
                      //   width: 1,
                      // ),
                    ),
                    child: Text(
                      count.toString(),
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: provider.isCollapsed ? 10 : 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Top Header
class TopHeader extends StatelessWidget {
  const TopHeader({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    double baseFontSize = (screenWidth / 1920) * 14;

    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Consumer4<PendingTasksProvider, CustomerCareWebMainProvider,
        MainProvider, PendingTaskProviderNew>(
      builder: (context, care2, val4, mProvider, proNew, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          child: Row(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      // Search bar
                      Container(
                        width: width / 7.4,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: const Color(0xfff9B9B9B)),
                        ),
                        child: TextFormField(
                          controller: care2.pendingSearchController,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            prefixIcon: Icon(Icons.search,
                                color: Colors.grey, size: width / 70),
                            hintText: "Search Customer Name, ID,Code",
                            hintStyle: const TextStyle(
                                color: Colors.grey, fontSize: 14),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide.none),
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),

                      Consumer<PendingTasksProvider>(
                          builder: (context, pendPro, child) {
                        return Row(
                          children: [
                            // GestureDetector(
                            //   onTap: () {
                            //     showDialog(
                            //       context: context,
                            //       builder: (context) => AlertDialog(
                            //         title: const Text(" Date ",
                            //             style: TextStyle(
                            //               fontWeight: FontWeight.w400,
                            //               fontSize: 14,
                            //               color: Colors.black,
                            //             )),
                            //         content: SizedBox(
                            //           height: 300,
                            //           width: 300,
                            //           child: SfDateRangePicker(
                            //             // maxDate: mProvider.selectedCategoryNotifier.value == "Assigned to Call Center" && mProvider.selectedSecondNotifier.value=="New Customer"?DateTime.now():DateTime(2100),
                            //             selectionMode:
                            //                 DateRangePickerSelectionMode.range,
                            //             onSelectionChanged:
                            //                 (DateRangePickerSelectionChangedArgs
                            //                     args) {
                            //               if (args.value is PickerDateRange) {
                            //                 pendPro.setActivityAllDate(args);
                            //               }
                            //             },
                            //             initialSelectedRange: PickerDateRange(
                            //                 pendPro.fromDate, pendPro.toDate),
                            //             maxDate: DateTime.now(),
                            //           ),
                            //         ),
                            //         actions: [
                            //           TextButton(
                            //             onPressed: () => Navigator.pop(context),
                            //             child: const Text("OK"),
                            //           ),
                            //           TextButton(
                            //             onPressed: () {
                            //               pendPro.setActivityAllDateClear();
                            //             },
                            //             child: const Text("Clear"),
                            //           ),
                            //         ],
                            //       ),
                            //     );
                            //   },
                            //   child: Container(
                            //     height: 40,
                            //     padding: const EdgeInsets.symmetric(
                            //         horizontal: 10, vertical: 8),
                            //     decoration: BoxDecoration(
                            //       border: Border.all(
                            //           color: const Color(0xfff9B9B9B)),
                            //       borderRadius: BorderRadius.circular(30),
                            //     ),
                            //     child: Row(
                            //       children: [
                            //         const Icon(Icons.calendar_month,
                            //             size: 16, color: Colors.black),
                            //         const SizedBox(width: 5),
                            //         Text(
                            //           pendPro.fromDate != null &&
                            //                   pendPro.toDate != null
                            //               ? "${pendPro.fromDate!.day}/${pendPro.fromDate!.month}/${pendPro.fromDate!.year} - ${pendPro.toDate!.day}/${pendPro.toDate!.month}/${pendPro.toDate!.year}"
                            //               : " Date ",
                            //           style: TextStyle(
                            //             fontSize: 14,
                            //             color: pendPro.fromDate != null &&
                            //                     pendPro.toDate != null
                            //                 ? Colors.black
                            //                 : myColors.grey9B9B,
                            //           ),
                            //         ),
                            //       ],
                            //     ),
                            //   ),
                            // ),

                            GestureDetector(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    bool isManual = false;

                                    final startController =
                                        TextEditingController(
                                      text: pendPro.fromDate != null
                                          ? "${pendPro.fromDate!.day.toString().padLeft(2, '0')}/${pendPro.fromDate!.month.toString().padLeft(2, '0')}/${pendPro.fromDate!.year}"
                                          : "",
                                    );
                                    final endController = TextEditingController(
                                      text: pendPro.toDate != null
                                          ? "${pendPro.toDate!.day.toString().padLeft(2, '0')}/${pendPro.toDate!.month.toString().padLeft(2, '0')}/${pendPro.toDate!.year}"
                                          : "",
                                    );

                                    String? startError;
                                    String? endError;

                                    return StatefulBuilder(
                                        builder: (context, setState) {
                                      // ✅ DD/MM/YYYY auto-format helper
                                      void autoFormat(
                                          TextEditingController controller,
                                          String value) {
                                        String digits =
                                            value.replaceAll('/', '');
                                        if (digits.length > 8)
                                          digits = digits.substring(0, 8);

                                        String formatted = '';
                                        for (int i = 0;
                                            i < digits.length;
                                            i++) {
                                          if (i == 2 || i == 4)
                                            formatted += '/';
                                          formatted += digits[i];
                                        }

                                        if (formatted != controller.text) {
                                          controller.value = TextEditingValue(
                                            text: formatted,
                                            selection: TextSelection.collapsed(
                                                offset: formatted.length),
                                          );
                                        }
                                      }

                                      // ✅ Validate date string DD/MM/YYYY
                                      DateTime? parseDate(String text) {
                                        try {
                                          final parts = text.trim().split('/');
                                          if (parts.length != 3) return null;
                                          final day = int.parse(parts[0]);
                                          final month = int.parse(parts[1]);
                                          final year = int.parse(parts[2]);
                                          if (month < 1 || month > 12)
                                            return null;
                                          if (day < 1 || day > 31) return null;
                                          if (year < 2000 || year > 2100)
                                            return null;
                                          return DateTime(year, month, day);
                                        } catch (_) {
                                          return null;
                                        }
                                      }

                                      return AlertDialog(
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(20)),
                                        title: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              isManual
                                                  ? "Enter Dates"
                                                  : "Select Date",
                                              style:
                                                  const TextStyle(fontSize: 16),
                                            ),
                                            IconButton(
                                              icon: Icon(
                                                isManual
                                                    ? Icons.calendar_month
                                                    : Icons.edit,
                                                color: Colors.blue,
                                              ),
                                              onPressed: () {
                                                setState(() {
                                                  isManual = !isManual;
                                                  startError = null;
                                                  endError = null;
                                                });
                                              },
                                            ),
                                          ],
                                        ),
                                        content: SizedBox(
                                          height: 300,
                                          width: 320,
                                          child: isManual
                                              ? Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    const SizedBox(height: 20),

                                                    // ✅ From Date field
                                                    TextField(
                                                      controller:
                                                          startController,
                                                      keyboardType:
                                                          TextInputType.number,
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter
                                                            .digitsOnly,
                                                        LengthLimitingTextInputFormatter(
                                                            8),
                                                        DateInputFormatter(),
                                                      ],
                                                      decoration:
                                                          InputDecoration(
                                                        labelText:
                                                            "From Date (DD/MM/YYYY)",
                                                        hintText: "01/01/2025",
                                                        errorText: startError,
                                                        border:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(12),
                                                        ),
                                                      ),
                                                      onChanged: (value) {
                                                        setState(() => startError =
                                                            null); // ✅ Keep only this
                                                      },
                                                    ),

                                                    const SizedBox(height: 20),

                                                    // ✅ To Date field
                                                    TextField(
                                                      controller: endController,
                                                      keyboardType:
                                                          TextInputType.number,
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter
                                                            .digitsOnly,
                                                        LengthLimitingTextInputFormatter(
                                                            8),
                                                        DateInputFormatter(),
                                                      ],
                                                      decoration:
                                                          InputDecoration(
                                                        labelText:
                                                            "To Date (DD/MM/YYYY)",
                                                        hintText: "30/01/2025",
                                                        errorText: endError,
                                                        border:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(12),
                                                        ),
                                                      ),
                                                      onChanged: (value) {
                                                        setState(() => endError =
                                                            null); // ✅ Keep only this
                                                      },
                                                    ),
                                                  ],
                                                )
                                              : SfDateRangePicker(
                                                  selectionMode:
                                                      DateRangePickerSelectionMode
                                                          .range,
                                                  onSelectionChanged: (args) {
                                                    if (args.value
                                                        is PickerDateRange) {
                                                      pendPro
                                                          .setActivityAllDate(
                                                              args);
                                                    }
                                                  },
                                                  initialSelectedRange:
                                                      PickerDateRange(
                                                          pendPro.fromDate,
                                                          pendPro.toDate),
                                                  maxDate: DateTime(2100),
                                                ),
                                        ),
                                        actions: [
                                          // Clear button
                                          TextButton(
                                            onPressed: () {
                                              pendPro.setActivityAllDateClear();
                                              pendPro.fetchAllStatusCounts();
                                              Navigator.pop(context);
                                            },
                                            child: const Text("Clear",
                                                style: TextStyle(
                                                    color: Colors.red)),
                                          ),

                                          // OK button
                                          TextButton(
                                            onPressed: () {
                                              if (isManual) {
                                                final start = parseDate(
                                                    startController.text);
                                                final end = parseDate(
                                                    endController.text);

                                                bool hasError = false;

                                                if (start == null) {
                                                  setState(() => startError =
                                                      "Invalid date (DD/MM/YYYY)");
                                                  hasError = true;
                                                }
                                                if (end == null) {
                                                  setState(() => endError =
                                                      "Invalid date (DD/MM/YYYY)");
                                                  hasError = true;
                                                }
                                                if (!hasError &&
                                                    end!.isBefore(start!)) {
                                                  setState(() => endError =
                                                      "End date must be after start date");
                                                  hasError = true;
                                                }

                                                if (hasError) return;

                                                pendPro.setActivityAllDate(
                                                  DateRangePickerSelectionChangedArgs(
                                                    PickerDateRange(
                                                        start!, end!),
                                                  ),
                                                );
                                              }
                                              pendPro.fetchAllStatusCounts();
                                              Navigator.pop(context);
                                            },
                                            child: const Text("OK",
                                                style: TextStyle(
                                                    color: Colors.blue)),
                                          ),
                                        ],
                                      );
                                    });
                                  },
                                );
                              },
                              child: Container(
                                height: 40,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 8),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      color: const Color(0xfff9B9B9B)),
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.calendar_month,
                                        size: 16, color: Colors.black),
                                    const SizedBox(width: 5),
                                    Text(
                                      pendPro.fromDate != null &&
                                              pendPro.toDate != null
                                          ? "${pendPro.fromDate!.day.toString().padLeft(2, '0')}/${pendPro.fromDate!.month.toString().padLeft(2, '0')}/${pendPro.fromDate!.year} - ${pendPro.toDate!.day.toString().padLeft(2, '0')}/${pendPro.toDate!.month.toString().padLeft(2, '0')}/${pendPro.toDate!.year}"
                                          : "Date",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: pendPro.fromDate != null &&
                                                pendPro.toDate != null
                                            ? Colors.black
                                            : const Color(0xfff9B9B9B),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 5),
                            // Consumer<PendingTasksProvider>(
                            //     builder: (context1, value10, child) {
                            //   if (value10.dateRanges.isNotEmpty &&
                            //       !value10.dateRanges
                            //           .contains(value10.selectedWeek)) {
                            //     WidgetsBinding.instance
                            //         .addPostFrameCallback((_) {
                            //       value10.selectCusWeekDate(
                            //           value10.dateRanges.first);
                            //     });
                            //   }
                            //   if (![
                            //     "Select Month",
                            //     "January",
                            //     "February",
                            //     "March",
                            //     "April",
                            //     "May",
                            //     "June",
                            //     "July",
                            //     "August",
                            //     "September",
                            //     "October",
                            //     "November",
                            //     "December"
                            //   ].contains(value10.selectedMonth)) {
                            //     WidgetsBinding.instance
                            //         .addPostFrameCallback((_) {
                            //       value10.selectMonth("Select Month");
                            //     });
                            //   }

                            //   return Container(
                            //     width: 142,
                            //     height: 40,
                            //     decoration: BoxDecoration(
                            //       color: Colors.white,
                            //       borderRadius: BorderRadius.circular(30),
                            //       border: Border.all(
                            //           color: Colors.grey.shade400, width: 1),
                            //       // boxShadow: [
                            //       //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                            //       //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                            //       // ],
                            //     ),
                            //     child: Padding(
                            //       padding: const EdgeInsets.symmetric(
                            //           horizontal: 10),
                            //       child: Center(
                            //         child: DropdownButtonHideUnderline(
                            //           child: DropdownButton2<dynamic>(
                            //             iconStyleData: const IconStyleData(
                            //               icon: Icon(
                            //                   Icons
                            //                       .keyboard_arrow_down_outlined,
                            //                   color: Colors.black,
                            //                   size: 16),
                            //             ),
                            //             isExpanded: true,
                            //             items: value10.dateRanges.map((item) {
                            //               return DropdownMenuItem(
                            //                 value: item,
                            //                 child: Column(
                            //                   mainAxisAlignment:
                            //                       MainAxisAlignment
                            //                           .spaceBetween,
                            //                   crossAxisAlignment:
                            //                       CrossAxisAlignment.start,
                            //                   children: [
                            //                     Text(item,
                            //                         style: TextStyle(
                            //                             fontSize: width / 125,
                            //                             color: cl000000)),
                            //                     const Divider(
                            //                         color: clF2F2F2,
                            //                         thickness: 1),
                            //                   ],
                            //                 ),
                            //               );
                            //             }).toList(),
                            //             value: value10.selectedWeek,
                            //             onChanged: (value) {
                            //               value10.selectCusWeekDate(value);
                            //               // value10.weekClear();
                            //             },
                            //             buttonStyleData:
                            //                 ButtonStyleData(width: width / 8),
                            //             dropdownStyleData: DropdownStyleData(
                            //                 maxHeight: height / 3),
                            //             menuItemStyleData: MenuItemStyleData(
                            //                 height: height / 12),
                            //             selectedItemBuilder:
                            //                 (BuildContext context) {
                            //               return value10.dateRanges.map((item) {
                            //                 return Container(
                            //                   alignment: Alignment.centerLeft,
                            //                   child: Text(
                            //                     item,
                            //                     style: GoogleFonts.poppins(
                            //                       color: value10.selectedWeek ==
                            //                               "Select Week"
                            //                           ? const Color(0xFF545454)
                            //                           : Colors.black,
                            //                       fontWeight: FontWeight.w500,
                            //                       fontSize: width / 125,
                            //                     ),
                            //                   ),
                            //                 );
                            //               }).toList();
                            //             },
                            //             onMenuStateChange: (isOpen) {
                            //               if (!isOpen) {}
                            //             },
                            //           ),
                            //         ),
                            //       ),
                            //     ),
                            //   );
                            // }),
                            // sizedBoxWT10,
                            // Consumer<PendingTasksProvider>(
                            //     builder: (context, value10, child) {
                            //   return Container(
                            //     width: width / 9.3,
                            //     height: 40,
                            //     decoration: BoxDecoration(
                            //       color: Colors.white,
                            //       borderRadius: BorderRadius.circular(30),
                            //       border: Border.all(
                            //           color: Colors.grey.shade400, width: 1),
                            //       // boxShadow: [
                            //       //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                            //       //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                            //       // ],
                            //     ),
                            //     child: Padding(
                            //       padding: const EdgeInsets.symmetric(
                            //           horizontal: 10),
                            //       child: Center(
                            //         child: DropdownButtonHideUnderline(
                            //           child: DropdownButton2<dynamic>(
                            //             iconStyleData: const IconStyleData(
                            //               icon: Icon(
                            //                   Icons
                            //                       .keyboard_arrow_down_outlined,
                            //                   color: Colors.black,
                            //                   size: 16),
                            //             ),
                            //             isExpanded: true,
                            //             items: [
                            //               "Select Month",
                            //               "January",
                            //               "February",
                            //               "March",
                            //               "April",
                            //               "May",
                            //               "June",
                            //               "July",
                            //               "August",
                            //               "September",
                            //               "October",
                            //               "November",
                            //               "December"
                            //             ].map((item) {
                            //               return DropdownMenuItem(
                            //                 value: item,
                            //                 child: Column(
                            //                   mainAxisAlignment:
                            //                       MainAxisAlignment
                            //                           .spaceBetween,
                            //                   crossAxisAlignment:
                            //                       CrossAxisAlignment.start,
                            //                   children: [
                            //                     Text(item,
                            //                         style: TextStyle(
                            //                             fontSize: width / 125,
                            //                             color: Colors.black)),
                            //                     const Divider(
                            //                         color: clF2F2F2,
                            //                         thickness: 1),
                            //                   ],
                            //                 ),
                            //               );
                            //             }).toList(),
                            //             value: value10.selectedMonth,
                            //             style: GoogleFonts.poppins(
                            //                 color: value10.selectedMonth ==
                            //                         "Select Month"
                            //                     ? const Color(0xFF545454)
                            //                     : Colors.black),
                            //             onChanged: (value) {
                            //               value10.selectMonth(value);
                            //               value10.monthClear();
                            //             },
                            //             buttonStyleData: ButtonStyleData(
                            //                 height: height / 5,
                            //                 width: width / 8),
                            //             dropdownStyleData: DropdownStyleData(
                            //                 maxHeight: height / 3),
                            //             menuItemStyleData:
                            //                 const MenuItemStyleData(),
                            //             selectedItemBuilder:
                            //                 (BuildContext context) {
                            //               return [
                            //                 "Select Month",
                            //                 "January",
                            //                 "February",
                            //                 "March",
                            //                 "April",
                            //                 "May",
                            //                 "June",
                            //                 "July",
                            //                 "August",
                            //                 "September",
                            //                 "October",
                            //                 "November",
                            //                 "December"
                            //               ].map((item) {
                            //                 return Container(
                            //                   height: height / 18,
                            //                   alignment: Alignment.centerLeft,
                            //                   child: Text(
                            //                     item,
                            //                     style: GoogleFonts.poppins(
                            //                       color: value10
                            //                                   .selectedMonth ==
                            //                               "Select Month"
                            //                           ? const Color(0xFF545454)
                            //                           : Colors.black,
                            //                       fontWeight: FontWeight.w500,
                            //                       fontSize: width / 125,
                            //                     ),
                            //                   ),
                            //                 );
                            //               }).toList();
                            //             },
                            //             onMenuStateChange: (isOpen) {
                            //               if (!isOpen) {}
                            //             },
                            //           ),
                            //         ),
                            //       ),
                            //     ),
                            //   );
                            // }),
                            Row(
                              children: [
                                const SizedBox(width: 5),
                                // sizedBoxWT5,
                                Consumer<PendingTasksProvider>(
                                  builder: (context, value100, child) {
                                    return buildDropdownField(
                                        isSearchable: true,
                                        'Region',
                                        value100.regionModelList
                                            .map((e) => e.regionName)
                                            .toList(),
                                        value100.selectedPendingTaskRegion,
                                        (value) {
                                      value100.selectedPendingTaskRegion.value =
                                          value;
                                      value100.fetchRoutesByRegion(value!);
                                      // print("Selected status: $value");
                                    }, 120, 40, baseFontSize, 20 //baseIconSize,
                                        );
                                  },
                                ),
                                // sizedBoxWT5,

                                const SizedBox(width: 5),
                                Consumer<PendingTasksProvider>(
                                  builder: (context, value123, child) {
                                    return buildDropdownField(
                                        isSearchable: true,
                                        'Route',
                                        value123.routeList,
                                        value123.selectedPendingTaskRoute,
                                        (value) {
                                      value123.setSelectedRoute(
                                          value); // Use the provider method to update the value
                                      // print("Selected status: $value");
                                    }, 120, 40, baseFontSize, 20 //baseIconSize,

                                        );
                                  },
                                ),
                                const SizedBox(width: 5),

                                // Status Filter
                                Consumer2<CustomerCareWebMainProvider,
                                    PendingTaskProviderNew>(
                                  builder: (context, careProvider, pendingPro,
                                      child) {
                                    final selectedValueNotifier =
                                        ValueNotifier<String>(
                                      careProvider.selectedStatusFilter ??
                                          'Status',
                                    );

                                    return pendingPro.selectedCategory ==
                                            "Phone Orders"
                                        ? buildDropdownFieldService(
                                            label: 'Status',
                                            items: [
                                              'Status',
                                              'Pending',
                                              'Attending'
                                            ],
                                            selectedValueNotifier:
                                                selectedValueNotifier,
                                            onChanged: (String? value) {
                                              selectedValueNotifier.value =
                                                  value!;
                                              careProvider.setStatusFilter(
                                                  value == 'Status'
                                                      ? null
                                                      : value);
                                            },
                                            width: 120,
                                            height: 40,
                                            fontSize: baseFontSize,
                                            iconSize: 20,
                                          )
                                        : buildDropdownFieldService(
                                            label: 'Status',
                                            items: [
                                              'Status',
                                              'Pending',
                                              'Attending',
                                              'Completed'
                                            ],
                                            selectedValueNotifier:
                                                selectedValueNotifier,
                                            onChanged: (String? value) {
                                              selectedValueNotifier.value =
                                                  value!;
                                              careProvider.setStatusFilter(
                                                  value == 'Status'
                                                      ? null
                                                      : value);
                                            },
                                            width: 120,
                                            height: 40,
                                            fontSize: baseFontSize,
                                            iconSize: 20,
                                          );
                                  },
                                ),
                                const SizedBox(width: 5),

                                // Channel Filter
                                Consumer<PendingTasksProvider>(
                                  builder: (context, pendingProvider, child) {
                                    final selectedValueNotifier =
                                        ValueNotifier<String>(
                                      pendingProvider.selectedChannelFilter ??
                                          'Channel',
                                    );

                                    return buildDropdownFieldService(
                                      label: 'Channel',
                                      items: const [
                                        'Channel',
                                        'Call',
                                        'Wati',
                                        'Mail',
                                        'App',
                                        'Other'
                                      ],
                                      selectedValueNotifier:
                                          selectedValueNotifier,
                                      onChanged: (String? value) {
                                        selectedValueNotifier.value = value!;
                                        pendingProvider.setChannelFilter(
                                            value == 'Channel' ? null : value);
                                      },
                                      width: 120,
                                      height: 40,
                                      fontSize: baseFontSize,
                                      iconSize: 20,
                                    );
                                  },
                                ),
                                const SizedBox(width: 10),

                                // Agent Filter
                                Consumer2<PendingTasksProvider,
                                    CustomerCareWebMainProvider>(
                                  builder: (context, pendingProvider,
                                      careProvider, child) {
                                    final selectedValueNotifier =
                                        ValueNotifier<String>(
                                      pendingProvider.selectedAgentFilter ??
                                          'Agent',
                                    );

                                    // Create dynamic items list from fetched agents
                                    final List<String> agentItems = ['Agent'] +
                                        careProvider.agentsList
                                            .map((agent) => agent.agentName)
                                            .toList();

                                    return buildDropdownFieldService(
                                      label: 'Agent',
                                      items: agentItems,
                                      selectedValueNotifier:
                                          selectedValueNotifier,
                                      onChanged: (String? value) {
                                        selectedValueNotifier.value = value!;
                                        pendingProvider.setAgentFilter(
                                            value == 'Agent' ? null : value);
                                      },
                                      width: 140,
                                      height: 40,
                                      fontSize: baseFontSize,
                                      iconSize: 20,
                                    );
                                  },
                                ),

                                Consumer4<
                                        PendingTasksProvider,
                                        CustomerCareWebMainProvider,
                                        MainProvider,
                                        PendingTaskProviderNew>(
                                    builder: (context, care2, val4, mProvider,
                                        provider, child) {
                                  print(mProvider.selectedCategory);
                                  print(
                                      " mProvider.selectedCategory 11111111111");
                                  return
                                      // mProvider.selectedCategoryNotifier.value == "Assigned to Call Center" &&
                                      // mProvider.selectedSecondNotifier.value == "Phone Orders" ?
                                      provider.selectedCategory ==
                                              "Phone Orders"
                                          ? Row(
                                              children: [
                                                const SizedBox(width: 10),
                                                buildProductDropdownField(
                                                  'Products',
                                                  val4.allProductNames, // List of categories
                                                  val4.selectedProductName, // ValueNotifier for selected category
                                                  (value) {
                                                    // val4.selectedProductName.value = value; // Update selected category
                                                    val4.selectedProductName
                                                            .value =
                                                        value; // Update selected category
                                                  },
                                                  110, // Width
                                                  40, // Height
                                                  baseFontSize, // Font size
                                                  16, // Icon size
                                                ),
                                              ],
                                            )
                                          : const SizedBox();
                                })
                              ],
                            ),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),

              Row(
                children: [
                  // sizedBoxWT5,
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: () {
                      care2.fetchInitalPendingTasks(
                          proNew.selectedCategory, context);
                      care2.fetchAllStatusCounts();
                    },
                    child: Container(
                      width: 100,
                      height: 40,
                      decoration: BoxDecoration(
                        color: care2.isPendingTskFilterActive
                            ? myColors.blue3F9D
                            : myColors.clr818181,
                        borderRadius: BorderRadius.circular(28),
                        // boxShadow: [
                        //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                        //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                        // ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Icon(Icons.search, color: whiteFFFF,size: 15, ),
                          // sizedBoxWT5,
                          Text_Widget(
                              text: "Apply",
                              fontSize: 14,
                              fontweight: wt500,
                              color: Colors.white),
                        ],
                      ),
                    ),
                  ),
                  sizedBoxWT5,
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        elevation: 0,
                        padding: EdgeInsets.zero,
                        // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        shape: const CircleBorder()),
                    onPressed: () {
                      try {
                        final now = DateTime.now();
                        final today = DateTime(now.year, now.month, now.day);
                        care2.setActivityAllDate(
                          DateRangePickerSelectionChangedArgs(
                            PickerDateRange(today, today),
                          ),
                        );
                        care2.resetAndFetchPendingTaskProvider(
                            proNew.selectedCategory, context,
                            resetDate: true);
                        care2.fetchAllStatusCounts();
                      } catch (e, stack) {
                        print('Error in resetPendingFilters: $e\n$stack');
                      }
                    },
                    child: Container(
                      width: 40,
                      height: height / 17,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: myColors.blue3F9D,
                        // boxShadow: [
                        //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                        //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                        // ],
                      ),
                      child: const Icon(Icons.replay,
                          color: myColors.whiteFFFF, size: 20),
                    ),
                  ),
                ],
              ),

              // Filter buttons

              // const SizedBox(width: 16),
            ],
          ),
        );
      },
    );
  }

  Future<void> selectDateRange(BuildContext context) async {
    final pendPro = Provider.of<PendingTasksProvider>(context, listen: false);

    DateTimeRange? pickedRange = await showDateRangePicker(
      context: context,
      initialDateRange: pendPro.fromDate != null && pendPro.toDate != null
          ? DateTimeRange(start: pendPro.fromDate!, end: pendPro.toDate!)
          : null,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.blue, // header background color
              onPrimary: Colors.white, // header text color
              onSurface: Colors.black, // body text color
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedRange != null) {
      pendPro.setActivityAllDate(DateRangePickerSelectionChangedArgs(
        PickerDateRange(pickedRange.start, pickedRange.end),
      ));
      pendPro.fetchAllStatusCounts();
    }
  }
}

// Status Summary Bar
class StatusSummaryBar extends StatelessWidget {
  const StatusSummaryBar({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Consumer2<PendingTaskProviderNew, PendingTasksProvider>(
      builder: (context, taskProvider, pendingProvider, child) {
        // Get the currently selected category
        String selectedCategory = taskProvider.selectedCategory;

        // Map category to appropriate status counts
        Map<String, int> statusCounts =
            _getStatusCountsForCategory(selectedCategory, pendingProvider);

        int completedCount = statusCounts['completed'] ?? 0;
        int attendingCount = statusCounts['attending'] ?? 0;
        int pendingCount = statusCounts['pending'] ?? 0;
        int totalCount = statusCounts['total'] ?? 0;

        return Container(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Container(
                  height: height / 16.5,
                  // width: width/6,
                  decoration: BoxDecoration(
                      color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Center(
                            child: Text_Widget(
                          text: "Total",
                          fontSize: width / 100,
                          fontweight: FontWeight.w400,
                          color: grey5454,
                        )),
                        sizedBoxWT30,
                        Text_Widget(
                            text: totalCount.toString(),
                            fontSize: width / 98,
                            fontweight: FontWeight.w600,
                            color: blue3F9D),
                      ],
                    ),
                  ),
                ),
              ),
              sizedBoxWT5,

              // // Total Container (only for Phone Orders)
              // if (selectedCategory == 'Phone Orders') ...[

              // ],
              // Pending Container
              Expanded(
                child: Container(
                  height: height / 16.5,
                  // width: width/6,
                  decoration: BoxDecoration(
                      color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Center(
                            child: Text_Widget(
                          text: "Pending",
                          fontSize: width / 100,
                          fontweight: FontWeight.w400,
                          color: grey5454,
                        )),
                        sizedBoxWT30,
                        Text_Widget(
                            text: pendingCount.toString(),
                            fontSize: width / 98,
                            fontweight: FontWeight.w600,
                            color: blue3F9D),
                      ],
                    ),
                  ),
                ),
              ),
              sizedBoxWT5,

              // Attending Container
              Expanded(
                child: Container(
                  height: height / 16.5,
                  // width: width/6,
                  decoration: BoxDecoration(
                      color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Center(
                            child: Text_Widget(
                          text: "Attending",
                          fontSize: width / 100,
                          fontweight: FontWeight.w400,
                          color: grey5454,
                        )),
                        sizedBoxWT30,
                        Text_Widget(
                            text: attendingCount.toString(),
                            fontSize: width / 98,
                            fontweight: FontWeight.w600,
                            color: blue3F9D),
                      ],
                    ),
                  ),
                ),
              ),
              sizedBoxWT5,
              // Only show Completed container if not Phone Orders or Return Product
              if (selectedCategory != 'Phone Orders' &&
                  selectedCategory != 'Return Product') ...[
                Expanded(
                  child: Container(
                    height: height / 16.5,
                    // width: width/5,
                    decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(8)),
                    child: Padding(
                      padding: const EdgeInsets.all(5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Center(
                              child: Text_Widget(
                            text: "Completed",
                            fontSize: width / 100,
                            fontweight: FontWeight.w400,
                            color: grey5454,
                          )),
                          sizedBoxWT30,
                          Text_Widget(
                              text: completedCount.toString(),
                              fontSize: width / 98,
                              fontweight: FontWeight.w600,
                              color: blue3F9D),
                        ],
                      ),
                    ),
                  ),
                ),
                sizedBoxWT5,
              ],

              // Download button
              InkWell(
                onTap: () async {
                  // print("dowmloadddd..");
                  // await pendingProvider.setPendingTaskTypeForDownload(selectedCategory);
                  print(selectedCategory);
                  print("fdbhjbhjfda");
                  pendingProvider.exportActivityReportToExcel(
                      selectedCategory, context);
                },
                child: Container(
                  height: height / 16.5,
                  width: width / 10,
                  decoration: BoxDecoration(
                    color: clFFFFFF,
                    borderRadius: BorderRadius.circular(8),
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
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset("assets/web/images/excel icon.png",
                          scale: 4.5, color: const Color(0xff238D3E)),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Download",
                        fontSize: width / 108,
                        fontweight: wt500,
                        color: const Color(0xff238D3E),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Helper method to get status counts based on selected category
  Map<String, int> _getStatusCountsForCategory(
      String category, PendingTasksProvider provider) {
    print("categorycategory: $category");

    switch (category) {
      case 'Tickets Raised':
        return {
          'completed': provider.ticketRaised_ResolvedCount,
          'attending': provider.ticketRaised_AttendingCount,
          'pending': provider.ticketRaised_PendingCount,
          'total': provider.ticketRaised_AttendingCount +
              provider.ticketRaised_PendingCount +
              provider.ticketRaised_ResolvedCount,
        };

      case 'Phone Orders':
        return {
          'completed': 0, // No completed status for Phone Orders
          'attending': provider.phoneOrders_AttendingCount,
          'pending': provider.phoneOrders_PendingCount,
          'total': provider.phoneOrders_AttendingCount +
              provider.phoneOrders_PendingCount,
        };

      case 'Location Shifted':
        int locationTotal = provider.pendingTaskDocCount > 0
            ? provider.pendingTaskDocCount
            : (provider.locationShifted_VerifiedCount +
                provider.locationShifted_AttentingCount +
                provider.locationShifted_PendingCount);
        int locationPending = provider.currentCategoryPendingCount > 0 || provider.pendingTaskDocCount > 0
            ? (provider.currentCategoryPendingCount > 0
                ? provider.currentCategoryPendingCount
                : (locationTotal - provider.locationShifted_AttentingCount - provider.locationShifted_VerifiedCount).clamp(0, locationTotal))
            : provider.locationShifted_PendingCount;
        return {
          'completed': provider.locationShifted_VerifiedCount,
          'attending': provider.locationShifted_AttentingCount,
          'pending': locationPending,
          'total': locationTotal,
        };

      case 'Return Product':
        int returnTotal = provider.pendingTaskDocCount > 0
            ? provider.pendingTaskDocCount
            : (provider.returnProduct_AttentingCount +
                provider.returnProduct_PendingCount);
        int returnPending = provider.currentCategoryPendingCount > 0 || provider.pendingTaskDocCount > 0
            ? (provider.currentCategoryPendingCount > 0
                ? provider.currentCategoryPendingCount
                : (returnTotal - provider.returnProduct_AttentingCount).clamp(0, returnTotal))
            : provider.returnProduct_PendingCount;
        return {
          'completed': 0, // No completed status for Return Product
          'attending': provider.returnProduct_AttentingCount,
          'pending': returnPending,
          'total': returnTotal,
        };

      case 'Service Request':
        return {
          'completed': provider.serviceRequest_ResolvedCount,
          'attending': provider.serviceRequest_AttendingCount,
          'pending': provider.serviceRequest_PendingCount,
          'total': provider.serviceRequest_ResolvedCount +
              provider.serviceRequest_AttendingCount +
              provider.serviceRequest_PendingCount,
        };

      case 'New Customer':
        return {
          'completed': provider.newCustomer_ActiveCount,
          'attending': provider.newCustomer_AttendingCount,
          'pending': provider.newCustomer_PendingCount,
          'total': provider.newCustomer_ActiveCount +
              provider.newCustomer_AttendingCount +
              provider.newCustomer_PendingCount,
        };

      case 'Existing Customer':
        return {
          'completed': provider.existingCustomer_ActiveCount,
          'attending': provider.existingCustomer_AttendingCount,
          'pending': provider.existingCustomer_PendingCount,
          'total': provider.existingCustomer_ActiveCount +
              provider.existingCustomer_AttendingCount +
              provider.existingCustomer_PendingCount,
        };

      case 'New Connection':
        return {
          'completed': 0, // No completed count available
          'attending': provider.newConnection_AttentingCount,
          'pending': provider.newConnection_PendingCount,
          'total': provider.newConnection_AttentingCount +
              provider.newConnection_PendingCount,
        };

      case 'Call Back':
        return {
          'completed': provider.callBack_ResolvedCount,
          'attending': provider.callBack_AttendinglCount,
          'pending': provider.callBack_PendingCount,
          'total': provider.callBack_ResolvedCount +
              provider.callBack_AttendinglCount +
              provider.callBack_PendingCount,
        };

      case 'Other':
        return {
          'completed': provider.otherCall_CompletedCount,
          'attending': provider.otherCall_AttentingCount,
          'pending': provider.otherCall_PendingCount,
          'total': provider.otherCall_CompletedCount +
              provider.otherCall_AttentingCount +
              provider.otherCall_PendingCount,
        };

      case 'Cancelled Orders':
        int cancelTotal = provider.pendingTaskDocCount > 0
            ? provider.pendingTaskDocCount
            : provider.cancelledOrders_TotalCount;
        int cancelPending = provider.currentCategoryPendingCount > 0 || provider.pendingTaskDocCount > 0
            ? (provider.currentCategoryPendingCount > 0
                ? provider.currentCategoryPendingCount
                : (cancelTotal - provider.cancelledOrders_AttendingCount - provider.cancelledOrders_CompletedCount).clamp(0, cancelTotal))
            : provider.cancelledOrders_PendingCount;
        return {
          'total': cancelTotal,
          'completed': provider.cancelledOrders_CompletedCount,
          'attending': provider.cancelledOrders_AttendingCount,
          'pending': cancelPending,
        };

      case 'Rescheduled Orders':
        int reschedTotal = provider.pendingTaskDocCount > 0
            ? provider.pendingTaskDocCount
            : provider.rescheduledOrders_TotalCount;
        int reschedPending = provider.currentCategoryPendingCount > 0 || provider.pendingTaskDocCount > 0
            ? (provider.currentCategoryPendingCount > 0
                ? provider.currentCategoryPendingCount
                : (reschedTotal - provider.rescheduledOrders_AttendingCount - provider.rescheduledOrders_CompletedCount).clamp(0, reschedTotal))
            : provider.rescheduledOrders_PendingCount;
        return {
          'total': reschedTotal,
          'completed': provider.rescheduledOrders_CompletedCount,
          'attending': provider.rescheduledOrders_AttendingCount,
          'pending': reschedPending,
        };

      case 'All':
        int sumTotal = (provider.ticketRaised_ResolvedCount +
                provider.callBack_ResolvedCount +
                provider.newCustomer_ActiveCount +
                provider.existingCustomer_ActiveCount +
                provider.locationShifted_VerifiedCount +
                provider.serviceRequest_ResolvedCount) +
            provider.otherCall_CompletedCount +
            (provider.ticketRaised_AttendingCount +
                provider.callBack_AttendinglCount +
                provider.phoneOrders_AttendingCount +
                provider.locationShifted_AttentingCount +
                provider.newCustomer_AttendingCount +
                provider.existingCustomer_AttendingCount +
                provider.serviceRequest_AttendingCount +
                provider.otherCall_AttentingCount +
                provider.returnProduct_AttentingCount +
                provider.newConnection_AttentingCount) +
            (provider.ticketRaised_PendingCount +
                provider.callBack_PendingCount +
                provider.phoneOrders_PendingCount +
                provider.locationShifted_PendingCount +
                provider.newCustomer_PendingCount +
                provider.existingCustomer_PendingCount +
                provider.serviceRequest_PendingCount +
                provider.otherCall_PendingCount +
                provider.returnProduct_PendingCount +
                provider.newConnection_PendingCount);
        int allTotal = provider.pendingTaskDocCount > 0
            ? provider.pendingTaskDocCount
            : (provider.totalallCount > 0 ? provider.totalallCount : sumTotal);
        int allAttending = provider.currentCategoryAttendingCount > 0
            ? provider.currentCategoryAttendingCount
            : (provider.ticketRaised_AttendingCount +
                provider.callBack_AttendinglCount +
                provider.phoneOrders_AttendingCount +
                provider.locationShifted_AttentingCount +
                provider.newCustomer_AttendingCount +
                provider.existingCustomer_AttendingCount +
                provider.serviceRequest_AttendingCount +
                provider.otherCall_AttentingCount +
                provider.returnProduct_AttentingCount +
                provider.newConnection_AttentingCount);
        int allCompleted = provider.currentCategoryCompletedCount > 0
            ? provider.currentCategoryCompletedCount
            : (provider.ticketRaised_ResolvedCount +
                provider.callBack_ResolvedCount +
                provider.newCustomer_ActiveCount +
                provider.existingCustomer_ActiveCount +
                provider.locationShifted_VerifiedCount +
                provider.serviceRequest_ResolvedCount +
                provider.otherCall_CompletedCount);
        int allPending = provider.currentCategoryPendingCount > 0 || provider.pendingTaskDocCount > 0
            ? (provider.currentCategoryPendingCount > 0
                ? provider.currentCategoryPendingCount
                : (allTotal - allAttending - allCompleted).clamp(0, allTotal))
            : (provider.ticketRaised_PendingCount +
                provider.callBack_PendingCount +
                provider.phoneOrders_PendingCount +
                provider.locationShifted_PendingCount +
                provider.newCustomer_PendingCount +
                provider.existingCustomer_PendingCount +
                provider.serviceRequest_PendingCount +
                provider.otherCall_PendingCount +
                provider.returnProduct_PendingCount +
                provider.newConnection_PendingCount);
        return {
          'total': allTotal,
          'completed': allCompleted,
          'attending': allAttending,
          'pending': allPending,
        };

      default:
        return {
          'completed': 0,
          'attending': 0,
          'pending': 0,
        };
    }
  }
}

// Tasks List Panel
class TasksListPanel extends StatelessWidget {
  const TasksListPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PendingTasksProvider>(
      builder: (context, pendingTasksProvider, child) {
        // Show loading state
        if (pendingTasksProvider.isLoadingFetchpendingTask) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text(
                  'Loading tasks...',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }

        // Show empty state
        if (pendingTasksProvider.pendingTaskList.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.inbox_outlined, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  'No pending tasks available',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            const StatusSummaryBar(),

            // List
            Expanded(
              child: ListView.builder(
                itemCount: pendingTasksProvider.pendingTaskList.length,
                itemBuilder: (context, index) {
                  final task = pendingTasksProvider.pendingTaskList[index];
                  final int pageIdx = pendingTasksProvider.pendingTaskCurrentPageIndex < 0
                      ? 0
                      : pendingTasksProvider.pendingTaskCurrentPageIndex;
                  final int serialNumber =
                      (pageIdx * pendingTasksProvider.pendingTaskPageSize) + index + 1;
                  task.sl = serialNumber;
                  String routeStr = task.customerRoute.isNotEmpty && task.customerRoute != "-"
                      ? task.customerRoute
                      : task.assignedRoute;

                  String locationStr = task.location.isNotEmpty && task.location != "-"
                      ? task.location
                      : (task.customerRegion.isNotEmpty && task.customerRegion != "-"
                      ? task.customerRegion
                      : (task.shiftedLocation.isNotEmpty && task.shiftedLocation != "-"
                      ? task.shiftedLocation
                      : (task.shiftingLocation.isNotEmpty && task.shiftingLocation != "No Location selected"
                      ? task.shiftingLocation
                      : "-")));

                  String buildingStr = "";
                  if (task.customerBuildingName.isNotEmpty && task.customerBuildingName != "-") {
                    buildingStr += task.customerBuildingName;
                  }
                  if (task.buildingNumber.isNotEmpty && task.buildingNumber != "-") {
                    if (buildingStr.isNotEmpty) {
                      buildingStr += " (${task.buildingNumber})";
                    } else {
                      buildingStr = task.buildingNumber;
                    }
                  }


                  return Consumer<PendingTaskProviderNew>(
                      builder: (context, taskProvider, child) {
                    return InkWell(
                      onTap: () {
                        // Get the PendingTaskProviderNew to update selection
                        taskProvider.selectTask(index);
                        taskProvider.changeThisPageValue('description');
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        padding: const EdgeInsets.all(16),
                        margin: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Task Icon
                            Container(
                              // width: 45,
                              // height: 45,
                              decoration: BoxDecoration(
                                color: taskProvider
                                    .getColorForCallType(task.callType, task)
                                    .withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: ColorFiltered(
                                  colorFilter: ColorFilter.mode(
                                    taskProvider.getColorForCallType(
                                        task.callType, task),
                                    BlendMode.srcIn,
                                  ),
                                  child: Image.asset(
                                    taskProvider.getIconForCallType(
                                        task.callType, task),
                                    width: 23,
                                    height: 23,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Icon(
                                        Icons.help_outline,
                                        size: 24,
                                        color: taskProvider.getColorForCallType(
                                            task.callType, task),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Task Content
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  // Customer Message and ID
                                  Text(
                                    (task.customerMessage?.isNotEmpty == true)
                                        ? task.customerMessage!
                                        : "customer message",
                                    style: GoogleFonts.poppins(
                                      color: Colors.black87,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15,
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  // Task Details Row
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: [
                                        // Task ID
                                        Text(
                                          "#$serialNumber",
                                          style: GoogleFonts.poppins(
                                            color: Colors.grey[600],
                                            fontWeight: FontWeight.w500,
                                            fontSize: 13,
                                          ),
                                        ),
                                        const SizedBox(width: 24),

                                        // Call Type Icon
                                        if (taskProvider
                                            .getDisplayCallTypeIcons(task.callType)
                                            .isNotEmpty) ...[
                                          Tooltip(
                                            message: taskProvider
                                                .getDisplayCallType(task.callType),
                                            child: Image.asset(
                                              taskProvider
                                                  .getDisplayCallTypeIcons(task.callType),
                                              width: 16,
                                              height: 16,
                                              color: Colors.red,
                                              errorBuilder:
                                                  (context, error, stackTrace) {
                                                return const Icon(
                                                  Icons.help_outline,
                                                  size: 16,
                                                  color: Colors.red,
                                                );
                                              },
                                            ),
                                          ),
                                          const SizedBox(width: 24),
                                        ],

                                        // Channel Icon
                                        Image.asset(
                                          _getChannelIcon(task.selectedChannel),
                                          width: 16,
                                          height: 16,
                                          color: Colors.grey[600],
                                        ),
                                        const SizedBox(width: 24),

                                        // Customer Name
                                        Icon(Icons.person,
                                            size: 16, color: Colors.grey[600]),
                                        const SizedBox(width: 4),
                                        Text(
                                          (task.customerName?.isNotEmpty == true)
                                              ? task.customerName!
                                              : "N/A",
                                          style: GoogleFonts.poppins(
                                            color: Colors.grey[600],
                                            fontWeight: FontWeight.w400,
                                            fontSize: 13,
                                          ),
                                        ),
                                        const SizedBox(width: 8),

                                        // Customer Code
                                        Icon(Icons.badge_outlined,
                                            size: 16, color: Colors.grey[600]),
                                        const SizedBox(width: 4),
                                        Text(
                                          task.customerCode.isNotEmpty
                                              ? task.customerCode
                                              : "N/A",
                                          style: GoogleFonts.poppins(
                                            color: Colors.grey[600],
                                            fontWeight: FontWeight.w400,
                                            fontSize: 13,
                                          ),
                                        ),
                                        const SizedBox(width: 8),

                                        // Customer Phone
                                        Icon(Icons.phone,
                                            size: 16, color: Colors.grey[600]),
                                        const SizedBox(width: 4),
                                        Text(
                                          (task.customerPhoneNumber?.isNotEmpty ==
                                                  true)
                                              ? task.customerMainPhoneNumber!
                                              : "N/A",
                                          style: GoogleFonts.poppins(
                                            color: Colors.grey[600],
                                            fontWeight: FontWeight.w400,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  // Additional Info Wrap
                                  Wrap(
                                    spacing: 16,
                                    runSpacing: 4,
                                    children: [
                                      _buildInfoField(
                                          Icons.receipt_long_outlined,
                                          "Order No",
                                          task.orderNumber,
                                          showCopy: true),
                                      _buildInfoField(
                                          Icons.alt_route, "Route", routeStr),
                                      _buildInfoField(
                                          Icons.location_on_outlined,
                                          "Location",
                                          locationStr),
                                      _buildInfoField(
                                          Icons.apartment, "Building", buildingStr),
                                      _buildInfoField(
                                          Icons.layers_outlined,
                                          "Floor",
                                          task.customerFloorNo),
                                      _buildInfoField(
                                          Icons.meeting_room_outlined,
                                          "Room",
                                          task.customerRoomNo),
                                      _buildInfoField(
                                        Icons.person_add_outlined,
                                        "Agent",
                                        task.addedAdminType.toLowerCase() !=
                                                'customer care'
                                            ? task.addedAdminType
                                            : task.agentName,
                                        iconColor: Colors.red,
                                      ),
                                      if ((task.callType.toUpperCase() ==
                                                  'PHONEORDER' ||
                                              task.callType == 'Phone Orders' ||
                                              taskProvider.selectedCategory ==
                                                  'Phone Orders') &&
                                          (task.paymentType
                                                      .trim()
                                                      .toUpperCase() ==
                                                  'BANK TRANSFER' ||
                                              task.paymentType
                                                      .trim()
                                                      .toUpperCase() ==
                                                  'BANKTRANSFER' ||
                                              task.paymentType
                                                      .trim()
                                                      .toUpperCase() ==
                                                  'PAYMENT LINK' ||
                                              task.paymentType
                                                      .trim()
                                                      .toUpperCase() ==
                                                  'PAYMENTLINK') &&
                                          task.referenceCode.isNotEmpty)
                                        _buildInfoField(Icons.pin_outlined,
                                            "Ref Code", task.referenceCode),

                                      // Rescheduled Details
                                      if (task.rescheduledReason.isNotEmpty &&
                                          task.rescheduledReason != "-" &&
                                          task.rescheduledReason != "null")
                                        _buildInfoField(
                                          Icons.edit_calendar_outlined,
                                          "Rescheduled Reason",
                                          task.rescheduledReason,
                                          iconColor: Colors.orange[800],
                                        ),
                                      if (task.rescheduledByName.isNotEmpty &&
                                          task.rescheduledByName != "-" &&
                                          task.rescheduledByName != "null")
                                        _buildInfoField(
                                          Icons.person_pin_outlined,
                                          "Rescheduled By",
                                          task.rescheduledByName,
                                          iconColor: Colors.orange[800],
                                        ),

                                      // Cancelled Details
                                      if (task.cancellationReason.isNotEmpty &&
                                          task.cancellationReason != "-" &&
                                          task.cancellationReason != "null")
                                        _buildInfoField(
                                          Icons.cancel_outlined,
                                          "Cancellation Reason",
                                          task.cancellationReason,
                                          iconColor: Colors.red[700],
                                        ),
                                      if (task.cancelledByName.isNotEmpty &&
                                          task.cancelledByName != "-" &&
                                          task.cancelledByName != "null")
                                        _buildInfoField(
                                          Icons.person_off_outlined,
                                          "Cancelled By",
                                          task.cancelledByName,
                                          iconColor: Colors.red[700],
                                        ),
                                      if ((taskProvider.selectedCategory
                                                      .trim()
                                                      .toUpperCase() ==
                                                  'CANCELLED ORDERS' ||
                                              taskProvider.selectedCategory
                                                      .trim()
                                                      .toUpperCase() ==
                                                  'CANCELLED') ||
                                          task.callType
                                                  .trim()
                                                  .toUpperCase() ==
                                              'CANCELLED' ||
                                          task.callType
                                                  .trim()
                                                  .toUpperCase() ==
                                              'CANCELLED_ORDER' ||
                                          task.callType
                                                  .trim()
                                                  .toUpperCase() ==
                                              'CANCELLED ORDERS' ||
                                          task.phoneOrderDeliveryStatus
                                                  .trim()
                                                  .toUpperCase() ==
                                              'CANCELLED' ||
                                          task.calledStatus
                                                  .trim()
                                                  .toUpperCase() ==
                                              'CANCELLED' ||
                                          task.cancelledOrderStatus
                                                  .trim()
                                                  .toUpperCase() ==
                                              'CANCELLED') ...[
                                        Builder(
                                          builder: (_) {
                                            final cancelTimeStr =
                                                getCancelledDisplayTime(
                                                    task,
                                                    taskProvider
                                                        .selectedCategory);
                                            if (cancelTimeStr.isNotEmpty &&
                                                cancelTimeStr != "-") {
                                              return _buildInfoField(
                                                Icons.access_time_outlined,
                                                "Cancelled Time",
                                                cancelTimeStr,
                                                iconColor: Colors.red[700],
                                              );
                                            }
                                            return const SizedBox.shrink();
                                          },
                                        ),
                                      ],
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Builder(
                              builder: (context) {
                                final bool isCancelled = (taskProvider.selectedCategory.trim().toUpperCase() == 'CANCELLED ORDERS' ||
                                        taskProvider.selectedCategory.trim().toUpperCase() == 'CANCELLED' ||
                                        taskProvider.selectedCategory.trim().toUpperCase() == 'CANCELED') ||
                                    task.callType.trim().toUpperCase() == 'CANCELLED' ||
                                    task.callType.trim().toUpperCase() == 'CANCELED' ||
                                    task.callType.trim().toUpperCase() == 'CANCELLED_ORDER' ||
                                    task.callType.trim().toUpperCase() == 'CANCELED_ORDER' ||
                                    task.callType.trim().toUpperCase() == 'CANCELLED ORDERS' ||
                                    task.callType.trim().toUpperCase() == 'CANCELLED_ORDERS' ||
                                    task.phoneOrderDeliveryStatus.trim().toUpperCase() == 'CANCELLED' ||
                                    task.phoneOrderDeliveryStatus.trim().toUpperCase() == 'CANCELED' ||
                                    task.calledStatus.trim().toUpperCase() == 'CANCELLED' ||
                                    task.calledStatus.trim().toUpperCase() == 'CANCELED' ||
                                    task.cancelledOrderStatus.trim().toUpperCase() == 'CANCELLED' ||
                                    task.cancelledOrderStatus.trim().toUpperCase() == 'CANCELED';

                                final bool isRescheduled = (taskProvider.selectedCategory.trim().toUpperCase() == 'RESCHEDULED ORDERS' ||
                                        taskProvider.selectedCategory.trim().toUpperCase() == 'RESCHEDULED') ||
                                    task.callType.trim().toUpperCase() == 'RESCHEDULED' ||
                                    task.callType.trim().toUpperCase() == 'RESCHEDULED ORDERS' ||
                                    task.callType.trim().toUpperCase() == 'RESCHEDULED_ORDERS' ||
                                    task.phoneOrderDeliveryStatus.trim().toUpperCase() == 'RESCHEDULED' ||
                                    task.calledStatus.trim().toUpperCase() == 'RESCHEDULED';

                                String? targetDateStr;
                                bool isRescheduledDate = false;

                                if (isCancelled) {
                                  targetDateStr = getCancelledDateString(task);
                                } else {
                                  final rawResched = (task.phoneOrderRescheduledDate.isNotEmpty && task.phoneOrderRescheduledDate != '-')
                                      ? task.phoneOrderRescheduledDate
                                      : task.rescheduledDate;
                                  final hasRescheduled = rawResched.isNotEmpty && rawResched != '-' && rawResched != 'null';

                                  if (isRescheduled || (task.phoneOrderDeliveryStatus == "Rescheduled" && hasRescheduled) || hasRescheduled) {
                                    final formatted = formatToCompleteMonthDate(rawResched);
                                    if (formatted.isNotEmpty) {
                                      targetDateStr = formatted;
                                      isRescheduledDate = true;
                                    }
                                  }

                                  if (targetDateStr == null || targetDateStr.isEmpty) {
                                    if (task.deliveryDate.isNotEmpty && task.deliveryDate != '-' && task.deliveryDate != 'null') {
                                      targetDateStr = formatToCompleteMonthDate(task.deliveryDate);
                                    }
                                  }
                                }

                                final expDel = (task.expectedDelivery.isNotEmpty &&
                                        task.expectedDelivery != "-" &&
                                        task.expectedDelivery != "null" &&
                                        task.expectedDelivery != "N/A")
                                    ? task.expectedDelivery.trim()
                                    : "";

                                final hasAssignee = task.attentingBy != null && task.attentingBy!.trim().isNotEmpty;
                                final showStatusDialog = !isCancelled && !isRescheduled;

                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // 1. Booked Date Section (Top)
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SvgPicture.asset(
                                          'assets/web/icons/calendarIcon.svg',
                                          width: 13,
                                        ),
                                        const SizedBox(width: 5),
                                        Text(
                                          'Booked: ${getBookingDateTime(task)}',
                                          style: GoogleFonts.poppins(
                                            color: const Color(0xFF64748B),
                                            fontWeight: FontWeight.w500,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),

                                    // Effective Date Section
                                    const SizedBox(height: 3),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SvgPicture.asset(
                                          'assets/web/icons/calendarIcon.svg',
                                          width: 13,
                                        ),
                                        const SizedBox(width: 5),
                                        Text(
                                          'Effective Date: ${getEffectiveDateTime(task)}',
                                          style: GoogleFonts.poppins(
                                            color: const Color(0xFF64748B),
                                            fontWeight: FontWeight.w500,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),

                                    // 2. Operational Date (Target / Rescheduled Delivery / Cancelled Date)
                                    if (isRescheduledDate || isCancelled) ...[
                                      if (targetDateStr != null && targetDateStr.isNotEmpty) ...[
                                        const SizedBox(height: 3),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Icon(
                                              isRescheduledDate
                                                  ? Icons.update_outlined
                                                  : Icons.cancel_outlined,
                                              size: 13.5,
                                              color: isRescheduledDate
                                                  ? Colors.orange[800]
                                                  : Colors.red[700],
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              isRescheduledDate
                                                  ? 'Rescheduled: $targetDateStr'
                                                  : 'Cancelled: $targetDateStr',
                                              style: GoogleFonts.poppins(
                                                color: isRescheduledDate
                                                    ? Colors.orange[900]
                                                    : Colors.red[800],
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12.5,
                                              ),
                                            ),
                                            if (expDel.isNotEmpty && !isCancelled) ...[
                                              const SizedBox(width: 6),
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                                                decoration: BoxDecoration(
                                                  color: const Color(0xFFF1F5F9),
                                                  borderRadius: BorderRadius.circular(4),
                                                  border: Border.all(color: const Color(0xFFCBD5E1), width: 0.6),
                                                ),
                                                child: Row(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    Icon(Icons.schedule_outlined, size: 11, color: Colors.blueGrey[700]),
                                                    const SizedBox(width: 3),
                                                    Text(
                                                      expDel,
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.blueGrey[800],
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 11,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ],
                                    ] else if (expDel.isNotEmpty) ...[
                                      const SizedBox(height: 3),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFF1F5F9),
                                          borderRadius: BorderRadius.circular(4),
                                          border: Border.all(color: const Color(0xFFCBD5E1), width: 0.6),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(Icons.schedule_outlined, size: 11, color: Colors.blueGrey[700]),
                                            const SizedBox(width: 3),
                                            Text(
                                              expDel,
                                              style: GoogleFonts.poppins(
                                                color: Colors.blueGrey[800],
                                                fontWeight: FontWeight.w500,
                                                fontSize: 11,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],

                                    // 3. Action Buttons & Status Dialog / Static Status Container
                                    const SizedBox(height: 6),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        if (hasAssignee) ...[
                                          taskProvider.buildAssigneeChip(task.attentingBy!),
                                          const SizedBox(width: 5),
                                        ],
                                        if (showStatusDialog) ...[
                                          GestureDetector(
                                            onTap: () {},
                                            child: taskProvider.buildStatusChangeDialog(
                                                task.calledStatus,
                                                task.id,
                                                task.callType,
                                                context,
                                                task),
                                          ),
                                          if (task.calledStatus != "Completed" &&
                                              task.phoneOrderDeliveryStatus != "Rescheduled" &&
                                              task.phoneOrderDeliveryStatus != "CANCELLED") ...[
                                            const SizedBox(width: 12),
                                            GestureDetector(
                                              onTap: () {},
                                              child: taskProvider.buildEditButton(
                                                  task, false, context),
                                            ),
                                          ],
                                        ] else ...[
                                          taskProvider.buildStatusChip(
                                            task.calledStatus.isNotEmpty
                                                ? task.calledStatus
                                                : (isCancelled ? "Cancelled" : "Rescheduled"),
                                            showDropdown: false,
                                          ),
                                        ],
                                      ],
                                    ),
                                  ],
                                );
                              },
                            )
                          ],
                        ),
                      ),
                    );
                  });
                },
              ),
            ),
            // Pagination
            Consumer<PendingTasksProvider>(
              builder: (context, pendingTasksProvider, child) {
                // Get the current call type, default to ALL if not set
                String callType =
                    pendingTasksProvider.selectedCallTypeNotifier.value ??
                        'ALL';
                print('Pagination using callType: $callType');
                return PaginationForPendingTaskWidget(
                  callType: callType,
                );
              },
            ),
          ],
        );
      },
    );
  }
}

// Helper function to get channel icon asset
String _getChannelIcon(String channel) {
  switch (channel.toLowerCase()) {
    case 'call':
      return 'assets/web/call_icon_customer_care.png';
    case 'whatsapp':
      return 'assets/web/icons/wati.png';
    case 'mail':
      return 'assets/web/icons/mail.png';
    case 'app':
      return 'assets/web/icons/laptop-phone-sync.png';
    case 'other':
      return 'assets/web/icons/basil_other.png';
    default:
      return 'assets/web/icons/laptop-phone-sync.png';
  }
}

Widget _buildInfoField(IconData icon, String label, String value,
    {Color? iconColor, bool showCopy = false}) {
  if (value.isEmpty || value == "-") {
    return const SizedBox.shrink();
  }
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 14, color: iconColor ?? Colors.grey[500]),
      const SizedBox(width: 4),
      // Text(
      //   "$label: ",
      //   style: GoogleFonts.poppins(
      //     color: Colors.grey[500],
      //     fontWeight: FontWeight.w500,
      //     fontSize: 12,
      //   ),
      // ),
      Text(
        value,
        style: GoogleFonts.poppins(
          color: Colors.grey[700],
          fontWeight: FontWeight.w400,
          fontSize: 12,
        ),
      ),
      if (showCopy) ...[
        const SizedBox(width: 4),
        Builder(
          builder: (context) {
            return InkWell(
              onTap: () {
                Clipboard.setData(ClipboardData(text: value));
                final screenWidth = MediaQuery.of(context).size.width;
                final leftMargin =
                    (screenWidth - 320).clamp(16.0, double.infinity);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("$label copied: $value"),
                    behavior: SnackBarBehavior.floating,
                    margin: EdgeInsets.only(
                        left: leftMargin, right: 20, bottom: 20),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(4),
              child: const Padding(
                padding: EdgeInsets.all(2),
                child: Icon(
                  Icons.copy,
                  size: 13,
                  color: Color(0xFF3F9DFF),
                ),
              ),
            );
          },
        ),
      ],
    ],
  );
}

String formatToCompleteMonthDate(dynamic rawVal) {
  if (rawVal == null) return '';
  final str = rawVal.toString().trim();
  if (str.isEmpty || str == '-' || str.toLowerCase() == 'null' || str == 'n/a') {
    return '';
  }

  // 1. Try numeric epoch timestamp (seconds or milliseconds)
  final numVal = int.tryParse(str);
  if (numVal != null && numVal > 0) {
    final dt = str.length == 10
        ? DateTime.fromMillisecondsSinceEpoch(numVal * 1000)
        : DateTime.fromMillisecondsSinceEpoch(numVal);
    final uaeDt = dt.toUtc().add(const Duration(hours: 4));
    return DateFormat('dd MMMM yyyy').format(uaeDt);
  }

  // 2. Try DateTime.tryParse (ISO formats like 2026-11-10 or 2026-11-10T12:00:00)
  DateTime? parsed = DateTime.tryParse(str);
  if (parsed != null) {
    return DateFormat('dd MMMM yyyy').format(parsed);
  }

  // 3. Try standard date patterns
  final formats = [
    'dd-MM-yyyy',
    'dd/MM/yyyy',
    'yyyy-MM-dd',
    'dd MMM yyyy',
    'd MMM yyyy',
    'dd MMMM yyyy',
    'd MMMM yyyy',
    'yyyy/MM/dd',
    'MM/dd/yyyy',
    'dd-MM-yyyy HH:mm:ss',
    'dd-MM-yyyy hh:mm a',
    'dd/MM/yyyy HH:mm:ss',
    'dd/MM/yyyy hh:mm a',
    'dd MMMM yyyy, hh:mm a',
    'd MMMM yyyy, hh:mm a',
    'dd MMM yyyy, hh:mm a',
    'd MMM yyyy, hh:mm a',
  ];

  for (final fmt in formats) {
    try {
      parsed = DateFormat(fmt).parse(str);
      return DateFormat('dd MMMM yyyy').format(parsed);
    } catch (_) {}
  }

  return str;
}

String getBookingDateTime(ActivityModel task) {
  try {
    final ct = task.callType.trim().toUpperCase();
    if ((ct == 'NEW CUSTOMER' ||
         ct == 'NEW_CUSTOMER' ||
         ct == 'EXISTING CUSTOMER' ||
         ct == 'EXISTING_CUSTOMER' ||
         ct == 'NEW CONNECTION' ||
         ct == 'NEW_CONNECTION') &&
        task.createdDateTime.year > 1970) {
      return DateFormat('dd MMMM yyyy, hh:mm a').format(task.createdDateTime);
    }

    // 1. Try integer epoch timestamps (seconds or milliseconds)
    final dateTs = int.tryParse(task.date.toString().trim());
    final timeTs = int.tryParse(task.time.toString().trim());

    DateTime? dateTime;

    if (dateTs != null && dateTs > 0) {
      dateTime = dateTs.toString().length == 10
          ? DateTime.fromMillisecondsSinceEpoch(dateTs * 1000)
          : DateTime.fromMillisecondsSinceEpoch(dateTs);
    } else if (timeTs != null && timeTs > 0) {
      dateTime = timeTs.toString().length == 10
          ? DateTime.fromMillisecondsSinceEpoch(timeTs * 1000)
          : DateTime.fromMillisecondsSinceEpoch(timeTs);
    }

    if (dateTime != null) {
      final uaeDateTime = dateTime.toUtc().add(const Duration(hours: 4));
      return DateFormat('dd MMMM yyyy  hh:mm a').format(uaeDateTime);
    }

    // 2. Check if task.time is a full DateTime string (e.g. "2026-10-30 00:10:27")
    final timeStr = task.time.toString().trim();
    if (timeStr.isNotEmpty && timeStr != '-' && timeStr.toLowerCase() != 'null') {
      DateTime? parsedTimeDt = DateTime.tryParse(timeStr);
      if (parsedTimeDt != null) {
        return DateFormat('dd MMMM yyyy  hh:mm a').format(parsedTimeDt);
      }
    }

    // 3. Format Date portion (complete month name)
    String datePart = task.date.toString().trim();
    if (datePart.isNotEmpty && datePart != '-' && datePart.toLowerCase() != 'null') {
      final formatted = formatToCompleteMonthDate(datePart);
      if (formatted.isNotEmpty) {
        datePart = formatted;
      }
    } else {
      datePart = '';
    }
    // 4. Format Time portion (convert HH:mm:ss, HH:mm, or hh:mm a to clean hh:mm a)
    String timePart = task.time.toString().trim();
    if (timePart.isNotEmpty && timePart != '-' && timePart.toLowerCase() != 'null') {
      try {
        DateTime parsedT = DateFormat('hh:mm a').parse(timePart);
        timePart = DateFormat('hh:mm a').format(parsedT);
      } catch (_) {
        try {
          DateTime parsedT = DateFormat('HH:mm:ss').parse(timePart);
          timePart = DateFormat('hh:mm a').format(parsedT);
        } catch (_) {
          try {
            DateTime parsedT = DateFormat('HH:mm').parse(timePart);
            timePart = DateFormat('hh:mm a').format(parsedT);
          } catch (_) {}
        }
      }
    } else {
      timePart = '';
    }

    if (datePart.isNotEmpty && timePart.isNotEmpty) {
      return '$datePart  $timePart';
    } else if (datePart.isNotEmpty) {
      return datePart;
    } else if (timePart.isNotEmpty) {
      return timePart;
    }

    if (task.createdDateTime.year > 1970) {
      return DateFormat('dd MMMM yyyy  hh:mm a').format(task.createdDateTime);
    }

    return '-';
  } catch (e) {
    return '${task.date}  ${task.time}'.trim();
  }
}

String _formatEffectiveDateTime(dynamic rawVal) {
  if (rawVal == null) return "-";
  String trimmed = rawVal.toString().trim();
  if (trimmed.isEmpty ||
      trimmed == '-' ||
      trimmed.toLowerCase() == 'null' ||
      trimmed.toLowerCase() == 'n/a' ||
      trimmed == '---') {
    return "-";
  }

  try {
    DateTime? dt;
    if (rawVal is Timestamp) {
      dt = rawVal.toDate();
    } else if (rawVal is DateTime) {
      dt = rawVal;
    } else {
      final ts = int.tryParse(trimmed);
      if (ts != null && ts > 0) {
        DateTime epochDt = ts.toString().length == 10
            ? DateTime.fromMillisecondsSinceEpoch(ts * 1000)
            : DateTime.fromMillisecondsSinceEpoch(ts);
        dt = epochDt.toUtc().add(const Duration(hours: 4));
      } else {
        dt = DateTime.tryParse(trimmed);
        if (dt == null) {
          final patterns = [
            'dd-MM-yyyy HH:mm:ss',
            'dd-MM-yyyy hh:mm a',
            'dd/MM/yyyy HH:mm:ss',
            'dd/MM/yyyy hh:mm a',
            'yyyy-MM-dd HH:mm:ss',
            'dd-MM-yyyy',
            'dd/MM/yyyy',
            'yyyy-MM-dd',
            'dd MMM yyyy',
            'dd MMMM yyyy',
          ];
          for (final p in patterns) {
            try {
              dt = DateFormat(p).parse(trimmed);
              break;
            } catch (_) {}
          }
        }
      }
    }

    if (dt != null) {
      return DateFormat('dd MMMM yyyy').format(dt);
    }
  } catch (_) {}

  return trimmed;
}

String getEffectiveDateTime(ActivityModel task) {
  try {
    if (task.effectiveDate.year > 1970) {
      return _formatEffectiveDateTime(task.effectiveDate);
    }
    if (task.stringEffective.isNotEmpty &&
        task.stringEffective != "-" &&
        task.stringEffective != "null") {
      return _formatEffectiveDateTime(task.stringEffective);
    }

    final type = task.callType.trim().toUpperCase();
    if (type == "SHIFT_LOCATION" ||
        type == "SHIFT LOCATION" ||
        type == "LOCATION SHIFTED" ||
        type == "LOCATION_SHIFTED" ||
        type == "SHIFT - LOCATION") {
      if (task.shiftedDate.isNotEmpty &&
          task.shiftedDate != "-" &&
          task.shiftedDate != "null") {
        return _formatEffectiveDateTime(task.shiftedDate);
      }
    } else if (type == "MARK VACATION" ||
        type == "MARK_VACATION" ||
        type == "VACATION" ||
        type == "ON VACATION") {
      if (task.vacationFromDate.isNotEmpty &&
          task.vacationFromDate != "-" &&
          task.vacationFromDate != "null") {
        return _formatEffectiveDateTime(task.vacationFromDate);
      }
    } else if (type == "PRODUCT RETURN" ||
        type == "PRODUCT_RETURN" ||
        type == "RETURN PRODUCT" ||
        type == "RETURN_PRODUCT") {
      if (task.productReturnData != null &&
          task.productReturnData!['returnDate'] != null &&
          task.productReturnData!['returnDate'].toString().isNotEmpty &&
          task.productReturnData!['returnDate'].toString() != "-" &&
          task.productReturnData!['returnDate'].toString() != "null") {
        return _formatEffectiveDateTime(task.productReturnData!['returnDate']);
      }
      if (task.returnDate != null) {
        return _formatEffectiveDateTime(task.returnDate);
      }
    }

    if (task.deliveryDate.isNotEmpty &&
        task.deliveryDate != "-" &&
        task.deliveryDate != "null") {
      return _formatEffectiveDateTime(task.deliveryDate);
    }
    if (task.date.isNotEmpty && task.date != "-" && task.date != "null") {
      return _formatEffectiveDateTime(task.date);
    }
    if (task.createdDateTime.year > 1970) {
      return _formatEffectiveDateTime(task.createdDateTime);
    }
  } catch (_) {}

  return "-";
}

/// Helper to resolve and format the cancellation date for cancelled orders
String getCancelledDateString(ActivityModel task) {
  // 1. Direct cancelledDate field
  if (task.cancelledDate != null) {
    final raw = task.cancelledDate.toString().trim();
    if (raw.isNotEmpty && raw != '-' && raw.toLowerCase() != 'null' && raw.toLowerCase() != 'n/a') {
      final formatted = formatToCompleteMonthDate(task.cancelledDate);
      if (formatted.isNotEmpty && formatted != '-') {
        return formatted;
      }
    }
  }

  // 2. Status action date time (often records the cancellation timestamp)
  final actionDt = task.statusActionDateTime.trim();
  if (actionDt.isNotEmpty && actionDt != '-' && actionDt.toLowerCase() != 'null') {
    final formatted = formatToCompleteMonthDate(actionDt);
    if (formatted.isNotEmpty && formatted != '-') {
      return formatted;
    }
  }

  // 3. Extracted cancelled DateTime from task fields
  final extractedDt = _extractCancelledDateTime(task);
  if (extractedDt != null) {
    final uaeDt = extractedDt.toUtc().add(const Duration(hours: 4));
    return DateFormat('dd MMMM yyyy').format(uaeDt);
  }

  // 4. Fallback candidates (date, effectiveDate, createdDateTime)
  final fallbacks = [
    task.date,
    task.effectiveDate,
    task.createdDateTime,
  ];
  for (final fb in fallbacks) {
    if (fb != null) {
      final formatted = formatToCompleteMonthDate(fb);
      if (formatted.isNotEmpty && formatted != '-') {
        return formatted;
      }
    }
  }

  return '';
}

// Convert fetched and displayed time of cancelled data into UAE Timestamp and clean time format
String getCancelledDisplayTime(ActivityModel task, [String? selectedCategory]) {
  final oldFormat = task.time;

  final bool isCancelled = (selectedCategory != null &&
          (selectedCategory.trim().toUpperCase() == 'CANCELLED ORDERS' ||
              selectedCategory.trim().toUpperCase() == 'CANCELLED')) ||
      task.callType.trim().toUpperCase() == 'CANCELLED' ||
      task.callType.trim().toUpperCase() == 'CANCELLED_ORDER' ||
      task.callType.trim().toUpperCase() == 'CANCELLED ORDERS' ||
      task.callType.trim().toUpperCase() == 'CANCELLED_ORDERS' ||
      task.phoneOrderDeliveryStatus.trim().toUpperCase() == 'CANCELLED' ||
      task.calledStatus.trim().toUpperCase() == 'CANCELLED' ||
      task.cancelledOrderStatus.trim().toUpperCase() == 'CANCELLED';

  if (!isCancelled) {
    try {
      final parsed = DateTime.tryParse(oldFormat.trim());
      if (parsed != null) {
        return DateFormat('hh:mm a').format(parsed);
      }
      final parsedT = DateFormat('HH:mm:ss').parse(oldFormat.trim());
      return DateFormat('hh:mm a').format(parsedT);
    } catch (_) {
      return oldFormat;
    }
  }

  try {
    if (RegExp(r'^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}$')
        .hasMatch(oldFormat.trim())) {
      final dt = DateTime.tryParse(oldFormat.trim());
      if (dt != null) {
        return DateFormat('hh:mm a').format(dt);
      }
    }

    final parsedDate = _extractCancelledDateTime(task);
    if (parsedDate == null) {
      try {
        final parsedT = DateFormat('HH:mm:ss').parse(oldFormat.trim());
        return DateFormat('hh:mm a').format(parsedT);
      } catch (_) {
        return oldFormat;
      }
    }

    final now = parsedDate.toUtc();
    final uaeTime = DateTime(
      now.year,
      now.month,
      now.day,
      now.hour + 4,
      now.minute,
      now.second,
      0,
      0,
    );

    return DateFormat('hh:mm a').format(uaeTime);
  } catch (e) {
    return oldFormat;
  }
}

DateTime? _extractCancelledDateTime(ActivityModel task) {
  final timeStr = task.time.trim();
  final timeTs = int.tryParse(timeStr);
  if (timeTs != null && timeStr.length >= 10) {
    return timeStr.length == 10
        ? DateTime.fromMillisecondsSinceEpoch(timeTs * 1000, isUtc: true)
        : DateTime.fromMillisecondsSinceEpoch(timeTs, isUtc: true);
  }

  final actionDt = task.statusActionDateTime.trim();
  if (actionDt.isNotEmpty && actionDt != '-' && actionDt != 'null') {
    final parsedAction = DateTime.tryParse(actionDt);
    if (parsedAction != null) return parsedAction;
    try {
      return DateFormat('dd-MM-yyyy hh:mm a').parse(actionDt);
    } catch (_) {}
    try {
      return DateFormat('dd-MM-yyyy HH:mm:ss').parse(actionDt);
    } catch (_) {}
    try {
      return DateFormat('dd/MM/yyyy hh:mm a').parse(actionDt);
    } catch (_) {}
    try {
      return DateFormat('dd/MM/yyyy HH:mm:ss').parse(actionDt);
    } catch (_) {}
  }

  if (timeStr.isNotEmpty && timeStr != '-' && timeStr != 'null') {
    final parsed = DateTime.tryParse(timeStr);
    if (parsed != null) return parsed;
  }

  final dateStr = task.date.trim();
  if (dateStr.isNotEmpty &&
      dateStr != '-' &&
      timeStr.isNotEmpty &&
      timeStr != '-') {
    final combined = '$dateStr $timeStr';
    final parsedCombined = DateTime.tryParse(combined);
    if (parsedCombined != null) return parsedCombined;

    final formats = [
      'dd-MM-yyyy hh:mm a',
      'dd-MM-yyyy HH:mm:ss',
      'dd-MM-yyyy HH:mm',
      'dd/MM/yyyy hh:mm a',
      'dd/MM/yyyy HH:mm:ss',
      'dd/MM/yyyy HH:mm',
      'yyyy-MM-dd hh:mm a',
      'yyyy-MM-dd HH:mm:ss',
      'yyyy-MM-dd HH:mm',
    ];
    for (final fmt in formats) {
      try {
        return DateFormat(fmt).parse(combined);
      } catch (_) {}
    }
  }

  if (timeStr.isNotEmpty && timeStr != '-' && timeStr != 'null') {
    try {
      final parsedTime = DateFormat('hh:mm a').parse(timeStr);
      final now = DateTime.now();
      return DateTime.utc(now.year, now.month, now.day, parsedTime.hour,
          parsedTime.minute, parsedTime.second);
    } catch (_) {}
    try {
      final parsedTime = DateFormat('HH:mm:ss').parse(timeStr);
      final now = DateTime.now();
      return DateTime.utc(now.year, now.month, now.day, parsedTime.hour,
          parsedTime.minute, parsedTime.second);
    } catch (_) {}
    try {
      final parsedTime = DateFormat('HH:mm').parse(timeStr);
      final now = DateTime.now();
      return DateTime.utc(
          now.year, now.month, now.day, parsedTime.hour, parsedTime.minute);
    } catch (_) {}
  }

  final dateTs = int.tryParse(dateStr);
  if (dateTs != null && dateStr.length >= 10) {
    return dateStr.length == 10
        ? DateTime.fromMillisecondsSinceEpoch(dateTs * 1000, isUtc: true)
        : DateTime.fromMillisecondsSinceEpoch(dateTs, isUtc: true);
  }

  if (dateStr.isNotEmpty && dateStr != '-' && dateStr != 'null') {
    final parsedDate = DateTime.tryParse(dateStr);
    if (parsedDate != null) return parsedDate;
    try {
      return DateFormat('dd-MM-yyyy').parse(dateStr);
    } catch (_) {}
    try {
      return DateFormat('dd/MM/yyyy').parse(dateStr);
    } catch (_) {}
  }

  return null;
}

