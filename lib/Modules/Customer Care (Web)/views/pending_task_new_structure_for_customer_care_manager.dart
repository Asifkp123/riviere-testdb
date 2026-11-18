import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/widgets/callType_description_widgets_for_customer_care_manager.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart' as myColors;
import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../Customer Care Manager(web)/views/homePage.dart/home_page_customercare_manager.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';
import '../Controllers/pendingTaskProviderNew.dart';
import '../Controllers/pendingTasksProvider.dart';
import '../Widgets/appbarWidget/navigation_row_widget.dart';
import 'PendingTasksForCustomerCare/loadMoreForPendingTask.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';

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
class PendingTaskNewStructureForCustomerCareManager extends StatelessWidget {
  const PendingTaskNewStructureForCustomerCareManager({super.key});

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
                              child: CalltypeDescriptionWidgetsForCustomerCareManager())],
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
                                        HomePageForCustomerCareManager(), // 👈 Replace with your page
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

// =============================================================================
// FILTER RESULT MODEL
// =============================================================================
class CustomerCarePendingTasksFilterResult {
  final DateTimeRange? dateRange;
  final String? region;
  final String? route;
  final String? status;
  final String? channel;
  final String? staff;
  final String? product;

  CustomerCarePendingTasksFilterResult({
    this.dateRange,
    this.region,
    this.route,
    this.status,
    this.channel,
    this.staff,
    this.product,
  });
}

// =============================================================================
// FILTER DIALOG (Matches Image 2)
// =============================================================================
class CustomerCarePendingTasksFilterDialog extends StatefulWidget {
  final DateTimeRange? initialDateRange;
  final String? initialRegion;
  final String? initialRoute;
  final String? initialStatus;
  final String? initialChannel;
  final String? initialStaff;
  final String? initialProduct;

  final List<String> regions;
  final List<String> routes;
  final List<String> statusList;
  final List<String> channelList;
  final List<String> staffList;
  final List<String> productList;
  final bool showProduct;

  final ValueChanged<String?> onRegionChanged;
  final VoidCallback onReset;

  const CustomerCarePendingTasksFilterDialog({
    super.key,
    this.initialDateRange,
    this.initialRegion,
    this.initialRoute,
    this.initialStatus,
    this.initialChannel,
    this.initialStaff,
    this.initialProduct,
    required this.regions,
    required this.routes,
    required this.statusList,
    required this.channelList,
    required this.staffList,
    required this.productList,
    required this.showProduct,
    required this.onRegionChanged,
    required this.onReset,
  });

  @override
  State<CustomerCarePendingTasksFilterDialog> createState() =>
      _CustomerCarePendingTasksFilterDialogState();
}

class _CustomerCarePendingTasksFilterDialogState
    extends State<CustomerCarePendingTasksFilterDialog> {
  DateTimeRange? selectedDateRange;
  String? selectedRegion;
  String? selectedRoute;
  String? selectedStatus;
  String? selectedChannel;
  String? selectedStaff;
  String? selectedProduct;

  @override
  void initState() {
    super.initState();
    selectedDateRange = widget.initialDateRange;
    selectedRegion = widget.initialRegion;
    selectedRoute = widget.initialRoute;
    selectedStatus = widget.initialStatus;
    selectedChannel = widget.initialChannel;
    selectedStaff = widget.initialStaff;
    selectedProduct = widget.initialProduct;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 15,
      ),
      child: Container(
        width: 820,
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.85,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ========================================================
            // HEADER (Close icon left, centered title)
            // ========================================================
            Container(
              height: 64,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Color(0xFFE5E5E5),
                  ),
                ),
              ),
              child: Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      height: 28,
                      width: 28,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF1F3F5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 17,
                        color: Color(0xFF364152),
                      ),
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'Filters',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(width: 28),
                ],
              ),
            ),

            // ========================================================
            // FILTER CONTENT (Scrollable)
            // ========================================================
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(35, 20, 35, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. DATE
                    DateFilterWidget(
                      width: 175,
                      heading: 'Date',
                      hintText: 'Select Date Range',
                      selectedDateRange: selectedDateRange,
                      onChanged: (value) {
                        setState(() {
                          selectedDateRange = value;
                        });
                      },
                    ),
                    const SizedBox(height: 18),

                    // 2. REGION
                    if (widget.regions.isNotEmpty) ...[
                      ChipFilterWidget(
                        heading: 'Region',
                        items: widget.regions,
                        selectedValue: selectedRegion,
                        onChanged: (value) {
                          setState(() {
                            selectedRegion = value;
                            selectedRoute = null;
                          });
                          widget.onRegionChanged(value);
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 3. ROUTE
                    Consumer<PendingTasksProvider>(
                      builder: (context, pendPro, child) {
                        final routes = pendPro.routeList.isNotEmpty
                            ? pendPro.routeList
                            : widget.routes;
                        return SearchableDropdownFilterWidget(
                          width: 170,
                          heading: 'Route',
                          hintText: 'Select Route',
                          items: routes,
                          selectedValue: selectedRoute,
                          onChanged: (value) {
                            setState(() {
                              selectedRoute = value;
                            });
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 18),

                    // 4. STATUS
                    if (widget.statusList.isNotEmpty) ...[
                      ChipFilterWidget(
                        heading: 'Status',
                        items: widget.statusList,
                        selectedValue: selectedStatus,
                        onChanged: (value) {
                          setState(() {
                            selectedStatus = value;
                          });
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 5. CHANNEL
                    if (widget.channelList.isNotEmpty) ...[
                      ChipFilterWidget(
                        heading: 'Channel',
                        items: widget.channelList,
                        selectedValue: selectedChannel,
                        onChanged: (value) {
                          setState(() {
                            selectedChannel = value;
                          });
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 6. SELECT STAFF & PRODUCTS
                    if (widget.staffList.isNotEmpty ||
                        (widget.showProduct && widget.productList.isNotEmpty)) ...[
                      Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: [
                          if (widget.staffList.isNotEmpty)
                            SearchableDropdownFilterWidget(
                              width: 220,
                              heading: 'Select Staff',
                              hintText: 'Select Staff',
                              items: widget.staffList,
                              selectedValue: selectedStaff,
                              onChanged: (value) {
                                setState(() {
                                  selectedStaff = value;
                                });
                              },
                            ),
                          if (widget.showProduct &&
                              widget.productList.isNotEmpty)
                            SearchableDropdownFilterWidget(
                              width: 220,
                              heading: 'Products',
                              hintText: 'Select Product',
                              items: widget.productList,
                              selectedValue: selectedProduct,
                              onChanged: (value) {
                                setState(() {
                                  selectedProduct = value;
                                });
                              },
                            ),
                        ],
                      ),
                      const SizedBox(height: 18),
                    ],
                  ],
                ),
              ),
            ),

            // ========================================================
            // BOTTOM BUTTONS (Clear All, Cancel, Apply)
            // ========================================================
            Container(
              height: 68,
              padding: const EdgeInsets.symmetric(horizontal: 26),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: Color(0xFFE5E5E5),
                  ),
                ),
              ),
              child: Row(
                children: [
                  TextButton(
                    onPressed: () {
                      setState(() {
                        selectedDateRange = null;
                        selectedRegion = null;
                        selectedRoute = null;
                        selectedStatus = null;
                        selectedChannel = null;
                        selectedStaff = null;
                        selectedProduct = null;
                      });
                      widget.onReset();
                    },
                    child: const Text(
                      'Clear All',
                      style: TextStyle(
                        color: Colors.redAccent,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const Spacer(),
                  // CANCEL
                  SizedBox(
                    height: 43,
                    width: 108,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: Color(0xFF304BA5),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          color: Color(0xFF304BA5),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // APPLY
                  SizedBox(
                    height: 43,
                    width: 108,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(
                          context,
                          CustomerCarePendingTasksFilterResult(
                            dateRange: selectedDateRange,
                            region: selectedRegion,
                            route: selectedRoute,
                            status: selectedStatus,
                            channel: selectedChannel,
                            staff: selectedStaff,
                            product: selectedProduct,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF304BA5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Apply',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// TOP HEADER (Matches Image 1)
// =============================================================================
class TopHeader extends StatelessWidget {
  const TopHeader({super.key});

  Future<void> _openFilterDialog(
    BuildContext context,
    PendingTasksProvider care2,
    CustomerCareWebMainProvider val4,
    PendingTaskProviderNew proNew,
  ) async {
    final regionsList = care2.regionModelList
        .map((e) => e.regionName)
        .where((r) => r.isNotEmpty && r != 'Region' && r != 'All')
        .toList();

    final statusList = proNew.selectedCategory == "Phone Orders"
        ? const ['Pending', 'Attending']
        : const ['Pending', 'Attending', 'Completed'];

    final channelList = const [
      'Call',
      'Wati',
      'Mail',
      'App',
      'Other',
    ];

    final staffList = val4.agentsList.map((a) => a.agentName).toList();

    final productList = val4.allProductNames.map((p) => p.productName).toList();

    final initialDateRange = (care2.fromDate != null && care2.toDate != null)
        ? DateTimeRange(start: care2.fromDate!, end: care2.toDate!)
        : null;

    final result = await showDialog<CustomerCarePendingTasksFilterResult>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (dialogCtx) {
        return CustomerCarePendingTasksFilterDialog(
          initialDateRange: initialDateRange,
          initialRegion: care2.selectedPendingTaskRegion.value,
          initialRoute: care2.selectedPendingTaskRoute.value,
          initialStatus: val4.selectedStatusFilter,
          initialChannel: care2.selectedChannelFilter,
          initialStaff: care2.selectedAgentFilter,
          initialProduct: val4.selectedProductName.value?.productName,
          regions: regionsList,
          routes: care2.routeList,
          statusList: statusList,
          channelList: channelList,
          staffList: staffList,
          productList: productList,
          showProduct: proNew.selectedCategory == "Phone Orders",
          onRegionChanged: (region) {
            if (region != null && region.isNotEmpty) {
              care2.fetchRoutesByRegion(region);
            } else {
              care2.routeList.clear();
            }
          },
          onReset: () {
            try {
              care2.resetPendingFilters(context, resetDate: true);
            } catch (e, stack) {
              print('Error in resetPendingFilters: $e\n$stack');
            }
          },
        );
      },
    );

    if (result != null) {
      // 1. Date
      if (result.dateRange != null) {
        care2.setFromDate(result.dateRange!.start);
        care2.setToDate(result.dateRange!.end);
      } else {
        care2.setActivityAllDateClear();
      }

      // 2. Region
      care2.selectedPendingTaskRegion.value = result.region;
      if (result.region != null && result.region!.isNotEmpty) {
        care2.fetchRoutesByRegion(result.region!);
      }

      // 3. Route
      care2.setSelectedRoute(result.route);

      // 4. Status
      val4.setStatusFilter(result.status);

      // 5. Channel
      care2.setChannelFilter(result.channel);

      // 6. Agent / Staff
      care2.setAgentFilter(result.staff);

      // 7. Product (if Phone Orders)
      if (proNew.selectedCategory == "Phone Orders") {
        if (result.product != null && result.product!.isNotEmpty) {
          try {
            final match = val4.allProductNames
                .firstWhere((p) => p.productName == result.product);
            val4.selectedProductName.value = match;
          } catch (_) {
            val4.selectedProductName.value = null;
          }
        } else {
          val4.selectedProductName.value = null;
        }
      }

      // Trigger fetch
      care2.fetchInitalPendingTasks(proNew.selectedCategory, context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer4<PendingTasksProvider, CustomerCareWebMainProvider,
        MainProvider, PendingTaskProviderNew>(
      builder: (context, care2, val4, mProvider, proNew, child) {
        final hasDate = care2.fromDate != null && care2.toDate != null;
        final hasRegion = care2.selectedPendingTaskRegion.value != null &&
            care2.selectedPendingTaskRegion.value!.isNotEmpty &&
            care2.selectedPendingTaskRegion.value != 'Select Region' &&
            care2.selectedPendingTaskRegion.value != 'Region' &&
            care2.selectedPendingTaskRegion.value != 'All';
        final hasRoute = care2.selectedPendingTaskRoute.value != null &&
            care2.selectedPendingTaskRoute.value!.isNotEmpty &&
            care2.selectedPendingTaskRoute.value != 'Select Route' &&
            care2.selectedPendingTaskRoute.value != 'Route' &&
            care2.selectedPendingTaskRoute.value != 'All';
        final hasStatus = val4.selectedStatusFilter != null &&
            val4.selectedStatusFilter!.isNotEmpty &&
            val4.selectedStatusFilter != 'Status' &&
            val4.selectedStatusFilter != 'All';
        final hasChannel = care2.selectedChannelFilter != null &&
            care2.selectedChannelFilter!.isNotEmpty &&
            care2.selectedChannelFilter != 'Channel' &&
            care2.selectedChannelFilter != 'All';
        final hasAgent = care2.selectedAgentFilter != null &&
            care2.selectedAgentFilter!.isNotEmpty &&
            care2.selectedAgentFilter != 'Agent' &&
            care2.selectedAgentFilter != 'All';
        final hasProduct = val4.selectedProductName.value != null &&
            val4.selectedProductName.value?.productName != null &&
            val4.selectedProductName.value!.productName.isNotEmpty &&
            val4.selectedProductName.value!.productName != 'Select Product' &&
            val4.selectedProductName.value!.productName != 'Product';

        final hasActiveFilters = hasDate ||
            hasRegion ||
            hasRoute ||
            hasStatus ||
            hasChannel ||
            hasAgent ||
            hasProduct ||
            care2.isPendingTskFilterActive;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search, Filter, Search Button & Action
              Row(
                children: [
                  CustomSearchFieldForReports(
                    controller: care2.pendingSearchController,
                    width: 250,
                    hintText: 'Search here',
                    onSubmitted: (_) {
                      care2.fetchInitalPendingTasks(
                        proNew.selectedCategory,
                        context,
                      );
                    },
                  ),
                  const SizedBox(width: 10),
                  ReportFilterButton(
                    onTap: () => _openFilterDialog(
                      context,
                      care2,
                      val4,
                      proNew,
                    ),
                    hasActiveFilters: hasActiveFilters,
                  ),
                  const SizedBox(width: 10),
                  ReportSearchButton(
                    onTap: () {
                      care2.fetchInitalPendingTasks(
                        proNew.selectedCategory,
                        context,
                      );
                    },
                  ),
                  const Spacer(),
                  ReportActionButton(
                    icon: Icons.refresh,
                    tooltip: 'Reset Filters',
                    onTap: () {
                      try {
                        care2.resetAndFetchPendingTaskProvider(
                          proNew.selectedCategory,
                          context,
                          resetDate: true,
                        );
                      } catch (e, stack) {
                        print('Error in resetPendingFilters: $e\n$stack');
                      }
                    },
                  ),
                ],
              ),

              // Applied Filter Chips
              if (hasActiveFilters) ...[
                const SizedBox(height: 10),
                _buildAppliedFilters(context, care2, val4, proNew),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildAppliedFilters(
    BuildContext context,
    PendingTasksProvider care2,
    CustomerCareWebMainProvider val4,
    PendingTaskProviderNew proNew,
  ) {
    final List<Widget> filterChips = [];

    if (care2.fromDate != null && care2.toDate != null) {
      final s = care2.fromDate!;
      final e = care2.toDate!;
      filterChips.add(
        _buildFilterChip(
          label:
              'Date: ${s.day.toString().padLeft(2, '0')}/${s.month.toString().padLeft(2, '0')}/${s.year} - ${e.day.toString().padLeft(2, '0')}/${e.month.toString().padLeft(2, '0')}/${e.year}',
          onRemove: () {
            care2.setActivityAllDateClear();
            care2.fetchInitalPendingTasks(proNew.selectedCategory, context);
          },
        ),
      );
    }

    if (care2.selectedPendingTaskRegion.value != null &&
        care2.selectedPendingTaskRegion.value!.isNotEmpty &&
        care2.selectedPendingTaskRegion.value != 'Select Region') {
      filterChips.add(
        _buildFilterChip(
          label: 'Region: ${care2.selectedPendingTaskRegion.value}',
          onRemove: () {
            care2.selectedPendingTaskRegion.value = null;
            care2.setSelectedRoute(null);
            care2.routeList.clear();
            care2.fetchInitalPendingTasks(proNew.selectedCategory, context);
          },
        ),
      );
    }

    if (care2.selectedPendingTaskRoute.value != null &&
        care2.selectedPendingTaskRoute.value!.isNotEmpty &&
        care2.selectedPendingTaskRoute.value != 'Select Route') {
      filterChips.add(
        _buildFilterChip(
          label: 'Route: ${care2.selectedPendingTaskRoute.value}',
          onRemove: () {
            care2.setSelectedRoute(null);
            care2.fetchInitalPendingTasks(proNew.selectedCategory, context);
          },
        ),
      );
    }

    if (val4.selectedStatusFilter != null &&
        val4.selectedStatusFilter!.isNotEmpty &&
        val4.selectedStatusFilter != 'Status') {
      filterChips.add(
        _buildFilterChip(
          label: 'Status: ${val4.selectedStatusFilter}',
          onRemove: () {
            val4.setStatusFilter(null);
            care2.fetchInitalPendingTasks(proNew.selectedCategory, context);
          },
        ),
      );
    }

    if (care2.selectedChannelFilter != null &&
        care2.selectedChannelFilter!.isNotEmpty &&
        care2.selectedChannelFilter != 'Channel') {
      filterChips.add(
        _buildFilterChip(
          label: 'Channel: ${care2.selectedChannelFilter}',
          onRemove: () {
            care2.setChannelFilter(null);
            care2.fetchInitalPendingTasks(proNew.selectedCategory, context);
          },
        ),
      );
    }

    if (care2.selectedAgentFilter != null &&
        care2.selectedAgentFilter!.isNotEmpty &&
        care2.selectedAgentFilter != 'Agent') {
      filterChips.add(
        _buildFilterChip(
          label: 'Staff: ${care2.selectedAgentFilter}',
          onRemove: () {
            care2.setAgentFilter(null);
            care2.fetchInitalPendingTasks(proNew.selectedCategory, context);
          },
        ),
      );
    }

    if (val4.selectedProductName.value != null &&
        val4.selectedProductName.value?.productName != null &&
        val4.selectedProductName.value!.productName.isNotEmpty) {
      filterChips.add(
        _buildFilterChip(
          label: 'Product: ${val4.selectedProductName.value!.productName}',
          onRemove: () {
            val4.selectedProductName.value = null;
            care2.fetchInitalPendingTasks(proNew.selectedCategory, context);
          },
        ),
      );
    }

    if (filterChips.isEmpty) return const SizedBox.shrink();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(children: filterChips),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required VoidCallback onRemove,
  }) {
    return Container(
      height: 28,
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F5),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD5D9DF)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF364152),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 4),
          InkWell(
            onTap: onRemove,
            child: const Icon(
              Icons.close,
              size: 14,
              color: Color(0xFF364152),
            ),
          ),
        ],
      ),
    );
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
        return {
          'completed': provider.locationShifted_VerifiedCount,
          'attending': provider.locationShifted_AttentingCount,
          'pending': provider.locationShifted_PendingCount,
          'total': provider.locationShifted_VerifiedCount +
              provider.locationShifted_AttentingCount +
              provider.locationShifted_PendingCount,
        };

      case 'Return Product':
        return {
          'completed': 0, // No completed status for Return Product
          'attending': provider.returnProduct_AttentingCount,
          'pending': provider.returnProduct_PendingCount,
          'total': provider.returnProduct_AttentingCount +
              provider.returnProduct_PendingCount,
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
        return {
          'total': provider.cancelledOrders_TotalCount,
          'completed': provider.cancelledOrders_CompletedCount,
          'attending': provider.cancelledOrders_AttendingCount,
          'pending': provider.cancelledOrders_PendingCount,
        };

      case 'Rescheduled Orders':
        return {
          'total': provider.rescheduledOrders_TotalCount,
          'completed': provider.rescheduledOrders_CompletedCount,
          'attending': provider.rescheduledOrders_AttendingCount,
          'pending': provider.rescheduledOrders_PendingCount,
        };

      case 'All':
        // For 'All', show totals across all call types (excluding Phone Orders and Return Product completed)
        return {
          'total': (provider.ticketRaised_ResolvedCount +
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
                  provider.newConnection_PendingCount),

          'completed': provider.ticketRaised_ResolvedCount +
              provider.callBack_ResolvedCount +
              provider.newCustomer_ActiveCount +
              provider.existingCustomer_ActiveCount +
              provider.locationShifted_VerifiedCount +
              provider.serviceRequest_ResolvedCount +
              provider.otherCall_CompletedCount,
          // Removed returnProduct_CompletedCount - Return Product has no completed status
          'attending': provider.ticketRaised_AttendingCount +
              provider.callBack_AttendinglCount +
              provider.phoneOrders_AttendingCount +
              provider.locationShifted_AttentingCount +
              provider.newCustomer_AttendingCount +
              provider.existingCustomer_AttendingCount +
              provider.serviceRequest_AttendingCount +
              provider.otherCall_AttentingCount +
              provider.returnProduct_AttentingCount +
              provider.newConnection_AttentingCount,
          'pending': provider.ticketRaised_PendingCount +
              provider.callBack_PendingCount +
              provider.phoneOrders_PendingCount +
              provider.locationShifted_PendingCount +
              provider.newCustomer_PendingCount +
              provider.existingCustomer_PendingCount +
              provider.serviceRequest_PendingCount +
              provider.otherCall_PendingCount +
              provider.returnProduct_PendingCount +
              provider.newConnection_PendingCount,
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
                  String routeStr = task.customerRoute.isNotEmpty && task.customerRoute != "-"
                      ? task.customerRoute
                      : task.assignedRoute;

                  String locationStr = task.location.isNotEmpty && task.location != "-"
                      ? task.location
                      : (task.customerRegion.isNotEmpty && task.customerRegion != "-"
                      ? task.customerRegion
                      : (task.shiftingLocation.isNotEmpty && task.shiftingLocation != "No Location selected"
                      ? task.shiftingLocation
                      : "-"));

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

                                  LayoutBuilder(
                                    builder: (context, constraints) {
                                      final totalWidth = constraints.maxWidth;

                                      final idWidth = totalWidth * 0.08;
                                      final callTypeWidth = totalWidth * 0.15;
                                      final channelWidth = totalWidth/45;
                                      final agentWidth = totalWidth * 0.35;

                                      return Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "#${task.sl}",
                                            style: GoogleFonts.poppins(
                                              color: Colors.grey[600],
                                              fontWeight: FontWeight.w500,
                                              fontSize: 13,
                                            ),
                                          ),
                                          const SizedBox(width: 5),
                                           Icon(Icons.inventory_2_outlined,size: 13,color: Colors.grey[600],),
                                          const SizedBox(width:5),
                                          SizedBox(
                                            width: idWidth,
                                            child: Text(
                                              "${task.orderNumber}",
                                              style: GoogleFonts.poppins(
                                                color: Colors.grey[600],
                                                fontWeight: FontWeight.w500,
                                                fontSize: 13,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          // SizedBox(
                                          //   width: callTypeWidth,
                                          //   child: Text(
                                          //     taskProvider.getDisplayCallType(
                                          //         task.callType),
                                          //     style: GoogleFonts.poppins(
                                          //       color: Colors.grey[600],
                                          //       fontWeight: FontWeight.w400,
                                          //       fontSize: 13,
                                          //     ),
                                          //   ),
                                          // ),
                                          SizedBox(
                                            // width: callTypeWidth,
                                            child: ColorFiltered(
                                              colorFilter: ColorFilter.mode(
                                                Colors.grey[600]!,
                                                BlendMode.srcIn,
                                              ),
                                              child: SizedBox(
                                                // width: 21,
                                                // height: 21,
                                                child: Image.asset(
                                                  taskProvider.getDisplayCallTypeIcons(task.callType),
                                                  width: 16,
                                                  height: 16,
                                                  color: Colors.grey[600],
                                                  // width: 24,
                                                  // height: 24,
                                                  errorBuilder: (context, error, stackTrace) {
                                                    // Fallback to text if image fails to load
                                                    return SizedBox(
                                                      width: callTypeWidth,
                                                      child: Text(
                                                        taskProvider.getDisplayCallType(task.callType),
                                                        style: GoogleFonts.poppins(
                                                          color: Colors.grey[600],
                                                          fontWeight: FontWeight.w400,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: channelWidth,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Image.asset(
                                                  _getChannelIcon(
                                                      task.selectedChannel),
                                                  width: 16,
                                                  height: 16,
                                                  color: Colors.grey[600],
                                                ),
                                                // const SizedBox(width: 4),
                                                // Flexible(
                                                //   child: Text(
                                                //     task.selectedChannel
                                                //             .isNotEmpty
                                                //         ? task.selectedChannel
                                                //                     .trim() ==
                                                //                 "WhatsApp"
                                                //             ? "Wati"
                                                //             : task
                                                //                 .selectedChannel
                                                //         : "Call",
                                                //     style: GoogleFonts.poppins(
                                                //       color: Colors.grey[600],
                                                //       fontWeight:
                                                //           FontWeight.w400,
                                                //       fontSize: 13,
                                                //     ),
                                                //   ),
                                                // ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: agentWidth,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Icon(Icons.person_outline,
                                                    size: 16,
                                                    color: Colors.grey[600]),
                                                const SizedBox(width: 4),
                                                Flexible(
                                                  child: Text(
                                                    (task.customerName
                                                                ?.isNotEmpty ==
                                                            true)
                                                        ? task.customerName!
                                                        : "N/A",
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.grey[600],
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 13,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 16,
                                    runSpacing: 4,
                                    children: [
                                      // _buildInfoField(Icons.receipt_long_outlined, "Order No", task.orderNumber),
                                      _buildInfoField(Icons.alt_route, "Route", routeStr),
                                      _buildInfoField(Icons.location_on_outlined, "Location", locationStr),
                                      _buildInfoField(Icons.apartment, "Building", buildingStr),
                                      _buildInfoField(Icons.layers_outlined, "Floor", task.customerFloorNo),
                                      _buildInfoField(Icons.meeting_room_outlined, "Room", task.customerRoomNo),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SvgPicture.asset(
                                      'assets/web/icons/calendarIcon.svg',
                                      width: 16,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      task.date,
                                      style: GoogleFonts.poppins(
                                        color: Colors.grey[600],
                                        fontWeight: FontWeight.w400,
                                        fontSize: 13,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    SvgPicture.asset(
                                      'assets/web/icons/timeHalfPassIcon.svg',
                                      width: 16,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      task.time,
                                      style: GoogleFonts.poppins(
                                        color: Colors.grey[600],
                                        fontWeight: FontWeight.w400,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (task.attentingBy!.isNotEmpty) ...[
                                      taskProvider.buildAssigneeChip(
                                          (task.attentingBy?.isNotEmpty == true)
                                              ? task.attentingBy!
                                              : ""),
                                      const SizedBox(width: 5),
                                    ],
                                    taskProvider.buildStatusChip(task.calledStatus, showDropdown: false),
                                  ],
                                ),
                              ],
                            ),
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

Widget _buildInfoField(IconData icon, String label, String value) {
  if (value.isEmpty || value == "-") {
    return const SizedBox.shrink();
  }
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 14, color: Colors.grey[500]),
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
    ],
  );
}

class DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Strip all slashes to get raw digits only
    String digits = newValue.text.replaceAll('/', '');

    // Limit to 8 digits (DDMMYYYY)
    if (digits.length > 8) {
      digits = digits.substring(0, 8);
    }

    // Build formatted string
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i == 2 || i == 4) buffer.write('/');
      buffer.write(digits[i]);
    }

    final formatted = buffer.toString();

    // Keep cursor at the end
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
