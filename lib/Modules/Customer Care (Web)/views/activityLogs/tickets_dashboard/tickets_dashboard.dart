import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'dart:typed_data';
import 'package:intl/intl.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart' as myColors;
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Customer Care Manager(web)/views/homePage.dart/home_page_customercare_manager.dart';
import '../../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../../../Sales Executive/activity_Screen.dart';
import '../../../Controllers/AllCallTypeProviderCustomerCareManager.dart';
import '../../../Controllers/CustomerCareWebMainProvider.dart';
import '../../../Controllers/pendingTaskProviderNew.dart';
import '../../../Controllers/pendingTasksProvider.dart';
import '../../../Widgets/appbarWidget/navigation_row_widget.dart';
import '../../../Widgets/paginationForCustomerCare/paginationForCustomerCare.dart';
import '../../../modalClass/activityModel.dart';
import '../../HomeScreen_CustomerCare.dart';
import '../../PendingTasksForCustomerCare/loadMoreForPendingTask.dart';
import '../shared_widgets/activity_shared_widgets.dart' show ActivityTaskListItem;

// Main Tickets Dashboard
class TicketsDashboard extends StatelessWidget {
  final String? initialCallType;
  
  const TicketsDashboard({super.key, this.initialCallType});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AllCallTypeProviderCustomerCareManager()),
        ChangeNotifierProvider.value(value: Provider.of<PendingTasksProvider>(context, listen: false)),
        ChangeNotifierProvider.value(value: Provider.of<MainProvider>(context, listen: false)),
      ],
      child: TicketsDashboardMain(initialCallType: initialCallType),
    );
  }
}

class TicketsDashboardMain extends StatefulWidget {
  final String? initialCallType;
  
  const TicketsDashboardMain({super.key, this.initialCallType});

  @override
  State<TicketsDashboardMain> createState() => _TicketsDashboardMainState();
}

class _TicketsDashboardMainState extends State<TicketsDashboardMain> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<AllCallTypeProviderCustomerCareManager>(context, listen: false);
      // Use initialCallType if provided, otherwise default to 'Tickets Raised'
      String category = widget.initialCallType ?? 'Tickets Raised';
      provider.selectedActivityIndex = -1; // Reset selected index
      provider.selectCategory(category);
      provider.fetchActivityRegions();
      provider.fetchComplaintTypes();
      provider.fetchAgents();
      // Load initial data based on selected category
      loadCategoryData(provider, category);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Row(
        children: [
          // Left Sidebar
          const TicketsLeftSidebar(),
          // Main Content
          Consumer<AllCallTypeProviderCustomerCareManager>(
            builder: (context1, provider, child) {
              return Expanded(
                child: Column(
                  children: [
                    // provider.thisPage.value == 'listing'
                    //     ? Column(
                    //       children: [
                    //         const SizedBox(
                    //           height: 50,
                    //           child: NavigationRowWidget(
                    //             backgroundColor: Colors.transparent,
                    //             selectedItemColor: Colors.white,
                    //             unselectedItemColor: Colors.white70,
                    //             textColor: Colors.white,
                    //             brandName: "Rivière",
                    //             selectedPage: "Tickets Raised",
                    //             padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    //             brandSpacing: 50,
                    //             from: "Table",
                    //           ),
                    //         ),
                    //         Container(
                    //           decoration: const BoxDecoration(
                    //             border: Border(
                    //               bottom: BorderSide(color: Colors.grey, width: 0.2),
                    //             ),
                    //           ),
                    //         ),
                    //       ],
                    //     )
                    //     : const SizedBox(),
                    provider.thisPage.value == 'listing'
                        ? Expanded(
                            child: Column(
                              children: [
                                // Top Header
                                const TicketsTopHeader(),
                                // Status Summary Bar
                                const TicketsStatusSummaryBar(),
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
                                    child: const TicketsListPanel(),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : const Expanded(child: TicketsDescription()),
                  ],
                ),
              );
            }
          ),
        ],
      ),
    );
  }
}

// Left Sidebar for Tickets
class TicketsLeftSidebar extends StatefulWidget {
  const TicketsLeftSidebar({super.key});

  @override
  State<TicketsLeftSidebar> createState() => _TicketsLeftSidebarState();
}

class _TicketsLeftSidebarState extends State<TicketsLeftSidebar> {
  @override
  Widget build(BuildContext context) {
    return Consumer<AllCallTypeProviderCustomerCareManager>(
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
                child: Row(
                  children: [
                    AnimatedOpacity(
                      duration: const Duration(milliseconds: 300),
                      opacity: 1,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        child: InkWell(
                          onTap: () {
                            if (provider.thisPage.value == 'listing') {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HomePageForCustomerCareManager(),
                                ),
                                (route) => false,
                              );
                            } else {
                              provider.changeThisPageValue('listing');
                            }
                          },
                          child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
                        ),
                      ),
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: provider.isCollapsed ? 0 : 12,
                    ),
                    Expanded(
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 300),
                        opacity: provider.isCollapsed ? 0 : 1,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          child: provider.isCollapsed
                              ? const SizedBox.shrink()
                              : Text(
                                  provider.selectedCategory,
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),
                    ),
                    if (provider.thisPage.value == 'listing')
                      GestureDetector(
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
                                duration: const Duration(milliseconds: 300),
                                child: Image.asset('assets/web/menucollapse.png'),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              // Menu Items - All Call Types
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  children: [
                    _buildMenuItem(
                      icon: "assets/icons/all.png",
                      title: 'All',
                      count: 0,
                      isSelected: provider.selectedCategory == 'All',
                      onTap: () {
                        provider.selectedActivityIndex = -1; // Reset selected index
                        provider.selectCategory('All');
                        provider.resetActivityFilters();
                        loadCategoryData(provider, 'All');
                        provider.changeThisPageValue('listing');
                      },
                    ),
                    _buildMenuItem(
                      icon: "assets/web/icons/ticketRaisedWhite.png",
                      title: 'Tickets',
                      count: provider.ticketRaised_PendingCount + provider.ticketRaised_ResolvedCount,
                      isSelected: provider.selectedCategory == 'Tickets Raised',
                      onTap: () {
                        provider.selectedActivityIndex = -1; // Reset selected index
                        provider.selectCategory('Tickets Raised');
                        provider. resetActivityFilters();
                        loadCategoryData(provider, 'Tickets Raised');
                        provider.changeThisPageValue('listing');
                      },
                    ),
                    _buildMenuItem(
                      icon: "assets/web/icons/phoneoRDERbLACKcOLOR.png",
                      title: 'Phoneorder',
                      count: 0, // Add count if available
                      isSelected: provider.selectedCategory == 'Phoneorder',
                      onTap: () {
                        provider. resetActivityFilters();

                        provider.selectedActivityIndex = -1; // Reset selected index
                        provider.selectCategory('Phoneorder');
                        loadCategoryData(provider, 'Phoneorder');
                        provider.changeThisPageValue('listing');
                      },
                    ),
                    _buildMenuItem(
                      icon: "assets/web/icons/locationShiftedBlbColor.jpg",
                      title: 'Location shifted',
                      count: 0, // Add count if available
                      isSelected: provider.selectedCategory == 'Location shifted',
                      onTap: () {
                        provider. resetActivityFilters();

                        provider.selectedActivityIndex = -1; // Reset selected index
                        provider.selectCategory('Location shifted');
                        loadCategoryData(provider, 'Location shifted');
                        provider.changeThisPageValue('listing');
                      },
                    ),
                    _buildMenuItem(
                      icon: "assets/web/icons/newCusBlkColor.jpg",
                      title: 'New customers',
                      count: 0, // Add count if available
                      isSelected: provider.selectedCategory == 'New customers',
                      onTap: () {
                        provider. resetActivityFilters();

                        provider.selectedActivityIndex = -1; // Reset selected index
                        provider.selectCategory('New customers');
                        loadCategoryData(provider, 'New customers');
                        provider.changeThisPageValue('listing');
                      },
                    ),
                    _buildMenuItem(
                      icon: "assets/web/icons/otherIconBlkColor.png",
                      title: 'Other call',
                      count: 0, // Add count if available
                      isSelected: provider.selectedCategory == 'Other call',
                      onTap: () {
                        provider. resetActivityFilters();

                        provider.selectedActivityIndex = -1; // Reset selected index
                        provider.selectCategory('Other call');
                        loadCategoryData(provider, 'Other call');
                        provider.changeThisPageValue('listing');
                      },
                    ),
                    _buildMenuItem(
                      icon: "assets/web/icons/onVactionBlkColor.jpg",
                      title: 'Customer on vacation',
                      count: 0, // Add count if available
                      isSelected: provider.selectedCategory == 'Customer on vacation',
                      onTap: () {
                        provider. resetActivityFilters();

                        provider.selectedActivityIndex = -1; // Reset selected index
                        provider.selectCategory('Customer on vacation');
                        loadCategoryData(provider, 'Customer on vacation');
                        provider.changeThisPageValue('listing');
                      },
                    ),
                    _buildMenuItem(
                      icon: "assets/web/icons/personBlkColor.jpg",
                      title: 'Existing customer',
                      count: 0, // Add count if available
                      isSelected: provider.selectedCategory == 'Existing customer',
                      onTap: () {
                        provider. resetActivityFilters();

                        provider.selectedActivityIndex = -1; // Reset selected index
                        provider.selectCategory('Existing customer');
                        loadCategoryData(provider, 'Existing customer');
                        provider.changeThisPageValue('listing');
                      },
                    ),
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
  }) {
    return Consumer<AllCallTypeProviderCustomerCareManager>(
      builder: (context, provider, child) {
        return InkWell(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            width: provider.isCollapsed ? 104 : 210,
            height: 45,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            padding: EdgeInsets.symmetric(horizontal: provider.isCollapsed ? 8 : 8),
            decoration: BoxDecoration(
              color: isSelected ? Colors.blue[600] : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: provider.isCollapsed ? 20 : 0),
                  child: Image.asset(
                    icon,
                    width: 20,
                    height: 20,
                    color: Colors.white,
                  ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: provider.isCollapsed ? 8 : 8,
                ),
                if (!provider.isCollapsed)
                  Expanded(
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 300),
                      opacity: provider.isCollapsed ? 0 : 1,
                      child: Text(
                        title,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: isSelected ? FontWeight.w400 : FontWeight.normal,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                if (provider.isCollapsed && !isSelected)
                  const Expanded(child: SizedBox()),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Top Header for Tickets
String _getCallTypeCode(String category) {
  switch (category) {
    case 'All':
      return 'ALL';
    case 'Tickets Raised':
      return 'TICKET';
    case 'Phoneorder':
      return 'PHONEORDER';
    case 'Location shifted':
      return 'SHIFT_LOCATION';
    case 'New customers':
      return 'NEW CUSTOMER';
    case 'Other call':
      return 'OTHERCALL';
    case 'Customer on vacation':
      return 'MARK VACATION';
    case 'Existing customer':
      return 'EXISTING CUSTOMER';
    default:
      return '';
  }
}

void loadCategoryData(AllCallTypeProviderCustomerCareManager provider, String category) {
  switch (category) {
    case 'All':
      provider.fetchInitalActivitiesFromCustomerLogs('ALL');
      break;
    case 'Tickets Raised':
      provider.fetchTicketsCountsFromTicketsCollection();
      provider.fetchInitalTickets();
      provider.fetchAllTicketsCountFromTicketsCollection();
      break;
    case 'Phoneorder':
      provider.fetchAllActivitiesPhoneOrderCount();
      provider.fetchInitalActivitiesFromCustomerLogs('PHONEORDER');
      break;
    case 'Location shifted':
      provider.fetchAllActivitiesLocationShiftedCount();
      provider.fetchInitalActivitiesFromCustomerLogs('SHIFT_LOCATION');
      break;
    case 'New customers':
      provider.fetchAllActivitiesNewCustomerCount();
      provider.fetchInitalActivitiesFromCustomerLogs('NEW CUSTOMER');
      break;
    case 'Other call':
      provider.fetchAllActivitiesOtherCount();
      provider.fetchInitalActivitiesFromCustomerLogs('OTHERCALL');
      break;
    case 'Customer on vacation':
      provider.fetchAllVacationCount();
      provider.fetchInitalActivitiesFromCustomerLogs('MARK VACATION');
      break;
    case 'Existing customer':
      provider.fetchInitalActivitiesFromCustomerLogs('EXISTING CUSTOMER');
      break;
  }
}

class TicketsTopHeader extends StatelessWidget {
  const TicketsTopHeader({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Consumer4<PendingTasksProvider, AllCallTypeProviderCustomerCareManager, MainProvider, PendingTaskProviderNew>(
      builder: (context, care2, carePro, mProvider, provider, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 16),
              Container(
                width: screenWidth / 1.5,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      SizedBox(
                        height: 40,
                        width: 210,
                        child: TextFormField(
                          controller: carePro.activitySearchNewController,
                          onChanged: (value) {
                            carePro.activitySearchController.text = value;
                          },
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.search, color: Colors.grey, size: 20),
                            hintText: "Search Customer Name , Id",
                            hintStyle: GoogleFonts.poppins(
                              color: const Color(0xFF545454),
                              fontWeight: FontWeight.w500,
                              fontSize: screenWidth / 125,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide(color: Colors.grey.shade400),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide(color: Colors.grey.shade400),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: const BorderSide(color: Colors.blue),
                            ),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text(" Date  "),
                              content: SizedBox(
                                height: 300,
                                width: 300,
                                child: SfDateRangePicker(
                                  selectionMode: DateRangePickerSelectionMode.range,
                                  onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                                    if (args.value is PickerDateRange) {
                                      carePro.setActivityAllDate(args);
                                    }
                                  },
                                  initialSelectedRange: PickerDateRange(carePro.fromDate, carePro.toDate),
                                  maxDate: DateTime.now(),
                                ),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    carePro.setActivityAllDateClear();
                                    finish(context);
                                  },
                                  child: const Text("Clear"),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text("OK"),
                                ),
                              ],
                            ),
                          );
                        },
                        child: Container(
                          height: 40,
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade400, width: 1),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.calendar_month, size: 16, color: Colors.black),
                              const SizedBox(width: 5),
                              Text(
                                carePro.fromDate != null && carePro.toDate != null
                                    ? "${carePro.fromDate!.day}/${carePro.fromDate!.month}/${carePro.fromDate!.year} - ${carePro.toDate!.day}/${carePro.toDate!.month}/${carePro.toDate!.year}"
                                    : " Date ",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: carePro.fromDate != null && carePro.toDate != null ? Colors.black : const Color(0xFF545454),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Week Dropdown
                      Container(
                        width: 142,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.grey.shade400, width: 1),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Center(
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton2<dynamic>(
                                iconStyleData: const IconStyleData(
                                  icon: Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black, size: 16),
                                ),
                                isExpanded: true,
                                items: carePro.dateRanges.map((item) {
                                  return DropdownMenuItem(
                                    value: item,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(item, style: TextStyle(fontSize: screenWidth / 125, color: cl000000)),
                                        const Divider(color: clF2F2F2, thickness: 1),
                                      ],
                                    ),
                                  );
                                }).toList(),
                                value: carePro.selectedWeek ?? "Select Week",
                                onChanged: (value) {
                                  carePro.selectCusWeekDate(value);
                                  carePro.weekClear();
                                },
                                buttonStyleData: ButtonStyleData(width: screenWidth / 8),
                                dropdownStyleData: DropdownStyleData(maxHeight: height / 3),
                                menuItemStyleData: MenuItemStyleData(height: height / 12),
                                selectedItemBuilder: (BuildContext context) {
                                  return carePro.dateRanges.map((item) {
                                    return Container(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        item,
                                        style: GoogleFonts.poppins(
                                          color: (carePro.selectedWeek == null || carePro.selectedWeek == "Select Week") ? const Color(0xFF545454) : Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: screenWidth / 125,
                                        ),
                                      ),
                                    );
                                  }).toList();
                                },
                                onMenuStateChange: (isOpen) {
                                  if (!isOpen) {}
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                      sizedBoxWT10,
                      // Month Dropdown
                      Container(
                        width: screenWidth / 9.3,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.grey.shade400, width: 1),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Center(
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton2<dynamic>(
                                iconStyleData: const IconStyleData(
                                  icon: Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black, size: 16),
                                ),
                                isExpanded: true,
                                items: [
                                  "Select Month",
                                  "January",
                                  "February",
                                  "March",
                                  "April",
                                  "May",
                                  "June",
                                  "July",
                                  "August",
                                  "September",
                                  "October",
                                  "November",
                                  "December"
                                ].map((item) {
                                  return DropdownMenuItem(
                                    value: item,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(item, style: TextStyle(fontSize: screenWidth / 125, color: Colors.black)),
                                        const Divider(color: clF2F2F2, thickness: 1),
                                      ],
                                    ),
                                  );
                                }).toList(),
                                value: carePro.selectedActivityMonth ?? "Select Month",
                                style: GoogleFonts.poppins(
                                  color: (carePro.selectedActivityMonth == null || carePro.selectedActivityMonth == "Select Month") ? const Color(0xFF545454) : Colors.black,
                                ),
                                onChanged: (value) {
                                  carePro.selectMonth(value);
                                  carePro.monthClear();
                                },
                                buttonStyleData: ButtonStyleData(height: height / 5, width: screenWidth / 8),
                                dropdownStyleData: DropdownStyleData(maxHeight: height / 3),
                                menuItemStyleData: const MenuItemStyleData(),
                                selectedItemBuilder: (BuildContext context) {
                                  return [
                                    "Select Month",
                                    "January",
                                    "February",
                                    "March",
                                    "April",
                                    "May",
                                    "June",
                                    "July",
                                    "August",
                                    "September",
                                    "October",
                                    "November",
                                    "December"
                                  ].map((item) {
                                    return Container(
                                      height: height / 18,
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        item,
                                        style: GoogleFonts.poppins(
                                          color: (carePro.selectedActivityMonth == null || carePro.selectedActivityMonth == "Select Month") ? const Color(0xFF545454) : Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: screenWidth / 125,
                                        ),
                                      ),
                                    );
                                  }).toList();
                                },
                                onMenuStateChange: (isOpen) {
                                  if (!isOpen) {}
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              buildDropdownField(
                                'Select region',
                                carePro.activityRegionList.map((e) => e.regionName).toList(),
                                carePro.selectedActivityRegion,
                                (value) {
                                  carePro.selectedActivityRegionn = value;
                                  WidgetsBinding.instance.addPostFrameCallback((_) {
                                    carePro.fetchRoutesByRegion(value!);
                                  });
                                  print("Selected status: $value");
                                },
                                screenWidth / 9.3,
                                height / 17,
                                screenWidth / 125,
                                16,
                              ),
                              sizedBoxWT5,
                              buildDropdownField(
                                ' Route',
                                carePro.routeList,
                                carePro.selectedActivityRoute,
                                (value) {
                                  carePro.selectedActivityRoutee = value;
                                },
                                100,
                                height / 17,
                                screenWidth / 125,
                                16,
                              ),
                              const SizedBox(width: 10),
                              // Complaint Type Dropdown for Tickets
                              carePro.selectedCategory == 'Tickets Raised'? buildComplaintTypeDropdownField(
                                'Complaint',
                                carePro.complaintTypes,
                                carePro.selectedComplaintType,
                                (value) {
                                  carePro.selectedComplaintType.value = value;
                                },
                                110,
                                40,
                                screenWidth / 125,
                                16,
                              ):SizedBox(),
                              const SizedBox(width: 10),
                              // Channel Filter
                              buildDropdownFieldService(
                                label: 'Channel',
                                items: const ['Channel', 'Call', 'WhatsApp', 'Mail', 'App', 'Other'],
                                selectedValueNotifier: ValueNotifier<String>(
                                  carePro.selectedChannelFilter ?? 'Channel',
                                ),
                                onChanged: (String? value) {
                                  carePro.setChannelFilter(value == 'Channel' ? null : value);
                                },
                                width: 120,
                                height: 40,
                                fontSize: screenWidth / 125,
                                iconSize: 16,
                              ),
                              // const SizedBox(width: 10),
                              // // Agent Filter
                              // buildDropdownFieldService(
                              //   label: 'Agent',
                              //   items: ['Agent'] + carePro.agentsList.map((agent) => agent.agentName).toList(),
                              //   selectedValueNotifier: ValueNotifier<String>(
                              //     carePro.selectedAgentFilter ?? 'Agent',
                              //   ),
                              //   onChanged: (String? value) {
                              //     carePro.setAgentFilter(value == 'Agent' ? null : value);
                              //   },
                              //   width: 140,
                              //   height: 40,
                              //   fontSize: screenWidth / 125,
                              //   iconSize: 16,
                              // ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  sizedBoxWT10,
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                     onPressed: () {
                       if (carePro.selectedCategory == 'Tickets Raised') {
                           print("aqwertyuio");

                         carePro.applyInitialTicketsFilter();
                       } else {
                         print("sfg000");
                         String callType = _getCallTypeCode(carePro.selectedCategory);
                         carePro.applyInitialActivitiesFilterFromCustomerLogs(callType);
                       }
                     },
                    child: Container(
                      width: 80,
                      height: 40,
                      decoration: BoxDecoration(
                        color: carePro.isActivityFilterActive ? blue3F9D : Colors.grey,
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(text: "Apply", fontSize: screenWidth / 118, fontweight: wt500, color: Colors.white),
                        ],
                      ),
                    ),
                  ),
                  sizedBoxWT10,
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: const CircleBorder(),
                    ),
                     onPressed: () {
                       carePro.resetActivityFilters();
                       loadCategoryData(carePro, carePro.selectedCategory);
                     },
                    child: Container(
                      width: 50,
                      height: 40,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: blue3F9D,
                      ),
                      child: Icon(Icons.replay, color: whiteFFFF, size: screenWidth / 60),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
            ],
          ),
        );
      },
    );
  }
}

// Status Summary Bar for Tickets
class TicketsStatusSummaryBar extends StatelessWidget {
  const TicketsStatusSummaryBar({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Consumer<AllCallTypeProviderCustomerCareManager>(
      builder: (context, provider, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Resolved Container
              Container(
                height: height / 16.5,
                width: width / 5,
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Center(
                        child: Text_Widget(
                          text: "Resolved",
                          fontSize: width / 100,
                          fontweight: FontWeight.w500,
                        ),
                      ),
                      sizedBoxWT30,
                      Text_Widget(
                        text: provider.ticketRaised_ResolvedCount.toString(),
                        fontSize: width / 98,
                        fontweight: FontWeight.w700,
                        color: blue3F9D,
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxWT5,
              // Pending Container
              Container(
                height: height / 16.5,
                width: width / 6,
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(8),
                ),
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
                          fontweight: FontWeight.w500,
                        ),
                      ),
                      sizedBoxWT30,
                      Text_Widget(
                        text: provider.ticketRaised_PendingCount.toString(),
                        fontSize: width / 98,
                        fontweight: FontWeight.w700,
                        color: blue3F9D,
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxWT5,
              // Download Button
              Consumer<PendingTasksProvider>(
                builder: (context, pendingProvider, child) {
                  return InkWell(
                    onTap: () {
                      print("Downloading...");
                      provider.selectedCategory == 'Phoneorder'?pendingProvider.exportPhoneOrderActivitiesToExcel(provider.filterActivityList,"PHONE ORDER"):
                      provider.selectedCategory == 'Location shifted'?pendingProvider.exportPhoneOrderActivitiesToExcel(provider.filterActivityList,"SHIFT LOCATION"):
                      provider.selectedCategory == 'Customer on vacation'?pendingProvider.exportPhoneOrderActivitiesToExcel(provider.filterActivityList,"MARK VACATION"):
                      provider.selectedCategory == 'Other call'?pendingProvider.exportPhoneOrderActivitiesToExcel(provider.filterActivityList,"OTHERCALL"):
                      provider.selectedCategory == 'New customers'?pendingProvider.exportPhoneOrderActivitiesToExcel(provider.filterActivityList,"NEW CUSTOMER"):

                      pendingProvider.exportActivityReportToExcelForActivities(provider.selectedCategory, context);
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
                          Image.asset(
                            "assets/web/images/excel icon.png",
                            scale: 4.5,
                            color: const Color(0xff238D3E),
                          ),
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
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

// Tasks List Panel for Tickets
class TicketsListPanel extends StatelessWidget {
  const TicketsListPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AllCallTypeProviderCustomerCareManager>(
      builder: (context, provider, child) {
        final tasks = provider.filterActivityList;

        // Show loading state
        if (provider.isLoadingFetchActivity) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text(
                  'Loading Tickets...',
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
        if (provider.filterActivityList.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.inbox_outlined, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  'No Tickets available',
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
            // List
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final task = tasks[index];
                  return InkWell(
                    onTap: () {
                      provider.selectActivityIndex(index);
                      provider.changeThisPageValue('description');
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      padding: const EdgeInsets.all(16),
                      margin: const EdgeInsets.only(bottom: 8, left: 16, right: 16, top: 8),
                      child: ActivityTaskListItem(task: task),
                    ),
                  );
                },
              ),
            ),
            // Pagination
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: PaginationForPhoneOrderActivityWidget(callType: getCallTypeFromCategory(provider.selectedCategory)),
            ),
          ],
        );
      },
    );
  }
}
String getCallTypeFromCategory(String category) {
  switch (category) {
    case 'All':
      return 'ALL';
    case 'Phoneorder':
      return 'PHONEORDER';

    case 'Location shifted':
      return 'SHIFT_LOCATION';
      case 'Customer on vacation':
      return "MARK VACATION";
      case 'Other call':
      return "OTHERCALL";
      case 'New customers':
      return "NEW CUSTOMER";



    default:
      return '';
  }
}

// Tickets Description Widget
class TicketsDescription extends StatelessWidget {
  const TicketsDescription({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: screenWidth,
      height: screenHeight,
      color: clF2F2F2,
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0, right: 8, top: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// LEFT PANEL - List of tickets
            Expanded(
              flex: 1,
              child: Consumer<AllCallTypeProviderCustomerCareManager>(
                builder: (context1, provider, child) {
                  final tasks = provider.filterActivityList;
                  
                  return ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      final isSelected = index == provider.selectedActivityIndex;

                      return InkWell(
                        onTap: () {
                          provider.selectActivityIndex(index);
                        },
                        child: Container(
                          height: 163,
                          decoration: BoxDecoration(
                            color: isSelected ? stockblue : clFFFFFF,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: isSelected ? blue008E : clFFFFFF),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
                          margin: const EdgeInsets.only(bottom: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                task.customerMessage.isNotEmpty ? task.customerMessage : "No message",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 15),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "#${task.sl}",
                                            style: GoogleFonts.poppins(
                                              color: black5454,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 12,
                                            ),
                                          ),
                                          const SizedBox(width: 30),
                                          Consumer<AllCallTypeProviderCustomerCareManager>(
                                            builder: (context, provider, child) {
                                              return Text(
                                                provider.selectedCategory,
                                                style: GoogleFonts.poppins(
                                                  color: black5454,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 12,
                                                ),
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          SvgPicture.asset('assets/web/icons/calendarIcon.svg', width: 15),
                                          const SizedBox(width: 4),
                                          Text(
                                            task.date,
                                            style: GoogleFonts.poppins(
                                              color: black5454,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(width: 50),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Image.asset(
                                            _getChannelIcon(task.selectedChannel),
                                            width: 16,
                                            height: 16,
                                            color: Colors.grey[600],
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            task.selectedChannel.isNotEmpty
                                                ? task.selectedChannel.trim() =="WhatsApp"?
                                            "Wati":task.selectedChannel

                                                : "Call",                                            style: GoogleFonts.poppins(
                                              color: Colors.grey[600],
                                              fontWeight: FontWeight.w400,
                                              fontSize: 13,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          SvgPicture.asset('assets/web/icons/timeHalfPassIcon.svg', width: 15),
                                          const SizedBox(width: 4),
                                          Text(
                                            task.time,
                                            style: GoogleFonts.poppins(
                                              color: black5454,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              _buildStatusDisplay(task),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }
              ),
            ),
            const SizedBox(width: 12),
            /// RIGHT PANEL - Ticket details
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Consumer<AllCallTypeProviderCustomerCareManager>(
                    builder: (context11, provider, child) {
                      if (provider.selectedActivityIndex < 0 ||
                          provider.selectedActivityIndex >= provider.filterActivityList.length) {
                        return Center(
                          child: Text(
                            "Select a ticket to view details",
                            style: GoogleFonts.poppins(
                              color: Colors.grey,
                              fontSize: 16,
                            ),
                          ),
                        );
                      }

                      final selectedTicket = provider.filterActivityList[provider.selectedActivityIndex];

                      return Container(
                        color: clFFFFFF,
                        height: screenHeight - 100,
                        padding: const EdgeInsets.all(16),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Customer Message Section
                              _buildCustomerMessageCard(selectedTicket),
                              const SizedBox(height: 16),

                              // Ticket Details Section
                              _buildTicketDetailsCard(selectedTicket, context),
                              const SizedBox(height: 16),

                              // Customer Details Section
                              _buildCustomerDetailsCard(selectedTicket),
                            ],
                          ),
                        ),
                      );
                    }
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getChannelIcon(String channel) {
    switch (channel.toLowerCase()) {
      case 'call':
        return 'assets/web/icons/callingIcon.png';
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

  Widget _buildCustomerMessageCard(ActivityModel activity) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey, width: 0.2),
        ),
      ),
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.orange[700]!.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Image.asset(
              'assets/web/icons/ticketRaisedWhite.png',
              width: 20,
              height: 20,
              color: Colors.orange[700],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Customer Message',
                  style: GoogleFonts.poppins(
                    color: black5454,
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  activity.customerMessage.isNotEmpty ? activity.customerMessage : "No message provided",
                  style: GoogleFonts.poppins(
                    color: black1111,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTicketDetailsCard(ActivityModel activity, BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey, width: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ticket Details',
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _buildDetailItem('Complaint Category', activity.mainIssue)),
              Expanded(child: _buildDetailItem('Quality Type', activity.subIssue)),
              Expanded(child: _buildDetailItem('Water quality issue', activity.complaintBrief.isNotEmpty ? activity.complaintBrief.split(' ').first : '-')),
              if (activity.photo != null)
                Expanded(
                  child: InkWell(
                    onTap: () => _showImageViewer(context, activity.photo!, activity.id),
                    child: Container(
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        color: Color(0xffDBF3FF),
                      ),
                      height: 41,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset('assets/web/icons/blueImageIcon.svg', width: 18),
                          const SizedBox(width: 5),
                          Text(
                            'View Image',
                            style: GoogleFonts.poppins(
                              color: const Color(0xff2C3F9D),
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else
                Expanded(child: _buildDetailItem('Image', 'No image')),
              const SizedBox(width: 16),
              Expanded(child: _buildDetailItem('Assigned to', activity.assignedTo)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _buildDetailItem('Added Agent', activity.agentName)),
              Expanded(
                child: _buildDetailItem(
                  'Rescheduled Date',
                  formatUAEActivityTime(activity.rescheduledDate),
                ),
              ),
              Expanded(
                child: _buildDetailItem(
                  'Rescheduled reason',
                  activity.rescheduledReason.isNotEmpty &&
                          activity.rescheduledReason != '-' &&
                          activity.rescheduledReason != 'null'
                      ? activity.rescheduledReason
                      : '-',
                ),
              ),
              if (activity.acknowledgedAt.isNotEmpty &&
                  activity.acknowledgedAt != '-' &&
                  activity.acknowledgedAt != 'null')
                Expanded(
                  child: _buildDetailItem(
                    activity.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
                        ? 'Rejected Date'
                        : 'Accepted Date',
                    formatUAEActivityTime(activity.acknowledgedAt),
                  ),
                )
              else
                const Expanded(child: SizedBox()),
              const Expanded(child: SizedBox()),
            ],
          ),
          const SizedBox(height: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Complaint Brief',
                style: GoogleFonts.poppins(
                  color: black5454,
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                activity.complaintBrief.isNotEmpty ? activity.complaintBrief : 'No complaint brief available',
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerDetailsCard(ActivityModel activity) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', activity.customerRegion)),
            Expanded(child: _buildDetailItem('Route', activity.customerRoute)),
            Expanded(child: _buildDetailItem('Location', activity.location)),
            Expanded(child: _buildDetailItem('Customer Type', activity.customerCategory)),
            Expanded(child: _buildDetailItem('Customer Name', activity.customerName)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildDetailItem('Customer ID', activity.customerId)),
            Expanded(child: _buildDetailItem('Mobile Number', activity.customerMainPhoneNumber)),
            Expanded(child: _buildDetailItem('Service Day', activity.deliveryDay)),
            Expanded(child: _buildDetailItem('DSR Bottles', activity.dsrBottles)),
            Expanded(child: _buildDetailItem('Building Name', activity.customerBuildingName)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildDetailItem('Floor Number', activity.customerFloorNo)),
            Expanded(child: _buildDetailItem('Room Number', activity.customerRoomNo)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailItem(String label, dynamic value, {bool isClickable = false}) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              color: black5454,
              fontWeight: FontWeight.w400,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value is List ? _getSafeListAsString(value) : value.isNotEmpty ? value : '-',
            style: GoogleFonts.poppins(
              color: isClickable ? const Color(0xff3F9DD1) : black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
              decoration: isClickable ? TextDecoration.underline : TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusDisplay(ActivityModel task) {
    Color backgroundColor;
    Color textColor;
    IconData? icon;
    Image? image;
    String status = task.customerStatus;
print(status);
print("statusasweeeeeee");
    switch (status.toUpperCase()) {
      case 'PENDING':
        backgroundColor = const Color(0xffFFF5CC);
        textColor = const Color(0xffE5B800);
        image = const Image(
          image: AssetImage("assets/web/pending_icon.png"),
          height: 15,
          width: 15,
        );
        break;
      case 'ATTENDING':
        backgroundColor = Colors.purple[100]!;
        textColor = Colors.purple[800]!;
        icon = Icons.person;
        break;
      case 'COMPLETED':
      case 'RESOLVED':
        backgroundColor = Colors.green[100]!;
        textColor = Colors.green[800]!;
        icon = Icons.check;
        break;
      default:
        backgroundColor = Colors.grey[100]!;
        textColor = Colors.grey[800]!;
        icon = Icons.info;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: icon == null && image != null ? Colors.transparent : textColor,
              shape: BoxShape.circle,
            ),
            child: (icon == null && image != null)
                ? image
                : Icon(
                    icon,
                    size: 10,
                    color: Colors.white,
                  ),
          ),
          const SizedBox(width: 6),
          Text(
           status,
            style: GoogleFonts.poppins(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void _showImageViewer(BuildContext context, Uint8List imageBytes, String ticketId) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.9,
              maxHeight: MediaQuery.of(context).size.height * 0.9,
            ),
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: InteractiveViewer(
                      panEnabled: true,
                      boundaryMargin: const EdgeInsets.all(20),
                      minScale: 0.5,
                      maxScale: 4.0,
                      child: Image.memory(
                        imageBytes,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 400,
                            height: 300,
                            color: Colors.grey[200],
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.error_outline,
                                  size: 64,
                                  color: Colors.grey[400],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Failed to load image',
                                  style: GoogleFonts.poppins(
                                    color: Colors.grey[600],
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 24,
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  left: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      'Ticket ID: $ticketId',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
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

String _getSafeListAsString(List<dynamic>? values) {
  if (values == null || values.isEmpty) {
    return 'N/A';
  }

  final filtered = values
      .where((e) =>
          e != null &&
          e.toString().trim().isNotEmpty &&
          e.toString().trim() != '-')
      .map((e) => e.toString().trim().toLowerCase())
      .toList();

  if (filtered.isEmpty) {
    return 'N/A';
  }

  return filtered.join(', ');
}

String formatUAEActivityTime(String? dateStr) {
  if (dateStr == null ||
      dateStr.isEmpty ||
      dateStr == '-' ||
      dateStr == 'null') {
    return '-';
  }
  String formatted = ActivityModel.formatToUAEFormattedTime(dateStr);
  return formatted != '-' ? formatted : dateStr;
}
