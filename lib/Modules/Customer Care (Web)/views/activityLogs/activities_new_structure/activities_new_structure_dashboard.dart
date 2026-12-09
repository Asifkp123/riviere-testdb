import 'dart:convert';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/utils/extention.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../../Controllers/CustomerCareWebMainProvider.dart';
import '../../../Controllers/activityLogsProvider.dart';
import '../../../Controllers/pendingTaskProviderNew.dart';
import '../../../Controllers/pendingTasksProvider.dart';
import '../../../Widgets/appbarWidget/navigation_row_widget.dart';
import '../../../Widgets/customer_message_editor.dart';
import '../../../Widgets/paginationForCustomerCare/paginationForCustomerCare.dart';
import '../../../modalClass/activityModel.dart';
import '../../ExistingCustomer_Details.dart';
import '../../HomeScreen_CustomerCare.dart';

// Main Pending Tasks Dashboard
class ActivitiesNewStructure extends StatelessWidget {
  const ActivitiesNewStructure({super.key});

  @override
  Widget build(BuildContext context) {
    print("HERERERERERERERE");
    return const ActivitiesNewStructureDashboard();
  }
}

class ActivitiesNewStructureDashboard extends StatefulWidget {
  final bool isReadOnly;
  final String? initialCategory;

  const ActivitiesNewStructureDashboard({
    super.key,
    this.isReadOnly = false,
    this.initialCategory,
  });

  @override
  State<ActivitiesNewStructureDashboard> createState() =>
      _ActivitiesNewStructureDashboardState();
}

class _ActivitiesNewStructureDashboardState
    extends State<ActivitiesNewStructureDashboard> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final carePro =
      Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      carePro.setReadOnly(widget.isReadOnly);
      carePro.fetchActivityRegions();
      carePro.fetchCustomerCareStaffNames();

      String category = widget.initialCategory ?? 'All';
      if (category == 'Phoneorder') category = 'Phone Orders';
      if (category == 'Location shifted') category = 'Location Shifted';
      if (category == 'New customers') category = 'New Customer';
      if (category == 'Other call') category = 'Other';
      if (category == 'Customer on vacation') category = 'On Vacation';
      if (category == 'Existing customer') category = 'Existing Customer';

      carePro.selectCategory(category);

      // Translate to database callType
      String dbType = 'ALL';
      if (category == "Phone Orders") {
        dbType = "PHONEORDER";
      } else if (category == "Tickets Raised") {
        dbType = "TICKET";
      } else if (category == "Location Shifted") {
        dbType = "SHIFT_LOCATION";
      } else if (category == "Return Product") {
        dbType = "PRODUCT RETURN";
      } else if (category == "Service Request") {
        dbType = "SERVICE_REQUEST";
      } else if (category == "New Customer") {
        dbType = "NEW CUSTOMER";
      } else if (category == "New Connection") {
        dbType = "NEW_CONNECTION";
      } else if (category == "Other") {
        dbType = "OTHERCALL";
      } else if (category == "On Vacation") {
        dbType = "MARK VACATION";
      } else if (category == "Existing Customer") {
        dbType = "EXISTING CUSTOMER";
      }

      // Reset date filter to today when opening from home screen
      carePro.setActivityAllDateClear();

      carePro.fetchInitalActivities(dbType);
      carePro.fetchAllActivitiesCount();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Row(
        children: [
          // Left Sidebar
          const LeftSidebar(),
          // Main Content
          Consumer<CustomerCareWebMainProvider>(
              builder: (context1, provider, child) {
                return Expanded(
                  child: Column(
                    children: [
                      provider.thisPage.value == 'listing' && !provider.isReadOnly
                          ? Column(
                        children: [
                          const SizedBox(
                            height: 50,
                            child: NavigationRowWidget(
                              backgroundColor: Colors.transparent,
                              selectedItemColor: Colors.white,
                              unselectedItemColor: Colors.white70,
                              textColor: Colors.white,
                              brandName: "Rivière",
                              selectedPage: "Activities",
                              padding: EdgeInsets.symmetric(
                                  horizontal: 30, vertical: 15),
                              brandSpacing: 50,
                              from: "Table",
                            ),
                          ),
                          Container(
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                    color: Colors.grey, width: 0.2),
                              ),
                            ),
                          ),
                        ],
                      )
                          : const SizedBox(),
                      provider.thisPage.value == 'listing'
                          ? Expanded(
                        child: Column(
                          children: [
                            // Top Header
                            const TopHeader(),
                            // Status Summary Bar
                            const StatusSummaryBar(),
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
                          : const Expanded(child: ActivitiesCallTypeDescription()),
                    ],
                  ),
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
    return Consumer<CustomerCareWebMainProvider>(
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
                            'Activities',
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
                                child:
                                Image.asset('assets/web/menucollapse.png'),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              // Menu Items
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  children: [
                    // _buildMenuItem(
                    //   icon: "assets/icons/all.png",
                    //   title: 'All',
                    //   count: 150,
                    //   isSelected: provider.selectedCategory == 'All',
                    //   onTap: () => provider.selectCategory('All'),
                    // ),
                    // _buildMenuItem(
                    //   icon: "assets/icons/all.png",
                    //   title: 'Assigned to Call Centre',
                    //   count: 90,
                    //   isSelected: provider.selectedCategory == 'Assigned to Call Centre',
                    //   onTap: () => provider.selectCategory('Assigned to Call Centre'),
                    // ),
                    _buildMenuItem(
                      icon: "assets/icons/all.png",
                      title: 'All',
                      count: 10,
                      isSelected: provider.selectedCategory == 'All',
                      onTap: () => provider.selectCategory('All'),
                      onTapExtra: () {
                        final carePro =
                        context.read<CustomerCareWebMainProvider>();
                        carePro.clearActivityController();
                        carePro
                            .resetAndFetchActivities(carePro.selectedCategory);
                      },
                    ),
                    _buildMenuItem(
                      icon: "assets/web/icons/phoneoRDERbLACKcOLOR.png",
                      title: 'Phone Orders',
                      count: 10,
                      isSelected: provider.selectedCategory == 'Phone Orders',
                      onTap: () => provider.selectCategory('Phone Orders'),
                      onTapExtra: () {
                        final carePro =
                        context.read<CustomerCareWebMainProvider>();
                        carePro.clearActivityController();
                        carePro
                            .resetAndFetchActivities(carePro.selectedCategory);
                      },
                    ),
                    _buildMenuItem(
                      icon: "assets/web/icons/ticketRaisedWhite.png",
                      title: 'Tickets Raised',
                      count: 10,
                      isSelected: provider.selectedCategory == 'Tickets Raised',
                      onTap: () => provider.selectCategory('Tickets Raised'),
                      onTapExtra: () {
                        final carePro =
                        context.read<CustomerCareWebMainProvider>();
                        carePro.clearActivityController();
                        carePro
                            .resetAndFetchActivities(carePro.selectedCategory);
                      },
                    ),
                    _buildMenuItem(
                      icon: "assets/web/icons/locationShiftedBlbColor.jpg",
                      title: 'Shift Location',
                      count: 10,
                      isSelected:
                      provider.selectedCategory == 'Location Shifted',
                      onTap: () => provider.selectCategory('Location Shifted'),
                      onTapExtra: () {
                        final carePro =
                        context.read<CustomerCareWebMainProvider>();
                        carePro.clearActivityController();
                        carePro
                            .resetAndFetchActivities(carePro.selectedCategory);
                      },
                    ),
                    _buildMenuItem(
                      icon: "assets/web/icons/return_product_white.png",
                      title: 'Return Product',
                      count: 10,
                      isSelected: provider.selectedCategory == 'Return Product',
                      onTap: () => provider.selectCategory('Return Product'),
                      onTapExtra: () {
                        final carePro =
                        context.read<CustomerCareWebMainProvider>();
                        carePro.clearActivityController();
                        carePro
                            .resetAndFetchActivities(carePro.selectedCategory);
                      },
                    ),
                    _buildMenuItem(
                      icon: "assets/web/icons/serviceBlKcOLORIcons.jpg",
                      title: 'Service Request',
                      count: 10,
                      isSelected:
                      provider.selectedCategory == 'Service Request',
                      onTap: () => provider.selectCategory('Service Request'),
                      onTapExtra: () {
                        final carePro =
                        context.read<CustomerCareWebMainProvider>();
                        carePro.clearActivityController();
                        carePro
                            .resetAndFetchActivities(carePro.selectedCategory);
                      },
                    ),
                    _buildMenuItem(
                      icon: "assets/web/icons/newCusBlkColor.jpg",
                      title: 'New Customer',
                      count: 10,
                      isSelected: provider.selectedCategory == 'New Customer',
                      onTap: () => provider.selectCategory('New Customer'),
                      onTapExtra: () {
                        final carePro =
                        context.read<CustomerCareWebMainProvider>();
                        carePro.clearActivityController();
                        carePro
                            .resetAndFetchActivities(carePro.selectedCategory);
                      },
                    ),
                    _buildMenuItem(
                      icon: "assets/icons/newCustomerBlkColor.png",
                      title: 'New Connection',
                      count: 10,
                      isSelected: provider.selectedCategory == 'New Connection',
                      onTap: () => provider.selectCategory('New Connection'),
                      onTapExtra: () {
                        final carePro =
                        context.read<CustomerCareWebMainProvider>();
                        carePro.clearActivityController();
                        carePro
                            .resetAndFetchActivities(carePro.selectedCategory);
                      },
                    ),
                    _buildMenuItem(
                      icon: "assets/web/icons/otherIconBlkColor.png",
                      title: 'Other',
                      count: 10,
                      isSelected: provider.selectedCategory == 'Other',
                      onTap: () => provider.selectCategory('Other'),
                      onTapExtra: () {
                        final carePro =
                        context.read<CustomerCareWebMainProvider>();
                        carePro.clearActivityController();
                        carePro
                            .resetAndFetchActivities(carePro.selectedCategory);
                      },
                    ),
                    // _buildMenuItem(
                    //   icon: "assets/icons/all.png",
                    //   title: 'Split Account',
                    //   count: 10,
                    //   isSelected: provider.selectedCategory == 'Split Account',
                    //   onTap: () => provider.selectCategory('Split Account'),
                    // ),
                    _buildMenuItem(
                      icon: "assets/web/icons/vacation_white.png",
                      title: 'On Vacation',
                      count: 10,
                      isSelected: provider.selectedCategory == 'On Vacation',
                      onTap: () => provider.selectCategory('On Vacation'),
                      onTapExtra: () {
                        final carePro =
                        context.read<CustomerCareWebMainProvider>();
                        carePro.clearActivityController();
                        carePro
                            .resetAndFetchActivities(carePro.selectedCategory);
                      },
                    ),
                    _buildMenuItem(
                      icon: "assets/web/icons/personBlkColor.jpg",
                      title: 'Existing Customer',
                      count: 10,
                      isSelected:
                      provider.selectedCategory == 'Existing Customer',
                      onTap: () => provider.selectCategory('Existing Customer'),
                      onTapExtra: () {
                        final carePro =
                        context.read<CustomerCareWebMainProvider>();
                        carePro.clearActivityController();
                        carePro
                            .resetAndFetchActivities(carePro.selectedCategory);
                      },
                    ),

                    // _buildMenuItem(
                    //   icon: "assets/icons/all.png",
                    //   title: 'Cancelled Orders',
                    //   count: 20,
                    //   isSelected: provider.selectedCategory == 'Cancelled Orders',
                    //   onTap: () => provider.selectCategory('Cancelled Orders'),
                    // ),
                    // _buildMenuItem(
                    //   icon: "assets/icons/all.png",
                    //   title: 'Rescheduled Orders',
                    //   count: 20,
                    //   isSelected: provider.selectedCategory == 'Rescheduled Orders',
                    //   onTap: () => provider.selectCategory('Rescheduled Orders'),
                    // ),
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
    return Consumer<CustomerCareWebMainProvider>(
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
              children: [
                // Icon (always visible)
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: provider.isCollapsed ? 20 : 0),
                  child: Image.asset(
                    icon,
                    width: 20,
                    height: 20,
                    color: isSelected ? Colors.white : Colors.white,
                  ),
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
      builder: (context, care2, carePro, mProvider, provider, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(
                width: 16,
              ),
              SizedBox(
                width: width / 1.5,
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
                            prefixIcon: const Icon(Icons.search,
                                color: Colors.grey, size: 20),
                            hintText: "Search Customer Name , Id",
                            hintStyle: GoogleFonts.poppins(
                              color: const Color(0xFF545454),
                              fontWeight: FontWeight.w500,
                              fontSize: width / 125,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide:
                              BorderSide(color: Colors.grey.shade400),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide:
                              BorderSide(color: Colors.grey.shade400),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: const BorderSide(color: Colors.blue),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 8),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              bool isManual =
                              false; // Input mode switch cheyyaan

                              // Manual input-nu vendulla controllers
                              final startController = TextEditingController(
                                  text: carePro.fromDate != null
                                      ? "${carePro.fromDate!.day.toString().padLeft(2, '0')}"
                                      "/${carePro.fromDate!.month.toString().padLeft(2, '0')}/${carePro.fromDate!.year}"
                                      : "");
                              final endController = TextEditingController(
                                  text: carePro.toDate != null
                                      ? "${carePro.toDate!.day.toString().padLeft(2, '0')}/${carePro.toDate!.month.toString().padLeft(2, '0')}"
                                      "/${carePro.toDate!.year}"
                                      : "");

                              return StatefulBuilder(
                                  builder: (context, setState) {
                                    return AlertDialog(
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20)),
                                      title: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                              isManual
                                                  ? "Enter Dates"
                                                  : "Select Date",
                                              style: const TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold)),
                                          IconButton(
                                            // Video-yil ullathupole calendar/pencil icon switch
                                            icon: Icon(
                                                isManual
                                                    ? Icons.calendar_today
                                                    : Icons.edit,
                                                color: Colors.blue),
                                            onPressed: () => setState(
                                                    () => isManual = !isManual),
                                          ),
                                        ],
                                      ),
                                      content: SizedBox(
                                        height: 280, // Video-yile pole ulla height
                                        width: 320,
                                        child: isManual
                                            ? Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const SizedBox(height: 20),
                                            TextField(
                                              controller: startController,
                                              keyboardType:
                                              TextInputType.datetime,
                                              inputFormatters: [
                                                FilteringTextInputFormatter
                                                    .digitsOnly, // Only allow numbers
                                                LengthLimitingTextInputFormatter(
                                                    10), // Max DD/MM/YYYY = 10 chars
                                                DateInputFormatter(), // Auto-insert slashes
                                              ],
                                              decoration: InputDecoration(
                                                labelText:
                                                "From Date (DD/MM/YYYY)",
                                                hintText: "DD/MM/YYYY",
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(
                                                      12),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 20),
                                            TextField(
                                              controller: endController,
                                              keyboardType:
                                              TextInputType.datetime,
                                              inputFormatters: [
                                                FilteringTextInputFormatter
                                                    .digitsOnly,
                                                LengthLimitingTextInputFormatter(
                                                    10),
                                                DateInputFormatter(),
                                              ],
                                              decoration: InputDecoration(
                                                labelText:
                                                "To Date (DD/MM/YYYY)",
                                                hintText: "DD/MM/YYYY",
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(
                                                      12),
                                                ),
                                              ),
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
                                              carePro
                                                  .setActivityAllDate(args);
                                            }
                                          },
                                          initialSelectedRange:
                                          PickerDateRange(
                                              carePro.fromDate,
                                              carePro.toDate),
                                          maxDate: DateTime(2100),
                                        ),
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            carePro.setActivityAllDateClear();
                                            carePro.applyInitialActivityFilter(
                                                carePro.selectedCategory);
                                            Navigator.pop(context);
                                          },
                                          child: const Text("Clear",
                                              style: TextStyle(color: Colors.grey)),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            if (isManual) {
                                              // Manual aayi type cheytha date parse cheyyunnu
                                              try {
                                                List<String> d1 =
                                                startController.text.split('/');
                                                List<String> d2 =
                                                endController.text.split('/');

                                                DateTime start = DateTime(
                                                    int.parse(d1[2]),
                                                    int.parse(d1[1]),
                                                    int.parse(d1[0]));
                                                DateTime end = DateTime(
                                                    int.parse(d2[2]),
                                                    int.parse(d2[1]),
                                                    int.parse(d2[0]));

                                                // Syncfusion format-ilekku maatti provider-il update cheyyunnu
                                                carePro.setActivityAllDate(
                                                    DateRangePickerSelectionChangedArgs(
                                                        PickerDateRange(
                                                            start, end)));
                                              } catch (e) {
                                                debugPrint(
                                                    "Invalid date format entered");
                                                // Venamenkil ivide oru Snack-bar kaanikam
                                              }
                                            }
                                            carePro.applyInitialActivityFilter(
                                                carePro.selectedCategory);
                                            Navigator.pop(context);
                                          },
                                          child: const Text("OK",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold)),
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
                                color: Colors.grey.shade400, width: 1),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.calendar_month,
                                  size: 16, color: Colors.black),
                              const SizedBox(width: 5),
                              Text(
                                carePro.fromDate != null &&
                                    carePro.toDate != null
                                    ? "${carePro.fromDate!.day}/${carePro.fromDate!.month}/${carePro.fromDate!.year} - ${carePro.toDate!.day}/${carePro.toDate!.month}/${carePro.toDate!.year}"
                                    : " Date ",
                                style: const TextStyle(
                                    fontSize: 14, color: Colors.black),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Week Dropdown
                      // Container(
                      //   width: 142,
                      //   height: 40,
                      //   decoration: BoxDecoration(
                      //     color: Colors.white,
                      //     borderRadius: BorderRadius.circular(30),
                      //     border:
                      //         Border.all(color: Colors.grey.shade400, width: 1),
                      //   ),
                      //   child: Padding(
                      //     padding: const EdgeInsets.symmetric(horizontal: 10),
                      //     child: Center(
                      //       child: DropdownButtonHideUnderline(
                      //         child: DropdownButton2<dynamic>(
                      //           iconStyleData: const IconStyleData(
                      //             icon: Icon(Icons.keyboard_arrow_down_outlined,
                      //                 color: Colors.black, size: 16),
                      //           ),
                      //           isExpanded: true,
                      //           items: carePro.dateRanges.map((item) {
                      //             return DropdownMenuItem(
                      //               value: item,
                      //               child: Column(
                      //                 mainAxisAlignment:
                      //                     MainAxisAlignment.spaceBetween,
                      //                 crossAxisAlignment:
                      //                     CrossAxisAlignment.start,
                      //                 children: [
                      //                   Text(item,
                      //                       style: TextStyle(
                      //                           fontSize: width / 125,
                      //                           color: cl000000)),
                      //                   const Divider(
                      //                       color: clF2F2F2, thickness: 1),
                      //                 ],
                      //               ),
                      //             );
                      //           }).toList(),
                      //           value: carePro.selectedWeek ?? "Select Week",
                      //           onChanged: (value) {
                      //             carePro.selectCusWeekDate(value);
                      //             // carePro.weekClear();
                      //           },
                      //           buttonStyleData:
                      //               ButtonStyleData(width: width / 8),
                      //           dropdownStyleData:
                      //               DropdownStyleData(maxHeight: height / 3),
                      //           menuItemStyleData:
                      //               MenuItemStyleData(height: height / 12),
                      //           selectedItemBuilder: (BuildContext context) {
                      //             return carePro.dateRanges.map((item) {
                      //               return Container(
                      //                 alignment: Alignment.centerLeft,
                      //                 child: Text(
                      //                   item,
                      //                   style: GoogleFonts.poppins(
                      //                     color:
                      //                         (carePro.selectedWeek == null ||
                      //                                 carePro.selectedWeek ==
                      //                                     "Select Week")
                      //                             ? const Color(0xFF545454)
                      //                             : Colors.black,
                      //                     fontWeight: FontWeight.w500,
                      //                     fontSize: width / 125,
                      //                   ),
                      //                 ),
                      //               );
                      //             }).toList();
                      //           },
                      //           onMenuStateChange: (isOpen) {
                      //             if (!isOpen) {}
                      //           },
                      //         ),
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      // sizedBoxWT10,
                      // Month Dropdown
                      // Container(
                      //   width: width / 9.3,
                      //   height: 40,
                      //   decoration: BoxDecoration(
                      //     color: Colors.white,
                      //     borderRadius: BorderRadius.circular(30),
                      //     border:
                      //         Border.all(color: Colors.grey.shade400, width: 1),
                      //   ),
                      //   child: Padding(
                      //     padding: const EdgeInsets.symmetric(horizontal: 10),
                      //     child: Center(
                      //       child: DropdownButtonHideUnderline(
                      //         child: DropdownButton2<dynamic>(
                      //           iconStyleData: const IconStyleData(
                      //             icon: Icon(Icons.keyboard_arrow_down_outlined,
                      //                 color: Colors.black, size: 16),
                      //           ),
                      //           isExpanded: true,
                      //           items: [
                      //             "Select Month",
                      //             "January",
                      //             "February",
                      //             "March",
                      //             "April",
                      //             "May",
                      //             "June",
                      //             "July",
                      //             "August",
                      //             "September",
                      //             "October",
                      //             "November",
                      //             "December"
                      //           ].map((item) {
                      //             return DropdownMenuItem(
                      //               value: item,
                      //               child: Column(
                      //                 mainAxisAlignment:
                      //                     MainAxisAlignment.spaceBetween,
                      //                 crossAxisAlignment:
                      //                     CrossAxisAlignment.start,
                      //                 children: [
                      //                   Text(item,
                      //                       style: TextStyle(
                      //                           fontSize: width / 125,
                      //                           color: Colors.black)),
                      //                   const Divider(
                      //                       color: clF2F2F2, thickness: 1),
                      //                 ],
                      //               ),
                      //             );
                      //           }).toList(),
                      //           value: carePro.selectedActivityMonth ??
                      //               "Select Month",
                      //           style: GoogleFonts.poppins(
                      //               color: (carePro.selectedActivityMonth ==
                      //                           null ||
                      //                       carePro.selectedActivityMonth ==
                      //                           "Select Month")
                      //                   ? const Color(0xFF545454)
                      //                   : Colors.black),
                      //           onChanged: (value) {
                      //             carePro.selectMonth(value);
                      //             carePro.monthClear();
                      //           },
                      //           buttonStyleData: ButtonStyleData(
                      //               height: height / 5, width: width / 8),
                      //           dropdownStyleData:
                      //               DropdownStyleData(maxHeight: height / 3),
                      //           menuItemStyleData: const MenuItemStyleData(),
                      //           selectedItemBuilder: (BuildContext context) {
                      //             return [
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
                      //               return Container(
                      //                 height: height / 18,
                      //                 alignment: Alignment.centerLeft,
                      //                 child: Text(
                      //                   item,
                      //                   style: GoogleFonts.poppins(
                      //                     color: (carePro.selectedActivityMonth ==
                      //                                 null ||
                      //                             carePro.selectedActivityMonth ==
                      //                                 "Select Month")
                      //                         ? const Color(0xFF545454)
                      //                         : Colors.black,
                      //                     fontWeight: FontWeight.w500,
                      //                     fontSize: width / 125,
                      //                   ),
                      //                 ),
                      //               );
                      //             }).toList();
                      //           },
                      //           onMenuStateChange: (isOpen) {
                      //             if (!isOpen) {}
                      //           },
                      //         ),
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      // const SizedBox(width: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              // sizedBoxWT5,
                              buildDropdownField(
                                isSearchable: true,
                                'Select region',
                                carePro.activityRegionList
                                    .map((e) => e.regionName)
                                    .toList(),
                                carePro.selectedActivityRegion,
                                    (value) {
                                  if (value == null) return;
                                  carePro.selectedActivityRegionn = value;

                                  carePro.fetchRoutesByRegion(value);

                                  print("Selected status: $value");
                                },
                                width / 9.3,
                                height / 17,
                                width / 125,
                                16,
                              ),
                              sizedBoxWT5,
                              SearchableRouteDropdown(
                                label: ' Route',
                                items: carePro.routeList,
                                selectedValueNotifier:
                                carePro.selectedActivityRoute,
                                onChanged: (value) {
                                  carePro.selectedActivityRoutee = value;
                                },
                                width: 100,
                                height: height / 17,
                                fontSize: width / 125,
                                iconSize: 16,
                              ),

                              const SizedBox(width: 10),

                              // carePro. tabOptions[ carePro. selectedTabIndex]['label']=="Phone Orders"?
                              carePro.selectedCategory == "Phone Orders"
                                  ? buildProductDropdownField(
                                'Products',
                                carePro
                                    .allProductNames, // List of categories
                                carePro
                                    .selectedProductName, // ValueNotifier for selected category
                                    (value) {
                                  carePro.selectedProductName.value =
                                      value; // Update selected category
                                },
                                110, // Width
                                40, // Height
                                width / 125, // Font size
                                16, // Icon size
                              )
                                  : const SizedBox(),
                              const SizedBox(width: 10),
                              Consumer2<CustomerCareWebMainProvider,
                                  PendingTaskProviderNew>(
                                builder:
                                    (context, careProvider, pendingPro, child) {
                                  final Map<String, Map<String, String>>
                                  statusMap = {
                                    "All": {
                                      'Status': 'Status',
                                      'Pending': 'Pending',
                                      'Resolved':
                                      'Completed', // 👈 key = UI, value = actual
                                      'Cancelled': 'Cancelled',
                                      'Rescheduled': 'Rescheduled',
                                      'Attending': 'Active',
                                      'Requested': 'Requested',
                                    },
                                    "Phone Orders": {
                                      'Status': 'Status',
                                      'Pending': 'Pending',
                                      'Delivered': 'Completed',
                                      'Cancelled': 'Cancelled',
                                      'Rescheduled': 'Rescheduled',
                                    },
                                    "Tickets Raised": {
                                      'Status': 'Status',
                                      'Pending': 'Pending',
                                      'Resolved': 'Completed',
                                      'Requested': 'Requested',
                                    },
                                    "Location Shifted": {
                                      'Status': 'Status',
                                      'Pending': 'Pending',
                                      'Verified': 'Completed',
                                    },
                                    "New Customer": {
                                      'Status': 'Status',
                                      'Pending': 'Pending',
                                      'Active': 'Active',
                                    },
                                    "Service Request": {
                                      'Status': 'Status',
                                      'Pending': 'Pending',
                                      'Resolved': 'Completed',
                                    },
                                    "Return Product": {
                                      'Status': 'Status',
                                      'Pending': 'Pending',
                                      'Completed': 'Completed',
                                    },
                                    "New Connection": {
                                      'Status': 'Status',
                                      'Pending': 'Pending',
                                      'Completed': 'Completed',
                                    },
                                    "Other": {
                                      'Status': 'Status',
                                      'Pending': 'Pending',
                                      'Completed': 'Completed',
                                    },
                                    // add others same way
                                  };

                                  // 👉 Get current list or fallback
                                  // final items = statusMap[carePro.selectedCategory] ?? ['Status'];
                                  final category =
                                      careProvider.selectedCategory ?? "ALL";

                                  final statusItemsMap = statusMap[category] ??
                                      {'Status': 'Status'};
                                  String getDisplayValue(
                                      Map<String, String> map,
                                      String? actualValue,
                                      ) {
                                    if (actualValue == null) return 'Status';

                                    return map.entries
                                        .firstWhere(
                                          (e) => e.value == actualValue,
                                      orElse: () => const MapEntry(
                                          'Status', 'Status'),
                                    )
                                        .key;
                                  }

                                  final selectedValueNotifier =
                                  ValueNotifier<String>(
                                    getDisplayValue(
                                      statusItemsMap,
                                      careProvider.selectedStatusFilter,
                                    ),
                                  );
// UI labels
                                  final items = statusItemsMap.keys.toList();
                                  return buildDropdownFieldService(
                                    label: 'Status',
                                    items: items,
                                    selectedValueNotifier:
                                    selectedValueNotifier,
                                    onChanged: (String? value) {
                                      final actualValue = statusItemsMap[value];
                                      selectedValueNotifier.value = value!;

                                      careProvider.setStatusFilter(
                                        value == 'Status' ? null : actualValue,
                                      );
                                    },
                                    width: 120,
                                    height: 40,
                                    fontSize: baseFontSize,
                                    iconSize: 20,
                                  );
                                },
                              ),
                              const SizedBox(width: 5),
                              // carePro.tabOptions[ carePro. selectedTabIndex]['label']=="Tickets Raised"?
                              carePro.selectedCategory == "Tickets Raised"
                                  ?
                              // Call the widget
                              buildComplaintTypeDropdownField(
                                'Complaint',
                                carePro
                                    .complaintTypes, // List of ComplaintType objects
                                carePro
                                    .selectedComplaintType, // ValueNotifier for selected complaint type
                                    (value) {
                                  carePro.selectedComplaintType.value =
                                      value; // Update selected complaint type
                                },
                                110, // Width
                                40, // Height
                                width / 125,
                                16, // Icon size
                              )
                                  : const SizedBox(),

                              const SizedBox(width: 10),

                              // Channel Filter
                              buildDropdownFieldService(
                                label: 'Channel',
                                items: const [
                                  'Channel',
                                  'Call',
                                  'Wati',
                                  'Mail',
                                  'App',
                                  'Other'
                                ],
                                selectedValueNotifier: ValueNotifier<String>(
                                  carePro.selectedChannelFilter == "WhatsApp"
                                      ? "Wati"
                                      : carePro.selectedChannelFilter ??
                                      'Channel',
                                ),
                                onChanged: (String? value) {
                                  carePro.setChannelFilter(
                                    value == 'Channel'
                                        ? null
                                        : value == 'Wati'
                                        ? 'WhatsApp'
                                        : value,
                                  );
                                },
                                width: 120,
                                height: 40,
                                fontSize: width / 125,
                                iconSize: 16,
                              ),
                              const SizedBox(width: 10),

                              // Acknowledgement Filter
                              buildDropdownFieldService(
                                label: 'Acknowledgement',
                                items: const [
                                  'Acknowledgement',
                                  'Pending',
                                  'Accepted',
                                  'Rejected',
                                ],
                                selectedValueNotifier: ValueNotifier<String>(
                                  carePro.selectedAcknowledgmentFilter ??
                                      'Acknowledgement',
                                ),
                                onChanged: (String? value) {
                                  carePro.setAcknowledgmentFilter(
                                    value == 'Acknowledgement' ? null : value,
                                  );
                                },
                                width: 150,
                                height: 40,
                                fontSize: width / 125,
                                iconSize: 16,
                              ),
                              const SizedBox(width: 10),

                              // Added By Filter
                              SearchableRouteDropdown(
                                label: 'Added By',
                                items: carePro.customerCareStaffNamesList,
                                selectedValueNotifier: ValueNotifier<String?>(
                                  carePro.selectedAddedByFilter,
                                ),
                                onChanged: (String? value) {
                                  carePro.setAddedByFilter(value);
                                },
                                width: 150,
                                height: 40,
                                fontSize: width / 125,
                                iconSize: 16,
                              ),

                              // Agent Filter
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
                              //   fontSize: width / 125,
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
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: () {
                      carePro
                          .fetchInitalActivitySearch(carePro.selectedCategory);

                      carePro.fetchAllActivitiesCount();
                    },
                    child: Container(
                      width: 80,
                      height: 40,
                      decoration: BoxDecoration(
                        color: carePro.isActivityFilterActive
                            ? blue3F9D
                            : Colors.grey,
                        borderRadius: BorderRadius.circular(28),
                        // boxShadow: [
                        //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                        //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                        // ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // const Icon(Icons.search, color: whiteFFFF,size: 15, ),
                          // sizedBoxWT5,
                          Text_Widget(
                              text: "Apply",
                              fontSize: width / 118,
                              fontweight: wt500,
                              color: Colors.white),
                        ],
                      ),
                    ),
                  ),
                  sizedBoxWT10,
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        elevation: 0,
                        padding: EdgeInsets.zero,
                        // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        shape: const CircleBorder()),
                    onPressed: () {
                      carePro.clearActivityController();

                      carePro.resetAndFetchActivities(carePro.selectedCategory,
                          resetDate: true);
                    },
                    child: Container(
                      width: 50,
                      height: 40,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: blue3F9D,
                        // boxShadow: [
                        //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                        //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                        // ],
                      ),
                      child: Icon(Icons.replay,
                          color: whiteFFFF, size: width / 60),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                width: 16,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterButton(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 4),
          Text(
            text,
            style: GoogleFonts.poppins(color: Colors.grey[700], fontSize: 12),
          ),
        ],
      ),
    );
  }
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

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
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

    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        // Fetch counts based on selected category
        String selectedCategory = provider.selectedCategory;
        Map<String, dynamic> counts =
        _getCountsForCategory(selectedCategory, provider);
        print(selectedCategory);
        print(provider.ticketRaised_ResolvedCount);
        print("provider.ticketRaised_ResolvedCount");
        // Special handling for On Vacation category
        if (selectedCategory == 'On Vacation') {
          return Container(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // On Vacation Container
                Container(
                  height: height / 20,
                  decoration: BoxDecoration(
                      color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Center(
                            child: Text_Widget(
                              text: "On Vacation",
                              fontSize: width / 120,
                              fontweight: FontWeight.w500,
                            )),
                        sizedBoxWT15,
                        Text_Widget(
                          text: counts['onVacation'].toString(),
                          fontSize: width / 120,
                          fontweight: FontWeight.w700,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                // Download Button
                Consumer<PendingTasksProvider>(
                  builder: (context, pendingProvider, child) {
                    final isDownloading =
                        pendingProvider.isDownloadingActivitiesExcel;
                    return InkWell(
                      onTap: isDownloading
                          ? null
                          : () {
                        print("Downloading...");
                        pendingProvider
                            .exportActivityReportToExcelForActivities(
                            provider.selectedCategory, context);
                      },
                      child: Container(
                        height: height / 20,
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
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: isDownloading
                              ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Color(0xff238D3E),
                              ),
                            ),
                          )
                              : Image.asset(
                            "assets/web/images/excel icon.png",
                            scale: 4.5,
                            color: const Color(0xff238D3E),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        }

        return Container(
          width: context.width,
          padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
          color: Colors.white,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Pending Container
                Container(
                  height: height / 20,
                  decoration: BoxDecoration(
                      color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Center(
                            child: Text_Widget(
                              text: "Pending",
                              fontSize: width / 120,
                              fontweight: FontWeight.w500,
                            )),
                        sizedBoxWT15,
                        Text_Widget(
                          text: counts['pending'].toString(),
                          fontSize: width / 120,
                          fontweight: FontWeight.w700,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxWT5,

                // Completed/Resolved/Delivered Container
                Container(
                  height: height / 20,
                  decoration: BoxDecoration(
                      color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Center(
                            child: Text_Widget(
                              text: selectedCategory == 'All'
                                  ? 'Completed'
                                  : counts['completedLabel'],
                              // text: counts['completedLabel'],
                              fontSize: width / 120,
                              fontweight: FontWeight.w500,
                            )),
                        sizedBoxWT15,
                        Text_Widget(
                          text: counts['completed'].toString(),
                          fontSize: width / 120,
                          fontweight: FontWeight.w700,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxWT5,

                if (selectedCategory == 'All')
                  Container(
                    height: height / 20,
                    decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(8)),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Center(
                              child: Text_Widget(
                                text: "On Vacation",
                                fontSize: width / 120,
                                fontweight: FontWeight.w500,
                              )),
                          sizedBoxWT15,
                          Text_Widget(
                            text: counts['onVacation'].toString(),
                            fontSize: width / 120,
                            fontweight: FontWeight.w700,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),
                  ),
                if (selectedCategory == 'All') sizedBoxWT5,

                (
                    // selectedCategory == 'Tickets Raised' ||
                    selectedCategory == 'All')
                    ? Container(
                  height: height / 20,
                  decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(8)),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Center(
                            child: Text_Widget(
                              text: "Requested",
                              fontSize: width / 120,
                              fontweight: FontWeight.w500,
                            )),
                        sizedBoxWT15,
                        Text_Widget(
                          text: counts['requested'].toString(),
                          fontSize: width / 120,
                          fontweight: FontWeight.w700,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                  ),
                )
                    : const SizedBox(),
                (selectedCategory == 'Tickets Raised' ||
                    selectedCategory == 'All')
                    ? sizedBoxWT5
                    : const SizedBox(),

                // Attending Container (if applicable)
                if (counts['showAttending'])
                  Container(
                    height: height / 20,
                    decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(8)),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Center(
                              child: Text_Widget(
                                text: "Attending",
                                fontSize: width / 120,
                                fontweight: FontWeight.w500,
                              )),
                          sizedBoxWT15,
                          Text_Widget(
                            text: counts['attending'].toString(),
                            fontSize: width / 120,
                            fontweight: FontWeight.w700,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),
                  ),
                if (counts['showAttending']) sizedBoxWT5,

                // Cancelled Container (if applicable for Phone Orders)
                if (counts['showCancelled'] == true)
                  Container(
                    height: height / 20,
                    decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(8)),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Center(
                              child: Text_Widget(
                                text: "Cancelled",
                                fontSize: width / 120,
                                fontweight: FontWeight.w500,
                              )),
                          sizedBoxWT15,
                          Text_Widget(
                            text: counts['cancelled'].toString(),
                            fontSize: width / 120,
                            fontweight: FontWeight.w700,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),
                  ),
                if (counts['showCancelled'] == true) sizedBoxWT5,

                // Rescheduled Container (if applicable for Phone Orders)
                if (counts['showRescheduled'] == true)
                  Container(
                    height: height / 20,
                    decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(8)),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Center(
                              child: Text_Widget(
                                text: "Rescheduled",
                                fontSize: width / 120,
                                fontweight: FontWeight.w500,
                              )),
                          sizedBoxWT15,
                          Text_Widget(
                            text: counts['rescheduled'].toString(),
                            fontSize: width / 120,
                            fontweight: FontWeight.w700,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),
                  ),
                if (counts['showRescheduled'] == true) sizedBoxWT5,

                // Download Button
                Consumer<PendingTasksProvider>(
                  builder: (context, pendingProvider, child) {
                    final isDownloading =
                        pendingProvider.isDownloadingActivitiesExcel;
                    return InkWell(
                      onTap: isDownloading
                          ? null
                          : () {
                        pendingProvider
                            .exportActivityReportToExcelForActivities(
                            provider.selectedCategory, context);
                      },
                      child: Container(
                        height: height / 20,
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
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: isDownloading
                              ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Color(0xff238D3E),
                              ),
                            ),
                          )
                              : Image.asset(
                            "assets/web/images/excel icon.png",
                            scale: 4.5,
                            color: const Color(0xff238D3E),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Helper method to get counts based on selected category
  Map<String, dynamic> _getCountsForCategory(
      String category, CustomerCareWebMainProvider provider) {
    switch (category) {
      case 'All':
        return {
          'completed': provider.allActivities_ResolvedCount,
          'completedLabel': 'Resolved',
          'attending': provider.allActivities_ActiveCount,
          'showAttending': true, // NEW CUSTOMER ACTIVE
          'pending': provider.allActivities_PendingCount,
          'requested': provider.allActivities_RequestedCount,
          'rescheduled': provider.allActivities_RescheduledCount,
          'cancelled': provider.allActivities_CancelledCount,
          'onVacation': provider.allActivities_VacationCount,
          'showCancelled': true,
          'showRescheduled': true,
        };
      case 'Tickets Raised':
        return {
          'completed': provider.ticketRaised_ResolvedCount,
          'completedLabel': 'Resolved',
          'attending': 0,
          'showAttending': false,
          'pending': provider.ticketRaised_PendingCount,
          'requested': provider.ticketRaised_RequestedCount,
          'onVacation': 0,
        };

      case 'Phone Orders':
        return {
          'completed': provider.phoneOrders_DeliveredCount,
          'completedLabel': 'Delivered',
          'attending': 0,
          'showAttending': false,
          'pending': provider.phoneOrders_PendingCount,
          'cancelled': provider.phoneOrders_CancelledCount,
          'rescheduled': provider.phoneOrders_RecheduledCount,
          'showCancelled': true,
          'showRescheduled': true,
          'onVacation': 0,
        };

      case 'Location Shifted':
        return {
          'completed': provider.locationShifted_VerifiedCount,
          'completedLabel': 'Verified',
          'attending': 0,
          'showAttending': false,
          'pending': provider.locationShifted_PendingCount,
          'onVacation': 0,
        };

      case 'Return Product':
        return {
          'completed': provider.returnProduct_CompletedCount,
          'completedLabel': 'Completed',
          'attending': 0,
          'showAttending': false,
          'pending': provider.returnProduct_PendingCount,
          'onVacation': 0,
        };

      case 'Service Request':
        return {
          'completed': provider.serviceRequest_ResolvedCount,
          'completedLabel': 'Resolved',
          'attending': 0,
          'showAttending': false,
          'pending': provider.serviceRequest_PendingCount,
          'onVacation': 0,
        };

      case 'New Customer':
        return {
          'completed': provider.newCustomer_ActiveCount,
          'completedLabel': 'Active',
          'attending': 0,
          'showAttending': false,
          'pending': provider.newCustomer_PendingCount,
          'onVacation': 0,
        };

      case 'New Connection':
        return {
          'completed': provider.newConnection_CompletedCount,
          'completedLabel': 'Completed',
          'attending': 0,
          'showAttending': false,
          'pending': provider.newConnection_PendingCount,
          'onVacation': 0,
        };

      case 'Other':
        return {
          'completed': provider.other_CompletedCount,
          'completedLabel': 'Completed',
          'attending': 0,
          'showAttending': false,
          'pending': provider.other_PendingCount,
          'onVacation': 0,
        };

      case 'On Vacation':
        return {
          'completed': 0,
          'completedLabel': 'Completed',
          'attending': 0,
          'showAttending': false,
          'pending': 0,
          'onVacation': provider.vacationCount,
        };

      default:
      // For categories without specific counts, return zeros
        return {
          'completed': 0,
          'completedLabel': 'Completed',
          'attending': 0,
          'showAttending': false,
          'pending': 0,
          'onVacation': 0,
        };
    }
  }

  Widget _buildStatusChip(String label, String count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        '$label $count',
        style: GoogleFonts.poppins(
          color: color == Colors.blue[600] ? Colors.white : Colors.blue[800],
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

// Tasks List Panel
class TasksListPanel extends StatelessWidget {
  const TasksListPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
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
                  'Loading Activities...',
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
                  'No Activities available',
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
                      print("Selected Activity Document ID: ${task.id}");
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
                      margin: const EdgeInsets.only(
                          bottom: 8, left: 16, right: 16, top: 8),
                      child: TaskListItem(task: task),
                    ),
                  );
                },
              ),
            ),
            // Pagination
            // const PaginationWidget(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: PaginationWidget(callType: provider.selectedCategory),
            ),
          ],
        );
      },
    );
  }
}

// Task List Item
class TaskListItem extends StatelessWidget {
  final ActivityModel task;

  const TaskListItem({super.key, required this.task});
  String getActivityType(String type) {
    String activityType = '';
    switch (type) {
      case 'ALL':
        activityType = 'All';
      case 'TICKET':
        activityType = 'Tickets Raised';
        break;
      case 'PHONEORDER':
        activityType = 'Phone Orders';
        break;
      case 'SHIFT_LOCATION':
        activityType = 'Location Shifted';
        break;
      case 'MARK VACATION':
        activityType = 'On Vacation';
        break;
      case 'PRODUCT RETURN':
        activityType = 'Return Product';
        break;
      case 'OTHERCALL':
        activityType = 'Other';
        break;
      case 'NEW_CONNECTION':
        activityType = 'New Connection';
        break;
      case 'SERVICE_REQUEST':
        activityType = 'Service Request';
        break;
      case 'NEW CUSTOMER':
        activityType = 'New Customer';
        break;
      case 'EXISTING CUSTOMER':
        activityType = 'Existing Customer';
        break;
      default:
        activityType = 'New Connection';
        break;
    }
    return activityType;
  }

  Color getColorForCallType(String callType) {
    switch (callType.toUpperCase()) {
      case 'ALL':
        return Colors.blue[700]!;
      case 'PHONEORDER':
        return Colors.blue[700]!;
      case 'TICKET':
        return Colors.orange[700]!;
      case 'SERVICE_REQUEST':
        return Colors.orange[700]!;
      case 'NEW CUSTOMER':
      case 'EXISTING CUSTOMER':
        return Colors.blue[700]!;
      case 'SHIFT_LOCATION':
        return const Color(0xff00C6E1);
      case 'PRODUCT RETURN':
        return Colors.green[700]!;
      case 'NEW_CONNECTION':
        return Colors.purple[700]!;
      case 'OTHERCALL':
        return Colors.grey[700]!;
      case 'MARK VACATION':
        return const Color(0xffDBD300);
      default:
        return Colors.grey[700]!;
    }
  }

  String getIconForCallType(String callType) {
    switch (callType.toUpperCase()) {
      case 'PHONEORDER':
      case 'PHONE ORDER':
      case 'PHONE ORDERS':
        return 'assets/web/icons/phoneoRDERbLACKcOLOR.png';
      case 'TICKET':
      case 'TICKETS RAISED':
        return 'assets/web/icons/ticketRaisedWhite.png';
      case 'SERVICE_REQUEST':
      case 'SERVICE REQUEST':
        return 'assets/web/icons/serviceBlKcOLORIcons.jpg';
      case 'NEW CUSTOMER':
      case 'EXISTING CUSTOMER':
      case 'EXISTING_CUSTOMER':
        return 'assets/web/icons/newCusBlkColor.jpg';
      case 'SHIFT_LOCATION':
      case 'SHIFT LOCATION':
      case 'LOCATION SHIFTED':
        return 'assets/web/icons/locationShiftedBlbColor.jpg';
      case 'PRODUCT RETURN':
      case 'RETURN PRODUCT':
        return 'assets/web/icons/return_product_white.png';
      case 'NEW_CONNECTION':
      case 'NEW CONNECTION':
        return 'assets/icons/newCustomerBlkColor.png';
      case 'OTHERCALL':
      case 'OTHER':
      case 'OTHER CALL':
        return 'assets/web/icons/otherIconBlkColor.png';
      case 'MARK VACATION':
      case 'ON VACATION':
      case 'VACATION':
        return 'assets/web/icons/vacation_white.png';
      case 'CANCELLED_ORDER':
      case 'CANCELLED ORDER':
      case 'CANCEL ORDER':
        return 'assets/icons/canceldsricon.png';
      default:
        return '';
    }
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

  Widget _buildInfoField(
      IconData icon,
      String label,
      String value, {
        Color? iconColor,
        bool showCopy = false,
      }) {
    if (value.isEmpty || value == "-") {
      return const SizedBox.shrink();
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 14,
          color: iconColor ?? Colors.grey[500], // Default color
        ),
        const SizedBox(width: 4),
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
                child: Padding(
                  padding: const EdgeInsets.all(2),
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

  @override
  Widget build(BuildContext context) {
    print("Sl No: ${task.sl}, Call Type: ${task.callType}");
    print("paymentType: ${task.paymentType}, referenceCode: ${task.referenceCode}");
    DateTime createdDate =
        DateTime.tryParse(task.createdAt) ?? task.createdDateTime;

    String routeStr = task.customerRoute.isNotEmpty && task.customerRoute != "-"
        ? task.customerRoute
        : task.assignedRoute;

    String locationStr = task.location.isNotEmpty && task.location != "-"
        ? task.location
        : (task.customerRegion.isNotEmpty && task.customerRegion != "-"
        ? task.customerRegion
        : (task.shiftedLocation.isNotEmpty && task.shiftedLocation != "-"
        ? task.shiftedLocation
        : (task.shiftingLocation.isNotEmpty &&
        task.shiftingLocation != "No Location selected"
        ? task.shiftingLocation
        : "-")));

    String buildingStr = "";
    if (task.customerBuildingName.isNotEmpty &&
        task.customerBuildingName != "-") {
      buildingStr += task.customerBuildingName;
    }
    if (task.buildingNumber.isNotEmpty && task.buildingNumber != "-") {
      if (buildingStr.isNotEmpty) {
        buildingStr += " (${task.buildingNumber})";
      } else {
        buildingStr = task.buildingNumber;
      }
    }
    return Row(
      children: [
        // Task Icon
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: getColorForCallType(task.callType).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: getIconForCallType(task.callType).isNotEmpty
                ? ColorFiltered(
              colorFilter: ColorFilter.mode(
                getColorForCallType(task.callType),
                BlendMode.srcIn,
              ),
              child: Image.asset(
                getIconForCallType(task.callType),
                width: 24,
                height: 24,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.help_outline,
                    size: 24,
                    color: getColorForCallType(task.callType),
                  );
                },
              ),
            )
                : Icon(
              Icons.help_outline,
              size: 24,
              color: getColorForCallType(task.callType),
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Task Content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Customer Message
              Text(
                task.customerMessage.isNotEmpty
                    ? task.customerMessage
                    : "No message",
                style: GoogleFonts.poppins(
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 8),

              // Task Details Row
              Row(
                children: [
                  // Task ID
                  Text(
                    "#${task.sl}",
                    style: GoogleFonts.poppins(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(width: 24),

                  // Call Type Icon
                  if (getIconForCallType(task.callType).isNotEmpty) ...[
                    Tooltip(
                      message: getActivityType(task.callType),
                      child: Image.asset(
                        getIconForCallType(task.callType),
                        width: 16,
                        height: 16,
                        color: Colors.red,
                        errorBuilder: (context, error, stackTrace) {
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
                  Image.asset(_getChannelIcon(task.selectedChannel),
                      width: 16, height: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  const SizedBox(width: 24),

                  // Customer Name
                  Icon(Icons.person, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    task.customerName.isNotEmpty ? task.customerName : "N/A",
                    style: GoogleFonts.poppins(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                    ),
                  ),
                   const SizedBox(width: 8),
                   Icon(Icons.badge_outlined, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    task.customerCode.isNotEmpty ? task.customerCode : "N/A",
                    style: GoogleFonts.poppins(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                    ),
                  ),
                      const SizedBox(width: 8),
                   Icon(Icons.phone, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    task.customerPhoneNumber.isNotEmpty ? task.customerMainPhoneNumber : "N/A",
                    style: GoogleFonts.poppins(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Additional Info Wrap
              Wrap(
                spacing: 16,
                runSpacing: 4,
                children: [
                  _buildInfoField(Icons.receipt_long_outlined, "Order No",
                      task.orderNumber, showCopy: true),
                  _buildInfoField(Icons.alt_route, "Route", routeStr),
                  _buildInfoField(
                      Icons.location_on_outlined, "Location", locationStr),
                  _buildInfoField(Icons.apartment, "Building", buildingStr),
                  _buildInfoField(
                      Icons.layers_outlined, "Floor", task.customerFloorNo),
                  _buildInfoField(
                      Icons.meeting_room_outlined, "Room", task.customerRoomNo),
                  _buildInfoField(
                    Icons.person_add_outlined,
                    "Agent",
                    task.addedAdminType.toLowerCase() != 'customer care'
                        ? task.addedAdminType
                        : task.agentName,
                    iconColor: Colors.red,
                  ),
                  if ((task.callType.toLowerCase() == 'phone orders' ||
                      task.callType.toUpperCase() == 'PHONE ORDER' ||
                      task.callType.toUpperCase() == 'PHONEORDER' ||
                      task.callType.toUpperCase() == 'PHONE_ORDER' ||
                      task.callType.toUpperCase() == 'PHONE_ORDERS' ||
                      task.callType.toUpperCase() == 'PHONEORDERS') &&
                      (task.paymentType.trim().toUpperCase() == 'BANK TRANSFER' ||
                          task.paymentType.trim().toUpperCase() == 'BANKTRANSFER' ||
                          task.paymentType.trim().toUpperCase() == 'PAYMENT LINK' ||
                          task.paymentType.trim().toUpperCase() == 'PAYMENTLINK') &&
                      task.referenceCode.isNotEmpty)
                    _buildInfoField(
                        Icons.pin_outlined, "Ref Code", task.referenceCode),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(width: 12),

        // Redesigned right-aligned Schedule & Status block
        Builder(
          builder: (context) {
            final hasRescheduled = task.rescheduledDate != "-" && task.rescheduledDate.trim().isNotEmpty;
            final hasEffective = task.effectiveDate.year != 1970;

            String? targetDateStr;
            bool isRescheduledDate = false;
            if (hasRescheduled) {
              isRescheduledDate = true;
              final formatted = formatDateStringToWords(task.rescheduledDate);
              targetDateStr = formatted != "-" ? formatted : task.rescheduledDate;
            } else if (hasEffective) {
              targetDateStr = DateFormat('dd MMMM yyyy').format(task.effectiveDate);
            }

            String expDel = "";
            final ctUpper = task.callType.trim().toUpperCase();
            if (ctUpper.contains('PHONE')) {
              expDel = getPhoneOrderExpectedDelivery(task);
              if (expDel == "-" || expDel == "null") expDel = "";
            }

            String delTime = "";
            if (ctUpper.contains('PHONE')) {
              delTime = getPhoneOrderDeliveryTime(task);
            } else if (task.deliveryTime != "-" && task.deliveryTime.isNotEmpty) {
              delTime = task.deliveryTime;
            }
            if (delTime == "-" || delTime == "null") delTime = "";

            final ackStatus = task.acknowledgmentStatus.trim().toUpperCase();
            final isRejected = ackStatus == 'REJECTED';
            final isAccepted = ackStatus == 'ACCEPTED';
            final hasAckInfo = (isRejected || isAccepted) &&
                task.acknowledgedAt != '-' &&
                task.acknowledgedAt.isNotEmpty;

            String ackDateStr = "";
            String ackStaffStr = "";
            if (hasAckInfo) {
              ackDateStr = formatActivityDateTime(task.acknowledgedAt);
              if (task.acknowledgedBy != '-' && task.acknowledgedBy.trim().isNotEmpty) {
                ackStaffStr = task.acknowledgedBy.trim();
              }
            }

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

                // 2. Operational Date (Target / Rescheduled Delivery)
                if (isRescheduledDate && targetDateStr != null) ...[
                  const SizedBox(height: 3),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.update_outlined,
                        size: 13.5,
                        color: Colors.orange[800],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Rescheduled: $targetDateStr',
                        style: GoogleFonts.poppins(
                          color: Colors.orange[900],
                          fontWeight: FontWeight.w600,
                          fontSize: 12.5,
                        ),
                      ),
                      if (expDel.isNotEmpty) ...[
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

                // 3. Delivered Time (if completed)
                if (delTime.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check_circle_outline, size: 12, color: Colors.green[700]),
                      const SizedBox(width: 4),
                      Text(
                        'Delivered: $delTime',
                        style: GoogleFonts.poppins(
                          color: Colors.green[700],
                          fontWeight: FontWeight.w500,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ],

                // 4. Compact Acknowledgment Info Chip (Accepted / Rejected by Staff)
                if (hasAckInfo) ...[
                  const SizedBox(height: 5),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                    decoration: BoxDecoration(
                      color: isRejected ? const Color(0xFFFEF2F2) : const Color(0xFFF0FDF4),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: isRejected ? const Color(0xFFFECACA) : const Color(0xFFBBF7D0),
                        width: 0.8,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isRejected ? Icons.cancel_outlined : Icons.check_circle_outline,
                          size: 12,
                          color: isRejected ? const Color(0xFFDC2626) : const Color(0xFF16A34A),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${isRejected ? 'Rejected' : 'Accepted'}${ackStaffStr.isNotEmpty ? ' by $ackStaffStr' : ''} • $ackDateStr',
                          style: GoogleFonts.poppins(
                            color: isRejected ? const Color(0xFFB91C1C) : const Color(0xFF15803D),
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                // 5. Status Badges
                const SizedBox(height: 6),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildAcknowledgmentBadge(task.acknowledgmentStatus),
                    const SizedBox(width: 8),
                    _buildStatusDisplay(task),
                  ],
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildAssigneeChip(String assignee) {
    if (assignee.isEmpty || assignee == '-') {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue[200]!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.person_outline, size: 14, color: Colors.blue[700]),
          const SizedBox(width: 4),
          Text(
            assignee,
            style: GoogleFonts.poppins(
              color: Colors.blue[700],
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAcknowledgmentBadge(String status) {
    Color color;
    String label;
    IconData icon;

    switch (status.trim().toUpperCase()) {
      case 'ACCEPTED':
        color = const Color(0xFF4CAF50);
        label = 'Accepted';
        icon = Icons.check_circle_outline;
        break;

      case 'REJECTED':
      case 'CANCELLED':
        color = const Color(0xFFC62828);
        label = status.trim().toUpperCase() == 'REJECTED'
            ? 'Rejected'
            : 'Cancelled';
        icon = Icons.cancel_outlined;
        break;

      case 'PENDING':
        color = const Color(0xFFFFCC80);
        label = 'Pending';
        icon = Icons.hourglass_empty;
        break;

      default:
        color = const Color(0xFFFFCC80);
        label = status;
        icon = Icons.info_outline;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 12,
            color: Colors.white,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

bool _isTargetActivityCallType(String type) {
  final t = type.trim().toUpperCase();
  return t == 'TICKET' ||
      t == 'TICKETS RAISED' ||
      t == 'SHIFT_LOCATION' ||
      t == 'LOCATION SHIFTED' ||
      t == 'PRODUCT RETURN' ||
      t == 'RETURN PRODUCT' ||
      t == 'NEW_CONNECTION' ||
      t == 'NEW CONNECTION' ||
      t == 'OTHERCALL' ||
      t == 'OTHER' ||
      t == 'OTHER CALL';
}

String formatActivityDateTime(dynamic rawVal) {
  if (rawVal == null) return "-";
  String str = rawVal.toString().trim();
  if (str.isEmpty || str == '-' || str == 'null' || str == 'N/A') return "-";

  DateTime? dt;
  if (rawVal is Timestamp) {
    dt = rawVal.toDate();
  } else if (rawVal is DateTime) {
    dt = rawVal;
  } else {
    final ts = int.tryParse(str);
    if (ts != null && ts > 0) {
      dt = ts.toString().length == 10
          ? DateTime.fromMillisecondsSinceEpoch(ts * 1000)
          : DateTime.fromMillisecondsSinceEpoch(ts);
    }
    if (dt == null) {
      dt = DateTime.tryParse(str);
    }
    if (dt == null) {
      try {
        dt = DateFormat('dd MMMM yyyy, hh:mm a').parse(str);
      } catch (_) {}
    }
    if (dt == null) {
      try {
        dt = DateFormat('dd MMM yyyy, hh:mm a').parse(str);
      } catch (_) {}
    }
    if (dt == null) {
      try {
        dt = DateFormat('yyyy-MM-dd HH:mm:ss').parse(str);
      } catch (_) {}
    }
    if (dt == null) {
      try {
        dt = DateFormat('dd-MM-yyyy HH:mm:ss').parse(str);
      } catch (_) {}
    }
    if (dt == null) {
      try {
        dt = DateFormat('dd-MM-yyyy hh:mm a').parse(str);
      } catch (_) {}
    }
    if (dt == null) {
      try {
        dt = DateFormat('dd-MM-yyyy').parse(str);
      } catch (_) {}
    }
    if (dt == null) {
      try {
        dt = DateFormat('dd/MM/yyyy').parse(str);
      } catch (_) {}
    }
  }

  if (dt != null) {
    return DateFormat('dd MMMM yyyy, hh:mm a').format(dt);
  }

  String formatted = ActivityModel.formatToUAEFormattedTime(rawVal);
  if (formatted != "-" && formatted.isNotEmpty) {
    DateTime? parsedFormatted = DateTime.tryParse(formatted);
    if (parsedFormatted != null) {
      return DateFormat('dd MMMM yyyy, hh:mm a').format(parsedFormatted);
    }
    return formatted;
  }
  return str;
}

String formatUAEActivityTime(dynamic rawVal) {
  return formatActivityDateTime(rawVal);
}

String formatActivityDateOnly(ActivityModel task) {
  if (task.callType == 'NEW CUSTOMER' || task.callType == 'NEW_CONNECTION') {
    if (task.createdDateTime.year > 1970) {
      return DateFormat('dd MMMM yyyy').format(task.createdDateTime);
    }
  }

  String datePart = task.date.toString().trim();
  if (datePart.isNotEmpty && datePart != '-' && datePart.toLowerCase() != 'null') {
    final dateTs = int.tryParse(datePart);
    if (dateTs != null && dateTs > 0) {
      DateTime dt = dateTs.toString().length == 10
          ? DateTime.fromMillisecondsSinceEpoch(dateTs * 1000)
          : DateTime.fromMillisecondsSinceEpoch(dateTs);
      final uaeDt = dt.toUtc().add(const Duration(hours: 4));
      return DateFormat('dd MMMM yyyy').format(uaeDt);
    }

    DateTime? parsedDate = DateTime.tryParse(datePart);
    if (parsedDate == null) {
      try {
        parsedDate = DateFormat('dd-MM-yyyy').parse(datePart);
      } catch (_) {}
    }
    if (parsedDate == null) {
      try {
        parsedDate = DateFormat('dd/MM/yyyy').parse(datePart);
      } catch (_) {}
    }
    if (parsedDate == null) {
      try {
        parsedDate = DateFormat('dd MMM yyyy').parse(datePart);
      } catch (_) {}
    }
    if (parsedDate == null) {
      try {
        parsedDate = DateFormat('dd MMMM yyyy').parse(datePart);
      } catch (_) {}
    }
    if (parsedDate == null) {
      try {
        parsedDate = DateFormat('yyyy/MM/dd').parse(datePart);
      } catch (_) {}
    }
    if (parsedDate != null) {
      return DateFormat('dd MMMM yyyy').format(parsedDate);
    }
    return datePart;
  }

  if (task.createdDateTime.year > 1970) {
    return DateFormat('dd MMMM yyyy').format(task.createdDateTime);
  }
  return '-';
}

String formatActivityTimeOnly(ActivityModel task) {
  String timePart = task.time.toString().trim();
  if (timePart.isEmpty || timePart == '-' || timePart.toLowerCase() == 'null' || timePart == 'n/a') {
    if (task.createdDateTime.year > 1970) {
      return DateFormat('hh:mm a').format(task.createdDateTime);
    }
    return '-';
  }

  final timeTs = int.tryParse(timePart);
  if (timeTs != null && timeTs > 0) {
    DateTime dt = timeTs.toString().length == 10
        ? DateTime.fromMillisecondsSinceEpoch(timeTs * 1000)
        : DateTime.fromMillisecondsSinceEpoch(timeTs);
    final uaeDt = dt.toUtc().add(const Duration(hours: 4));
    return DateFormat('hh:mm a').format(uaeDt);
  }

  DateTime? dt = DateTime.tryParse(timePart);
  if (dt != null) {
    return DateFormat('hh:mm a').format(dt);
  }

  try {
    DateTime parsedT = DateFormat('hh:mm a').parse(timePart);
    return DateFormat('hh:mm a').format(parsedT);
  } catch (_) {}
  try {
    DateTime parsedT = DateFormat('h:mm a').parse(timePart);
    return DateFormat('hh:mm a').format(parsedT);
  } catch (_) {}
  try {
    DateTime parsedT = DateFormat('HH:mm:ss').parse(timePart);
    return DateFormat('hh:mm a').format(parsedT);
  } catch (_) {}
  try {
    DateTime parsedT = DateFormat('HH:mm').parse(timePart);
    return DateFormat('hh:mm a').format(parsedT);
  } catch (_) {}

  return timePart;
}

String formatDateStringToWords(dynamic rawVal) {
  if (rawVal == null) return "-";
  String str = rawVal.toString().trim();
  if (str.isEmpty || str == '-' || str == 'null' || str == 'N/A' || str == '---') {
    return "-";
  }

  if (RegExp(r'^\d{2}\s+[A-Za-z]+\s+\d{4}$').hasMatch(str)) {
    return str;
  }

  if (rawVal is Timestamp) {
    return DateFormat('dd MMMM yyyy').format(rawVal.toDate());
  }
  if (rawVal is DateTime) {
    return DateFormat('dd MMMM yyyy').format(rawVal);
  }

  final ts = int.tryParse(str);
  if (ts != null && ts > 0) {
    DateTime dt = ts.toString().length == 10
        ? DateTime.fromMillisecondsSinceEpoch(ts * 1000)
        : DateTime.fromMillisecondsSinceEpoch(ts);
    final uaeDt = dt.toUtc().add(const Duration(hours: 4));
    return DateFormat('dd MMMM yyyy').format(uaeDt);
  }

  DateTime? dt = DateTime.tryParse(str);
  if (dt == null) {
    try {
      dt = DateFormat('dd-MM-yyyy').parse(str);
    } catch (_) {}
  }
  if (dt == null) {
    try {
      dt = DateFormat('dd/MM/yyyy').parse(str);
    } catch (_) {}
  }
  if (dt == null) {
    try {
      dt = DateFormat('dd MMM yyyy').parse(str);
    } catch (_) {}
  }
  if (dt == null) {
    try {
      dt = DateFormat('dd MMMM yyyy').parse(str);
    } catch (_) {}
  }
  if (dt == null) {
    try {
      dt = DateFormat('yyyy/MM/dd').parse(str);
    } catch (_) {}
  }
  if (dt == null) {
    try {
      dt = DateFormat('yyyy-MM-dd HH:mm:ss').parse(str);
    } catch (_) {}
  }
  if (dt == null) {
    try {
      dt = DateFormat('dd-MM-yyyy HH:mm:ss').parse(str);
    } catch (_) {}
  }
  if (dt == null) {
    const extraFormats = [
      'dd MMMM yyyy, hh:mm a',
      'd MMMM yyyy, hh:mm a',
      'dd MMM yyyy, hh:mm a',
      'd MMM yyyy, hh:mm a',
      'dd-MM-yyyy hh:mm a',
      'dd/MM/yyyy hh:mm a',
    ];
    for (final fmt in extraFormats) {
      try {
        dt = DateFormat(fmt).parse(str);
        break;
      } catch (_) {}
    }
  }

  if (dt != null) {
    if (dt.year < 100) {
      dt = DateTime(dt.year + 2000, dt.month, dt.day, dt.hour, dt.minute, dt.second);
    }
    return DateFormat('dd MMMM yyyy').format(dt);
  }
  return str;
}

String formatTimeToAMPM(dynamic rawVal) {
  if (rawVal == null) return "-";
  String str = rawVal.toString().trim();
  if (str.isEmpty || str == '-' || str == 'null' || str == 'N/A' || str == '---') {
    return "-";
  }

  if (RegExp(r'^\d{1,2}:\d{2}\s*(?:AM|PM|am|pm)$').hasMatch(str)) {
    return str;
  }

  if (rawVal is Timestamp) {
    return DateFormat('hh:mm a').format(rawVal.toDate());
  }
  if (rawVal is DateTime) {
    return DateFormat('hh:mm a').format(rawVal);
  }

  final ts = int.tryParse(str);
  if (ts != null && ts > 0) {
    DateTime dt = ts.toString().length == 10
        ? DateTime.fromMillisecondsSinceEpoch(ts * 1000)
        : DateTime.fromMillisecondsSinceEpoch(ts);
    final uaeDt = dt.toUtc().add(const Duration(hours: 4));
    return DateFormat('hh:mm a').format(uaeDt);
  }

  try {
    DateTime parsedTime = DateFormat('yyyy-MM-dd HH:mm:ss').parse(str);
    return DateFormat('hh:mm a').format(parsedTime);
  } catch (_) {}

  DateTime? dt = DateTime.tryParse(str);
  if (dt != null) {
    return DateFormat('hh:mm a').format(dt);
  }

  try {
    DateTime parsedT = DateFormat('hh:mm a').parse(str);
    return DateFormat('hh:mm a').format(parsedT);
  } catch (_) {}
  try {
    DateTime parsedT = DateFormat('h:mm a').parse(str);
    return DateFormat('hh:mm a').format(parsedT);
  } catch (_) {}
  try {
    DateTime parsedT = DateFormat('HH:mm:ss').parse(str);
    return DateFormat('hh:mm a').format(parsedT);
  } catch (_) {}
  try {
    DateTime parsedT = DateFormat('HH:mm').parse(str);
    return DateFormat('hh:mm a').format(parsedT);
  } catch (_) {}

  return "-";
}

String getPhoneOrderDeliveredDate(ActivityModel activity) {
  if (activity.deliveredDate != null &&
      activity.deliveredDate != "-" &&
      activity.deliveredDate.toString().trim().isNotEmpty &&
      activity.deliveredDate.toString().trim() != "null") {
    final formattedDate = formatDateStringToWords(activity.deliveredDate);
    if (formattedDate != "-") {
      return formattedDate;
    }
  }
  return "-";
}

String getPhoneOrderExpectedDelivery(ActivityModel activity) {
  if (activity.expectedDelivery.isNotEmpty &&
      activity.expectedDelivery != "-" &&
      activity.expectedDelivery != "null" &&
      activity.expectedDelivery != "N/A") {
    return activity.expectedDelivery.trim();
  }
  return "-";
}

String getPhoneOrderDeliveryTime(ActivityModel activity) {
  if (activity.deliveredDate != null &&
      activity.deliveredDate != "-" &&
      activity.deliveredDate.toString().trim().isNotEmpty &&
      activity.deliveredDate.toString().trim() != "null") {
    final t = formatTimeToAMPM(activity.deliveredDate);
    if (t != "-") return t;
  }
  return "-";
}

String getActivityType(String type) {
  switch (type.trim().toUpperCase()) {
    case 'TICKET':
      return 'Tickets Raised';
    case 'PHONEORDER':
      return 'Phone Order';
    case 'SHIFT_LOCATION':
      return 'Location Shifted';
    case 'MARK VACATION':
      return 'On Vacation';
    case 'PRODUCT RETURN':
      return 'Return Product';
    case 'OTHERCALL':
      return 'Other';
    case 'NEW_CONNECTION':
      return 'New Connection';
    case 'SERVICE_REQUEST':
      return 'Service Request';
    case 'NEW CUSTOMER':
      return 'New Customer';
    case 'EXISTING CUSTOMER':
      return 'Existing Customer';
    default:
      return 'New Connection';
  }
}

Widget _buildStatusDisplay(ActivityModel task) {
  print(task.callType);
  print("task.callType1111");
  print(task.calledStatus);
  Color backgroundColor;
  Color textColor;
  IconData? icon;
  Image? image;
  String status = "";

  switch (getActivityType(task.callType)) {
    case 'Phone Order':
      status = task.phoneOrderDeliveryStatus;
      break;

    case 'Tickets Raised':
      status = task.customerStatus;
      break;

    case 'Register Complaint':
      status = task.otherCallStatus;
      break;

    case 'Service Request':
      status = task.customerStatus;
      break;

    case 'New Customer':
      status = task.calledStatus;
      break;
    case 'NEW CUSTOMER':
      status = task.calledStatus;
      break;

    case 'Location Shifted':
      status = task.shiftedStatus;
      break;

    case 'Shift Location':
      status = task.otherCallStatus;
      break;

    case 'Return Product':
      status = task.returnStatus;
      break;

    case 'New Connection':
      status = task.calledStatus;
      break;

    case 'Other':
      status = task.otherCallStatus;
      break;

    case 'On Vacation':
      status = task.vacationStatus;
      break;

    case 'Existing Customer':
    case 'EXISTING CUSTOMER':
      status = task.calledStatus;
      break;

    default:
      status = task.customerStatus;
  }

  if (getActivityType(task.callType) == 'Phone Order' &&
      (task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED' ||
          task.phoneOrderDeliveryStatus.trim().toUpperCase() == 'CANCELLED')) {
    status = 'CANCELLED';
  } else if (task.phoneOrderDeliveryStatus.trim().toUpperCase() == 'REASSIGN' ||
      task.otherCallStatus.trim().toUpperCase() == 'REASSIGN' ||
      task.customerStatus.trim().toUpperCase() == 'REASSIGN' ||
      task.calledStatus.trim().toUpperCase() == 'REASSIGN' ||
      task.correspondedStatus.trim().toUpperCase() == 'REASSIGN') {
    status = 'REASSIGN';
  }

  if (status.trim().toUpperCase() == 'REASSIGNED') {
    status = 'ASSIGNED';
  }

  switch (status.trim().toUpperCase()) {
    case 'PENDING':
      backgroundColor = const Color(0xFFFFCC80);
      textColor = Colors.white;
      image = const Image(
        image: AssetImage("assets/web/pending_icon.png"),
        height: 15,
        width: 15,
      );
      break;

    case 'REASSIGN':
      backgroundColor = const Color(0xFFE65100);
      textColor = Colors.white;
      icon = Icons.replay;
      break;

    case 'ATTENDING':
      backgroundColor = const Color(0xFF7986CB);
      textColor = Colors.white;
      icon = Icons.person;
      break;

    case 'COMPLETED':
    case 'DELIVERED':
    case 'RESOLVED':
    case 'VERIFIED':
    case 'ACTIVE':
    case 'ACCEPTED':
      backgroundColor = const Color(0xFF4CAF50);
      textColor = Colors.white;
      icon = Icons.check;
      break;

    case 'CANCELLED':
    case 'REJECTED':
      backgroundColor = const Color(0xFFC62828);
      textColor = Colors.white;
      icon = Icons.cancel;
      break;

    case 'RESCHEDULE':
    case 'RESCHEDULED':
      backgroundColor = const Color(0xFF78909C);
      textColor = Colors.white;
      icon = Icons.schedule;
      break;

    default:
      backgroundColor = Colors.grey.shade100;
      textColor = Colors.black;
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
            color:
            icon == null && image != null ? Colors.transparent : textColor,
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
      return DateFormat('dd MMMM yyyy, hh:mm a').format(uaeDateTime);
    }

    // 2. Check if task.time is a full DateTime string (e.g. "2026-10-30 00:10:27")
    final timeStr = task.time.toString().trim();
    if (timeStr.isNotEmpty && timeStr != '-' && timeStr.toLowerCase() != 'null') {
      DateTime? parsedTimeDt = DateTime.tryParse(timeStr);
      if (parsedTimeDt != null) {
        return DateFormat('dd MMMM yyyy, hh:mm a').format(parsedTimeDt);
      }
    }

    // 3. Format Date portion
    String datePart = task.date.toString().trim();
    if (datePart.isNotEmpty && datePart != '-' && datePart.toLowerCase() != 'null') {
      DateTime? parsedDate = DateTime.tryParse(datePart);
      if (parsedDate == null) {
        try {
          parsedDate = DateFormat('dd-MM-yyyy').parse(datePart);
        } catch (_) {}
      }
      if (parsedDate == null) {
        try {
          parsedDate = DateFormat('dd/MM/yyyy').parse(datePart);
        } catch (_) {}
      }
      if (parsedDate != null) {
        datePart = DateFormat('dd MMMM yyyy').format(parsedDate);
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
      return '$datePart, $timePart';
    } else if (datePart.isNotEmpty) {
      return datePart;
    } else if (timePart.isNotEmpty) {
      return timePart;
    }

    if (task.createdDateTime.year > 1970) {
      return DateFormat('dd MMMM yyyy, hh:mm a').format(task.createdDateTime);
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

//description widget for Activities
class ActivitiesCallTypeDescription extends StatelessWidget {
  const ActivitiesCallTypeDescription({
    super.key,
  });

  String getActivityType(String type) {
    String activityType = '';
    switch (type) {
      case 'ALL':
        activityType = 'All';
        break;
      case 'TICKET':
        activityType = 'Tickets Raised';
        break;
      case 'PHONEORDER':
        activityType = 'Phone Orders';
        break;
      case 'SHIFT_LOCATION':
        activityType = 'Location Shifted';
        break;
      case 'MARK VACATION':
        activityType = 'On Vacation';
        break;
      case 'PRODUCT RETURN':
        activityType = 'Return Product';
        break;
      case 'OTHERCALL':
        activityType = 'Other';
        break;
      case 'NEW_CONNECTION':
        activityType = 'New Connection';
        break;
      case 'SERVICE_REQUEST':
        activityType = 'Service Request';
        break;
      case 'NEW CUSTOMER':
        activityType = 'New Customer';
        break;
      case 'EXISTING CUSTOMER':
        activityType = 'Existing Customer';
        break;
      default:
        activityType = 'New Connection';
        break;
    }
    return activityType;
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
            /// LEFT PANEL - List of tasks
            Expanded(
              flex: 1,
              child: Consumer<CustomerCareWebMainProvider>(
                  builder: (context1, provider, child) {
                    final tasks = provider.filterActivityList;

                    return ListView.builder(
                      itemCount: tasks.length,
                      itemBuilder: (context, index) {
                        final task = tasks[index];
                        final isSelected = index == provider.selectedActivityIndex;

                        return InkWell(
                          onTap: () {
                            print(
                                "Selected Activity Document ID (Split View): ${task.id}");
                            provider.selectActivityIndex(index);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                color: isSelected ? stockblue : clFFFFFF,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                    color: isSelected ? blue008E : clFFFFFF)),
                            padding: const EdgeInsets.symmetric(
                                vertical: 14, horizontal: 10),
                            margin: const EdgeInsets.only(
                              bottom: 10,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  task.customerMessage.isNotEmpty
                                      ? task.customerMessage
                                      : "No message",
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
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.start,
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  "#${task.sl} (${task.orderNumber})",
                                                  overflow: TextOverflow.ellipsis,
                                                  style: GoogleFonts.poppins(
                                                    color: black5454,
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 6),
                                              Flexible(
                                                child: Text(
                                                  getActivityType(task.callType),
                                                  overflow: TextOverflow.ellipsis,
                                                  style: GoogleFonts.poppins(
                                                    color: black5454,
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              SvgPicture.asset(
                                                'assets/web/icons/calendarIcon.svg',
                                                width: 15,
                                              ),
                                              const SizedBox(
                                                width: 4,
                                              ),
                                              Expanded(
                                                child: Text(
                                                  formatActivityDateOnly(task),
                                                  overflow: TextOverflow.ellipsis,
                                                  style: GoogleFonts.poppins(
                                                    color: black5454,
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Image.asset(
                                                _getChannelIcon(
                                                    task.selectedChannel),
                                                width: 16,
                                                height: 16,
                                                color: Colors.grey[600]),
                                            const SizedBox(width: 4),
                                            Text(
                                              task.selectedChannel.isNotEmpty
                                                  ? task.selectedChannel.trim() ==
                                                  "WhatsApp"
                                                  ? "Wati"
                                                  : task.selectedChannel
                                              : "Call",
                                          style: GoogleFonts.poppins(
                                            color: Colors.grey[600],
                                            fontWeight: FontWeight.w400,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        SvgPicture.asset(
                                          'assets/web/icons/timeHalfPassIcon.svg',
                                          width: 15,
                                        ),
                                        const SizedBox(
                                          width: 4,
                                        ),
                                        Text(
                                          formatActivityTimeOnly(task),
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
                            if (task.acknowledgedAt != '-' &&
                                task.acknowledgedAt.isNotEmpty) ...[
                                  if (task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED')
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.cancel_outlined,
                                          size: 13, color: Colors.red[600]),
                                      const SizedBox(width: 4),
                                      Flexible(
                                        child: Text(
                                          'Rejected Date & Time: ${formatUAEActivityTime(task.acknowledgedAt)}',
                                          style: GoogleFonts.poppins(
                                            color: Colors.red[700],
                                            fontSize: 11,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              else if (task.acknowledgmentStatus.trim().toUpperCase() == 'ACCEPTED')
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.check_circle_outline,
                                          size: 13, color: Colors.green[600]),
                                      const SizedBox(width: 4),
                                      Flexible(
                                        child: Text(
                                          'Accepted Date & Time: ${formatUAEActivityTime(task.acknowledgedAt)}',
                                          style: GoogleFonts.poppins(
                                            color: Colors.green[700],
                                            fontSize: 11,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                            if (task.acknowledgedBy != '-' &&
                                task.acknowledgedBy.isNotEmpty) ...[
                                  if (task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED')
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.person_off_outlined,
                                          size: 13, color: Colors.red[600]),
                                      const SizedBox(width: 4),
                                      Flexible(
                                        child: Text(
                                          'Rejected Staff: ${task.acknowledgedBy}',
                                          style: GoogleFonts.poppins(
                                            color: Colors.red[700],
                                            fontSize: 11,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              else if (task.acknowledgmentStatus.trim().toUpperCase() == 'ACCEPTED')
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.person_outline,
                                          size: 13, color: Colors.blue[600]),
                                      const SizedBox(width: 4),
                                      Flexible(
                                        child: Text(
                                          'Accepted Staff: ${task.acknowledgedBy}',
                                          style: GoogleFonts.poppins(
                                            color: Colors.blue[700],
                                            fontSize: 11,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                          ),
                                        ],
                                      ),
                                ),
                            ],
                                _buildStatusDisplay(task),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }),
            ),
            const SizedBox(
              width: 12,
            ),

            /// RIGHT PANEL - Task details
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!Provider.of<CustomerCareWebMainProvider>(context,
                      listen: false)
                      .isReadOnly) ...[
                    const SizedBox(
                      height: 50,
                      child: NavigationRowWidget(
                        backgroundColor: Colors.white,
                        selectedItemColor: Colors.white,
                        unselectedItemColor: Colors.white70,
                        textColor: Colors.white,
                        brandName: "Rivière",
                        selectedPage: "Activities",
                        padding:
                        EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                        brandSpacing: 50,
                        from: "Table",
                      ),
                    ),
                    Container(
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: Colors.grey, width: 0.2),
                        ),
                      ),
                    ),
                  ],
                  Consumer<CustomerCareWebMainProvider>(
                      builder: (context11, provider, child) {
                        if (provider.selectedActivityIndex < 0 ||
                            provider.selectedActivityIndex >=
                                provider.filterActivityList.length) {
                          return Center(
                            child: Text(
                              "Select an activity to view details",
                              style: GoogleFonts.poppins(
                                color: Colors.grey,
                                fontSize: 16,
                              ),
                            ),
                          );
                        }

                        final selectedActivity = provider
                            .filterActivityList[provider.selectedActivityIndex];

                        return Container(
                          color: clFFFFFF,
                          height: screenHeight - 100,
                          padding: const EdgeInsets.all(16),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Customer Message Section (after Call Type)
                                _buildCustomerMessageCard(
                                    selectedActivity, context),
                                const SizedBox(height: 16),
                                // Call Type Specific Details Section
                                _buildCallTypeDetailsCard(
                                    selectedActivity, context),
                                const SizedBox(height: 16),

                                // Customer Details Section
                                _buildCustomerDetailsCard(
                                    selectedActivity, context),
                              ],
                            ),
                          ),
                        );
                      }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerMessageCard(
      ActivityModel activity, BuildContext context) {
    final provider =
    Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    IconData icon;
    Color iconColor;
    String? assetIcon;
    print(getActivityType(activity.callType));
    print(" getActivityType(activity.callType)");

    switch (getActivityType(activity.callType)) {
      case 'Phone Orders':
        assetIcon = 'assets/web/icons/phoneoRDERbLACKcOLOR.png';
        icon = Icons.shopping_cart;
        iconColor = Colors.blue[600]!;
        break;
      case 'Tickets Raised':
        assetIcon = 'assets/web/icons/ticketRaisedWhite.png';
        icon = Icons.shield_outlined;
        iconColor = const Color(0xffED5802);
        break;
      case 'Service Request':
        assetIcon = 'assets/web/icons/serviceBlKcOLORIcons.jpg';
        icon = Icons.settings_outlined;
        iconColor = const Color(0xffF7770A);
        break;
      case 'Location Shifted':
        assetIcon = "assets/web/icons/locationShiftedBlbColor.jpg";
        icon = Icons.swap_horiz;
        iconColor = const Color(0xff00C6E1);
        break;
      case 'Return Product':
        assetIcon = 'assets/web/icons/return_product_white.png';
        icon = Icons.inventory_2_outlined;
        iconColor = const Color(0xff00DA30);
        break;
      case 'On Vacation':
        icon = Icons.beach_access;
        assetIcon = 'assets/web/icons/vacation_white.png';
        iconColor = const Color(0xffDBD300);
        break;

      case 'New Connection':
        icon = Icons.person;
        assetIcon = 'assets/icons/newCustomerBlkColor.png';
        iconColor = Colors.blue[600]!;
        break;
      case 'New Customer':
      case 'Existing Customer':
        icon = Icons.person;
        assetIcon = 'assets/web/icons/newCusBlkColor.jpg';
        iconColor = Colors.blue[600]!;
        break;
      case 'Other':
        icon = Icons.person;
        assetIcon = 'assets/web/icons/otherIconBlkColor.png';
        iconColor = cl000000;
        break;
      default:
        icon = Icons.info_outline;
        iconColor = Colors.blue[600]!;
    }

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
                color: iconColor.withOpacity(0.1), shape: BoxShape.circle),
            child: assetIcon != null
                ? Image.asset(
              assetIcon,
              width: 20,
              height: 20,
              color: iconColor,
            )
                : Icon(
              icon,
              color: iconColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Customer Message',
                      style: GoogleFonts.poppins(
                        color: black5454,
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                    if (activity.acknowledgmentStatus != 'ACCEPTED' &&
                        !provider.isReadOnly)
                      Tooltip(
                        message: "Edit Message",
                        child: InkWell(
                            onTap: () => CustomerMessageEditor.showEditDialog(
                                context, activity),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child:
                              Icon(Icons.edit, size: 18, color: blue3F9D),
                            )),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  activity.customerMessage.isNotEmpty
                      ? activity.customerMessage
                      : "No message provided",
                  style: GoogleFonts.poppins(
                    color: black1111,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),

                // Customer Master Navigation Link
                Consumer3<CustomerCareWebMainProvider, ActivityLogsProvider,
                    CustomerDetailsProvider>(
                  builder:
                      (context, carePro, activityLogPro, customerPro, child) {
                    return InkWell(
                      onTap: () {
                        final salesProvider =
                        Provider.of<SalesExecutiveProvider>(context,
                            listen: false);

                        // Determine the search text - prefer customer ID, fallback to phone number
                        String searchId = activity.callType == "NEW_CONNECTION"
                            ? activity.addedCustomerID
                            : activity.customerId;

                        // If customer ID is invalid, try phone number
                        if (searchId.isEmpty ||
                            searchId == "N/A" ||
                            searchId == "-" ||
                            searchId.length < 5) {
                          // Try to get phone number
                          if (activity.customerPhoneNumber.isNotEmpty &&
                              activity.customerPhoneNumber[0] != null) {
                            searchId =
                                activity.customerPhoneNumber[0].toString();
                            print("Using phone number for search: $searchId");
                          } else {
                            print("No valid customer ID or phone number found");
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                backgroundColor: Colors.red,
                                content: Text(
                                    'Customer ID not available for this activity'),
                                duration: Duration(seconds: 2),
                              ),
                            );
                            return;
                          }
                        }

                        print("Final search ID: $searchId");

                        handleSearchForCustomerMaster(
                          context,
                          searchId,
                          carePro,
                          activityLogPro,
                          customerPro,
                          salesProvider,
                        );
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 2.0),
                            child: Image.asset(
                              'assets/web/icons/1Person.png',
                              width: 14,
                              height: 14,
                              color: const Color(0xff008ED0),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Customer Master",
                            style: GoogleFonts.poppins(
                              color: const Color(0xff008ED0),
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(top: 2.0),
                            child: Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 14,
                              color: Color(0xff008ED0),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                if (activity.acknowledgmentStatus.toUpperCase() == 'REJECTED' &&
                    activity.rejectionRemark != null &&
                    activity.rejectionRemark!.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xffFFF0F0),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xffFFD6D6)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.cancel_outlined,
                                size: 16, color: Colors.red),
                            const SizedBox(width: 6),
                            Text(
                              'Rejection Remark',
                              style: GoogleFonts.poppins(
                                color: Colors.red[700],
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          activity.rejectionRemark!,
                          style: GoogleFonts.poppins(
                            color: Colors.red[900],
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCallTypeDetailsCard(
      ActivityModel activity, BuildContext context) {
    String callType = getActivityType(activity.callType);

    // Return different detail cards based on call type
    switch (callType) {
      case 'Phone Orders':
        return _buildPhoneOrderDetailsCard(activity, context);
      case 'Tickets Raised':
        return _buildTicketDetailsCard(activity, context);
      case 'Location Shifted':
        return _buildLocationShiftedDetailsCard(activity);
      case 'Return Product':
        return _buildReturnProductDetailsCard(activity, context);
      case 'Service Request':
        return _buildServiceRequestDetailsCard(activity, context);
      case 'On Vacation ':
        return _buildOnVacation(activity);
      case 'New Customer':
      case 'Existing Customer':
        return const SizedBox();

      case 'New Connection':
        return _buildNewConnection(activity, context);
      case 'Other':
        return _buildOtherCallDetailsCard(activity, context);
      default:
        return _buildGenericDetailsCard(activity);
    }
  }

  Widget _buildOnVacation(ActivityModel activity) {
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
            'Vacation Details',
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                  child: _buildDetailItem(
                      'Vacation Start Date', formatDateStringToWords(activity.vacationFromDate))),
              Expanded(
                  child: _buildDetailItem(
                      'Vacation End Date', formatDateStringToWords(activity.vacationToDate))),
              Expanded(
                  child: _buildDetailItem(
                      'Next Delivery Date', formatDateStringToWords(activity.customerNextDeliveryDate))),
              Expanded(
                  child: _buildDetailItem(
                      'Effective date', getEffectiveDateTime(activity))),
              Expanded(child: _buildDetailItem('Added By', activity.agentName)),
              // Expanded(child: _buildDetailItem('Status', activity.customerStatus)),
            ],
          ),
          // const SizedBox(height: 12),
          // Row(
          //   children: [
          //     Expanded(child: _buildDetailItem('Assigned To', activity.assignedTo)),
          //     Expanded(child: _buildDetailItem('Added By', activity.agentName)),
          //   ],
          // ),
        ],
      ),
    );
  }

  Widget _buildNewConnection(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'New Connection Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 16),
        // Row 1: Region, Route, Location, Customer Type, Customer Name
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Region', _getSafeString(task.customerRegion))),
            Expanded(
                child: _buildDetailItem(
                    'Route', _getSafeString(task.customerRoute))),
            Expanded(
                child: _buildDetailItem(
                    'Location', _getSafeString(task.location))),
            Expanded(
                child: _buildDetailItem(
                    'Customer Type', _getSafeString(task.customerCategory))),
            Expanded(
                child: _buildDetailItem(
                    'Customer Name', _getSafeString(task.customerName))),
          ],
        ),
        const SizedBox(height: 16),

        // Row 2: Mobile Number, WhatsApp Number, Service Day, Required Bottles, Building Name
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Mobile Number',
                    _getSafeString(task.customerMainPhoneNumber))),
            Expanded(
                child: _buildDetailItem('WhatsApp Number',
                    _getSafeString(task.customerMainPhoneNumber))),
            Expanded(
                child: _buildDetailItem(
                    'Service Day', _getSafeListAsString(task.deliveryDay))),
            Expanded(
                child: _buildDetailItem(
                    'Required Bottles', task.requiredBottles.toString())),
            Expanded(
                child: _buildDetailItem('Building Name',
                    _getSafeString(task.customerBuildingName))),
          ],
        ),
        const SizedBox(height: 16),

        // Row 3: Building Number, Floor Number, Room Number, Building Location, Street Name
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Building Number', _getSafeString(task.buildingNumber))),
            Expanded(
                child: _buildDetailItem(
                    'Floor Number', _getSafeString(task.customerFloorNo))),
            Expanded(
                child: _buildDetailItem(
                    'Room Number', _getSafeString(task.customerRoomNo))),
            Expanded(
              child: InkWell(
                onTap: () {
                  // Handle building location click - could open map or show more details
                  print('Building location clicked: ${task.location}');
                },
                child: _buildDetailItem(
                  'Building Location',
                  _getSafeString(task.location),
                ),
              ),
            ),
            Expanded(
                child: _buildDetailItem(
                    'Street Name', _getSafeString(task.streetName))),
          ],
        ),
        const SizedBox(height: 16),

        // Row 4: Email, Current Consumption, Current Amount, DND Status, Current Supplier
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Email', _getSafeString(task.email))),
            Expanded(
                child: _buildDetailItem(
                    'Current Consumption', task.requiredBottles.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Current Amount',
                    task.customerPrice != 0
                        ? '${task.customerPrice} AED'
                        : 'N/A')),
            Expanded(
                child: _buildDetailItem(
                    'DND Status', _getSafeString(task.dndStatus))),
            Expanded(
                child: _buildDetailItem(
                    'Current Supplier', _getSafeString(task.currentSupplier))),
          ],
        ),
        const SizedBox(height: 16),

        // Row 5: Remarks, Added Agent, View Image Button
        Row(
          children: [
            Expanded(
              child: task.photo != null
                  ? InkWell(
                onTap: () {
                  try {
                    _showImageViewer(context, task.photo!, task.id);
                  } catch (e) {
                    print('Error showing image viewer: $e');
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 30.0),
                  child: Container(
                    decoration: const BoxDecoration(
                        borderRadius:
                        BorderRadius.all(Radius.circular(8)),
                        color: Color(0xffDBF3FF)),
                    width: 130,
                    height: 41,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          'assets/web/icons/blueImageIcon.svg',
                          width: 18,
                        ),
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
                  : _buildDetailItem('Image', 'No image'),
            ),
            Expanded(
                child: _buildDetailItem('Booking Agent', _getAgentName(task))),
            Expanded(
                child:
                _buildDetailItem('Booking Date', getBookingDateTime(task))),
            Expanded(child: _buildAssignedToSection(task)),
            Expanded(
                child:
                _buildDetailItem('Remarks', _getSafeString(task.remarks))),
          ],
        ),
        const SizedBox(height: 16),
        // Row 6: Effective date, Rescheduled Date, Rescheduled reason, Cancelled date & time
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Effective date',
                    getEffectiveDateTime(task))),
            Expanded(
                child: _buildDetailItem('Rescheduled Date',
                    formatDateStringToWords(task.rescheduledDate))),
            Expanded(
                child:
                    _buildDetailItem('Rescheduled reason', _getSafeString(task.rescheduledReason))),
            Expanded(
                child: _buildCancelledDateTimeItem(task)),
            if (task.acknowledgedAt.isNotEmpty &&
                task.acknowledgedAt != '-' &&
                task.acknowledgedAt != 'null')
              Expanded(
                child: _buildDetailItem(
                  task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
                      ? 'Rejected Date'
                      : 'Accepted Date',
                  formatUAEActivityTime(task.acknowledgedAt),
                ),
              )
            else
              const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        )
      ],
    );
  }

  // Widget _buildNewConnection(ActivityModel activity) {
  //   return Container(
  //     padding: const EdgeInsets.only(bottom: 16),
  //     decoration: const BoxDecoration(
  //       border: Border(
  //         bottom: BorderSide(color: Colors.grey, width: 0.2),
  //       ),
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Text(
  //           'Activity Details',
  //           style: GoogleFonts.poppins(
  //             color:black1111,
  //             fontWeight: FontWeight.w600,
  //             fontSize: 16,
  //           ),
  //         ),
  //         const SizedBox(height: 16),
  //         Row(
  //           children: [
  //             Expanded(child: _buildDetailItem('Vasdsada', activity.vacationFromDate)),
  //             Expanded(child: _buildDetailItem('Vacasdasd', activity.vacationToDate)),
  //             Expanded(child: _buildDetailItem('Nesda', activity.customerNextDeliveryDate)),
  //             Expanded(child: _buildDetailItem('Added asdadsaBy', activity.agentName)),
  //             // Expanded(child: _buildDetailItem('Status', activity.customerStatus)),
  //           ],
  //         ),
  //         // const SizedBox(height: 12),
  //         // Row(
  //         //   children: [
  //         //     Expanded(child: _buildDetailItem('Assigned To', activity.assignedTo)),
  //         //     Expanded(child: _buildDetailItem('Added By', activity.agentName)),
  //         //   ],
  //         // ),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildPhoneOrderDetailsCard(
      ActivityModel activity, BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey, width: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            'Phone order Details',
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),

          // We split the card content into Left Half (Products, Quantities, and Delivered Products)
          // and Right Half (Delivery/Booking Details and Payment Details) so that Delivered Products
          // is placed directly below the products list without being pushed down by the tall details columns.
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Half: Products, Quantities, and Delivered Products
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left Column: Products
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.only(right: 16),
                            decoration: const BoxDecoration(
                              border: Border(
                                right:
                                BorderSide(color: Colors.grey, width: 0.2),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Products',
                                  style: GoogleFonts.poppins(
                                    color: black5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                ..._buildPhoneOrderProductNames(activity),
                              ],
                            ),
                          ),
                        ),

                        // Middle-Left Column: Quantities
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: const BoxDecoration(
                              border: Border(
                                right:
                                BorderSide(color: Colors.grey, width: 0.2),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Quantity',
                                  style: GoogleFonts.poppins(
                                    color: black5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                ..._buildPhoneOrderProductQuantities(activity),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Delivered Products Section (from BillModel via fetchBillsByPhoneOrderId)
                    Consumer<CustomerCareWebMainProvider>(
                      builder: (context, carePro, _) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          final targetPhoneOrderId =
                              activity.phoneOrderId.isNotEmpty &&
                                      activity.phoneOrderId != '-'
                                  ? activity.phoneOrderId
                                  : activity.id;
                          if (carePro.lastFetchedBillPhoneOrderId !=
                                  targetPhoneOrderId &&
                              !carePro.isBillsLoading) {
                            carePro.fetchBillsByPhoneOrderId(targetPhoneOrderId);
                          }
                        });

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Delivered Products',
                              style: GoogleFonts.poppins(
                                color: black1111,
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 16),
                            if (carePro.isBillsLoading)
                              const Center(
                                child: SizedBox(
                                  height: 24,
                                  width: 24,
                                  child:
                                  CircularProgressIndicator(strokeWidth: 2),
                                ),
                              )
                            else
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Left Column: Delivered Product Names
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.only(right: 16),
                                      decoration: const BoxDecoration(
                                        border: Border(
                                          right: BorderSide(
                                              color: Colors.grey, width: 0.2),
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Products',
                                            style: GoogleFonts.poppins(
                                              color: black5454,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14,
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          ..._buildDeliveredProductNames(
                                              carePro),
                                        ],
                                      ),
                                    ),
                                  ),

                                  // Middle-Left Column: Delivered Product Quantities
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16),
                                      decoration: const BoxDecoration(
                                        border: Border(
                                          right: BorderSide(
                                              color: Colors.grey, width: 0.2),
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Quantity',
                                            style: GoogleFonts.poppins(
                                              color: black5454,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14,
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          ..._buildDeliveredProductQuantities(
                                              carePro),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),

              // Right Half: Booking & Payment Details
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Middle-Right Column: Delivery Details
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: const BoxDecoration(
                          border: Border(
                            right: BorderSide(color: Colors.grey, width: 0.2),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildDeliveredAndExpectedSection(activity),
                            const SizedBox(height: 16),
                            _buildDetailItem('Urgent Order',
                                activity.urgentOrder ? 'Yes' : 'No'),
                            const SizedBox(height: 16),
                            _buildDetailItem(
                                'Booking Agent', activity.agentName),
                            const SizedBox(height: 16),
                            _buildDetailItem(
                                'Booking Date', getBookingDateTime(activity)),
                            const SizedBox(height: 16),
                            _buildDetailItem(
                                'Rescheduled Date',
                                formatDateStringToWords(
                                    activity.phoneOrderRescheduledDate.isNotEmpty &&
                                        activity.phoneOrderRescheduledDate != "-"
                                        ? activity.phoneOrderRescheduledDate
                                        : activity.rescheduledDate)),
                            const SizedBox(height: 16),
                            _buildDetailItem(
                                'Rescheduled reason',
                                _getSafeString(activity.rescheduledReason)),
                            const SizedBox(height: 16),
                            _buildCancelledDateTimeItem(activity),
                          ],
                        ),
                      ),
                    ),

                    // Right Column: Payment Details
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.only(left: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildDetailItem(
                                'Effective date',
                                getEffectiveDateTime(activity)),
                            const SizedBox(height: 16),
                            _buildDetailItem(
                                'Accepted by',
                                activity.acknowledgedBy.isEmpty ||
                                    activity.acknowledgedBy == "-"
                                    ? "-"
                                    : activity.acknowledgedBy),
                            if (activity.acknowledgedAt.isNotEmpty &&
                                activity.acknowledgedAt != '-' &&
                                activity.acknowledgedAt != 'null') ...[
                              const SizedBox(height: 16),
                              _buildDetailItem(
                                activity.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
                                    ? 'Rejected Date'
                                    : 'Accepted Date',
                                formatUAEActivityTime(activity.acknowledgedAt),
                              ),
                            ],
                            const SizedBox(height: 16),
                            _buildDetailItem(
                                'Payment Type', activity.paymentType),
                            if ((activity.paymentType.trim().toUpperCase() == 'BANK TRANSFER' ||
                                activity.paymentType.trim().toUpperCase() == 'PAYMENT LINK' ||
                                activity.paymentType.trim().toUpperCase() == 'BANKTRANSFER') &&
                                activity.referenceCode.isNotEmpty) ...[
                              const SizedBox(height: 16),
                              _buildDetailItem(
                                  'Reference Code', activity.referenceCode),
                            ],
                            const SizedBox(height: 16),
                            InkWell(
                              onTap: () async {
                                final cachedImg =
                                    activity.photo ?? activity.transactionImage;
                                if (cachedImg != null && cachedImg.isNotEmpty) {
                                  _showImageViewer(context, cachedImg, activity.id);
                                  return;
                                }

                                showDialog(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (context) => const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                                try {
                                  DocumentSnapshot<Map<String, dynamic>>? doc;
                                  String targetId = activity.id.trim();
                                  if (targetId != "-" && targetId.isNotEmpty) {
                                    final docRef = await FirebaseFirestore.instance
                                        .collection('PHONE_ORDERS')
                                        .doc(targetId)
                                        .get();
                                    if (docRef.exists) {
                                      doc = docRef;
                                    }
                                  }

                                  if (doc == null || !doc.exists) {
                                    if (activity.orderNumber.isNotEmpty &&
                                        activity.orderNumber != "-") {
                                      final querySnap = await FirebaseFirestore.instance
                                          .collection('PHONE_ORDERS')
                                          .where('ORDER_NUMBER',
                                          isEqualTo: activity.orderNumber)
                                          .limit(1)
                                          .get();
                                      if (querySnap.docs.isNotEmpty) {
                                        doc = querySnap.docs.first;
                                      }
                                    }
                                  }

                                  if (doc == null || !doc.exists) {
                                    if (targetId != "-" && targetId.isNotEmpty) {
                                      final docRef = await FirebaseFirestore.instance
                                          .collection('CUSTOMER_CARE_LOGS')
                                          .doc(targetId)
                                          .get();
                                      if (docRef.exists) {
                                        doc = docRef;
                                      }
                                    }
                                  }

                                  if (context.mounted) {
                                    Navigator.pop(context);
                                  }
                                  if (doc != null && doc.exists && doc.data() != null) {
                                    final data = doc.data()!;
                                    dynamic rawImg = data['TRANSACTION_IMAGE'] ??
                                        data['DOCUMENT_IMAGE'] ??
                                        data['image'] ??
                                        data['photo'];
                                    Uint8List? fetchedBytes;
                                    if (rawImg is Blob) {
                                      fetchedBytes = rawImg.bytes;
                                    } else if (rawImg is Uint8List) {
                                      fetchedBytes = rawImg;
                                    } else if (rawImg is List) {
                                      fetchedBytes = Uint8List.fromList(
                                          List<int>.from(rawImg));
                                    } else if (rawImg is String &&
                                        rawImg.trim().isNotEmpty) {
                                      try {
                                        String base64Str = rawImg.trim();
                                        if (base64Str.contains(',')) {
                                          base64Str = base64Str.split(',').last;
                                        }
                                        fetchedBytes = base64Decode(base64Str);
                                      } catch (_) {}
                                    }
                                    if (fetchedBytes != null &&
                                        fetchedBytes.isNotEmpty) {
                                      if (fetchedBytes[0] != 0xFF &&
                                          fetchedBytes[0] != 0x89) {
                                        try {
                                          String str = utf8.decode(fetchedBytes).trim();
                                          if (str.contains(',')) {
                                            str = str.split(',').last;
                                          }
                                          fetchedBytes = base64Decode(str);
                                        } catch (_) {}
                                      }
                                    }

                                    if (fetchedBytes != null && context.mounted) {
                                      activity.photo = fetchedBytes;
                                      activity.transactionImage = fetchedBytes;
                                      _showImageViewer(
                                          context, fetchedBytes, activity.id);
                                      return;
                                    }
                                  }
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text('No image available')),
                                    );
                                  }
                                } catch (e) {
                                  if (context.mounted) {
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                          content: Text('Error loading image: $e')),
                                    );
                                  }
                                }
                              },
                              child: Container(
                                decoration: const BoxDecoration(
                                    borderRadius:
                                    BorderRadius.all(Radius.circular(8)),
                                    color: Color(0xffDBF3FF)),
                                height: 41,
                                width: 140,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      'assets/web/icons/blueImageIcon.svg',
                                      width: 18,
                                    ),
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
                            const SizedBox(height: 16),
                            _buildAssignedToSection(activity),
                            const SizedBox(height: 16),
                            _buildDetailItem(
                                'Cancelled By', activity.cancelledByName),
                            const SizedBox(height: 16),
                            _buildDetailItem('Cancellation Reason',
                                activity.cancellationReason),
                            const SizedBox(height: 16),
                            _buildDetailItem(
                                'Delivered by',
                                activity.completedBy.isEmpty ||
                                    activity.completedBy == "-"
                                    ? "-"
                                    : activity.completedBy),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Customer Message Section
          // Column(
          //   crossAxisAlignment: CrossAxisAlignment.start,
          //   children: [
          //     Text(
          //       'Customer Message',
          //       style: GoogleFonts.poppins(
          //         color: black5454,
          //         fontWeight: FontWeight.w400,
          //         fontSize: 12,
          //       ),
          //     ),
          //     const SizedBox(height: 4),
          //     Text(
          //       activity.customerMessage.isNotEmpty &&
          //           activity.customerMessage != "-"
          //           ? activity.customerMessage
          //           : '-',
          //       style: GoogleFonts.poppins(
          //         color: black1111,
          //         fontWeight: FontWeight.w500,
          //         fontSize: 14,
          //       ),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }

  // Helper method to build product names for phone orders
  List<Widget> _buildPhoneOrderProductNames(ActivityModel activity) {
    List<Widget> productNames = [];

    // First try ordered products list
    if (activity.orderedProductsList != null &&
        activity.orderedProductsList!.isNotEmpty) {
      activity.orderedProductsList!.forEach((productId, productData) {
        if (productData is Map) {
          String productName =
              productData['NAME']?.toString() ?? 'Unknown Product';
          productNames.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                productName,
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          );
        }
      });
    }
    // Then try productModel
    else if (activity.productModel.isNotEmpty) {
      for (var product in activity.productModel) {
        productNames.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              product.productName,
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        );
      }
    }

    if (productNames.isEmpty) {
      productNames.add(
        Text(
          'No products',
          style: GoogleFonts.poppins(
            color: black5454,
            fontSize: 14,
          ),
        ),
      );
    }

    return productNames;
  }

  // Helper method to build product quantities for phone orders
  List<Widget> _buildPhoneOrderProductQuantities(ActivityModel activity) {
    List<Widget> quantities = [];

    // First try ordered products list
    if (activity.orderedProductsList != null &&
        activity.orderedProductsList!.isNotEmpty) {
      activity.orderedProductsList!.forEach((productId, productData) {
        if (productData is Map) {
          String quantity = productData['QUANTITY']?.toString() ?? '0';
          quantities.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                quantity,
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          );
        }
      });
    }
    // Then try productModel
    else if (activity.productModel.isNotEmpty) {
      for (var product in activity.productModel) {
        quantities.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              product.quantity.toString(),
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        );
      }
    }

    if (quantities.isEmpty) {
      quantities.add(
        Text(
          '-',
          style: GoogleFonts.poppins(
            color: black5454,
            fontSize: 14,
          ),
        ),
      );
    }

    return quantities;
  }

  // Helper method to build delivered product names from BillModel
  List<Widget> _buildDeliveredProductNames(
      CustomerCareWebMainProvider carePro) {
    final bill = carePro.phoneOrderedBill;
    final bool hasFiveGallon = bill != null && bill.filledFiveGallonBottle != 0;
    final bool hasProducts = bill != null && bill.products.isNotEmpty;

    if (!hasProducts && !hasFiveGallon) {
      return [
        Text(
          'No delivered products',
          style: GoogleFonts.poppins(
            color: black5454,
            fontSize: 14,
          ),
        ),
      ];
    }

    final List<Widget> names = [];

    // Five Gallon Bottle row (only when filledFiveGallonBottle != 0)
    if (hasFiveGallon) {
      names.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            'Five Gallon Bottle',
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ),
      );
    }

    // Regular product rows
    if (hasProducts) {
      names.addAll(bill.products.map((product) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            product.name.isNotEmpty ? product.name : '-',
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        );
      }));
    }

    return names;
  }

  // Helper method to build delivered product quantities from BillModel
  List<Widget> _buildDeliveredProductQuantities(
      CustomerCareWebMainProvider carePro) {
    final bill = carePro.phoneOrderedBill;
    final bool hasFiveGallon = bill != null && bill.filledFiveGallonBottle != 0;
    final bool hasProducts = bill != null && bill.products.isNotEmpty;

    if (!hasProducts && !hasFiveGallon) {
      return [
        Text(
          '-',
          style: GoogleFonts.poppins(
            color: black5454,
            fontSize: 14,
          ),
        ),
      ];
    }

    final List<Widget> quantities = [];

    // Five Gallon Bottle quantity (only when filledFiveGallonBottle != 0)
    if (hasFiveGallon) {
      quantities.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            bill.filledFiveGallonBottle.toString(),
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ),
      );
    }

    // Regular product quantities
    if (hasProducts) {
      quantities.addAll(bill.products.map((product) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            product.quantity.toString(),
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        );
      }));
    }

    return quantities;
  }

  // Helper method to format delivery date for phone orders
  String _formatDeliveryDate(String dateString) {
    return formatDateStringToWords(dateString);
  }

  // Helper method to format expected delivery (DELIVERY_TIME) for phone orders
  String _getPhoneOrderExpectedDelivery(ActivityModel activity) {
    return getPhoneOrderExpectedDelivery(activity);
  }

  // Helper method to format delivery time (COMPLETED_BY_DATE with UAE time conversion) for phone orders
  String _getPhoneOrderDeliveryTime(ActivityModel activity) {
    return getPhoneOrderDeliveryTime(activity);
  }

  Future<void> _resolvePhoneOrderDeliveryFields(ActivityModel activity) async {
    final hasDelivered = activity.deliveredDate != null &&
        activity.deliveredDate != "-" &&
        activity.deliveredDate.toString().trim().isNotEmpty &&
        activity.deliveredDate.toString().trim() != "null";
    final hasExpected = activity.expectedDelivery.isNotEmpty &&
        activity.expectedDelivery != "-" &&
        activity.expectedDelivery != "null" &&
        activity.expectedDelivery != "N/A";

    if (hasDelivered && hasExpected) return;

    void extractFields(Map<String, dynamic>? data) {
      if (data == null) return;
      if (!hasDelivered) {
        final dDate = data['DELIVERED_DATE'];
        if (dDate != null && dDate != "-" && dDate.toString().trim().isNotEmpty && dDate != "null") {
          activity.deliveredDate = dDate;
        }
      }
      if (!hasExpected) {
        final exp = data['EXPECTED_DELIVERY'];
        if (exp != null && exp != "-" && exp.toString().trim().isNotEmpty && exp != "null") {
          activity.expectedDelivery = exp.toString().trim();
        }
      }
    }

    final id = activity.id.trim();
    final pId = activity.phoneOrderId.trim();
    final orderNum = activity.orderNumber.trim();

    if (id.isNotEmpty && id != "-") {
      try {
        final doc = await FirebaseFirestore.instance.collection('CUSTOMER_CARE_LOGS').doc(id).get();
        if (doc.exists && doc.data() != null) {
          extractFields(doc.data());
        }
      } catch (_) {}
    }

    if (pId.isNotEmpty && pId != "-") {
      try {
        final doc = await FirebaseFirestore.instance.collection('PHONE_ORDERS').doc(pId).get();
        if (doc.exists && doc.data() != null) {
          extractFields(doc.data());
        }
      } catch (_) {}
    }

    if (id.isNotEmpty && id != "-") {
      try {
        final doc = await FirebaseFirestore.instance.collection('PHONE_ORDERS').doc(id).get();
        if (doc.exists && doc.data() != null) {
          extractFields(doc.data());
        }
      } catch (_) {}
    }

    if (orderNum.isNotEmpty && orderNum != "-") {
      try {
        final qs = await FirebaseFirestore.instance
            .collection('PHONE_ORDERS')
            .where('ORDER_NUMBER', isEqualTo: orderNum)
            .limit(1)
            .get();
        if (qs.docs.isNotEmpty) {
          extractFields(qs.docs.first.data());
        }
      } catch (_) {}
    }
  }

  Widget _buildDeliveredAndExpectedSection(ActivityModel activity) {
    final hasDelivered = activity.deliveredDate != null &&
        activity.deliveredDate != "-" &&
        activity.deliveredDate.toString().trim().isNotEmpty &&
        activity.deliveredDate.toString().trim() != "null";
    final hasExpected = activity.expectedDelivery.isNotEmpty &&
        activity.expectedDelivery != "-" &&
        activity.expectedDelivery != "null" &&
        activity.expectedDelivery != "N/A";

    final isDelivered = getPhoneOrderDeliveredDate(activity) != "-" &&
        activity.phoneOrderDeliveryStatus.trim().toUpperCase() != "CANCELLED" &&
        activity.cancelledOrderStatus.trim().toUpperCase() != "CANCELLED";

    if (hasDelivered && hasExpected) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isDelivered) ...[
            _buildDetailItem('Delivered Date', getPhoneOrderDeliveredDate(activity)),
            const SizedBox(height: 16),
            _buildDetailItem('Delivered Time', getPhoneOrderDeliveryTime(activity)),
            const SizedBox(height: 16),
          ],
          _buildDetailItem('Expected Delivery', getPhoneOrderExpectedDelivery(activity)),
        ],
      );
    }

    return FutureBuilder<void>(
      future: _resolvePhoneOrderDeliveryFields(activity),
      builder: (context, snapshot) {
        final isDelivResolved = getPhoneOrderDeliveredDate(activity) != "-" &&
            activity.phoneOrderDeliveryStatus.trim().toUpperCase() != "CANCELLED" &&
            activity.cancelledOrderStatus.trim().toUpperCase() != "CANCELLED";
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isDelivResolved) ...[
              _buildDetailItem('Delivered Date', getPhoneOrderDeliveredDate(activity)),
              const SizedBox(height: 16),
              _buildDetailItem('Delivered Time', getPhoneOrderDeliveryTime(activity)),
              const SizedBox(height: 16),
            ],
            _buildDetailItem('Expected Delivery', getPhoneOrderExpectedDelivery(activity)),
          ],
        );
      },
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
          // First Row: Main Issue, Sub Issue, Water Quality Issue, View Image, Assigned To
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                  child: _buildDetailItem(
                      'Complaint Category', activity.mainIssue)),
              Expanded(
                  child: _buildDetailItem('Quality Type', activity.subIssue)),
              Expanded(
                  child: _buildDetailItem(
                      'Water quality issue',
                      activity.complaintBrief.isNotEmpty
                          ? activity.complaintBrief.split(' ').first
                          : '-')),
              // Ticket Image Button
              if (activity.photo != null)
                Expanded(
                  child: InkWell(
                    onTap: () =>
                        _showImageViewer(context, activity.photo!, activity.id),
                    child: Container(
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          color: Color(0xffDBF3FF)),
                      height: 41,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            'assets/web/icons/blueImageIcon.svg',
                            width: 18,
                          ),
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
              Expanded(child: _buildAssignedToSection(activity)),
            ],
          ),
          const SizedBox(height: 16),
          // Second Row: Added Agent, Booking Date, Effective date, Rescheduled Date, Rescheduled reason, Accepted Date
          Row(
            children: [
              Expanded(
                  child: _buildDetailItem('Booking Agent', activity.agentName)),
              Expanded(
                  child: _buildDetailItem(
                      'Booking Date', getBookingDateTime(activity))),
              Expanded(
                  child: _buildDetailItem(
                      'Effective date', getEffectiveDateTime(activity))),
              Expanded(
                  child: _buildDetailItem(
                    'Rescheduled Date',
                    formatDateStringToWords(activity.rescheduledDate),
                  )),
              Expanded(
                  child: _buildDetailItem(
                'Rescheduled reason',
                _getSafeString(activity.rescheduledReason),
              )),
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
            ],
          ),
          const SizedBox(height: 16),
          // Third Row: Complaint Brief (full width)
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
                activity.complaintBrief.isNotEmpty
                    ? activity.complaintBrief
                    : 'No complaint brief available',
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

  Widget _buildLocationShiftedDetailsCard(ActivityModel activity) {
    String deliveryDayText = "-";
    if (activity.shiftingDelivery != null &&
        activity.shiftingDelivery!.isNotEmpty) {
      deliveryDayText = activity.shiftingDelivery!.join(', ');
    } else if (activity.deliveryDays.isNotEmpty) {
      deliveryDayText = activity.deliveryDays.join(', ');
    } else if ((activity.deliveryDay).isNotEmpty) {
      deliveryDayText = (activity.deliveryDay).join(', ');
    } else if (activity.deliveryDay is String &&
        (activity.deliveryDay as String).isNotEmpty &&
        activity.deliveryDay != "-") {
      deliveryDayText = activity.deliveryDay as String;
    }

    String shiftDateText =
    activity.shiftedDate.isNotEmpty && activity.shiftedDate != "-"
        ? formatDateStringToWords(activity.shiftedDate)
        : (activity.effectiveDate.year != 1970
        ? DateFormat('dd MMMM yyyy').format(activity.effectiveDate)
        : "-");

    String buildingLocationText = activity.shiftingLocation.isNotEmpty &&
        activity.shiftingLocation != "No Location selected" &&
        activity.shiftingLocation != "-"
        ? activity.shiftingLocation
        : (activity.buildingLocation.isNotEmpty &&
        activity.buildingLocation != "-"
        ? activity.buildingLocation
        : "-");

    String shiftedLocationText =
    activity.shiftedLocation.isNotEmpty && activity.shiftedLocation != "-"
        ? activity.shiftedLocation
        : "-";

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
            'Shifting Location Details',
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),

          // First Row: Region, Route, Building Location, Shifted Location, Building Name
          Row(
            children: [
              Expanded(
                  child: _buildDetailItem('Region', activity.shiftedRegion)),
              Expanded(child: _buildDetailItem('Route', activity.shiftedRoute)),
              Expanded(
                  child: _buildDetailItem(
                      'Building Location', buildingLocationText,
                      isClickable: true)),
              Expanded(
                  child: _buildDetailItem(
                      'Shifted Location', shiftedLocationText,
                      isClickable: true)),
              Expanded(
                  child: _buildDetailItem(
                      'Building Name', activity.shiftedBuildingName)),
            ],
          ),
          const SizedBox(height: 16),

          // Second Row: Building Number, Floor Number, Room Number, Street Name, Landmark
          Row(
            children: [
              Expanded(
                  child: _buildDetailItem(
                      'Building Number',
                      activity.shiftedBuildingNumber.isNotEmpty
                          ? activity.shiftedBuildingNumber
                          : '-')),
              Expanded(
                  child:
                  _buildDetailItem('Floor Number', activity.shiftedFloor)),
              Expanded(
                  child:
                  _buildDetailItem('Room Number', activity.shiftedRoomNo)),
              Expanded(
                  child: _buildDetailItem(
                      'Street Name',
                      activity.shiftedStreet.isNotEmpty
                          ? activity.shiftedStreet
                          : '-')),
              Expanded(
                  child:
                  _buildDetailItem('Landmark', activity.shiftedLandmark)),
            ],
          ),
          const SizedBox(height: 16),

          // Third Row: Delivery Day, Shifting Date, Bottles Carried During Shift, Bottle needed in new location, Customer
          Row(
            children: [
              Expanded(
                  child: _buildDetailItem('Delivery Day', deliveryDayText)),
              Expanded(child: _buildDetailItem('Shifting Date', shiftDateText)),
              Expanded(
                  child: _buildDetailItem(
                      'Bottles Carried During Shift', activity.dsrShift)),
              Expanded(
                  child: _buildDetailItem('Bottle needed in new location',
                      activity.requiredBottles.toString())),
            ],
          ),
          const SizedBox(height: 16),

          // Fourth Row: Booking Agent, Booking Date, Effective date, Assigned To, Sales Manager
          Row(
            children: [
              Expanded(
                  child: _buildDetailItem('Booking Agent', activity.agentName)),
              Expanded(
                  child: _buildDetailItem(
                      'Booking Date', getBookingDateTime(activity))),
              Expanded(
                  child: _buildDetailItem(
                      'Effective date', getEffectiveDateTime(activity))),
              Expanded(child: _buildAssignedToSection(activity)),
              Expanded(
                  child: _buildDetailItem(
                      'Sales Manager',
                      activity.assignedStaffName.isNotEmpty
                          ? activity.assignedStaffName.join(', ')
                          : '-')),
            ],
          ),
          const SizedBox(height: 16),

          // Fifth Row: Rescheduled Date
          Row(
            children: [
              Expanded(
                  child: _buildDetailItem(
                    'Rescheduled Date',
                    formatDateStringToWords(activity.rescheduledDate),
                  )),
              Expanded(
                  child: _buildDetailItem(
                'Rescheduled reason',
                _getSafeString(activity.rescheduledReason),
              )),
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
              const Expanded(child: SizedBox()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReturnProductDetailsCard(
      ActivityModel activity, BuildContext context) {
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
            'Return Product Details',
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),

          // Multi-column layout for return product details
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column: Products List
              Expanded(
                child: Container(
                  padding: const EdgeInsets.only(right: 16),
                  decoration: const BoxDecoration(
                    border: Border(
                      right: BorderSide(color: Colors.grey, width: 0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Products',
                        style: GoogleFonts.poppins(
                          color: black5454,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ..._buildReturnProductNames(activity),
                    ],
                  ),
                ),
              ),

              // Middle-Left Column: Quantities
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: const BoxDecoration(
                    border: Border(
                      right: BorderSide(color: Colors.grey, width: 0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quantity',
                        style: GoogleFonts.poppins(
                          color: black5454,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ..._buildReturnProductQuantities(activity),
                    ],
                  ),
                ),
              ),

              // Middle-Right Column: Return Date & View Image
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: const BoxDecoration(
                    border: Border(
                      right: BorderSide(color: Colors.grey, width: 0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Return Date',
                          _formatReturnDate(activity.returnDate)),
                      const SizedBox(height: 16),
                      // View Image Button
                      if (activity.photo != null)
                        InkWell(
                          onTap: () => _showImageViewer(
                              context, activity.photo!, activity.id),
                          child: Container(
                            decoration: const BoxDecoration(
                                borderRadius:
                                BorderRadius.all(Radius.circular(8)),
                                color: Color(0xffDBF3FF)),
                            width: 181,
                            height: 41,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  'assets/web/icons/blueImageIcon.svg',
                                  width: 18,
                                ),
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
                        )
                      else
                        Container(
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            'No image',
                            style: GoogleFonts.poppins(
                              color: black5454,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      const SizedBox(height: 16),
                      _buildDetailItem(
                        'Rescheduled Date',
                        formatDateStringToWords(activity.rescheduledDate),
                      ),
                      const SizedBox(height: 16),
                      _buildDetailItem(
                        'Rescheduled reason',
                        _getSafeString(activity.rescheduledReason),
                      ),
                    ],
                  ),
                ),
              ),

              // Right Column: Added Agent & Assigned to
              Expanded(
                child: Container(
                  padding: const EdgeInsets.only(left: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Booking Agent', activity.agentName),
                      const SizedBox(height: 16),
                      _buildDetailItem(
                          'Booking Date', getBookingDateTime(activity)),
                      const SizedBox(height: 16),
                      _buildDetailItem(
                          'Effective date', getEffectiveDateTime(activity)),
                      const SizedBox(height: 16),
                      _buildAssignedToSection(activity),
                      if (activity.acknowledgedAt.isNotEmpty &&
                          activity.acknowledgedAt != '-' &&
                          activity.acknowledgedAt != 'null') ...[
                        const SizedBox(height: 16),
                        _buildDetailItem(
                          activity.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
                              ? 'Rejected Date'
                              : 'Accepted Date',
                          formatUAEActivityTime(activity.acknowledgedAt),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Helper method to build product names for return product
  List<Widget> _buildReturnProductNames(ActivityModel activity) {
    List<Widget> productNames = [];

    try {
      if (activity.productReturnData != null) {
        // Handle five gallon bottle returns
        final fiveGallonData = activity.productReturnData!['fiveGallonBottle'];
        if (fiveGallonData != null && fiveGallonData is Map) {
          final returnQuantity =
              fiveGallonData['return'] ?? fiveGallonData['quantity'];
          if (returnQuantity != null && returnQuantity > 0) {
            productNames.add(
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Text(
                  'Five Gallon Bottle',
                  style: GoogleFonts.poppins(
                    color: black1111,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ),
            );
          }
        }

        // Handle other product returns
        final products = activity.productReturnData!['products'];
        if (products != null && products is Map) {
          products.forEach((productName, productData) {
            if (productData is Map) {
              final returnQuantity =
                  productData['return'] ?? productData['quantity'];
              if (returnQuantity != null && returnQuantity > 0) {
                productNames.add(
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Text(
                      productName.toString(),
                      style: GoogleFonts.poppins(
                        color: black1111,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                );
              }
            }
          });
        }
      }
    } catch (e) {
      print('Error building return product names: $e');
    }

    if (productNames.isEmpty) {
      productNames.add(
        Text(
          'No products',
          style: GoogleFonts.poppins(
            color: black5454,
            fontSize: 14,
          ),
        ),
      );
    }

    return productNames;
  }

  // Helper method to build product quantities for return product
  List<Widget> _buildReturnProductQuantities(ActivityModel activity) {
    List<Widget> quantities = [];

    try {
      if (activity.productReturnData != null) {
        // Handle five gallon bottle returns
        final fiveGallonData = activity.productReturnData!['fiveGallonBottle'];
        if (fiveGallonData != null && fiveGallonData is Map) {
          final returnQuantity =
              fiveGallonData['return'] ?? fiveGallonData['quantity'];
          if (returnQuantity != null && returnQuantity > 0) {
            quantities.add(
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Text(
                  returnQuantity.toString(),
                  style: GoogleFonts.poppins(
                    color: black1111,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ),
            );
          }
        }

        // Handle other product returns
        final products = activity.productReturnData!['products'];
        if (products != null && products is Map) {
          products.forEach((productName, productData) {
            if (productData is Map) {
              final returnQuantity =
                  productData['return'] ?? productData['quantity'];
              if (returnQuantity != null && returnQuantity > 0) {
                quantities.add(
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Text(
                      returnQuantity.toString(),
                      style: GoogleFonts.poppins(
                        color: black1111,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                );
              }
            }
          });
        }
      }
    } catch (e) {
      print('Error building return product quantities: $e');
    }

    if (quantities.isEmpty) {
      quantities.add(
        Text(
          '-',
          style: GoogleFonts.poppins(
            color: black5454,
            fontSize: 14,
          ),
        ),
      );
    }

    return quantities;
  }

  // Helper method to format return date
  String _formatReturnDate(DateTime? returnDate) {
    if (returnDate == null) return '-';
    try {
      return DateFormat('dd MMMM yyyy').format(returnDate);
    } catch (e) {
      return returnDate.toString().split(' ')[0];
    }
  }

  // Helper method to get month name
  String _getMonthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return months[month - 1];
  }

  Widget _buildServiceRequestDetailsCard(
      ActivityModel activity, BuildContext context) {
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
            'Service Request Details',
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),

          // First Row: Complaint Category, Booking Agent / Date / Rescheduled, Assigned to, Accepted Date / Staff / Status, View Image
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                  child: _buildDetailItem(
                      'Complaint Category', activity.mainIssue)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailItem('Booking Agent', activity.agentName),
                    const SizedBox(height: 8),
                    _buildDetailItem(
                        'Booking Date', getBookingDateTime(activity)),
                    const SizedBox(height: 8),
                    _buildDetailItem(
                        'Effective date', getEffectiveDateTime(activity)),
                    const SizedBox(height: 8),
                    _buildDetailItem(
                        'Rescheduled Date',
                        formatDateStringToWords(activity.rescheduledDate)),
                    const SizedBox(height: 8),
                    _buildDetailItem(
                        'Rescheduled reason',
                        _getSafeString(activity.rescheduledReason)),
                  ],
                ),
              ),
              Expanded(child: _buildAssignedToSection(activity)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailItem(
                        activity.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
                            ? 'Rejected Date & Time'
                            : 'Accepted Date & Time',
                        formatUAEActivityTime(activity.acknowledgedAt)),
                    const SizedBox(height: 8),
                    _buildDetailItem(
                        'Accepted Staff',
                        activity.acknowledgedBy.isEmpty ||
                            activity.acknowledgedBy == "-"
                            ? "-"
                            : activity.acknowledgedBy),
                    const SizedBox(height: 8),
                    _buildDetailItem(
                        'Accepted Status',
                        activity.acknowledgmentStatus.isEmpty
                            ? "-"
                            : activity.acknowledgmentStatus),
                  ],
                ),
              ),
              // View Image Button
              if (activity.photo != null)
                Expanded(
                  child: InkWell(
                    onTap: () =>
                        _showImageViewer(context, activity.photo!, activity.id),
                    child: Container(
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          color: Color(0xffDBF3FF)),
                      width: 181,
                      height: 41,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            'assets/web/icons/blueImageIcon.svg',
                            width: 18,
                          ),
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
            ],
          ),
          const SizedBox(height: 16),

          // Complaint Brief Section (full width)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Complaint Brief',
                style: GoogleFonts.poppins(
                  color: black5454,
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                activity.complaintBrief.isNotEmpty
                    ? activity.complaintBrief
                    : 'No complaint brief available',
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // // Second Row: Attending By
          // Row(
          //   children: [
          //     Expanded(child: _buildDetailItem('Attending By', activity.attentingBy)),
          //     const Expanded(child: SizedBox()),
          //     const Expanded(child: SizedBox()),
          //     const Expanded(child: SizedBox()),
          //   ],
          // ),
        ],
      ),
    );
  }

  Widget _buildOtherCallDetailsCard(
      ActivityModel activity, BuildContext context) {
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
            'Details',
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),

          // Row: Added Agent and View Image button
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Added Agent
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailItem('Booking Agent', activity.agentName),
                    const SizedBox(height: 8),
                    _buildDetailItem(
                        'Booking Date', getBookingDateTime(activity)),
                    const SizedBox(height: 8),
                    _buildDetailItem(
                        'Effective date', getEffectiveDateTime(activity)),
                  ],
                ),
              ),

              // View Image Button (if photo exists)
              if (activity.photo != null)
                Expanded(
                  child: InkWell(
                    onTap: () =>
                        _showImageViewer(context, activity.photo!, activity.id),
                    child: Container(
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          color: Color(0xffDBF3FF)),
                      height: 41,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            'assets/web/icons/blueImageIcon.svg',
                            width: 18,
                          ),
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

              // Rescheduled Date & Reason
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailItem(
                        'Rescheduled Date',
                        formatDateStringToWords(activity.rescheduledDate)),
                    const SizedBox(height: 8),
                    _buildDetailItem(
                        'Rescheduled reason',
                        _getSafeString(activity.rescheduledReason)),
                  ],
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
            ],
          ),
          const SizedBox(height: 16),

          // Remarks Section (full width)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Remarks',
                style: GoogleFonts.poppins(
                  color: black5454,
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                activity.complaintBrief.isNotEmpty
                    ? activity.complaintBrief
                    : (activity.customerMessage.isNotEmpty
                    ? activity.customerMessage
                    : 'No remarks available'),
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          _buildAssignedToSection(activity),
        ],
      ),
    );
  }

  Widget _buildGenericDetailsCard(ActivityModel activity) {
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
            'Activity Details',
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                  child: _buildDetailItem(
                      'Vacation Start Date', formatDateStringToWords(activity.vacationFromDate))),
              Expanded(
                  child: _buildDetailItem(
                      'Vacation End Date', formatDateStringToWords(activity.vacationToDate))),
              Expanded(
                  child: _buildDetailItem(
                      'Next Delivery Date', formatDateStringToWords(activity.customerNextDeliveryDate))),
              Expanded(
                  child: _buildDetailItem(
                      'Effective date', getEffectiveDateTime(activity))),
              Expanded(
                  child: _buildDetailItem('Booking Agent', activity.agentName)),
              Expanded(
                  child: _buildDetailItem(
                      'Booking Date', getBookingDateTime(activity))),
              // Expanded(child: _buildDetailItem('Status', activity.customerStatus)),
            ],
          ),
          // const SizedBox(height: 12),
          // Row(
          //   children: [
          //     Expanded(child: _buildDetailItem('Assigned To', activity.assignedTo)),
          //     Expanded(child: _buildDetailItem('Added By', activity.agentName)),
          //   ],
          // ),
        ],
      ),
    );
  }

  Widget _buildCustomerDetailsCard(
      ActivityModel activity, BuildContext context) {
    String callType = getActivityType(activity.callType);

    // Return different customer detail cards based on call type
    switch (callType) {
      case 'Phone Orders':
        return _buildPhoneOrderCustomerDetails(activity);
      case 'Tickets Raised':
        return _buildTicketCustomerDetails(activity);
      case 'Location Shifted':
        return _buildLocationShiftedCustomerDetails(activity);
      case 'Return Product':
        return _buildReturnProductCustomerDetails(activity);
      case 'Service Request':
        return _buildServiceRequestCustomerDetails(activity);
      case 'New Customer':
        return _buildNewCustomerDetails(activity);
      case 'Existing Customer':
        return _buildGenericCustomerDetails(activity);
      case 'New Connection':
        return _buildNewConnectionCustomerDetails(activity);
      case 'Other':
        return _buildOtherCustomerDetails(activity);
      case 'On Vacation':
        return _buildVacationCustomerDetails(activity);
      default:
        return _buildGenericCustomerDetails(activity);
    }
  }

  // Phone Orders Customer Details
  Widget _buildPhoneOrderCustomerDetails(ActivityModel activity) {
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

        // First Row: Region, Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Region', activity.customerRegion)),
            Expanded(child: _buildDetailItem('Route', activity.customerRoute)),
            Expanded(child: _buildDetailItem('Location', activity.location)),
            Expanded(
                child: _buildDetailItem(
                    'Customer Type', activity.customerCategory)),
            Expanded(
                child:
                _buildDetailItem('Customer Name', activity.customerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, DSR Bottles
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    (activity.customerCode.isEmpty)
                        ? "Customer ID"
                        : "Customer Code",
                    (activity.customerCode.isEmpty)
                        ? activity.customerId
                        : activity.customerCode)),
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', activity.customerMainPhoneNumber)),
            Expanded(
                child: _buildDetailItem('Service Day', activity.deliveryDay)),
            Expanded(
                child: _buildDetailItem(
                    'DSR Bottles', activity.dsrBottles.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', activity.customerBuildingName)),
          ],
        ),
        const SizedBox(height: 12),

        // Third Row
        Row(
          children: [
            Expanded(
                child:
                _buildDetailItem('Floor Number', activity.customerFloorNo)),
            Expanded(
                child:
                _buildDetailItem('Room Number', activity.customerRoomNo)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  // Tickets Raised Customer Details
  Widget _buildTicketCustomerDetails(ActivityModel activity) {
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

        // First Row: Region, Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Region', activity.customerRegion)),
            Expanded(child: _buildDetailItem('Route', activity.customerRoute)),
            Expanded(child: _buildDetailItem('Location', activity.location)),
            Expanded(
                child: _buildDetailItem(
                    'Customer Type', activity.customerCategory)),
            Expanded(
                child:
                _buildDetailItem('Customer Name', activity.customerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, Location
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    (activity.customerCode.isEmpty)
                        ? "Customer ID"
                        : "Customer Code",
                    (activity.customerCode.isEmpty)
                        ? activity.customerId
                        : activity.customerCode)),
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', activity.customerMainPhoneNumber)),
            Expanded(
                child: _buildDetailItem('Service Day', activity.deliveryDay)),
            Expanded(
                child: _buildDetailItem('DSR Bottles', activity.dsrBottles)),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', activity.customerBuildingName)),
          ],
        ),

        const SizedBox(height: 12),

        // Third Row
        Row(
          children: [
            Expanded(
                child:
                _buildDetailItem('Floor Number', activity.customerFloorNo)),
            Expanded(
                child:
                _buildDetailItem('Room Number', activity.customerRoomNo)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  // Location Shifted Customer Details
  Widget _buildLocationShiftedCustomerDetails(ActivityModel activity) {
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

        // First Row: Current Region, Current Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Region', activity.customerRegion)),
            Expanded(child: _buildDetailItem('Route', activity.customerRoute)),
            Expanded(child: _buildDetailItem('Location', activity.location)),
            Expanded(
                child: _buildDetailItem(
                    'Customer Type', activity.customerCategory)),
            Expanded(
                child:
                _buildDetailItem('Customer Name', activity.customerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Current Building, Current Floor, Current Room, DSR Bottles
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    (activity.customerCode.isEmpty)
                        ? "Customer ID"
                        : "Customer Code",
                    (activity.customerCode.isEmpty)
                        ? activity.customerId
                        : activity.customerCode)),
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', activity.customerMainPhoneNumber)),
            Expanded(
                child: _buildDetailItem('Service Day', activity.deliveryDay)),
            Expanded(
                child: _buildDetailItem(
                    'DSR Bottles', activity.dsrBottles.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', activity.customerBuildingName)),
          ],
        ),

        const SizedBox(height: 12),

        // Third Row:
        Row(
          children: [
            Expanded(
                child:
                _buildDetailItem('Floor Number', activity.customerFloorNo)),
            Expanded(
                child:
                _buildDetailItem('Room Number', activity.customerRoomNo)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  // Return Product Customer Details
  Widget _buildReturnProductCustomerDetails(ActivityModel activity) {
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

        // First Row: Region, Route, Customer Type, Customer Name, Customer ID
        // Row(
        //   children: [
        //     Expanded(child: _buildDetailItem('Region', activity.customerRegion)),
        //     Expanded(child: _buildDetailItem('Route', activity.customerRoute)),
        //     Expanded(child: _buildDetailItem('Location', activity.location)),
        //     Expanded(child: _buildDetailItem('Customer Type', activity.customerCategory)),
        //     Expanded(child: _buildDetailItem('Customer Name', activity.customerName)),
        //   ],
        // ),
        // const SizedBox(height: 12),
        //
        // // Second Row: Mobile Number, Building Name, Floor, Room, Delivery Day
        // Row(
        //   children: [
        //     Expanded(child: _buildDetailItem('Customer ID', activity.customerId)),
        //     Expanded(child: _buildDetailItem('Mobile Number', activity.customerMainPhoneNumber)),
        //     Expanded(child: _buildDetailItem('Building Name', activity.customerBuildingName)),
        //   ],
        // ),
        // Row(
        //   children: [
        //     Expanded(child: _buildDetailItem('Floor Number', activity.customerFloorNo)),
        //     Expanded(child: _buildDetailItem('Room Number', activity.customerRoomNo)),
        //     Expanded(child: _buildDetailItem('Building Name', activity.customerBuildingName)),
        //   ],
        // ),
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Region', activity.customerRegion)),
            Expanded(child: _buildDetailItem('Route', activity.customerRoute)),
            Expanded(child: _buildDetailItem('Location', activity.location)),
            Expanded(
                child: _buildDetailItem(
                    'Customer Type', activity.customerCategory)),
            Expanded(
                child:
                _buildDetailItem('Customer Name', activity.customerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, Delivery Day
        Row(children: [
          Expanded(
              child: _buildDetailItem(
                  (activity.customerCode.isEmpty)
                      ? "Customer ID"
                      : "Customer Code",
                  (activity.customerCode.isEmpty)
                      ? activity.customerId
                      : activity.customerCode)),
          Expanded(
              child: _buildDetailItem(
                  'Mobile Number', activity.customerMainPhoneNumber)),
          Expanded(
              child: _buildDetailItem('Service Day', activity.deliveryDay)),
          Expanded(child: _buildDetailItem('Dsr Bottles', activity.dsrBottles)),
          Expanded(
              child: _buildDetailItem(
                  'Building Name', activity.customerBuildingName)),
        ]),
        const SizedBox(height: 12),

        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
                child:
                _buildDetailItem('Floor Number', activity.customerFloorNo)),
            Expanded(
                child:
                _buildDetailItem('Room Number', activity.customerRoomNo)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  // Service Request Customer Details
  Widget _buildServiceRequestCustomerDetails(ActivityModel activity) {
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

        // First Row: Region, Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Region', activity.customerRegion)),
            Expanded(child: _buildDetailItem('Route', activity.customerRoute)),
            Expanded(child: _buildDetailItem('Location', activity.location)),
            Expanded(
                child: _buildDetailItem(
                    'Customer Type', activity.customerCategory)),
            Expanded(
                child:
                _buildDetailItem('Customer Name', activity.customerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, Location
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    (activity.customerCode.isEmpty)
                        ? "Customer ID"
                        : "Customer Code",
                    (activity.customerCode.isEmpty)
                        ? activity.customerId
                        : activity.customerCode)),
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', activity.customerMainPhoneNumber)),
            Expanded(
                child: _buildDetailItem('Service Day', activity.deliveryDay)),
            Expanded(
                child: _buildDetailItem('DSR Bottles', activity.dsrBottles)),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', activity.customerBuildingName)),
          ],
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
                child:
                _buildDetailItem('Floor Number', activity.customerFloorNo)),
            Expanded(
                child:
                _buildDetailItem('Room Number', activity.customerRoomNo)),
            Expanded(
                child: _buildDetailItem(
                    'Building Number', activity.buildingNumber)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  // New Customer Details
  Widget _buildNewCustomerDetails(ActivityModel activity) {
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

        // First Row: Region, Route, Customer Type, Customer Name, Mobile Number
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Region', activity.customerRegion)),
            Expanded(child: _buildDetailItem('Route', activity.customerRoute)),
            Expanded(child: _buildDetailItem('Location', activity.location)),
            Expanded(
                child: _buildDetailItem(
                    'Customer Type', activity.customerCategory)),
            Expanded(
                child:
                _buildDetailItem('Customer Name', activity.customerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Building Name, Floor, Room, Location, Street Name
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', activity.customerMainPhoneNumber)),
            Expanded(
                child: _buildDetailItem(
                    'Whatsapp Number', activity.customerWhatsapp)),
            Expanded(
                child: _buildDetailItem('Service Day', activity.deliveryDay)),
            Expanded(
                child: _buildDetailItem(
                    'Required Bottles', activity.requiredBottles.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', activity.customerBuildingName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Building Name, Floor, Room, Location, Street Name
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Building Number', activity.buildingNumber)),
            Expanded(
                child:
                _buildDetailItem('Floor Number', activity.customerFloorNo)),
            Expanded(
                child:
                _buildDetailItem('Room Number', activity.customerRoomNo)),
            Expanded(
                child: _buildDetailItem(
                    'Building Location', activity.buildingLocation)),
            Expanded(
                child: _buildDetailItem('Street Name', activity.streetName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Building Name, Floor, Room, Location, Street Name
        Row(
          children: [
            Expanded(child: _buildDetailItem('Email', activity.email)),
            Expanded(
                child: _buildDetailItem(
                    'Current Consumption', activity.weeklyConsumption)),
            Expanded(
                child: _buildDetailItem(
                    'Current Amount',
                    activity.customerPrice != 0
                        ? '${activity.customerPrice} AED'
                        : 'N/A')),
            Expanded(child: _buildDetailItem('DND Status', activity.dndStatus)),
            Expanded(
                child: _buildDetailItem(
                    'Current Supplier', activity.currentSupplier)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Building Name, Floor, Room, Location, Street Name
        Row(
          children: [
            Expanded(child: _buildAssignedToSection(activity)),
            Expanded(
                child: _buildDetailItem('Booking Agent', activity.agentName)),
            Expanded(
                child: _buildDetailItem(
                    'Booking Date', getBookingDateTime(activity))),
            Expanded(
                child: _buildDetailItem(
                    'Effective date', getEffectiveDateTime(activity))),
            Expanded(child: _buildDetailItem('Remarks', activity.remarks)),
            Expanded(
                child: _buildDetailItem(
                    activity.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
                        ? 'Rejected Date'
                        : 'Accepted Date',
                    formatUAEActivityTime(activity.acknowledgedAt))),
          ],
        ),

        Builder(
          builder: (context) {
            final List<Map<String, String>> products = [];
            if (activity.orderedProductsList != null &&
                activity.orderedProductsList!.isNotEmpty) {
              activity.orderedProductsList!.forEach((productId, productData) {
                if (productData is Map) {
                  final name = productData['NAME']?.toString() ??
                      productData['productName']?.toString() ??
                      'Unknown Product';
                  final qty = productData['QUANTITY']?.toString() ??
                      productData['qty']?.toString() ??
                      '0';
                  products.add({'name': name, 'qty': qty});
                }
              });
            } else if (activity.productModel.isNotEmpty) {
              for (var product in activity.productModel) {
                products.add({
                  'name': product.productName,
                  'qty': product.quantity
                      .toString()
                      .replaceAll(RegExp(r'\.0$'), ''),
                });
              }
            }

            if (products.isEmpty) {
              return const SizedBox.shrink();
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                const Divider(height: 1, color: Colors.grey, thickness: 0.2),
                const SizedBox(height: 16),
                Text(
                  'Ordered Products',
                  style: GoogleFonts.poppins(
                    color: black1111,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 16),
                for (var i = 0; i < products.length; i += 5) ...[
                  Row(
                    children: List.generate(5, (index) {
                      final prodIndex = i + index;
                      if (prodIndex < products.length) {
                        final p = products[prodIndex];
                        return Expanded(
                          child: _buildDetailItem(
                            p['name'] ?? '',
                            p['qty'] ?? '0',
                          ),
                        );
                      } else {
                        return const Expanded(child: SizedBox());
                      }
                    }),
                  ),
                  if (i + 5 < products.length) const SizedBox(height: 12),
                ],
              ],
            );
          },
        ),
      ],
    );
  }

  // New Connection Customer Details
  Widget _buildNewConnectionCustomerDetails(ActivityModel activity) {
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

        // First Row: Region, Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', activity.addedByRegion)),
            Expanded(child: _buildDetailItem('Route', activity.addedByRoute)),
            Expanded(
                child: _buildDetailItem(
                    'Location', activity.addedCustomerBuildingLocation)),
            Expanded(
                child: _buildDetailItem(
                    'Customer Type', activity.addedByCustomerType)),
            Expanded(
                child: _buildDetailItem(
                    'Customer Name', activity.addedByCustomerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, DSR Bottles
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    (activity.customerCode.isEmpty)
                        ? "Customer ID"
                        : "Customer Code",
                    (activity.customerCode.isEmpty)
                        ? (activity.addedCustomerID.isNotEmpty
                        ? activity.addedCustomerID
                        : activity.customerId)
                        : activity.customerCode)),
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', activity.addedCustomerMobileNumber)),
            Expanded(
                child: _buildDetailItem(
                    'Service Day', activity.addedCustomerDeliveryDay)),
            Expanded(
                child: _buildDetailItem(
                    'DSR Bottles', activity.addedCustomerDsr.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', activity.addedByBuildingName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, DSR Bottles
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Building Number', activity.addedByBuildingNumber)),
            Expanded(
                child: _buildDetailItem(
                    'Floor Number', activity.addedCustomerFloorNumber)),
            Expanded(
                child: _buildDetailItem(
                    'Room Number', activity.addedCustomerRoomNumber)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
        Builder(
          builder: (context) {
            final List<Map<String, String>> products = [];
            if (activity.orderedProductsList != null &&
                activity.orderedProductsList!.isNotEmpty) {
              activity.orderedProductsList!.forEach((productId, productData) {
                if (productData is Map) {
                  final name = productData['NAME']?.toString() ??
                      productData['productName']?.toString() ??
                      'Unknown Product';
                  final qty = productData['QUANTITY']?.toString() ??
                      productData['qty']?.toString() ??
                      '0';
                  products.add({'name': name, 'qty': qty});
                }
              });
            } else if (activity.productModel.isNotEmpty) {
              for (var product in activity.productModel) {
                products.add({
                  'name': product.productName,
                  'qty': product.quantity
                      .toString()
                      .replaceAll(RegExp(r'\.0$'), ''),
                });
              }
            }

            if (products.isEmpty) {
              return const SizedBox.shrink();
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                const Divider(height: 1, color: Colors.grey, thickness: 0.2),
                const SizedBox(height: 16),
                Text(
                  'Ordered Products',
                  style: GoogleFonts.poppins(
                    color: black1111,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 16),
                for (var i = 0; i < products.length; i += 5) ...[
                  Row(
                    children: List.generate(5, (index) {
                      final prodIndex = i + index;
                      if (prodIndex < products.length) {
                        final p = products[prodIndex];
                        return Expanded(
                          child: _buildDetailItem(
                            p['name'] ?? '',
                            p['qty'] ?? '0',
                          ),
                        );
                      } else {
                        return const Expanded(child: SizedBox());
                      }
                    }),
                  ),
                  if (i + 5 < products.length) const SizedBox(height: 12),
                ],
              ],
            );
          },
        ),
      ],
    );
  }

  // Other Call Type Customer Details
  Widget _buildOtherCustomerDetails(ActivityModel activity) {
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

        // First Row: Region, Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Region', activity.customerRegion)),
            Expanded(child: _buildDetailItem('Route', activity.customerRoute)),
            Expanded(child: _buildDetailItem('Location', activity.location)),
            Expanded(
                child: _buildDetailItem(
                    'Customer Type', activity.customerCategory)),
            Expanded(
                child:
                _buildDetailItem('Customer Name', activity.customerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, Location
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    (activity.customerCode.isEmpty)
                        ? "Customer ID"
                        : "Customer Code",
                    (activity.customerCode.isEmpty)
                        ? activity.customerId
                        : activity.customerCode)),
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', activity.customerMainPhoneNumber)),
            Expanded(
                child: _buildDetailItem('Service Day', activity.deliveryDay)),
            Expanded(
                child: _buildDetailItem(
                    'DSR Bottles', activity.dsrBottles.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', activity.customerBuildingName)),
          ],
        ),
        // Third Row: Mobile Number, Building Name, Floor, Room, Location
        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
                child:
                _buildDetailItem('Floor Number', activity.customerFloorNo)),
            Expanded(
                child:
                _buildDetailItem('Room Number', activity.customerRoomNo)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  // On Vacation Customer Details
  Widget _buildVacationCustomerDetails(ActivityModel activity) {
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

        // First Row: Region, Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Region', activity.customerRegion)),
            Expanded(child: _buildDetailItem('Route', activity.customerRoute)),
            Expanded(
                child:
                _buildDetailItem('Location', activity.location.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Customer Type', activity.customerCategory)),
            Expanded(
                child:
                _buildDetailItem('Customer Name', activity.customerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, DSR Bottles
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    (activity.customerCode.isEmpty)
                        ? "Customer ID"
                        : "Customer Code",
                    (activity.customerCode.isEmpty)
                        ? activity.customerId
                        : activity.customerCode)),
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', activity.customerMainPhoneNumber)),
            Expanded(
                child: _buildDetailItem('Service Day', activity.deliveryDay)),
            Expanded(
                child: _buildDetailItem(
                    'DSR Bottles', activity.dsrBottles.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', activity.customerBuildingName)),
          ],
        ),
        const SizedBox(height: 12),

        // Third Row: Mobile Number, Building Name, Floor, Room, Location
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Building Number', activity.buildingNumber)),
            Expanded(
                child:
                _buildDetailItem('Floor Number', activity.customerFloorNo)),
            Expanded(
                child:
                _buildDetailItem('Room Number', activity.customerRoomNo)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  // Generic Customer Details (fallback)
  Widget _buildGenericCustomerDetails(ActivityModel activity) {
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

        // First Row: Region, Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Region', activity.customerRegion)),
            Expanded(child: _buildDetailItem('Route', activity.customerRoute)),
            Expanded(
                child: _buildDetailItem(
                    'Customer Type', activity.customerCategory)),
            Expanded(
                child:
                _buildDetailItem('Customer Name', activity.customerName)),
            Expanded(
                child: _buildDetailItem(
                    (activity.customerCode.isEmpty)
                        ? "Customer ID"
                        : "Customer Code",
                    (activity.customerCode.isEmpty)
                        ? activity.customerId
                        : activity.customerCode)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, Location
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', activity.customerMainPhoneNumber)),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', activity.customerBuildingName)),
            Expanded(
                child:
                _buildDetailItem('Floor Number', activity.customerFloorNo)),
            Expanded(
                child:
                _buildDetailItem('Room Number', activity.customerRoomNo)),
            Expanded(child: _buildDetailItem('Location', activity.location)),
          ],
        ),
        const SizedBox(height: 12),

        // Third Row: Assigned to, Booking Agent, Booking Date, Effective date, Accepted Status, Accepted Date
        Row(
          children: [
            Expanded(child: _buildAssignedToSection(activity)),
            Expanded(
                child: _buildDetailItem('Booking Agent', activity.agentName)),
            Expanded(
                child: _buildDetailItem(
                    'Booking Date', getBookingDateTime(activity))),
            Expanded(
                child: _buildDetailItem(
                    'Effective date', getEffectiveDateTime(activity))),
            Expanded(
                child: _buildDetailItem(
                    'Accepted Status', activity.acknowledgmentStatus)),
            Expanded(
                child:
                _buildDetailItem('Accepted Date', activity.acknowledgedAt)),
          ],
        ),
        Builder(
          builder: (context) {
            final List<Map<String, String>> products = [];
            if (activity.orderedProductsList != null &&
                activity.orderedProductsList!.isNotEmpty) {
              activity.orderedProductsList!.forEach((productId, productData) {
                if (productData is Map) {
                  final name = productData['NAME']?.toString() ??
                      productData['productName']?.toString() ??
                      'Unknown Product';
                  final qty = productData['QUANTITY']?.toString() ??
                      productData['qty']?.toString() ??
                      '0';
                  products.add({'name': name, 'qty': qty});
                }
              });
            } else if (activity.productModel.isNotEmpty) {
              for (var product in activity.productModel) {
                products.add({
                  'name': product.productName,
                  'qty': product.quantity
                      .toString()
                      .replaceAll(RegExp(r'\.0$'), ''),
                });
              }
            }

            if (products.isEmpty) {
              return const SizedBox.shrink();
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                const Divider(height: 1, color: Colors.grey, thickness: 0.2),
                const SizedBox(height: 16),
                Text(
                  'Ordered Products',
                  style: GoogleFonts.poppins(
                    color: black1111,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 16),
                for (var i = 0; i < products.length; i += 5) ...[
                  Row(
                    children: List.generate(5, (index) {
                      final prodIndex = i + index;
                      if (prodIndex < products.length) {
                        final p = products[prodIndex];
                        return Expanded(
                          child: _buildDetailItem(
                            p['name'] ?? '',
                            p['qty'] ?? '0',
                          ),
                        );
                      } else {
                        return const Expanded(child: SizedBox());
                      }
                    }),
                  ),
                  if (i + 5 < products.length) const SizedBox(height: 12),
                ],
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildAssignedToSection(ActivityModel activity) {
    if (activity.assignedTo.trim().toLowerCase() == 'route') {
      return _buildDetailItem(
        'Assigned to',
        activity.assignedRoute.isNotEmpty && activity.assignedRoute != '-'
            ? activity.assignedRoute
            : activity.assignedRoute,
      );
    } else {
      return activity.assignedExecutiveStaffName.isNotEmpty
          ? _buildDetailItemList(
          'Assigned to', activity.assignedExecutiveStaffName)
          : _buildDetailItemList('Assigned to', activity.assignedStaffName);
    }
  }

  Future<dynamic> _resolveCancelledDate(ActivityModel activity) async {
    if (activity.cancelledDate != null &&
        activity.cancelledDate != "-" &&
        activity.cancelledDate.toString().trim().isNotEmpty &&
        activity.cancelledDate.toString().trim() != "null") {
      return activity.cancelledDate;
    }

    dynamic extractDate(Map<String, dynamic>? data) {
      if (data == null) return null;
      final val = data['CANCELLED_DATE'] ??
          data['CANCELLED_DATE_MILLIS'] ??
          data['VACATION_CANCELLED_DATE'] ??
          data['CANCEL_DATE'] ??
          data['CANCELLATION_DATE'] ??
          data['CANCELLED_AT'] ??
          data['STATUS_ACTION_DATE_TIME'] ??
          data['cancelledDate'] ??
          data['cancelled_date'];
      if (val != null && val != "-" && val.toString().trim().isNotEmpty && val.toString().trim() != "null") {
        return val;
      }
      return null;
    }

    final id = activity.id.trim();
    final pId = activity.phoneOrderId.trim();
    final orderNum = activity.orderNumber.trim();

    // 1. Check CUSTOMER_CARE_LOGS by activity.id
    if (id.isNotEmpty && id != "-") {
      try {
        final doc = await FirebaseFirestore.instance.collection('CUSTOMER_CARE_LOGS').doc(id).get();
        if (doc.exists && doc.data() != null) {
          final d = extractDate(doc.data());
          if (d != null) {
            activity.cancelledDate = d;
            return d;
          }
        }
      } catch (_) {}
    }

    // 2. Check CUSTOMER_LOGS by activity.id
    if (id.isNotEmpty && id != "-") {
      try {
        final doc = await FirebaseFirestore.instance.collection('CUSTOMER_LOGS').doc(id).get();
        if (doc.exists && doc.data() != null) {
          final d = extractDate(doc.data());
          if (d != null) {
            activity.cancelledDate = d;
            return d;
          }
        }
      } catch (_) {}
    }

    // 3. Check PHONE_ORDERS by activity.phoneOrderId
    if (pId.isNotEmpty && pId != "-") {
      try {
        final doc = await FirebaseFirestore.instance.collection('PHONE_ORDERS').doc(pId).get();
        if (doc.exists && doc.data() != null) {
          final d = extractDate(doc.data());
          if (d != null) {
            activity.cancelledDate = d;
            return d;
          }
        }
      } catch (_) {}
    }

    // 4. Check PHONE_ORDERS by activity.id
    if (id.isNotEmpty && id != "-") {
      try {
        final doc = await FirebaseFirestore.instance.collection('PHONE_ORDERS').doc(id).get();
        if (doc.exists && doc.data() != null) {
          final d = extractDate(doc.data());
          if (d != null) {
            activity.cancelledDate = d;
            return d;
          }
        }
      } catch (_) {}
    }

    // 5. Query PHONE_ORDERS by ORDER_NUMBER
    if (orderNum.isNotEmpty && orderNum != "-") {
      try {
        final qs = await FirebaseFirestore.instance
            .collection('PHONE_ORDERS')
            .where('ORDER_NUMBER', isEqualTo: orderNum)
            .limit(1)
            .get();
        if (qs.docs.isNotEmpty) {
          final d = extractDate(qs.docs.first.data());
          if (d != null) {
            activity.cancelledDate = d;
            return d;
          }
        }
      } catch (_) {}
    }

    // 6. Check CUSTOMER_CARE_PENDING_TASKS
    final pendingId = pId.isNotEmpty && pId != "-" ? pId : id;
    if (pendingId.isNotEmpty && pendingId != "-") {
      try {
        final doc = await FirebaseFirestore.instance.collection('CUSTOMER_CARE_PENDING_TASKS').doc(pendingId).get();
        if (doc.exists && doc.data() != null) {
          final d = extractDate(doc.data());
          if (d != null) {
            activity.cancelledDate = d;
            return d;
          }
        }
      } catch (_) {}
    }

    return "-";
  }

  Widget _buildCancelledDateTimeItem(ActivityModel activity) {
    if (activity.cancelledDate != null &&
        activity.cancelledDate != "-" &&
        activity.cancelledDate.toString().trim().isNotEmpty &&
        activity.cancelledDate.toString().trim() != "null") {
      return _buildDetailItem(
          'Cancelled date & time', formatUAEActivityTime(activity.cancelledDate));
    }

    final isCancelled = activity.phoneOrderDeliveryStatus.toUpperCase() == "CANCELLED" ||
        activity.cancelledOrderStatus.toUpperCase() == "CANCELLED" ||
        activity.customerStatus.toUpperCase() == "CANCELLED" ||
        activity.otherCallStatus.toUpperCase() == "CANCELLED" ||
        activity.callType.toUpperCase().contains("CANCEL") ||
        (activity.cancelledByName.isNotEmpty && activity.cancelledByName != "-") ||
        (activity.cancellationReason.isNotEmpty && activity.cancellationReason != "-");
    if (!isCancelled) {
      return _buildDetailItem('Cancelled date & time', "-");
    }

    return FutureBuilder<dynamic>(
      future: _resolveCancelledDate(activity),
      builder: (context, snapshot) {
        if (snapshot.hasData && snapshot.data != null && snapshot.data != "-") {
          return _buildDetailItem('Cancelled date & time', formatUAEActivityTime(snapshot.data));
        }
        return _buildDetailItem('Cancelled date & time', "-");
      },
    );
  }

  Widget _buildDetailItem(String label, dynamic value,
      {bool isClickable = false}) {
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
            value == null
                ? '-'
                : (value is List
                ? _getSafeListAsString(value).toShortDays()
                : (value.toString().isNotEmpty
                ? value.toString().toShortDays()
                : '-')),
            style: GoogleFonts.poppins(
              color: isClickable ? const Color(0xff3F9DD1) : black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
              decoration:
              isClickable ? TextDecoration.underline : TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItemList(
      String label,
      List<String> values, {
        bool isClickable = false,
      }) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 Label
          Text(
            label,
            style: GoogleFonts.poppins(
              color: black5454,
              fontWeight: FontWeight.w400,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),

          // 🔹 Values list
          if (values.isNotEmpty)
            ...values.map(
                  (value) => Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Text(
                  value,
                  style: GoogleFonts.poppins(
                    color: isClickable ? const Color(0xff3F9DD1) : black1111,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    decoration: isClickable
                        ? TextDecoration.underline
                        : TextDecoration.none,
                  ),
                ),
              ),
            )
          else
            Text(
              '-',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
        ],
      ),
    );
  }

  // Image viewer method
  void _showImageViewer(
      BuildContext context, Uint8List imageBytes, String ticketId) {
    final double dialogWidth = MediaQuery.of(context).size.width * 0.75;
    final double dialogHeight = MediaQuery.of(context).size.height * 0.8;

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: Container(
            width: dialogWidth < 500 ? 500 : dialogWidth,
            height: dialogHeight < 500 ? 500 : dialogHeight,
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.9,
              maxHeight: MediaQuery.of(context).size.height * 0.9,
            ),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 15,
                  spreadRadius: 3,
                ),
              ],
            ),
            child: Stack(
              children: [
                // Image container with standard scale
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Center(
                    child: InteractiveViewer(
                      panEnabled: true,
                      boundaryMargin: const EdgeInsets.all(20),
                      minScale: 0.8,
                      maxScale: 4.0,
                      child: SizedBox(
                        width: double.infinity,
                        height: double.infinity,
                        child: Image.memory(
                          imageBytes,
                          fit: BoxFit.contain,
                          filterQuality: FilterQuality.medium,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 400,
                              height: 300,
                              color: Colors.grey[900],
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
                                      color: Colors.grey[300],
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
                ),

                // Close button
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      shape: BoxShape.circle,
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

                // Ticket ID overlay
                Positioned(
                  bottom: 12,
                  left: 12,
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      'Ticket ID: $ticketId',
                      style: GoogleFonts.poppins(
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
        );
      },
    );
  }
}

// Helper method to safely get string values
String _getSafeString(String? value) {
  if (value == null || value.isEmpty || value.trim() == '-') {
    return 'N/A';
  }
  return value;
}

String _getAgentName(ActivityModel task) {
  return task.agentName.isNotEmpty ? task.agentName : 'Unassigned';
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

// Handle Search function for Customer Master navigation
Future<void> handleSearchForCustomerMaster(
    BuildContext context,
    String searchText,
    CustomerCareWebMainProvider carePro,
    ActivityLogsProvider activityLogPro,
    CustomerDetailsProvider customerPro,
    SalesExecutiveProvider salesProvider,
    ) async {
  print("handleSearchForCustomerMaster called with input: $searchText");
  print("searchText isEmpty: ${searchText.isEmpty}");
  print("searchText trim: '${searchText.trim()}'");

  if (searchText.isNotEmpty &&
      searchText.trim() != "N/A" &&
      searchText.trim() != "-" &&
      searchText.trim() != "") {
    print("Starting search process");
    carePro.tempCustomerMessageController.clear();
    carePro.messageSavedBool = false;
    carePro.messageController.clear();
    carePro.notifyListeners();

    try {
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

      print("Calling fetchCustomerDetailsNewStructure with: $searchText");
      var customers = await carePro.fetchCustomerDetailsNewStructure(
          searchText, context,
          navigateOnEmpty: false);
      print("Customers returned: $customers");
      print("Customers fetched: ${customers?.length ?? 0}");

      if (customers != null && customers.isNotEmpty) {
        print("Customer found! First customer data:");
        print("CUSTOMER_ID: ${customers.first['CUSTOMER_ID']}");
        print("CUSTOMER_NAME: ${customers.first['CUSTOMER_NAME']}");

        String? customerStatus =
            customers.first['CUSTOMER_STATUS']?.toString() ?? '-';
        String? region = customers.first['REGION']?.toString() ?? '-';
        String? cusID = customers.first['CUSTOMER_ID']?.toString() ?? '-';
        String? routeID = (customers.first['ROUTE_ID'] != null &&
            customers.first['ROUTE_ID'].toString().isNotEmpty)
            ? customers.first['ROUTE_ID'].toString()
            : customers.first['ROUTE_NUMBER']?.toString() ?? '-';
        String? routNumber = customers.first['ROUTE_NUMBER']?.toString() ?? '-';
        String? customerPrice =
            customers.first['CUSTOMER_PRICE']?.toString() ?? '-';

        int? customerDsrBottles = customers.first['DSR_BOTTLES'] ?? 0;

        await carePro.setCustomerID(
          customerStatus,
          cusID,
          context,
          region.isNotEmpty ? region : '-',
          routeID.isNotEmpty ? routeID : '-',
          routNumber.isNotEmpty ? routNumber : '-',
          customerPrice.isNotEmpty ? customerPrice : '0',
          (customerDsrBottles != null ? customerDsrBottles ?? 0 : 0),
        );

        print("Customer ID set: ${activityLogPro.selectedCustomerID}");
        print("Customer ID set: ${activityLogPro.selectedCustomerRouteId}");

        carePro.fetchLast3ConsumptionHistory(activityLogPro.selectedCustomerID);
        carePro.fetchAllConsumptionHistory(activityLogPro.selectedCustomerID);
        carePro.getGreetingMessage();
        carePro.getAllProducts(region, customerPrice);
        carePro.getCoupenProducts(region);

        activityLogPro.applyInitalActivityLogs("");
        activityLogPro
            .fetchLastThreeActivityLogs(activityLogPro.selectedCustomerID);
        activityLogPro.getUserName();
        // Safely fetch pet bottles & accessories using customer's actual region
        String activeRegion = (region != '-' && region.isNotEmpty)
            ? region
            : (carePro.regionList.isNotEmpty
            ? carePro.regionList.first.regionName
            : 'Dubai');
        salesProvider.fetchPetBottlesAndAccessories(activeRegion);
        salesProvider
            .weeklyAverageConsumption(activityLogPro.selectedCustomerID);

        await customerPro
            .loadInHandProductData(activityLogPro.selectedCustomerID);
        print("Navigating to ExistingCustomer_Details");
        print(activityLogPro.selectedCustomerRegion);

        if (context.mounted) {
          Navigator.of(context).pop(); // Close loading dialog
          callNext(
            ExistingCustomer_Details(
              customer: activityLogPro.selectedCustomerID,
              region: activityLogPro.selectedCustomerRegion,
              customers: customers,
              from: "Customer Care",
            ),
            context,
          );
        }
      } else {
        print("No customers found or fetch failed");
        if (context.mounted) {
          Navigator.of(context).pop(); // Close loading dialog
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.red,
              content: Text('No customers found for the provided data.'),
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (e) {
      print("Error in handleSearchForCustomerMaster: $e");
      if (context.mounted) {
        Navigator.of(context).pop(); // Close loading dialog
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text('Error: $e'),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }
}

class SearchableRouteDropdown extends StatefulWidget {
  final String label;
  final List<String> items;
  final ValueNotifier<String?> selectedValueNotifier;
  final Function(String?) onChanged;
  final double width;
  final double height;
  final double fontSize;
  final double iconSize;

  const SearchableRouteDropdown({
    super.key,
    required this.label,
    required this.items,
    required this.selectedValueNotifier,
    required this.onChanged,
    required this.width,
    required this.height,
    required this.fontSize,
    required this.iconSize,
  });

  @override
  State<SearchableRouteDropdown> createState() =>
      _SearchableRouteDropdownState();
}

class _SearchableRouteDropdownState extends State<SearchableRouteDropdown> {
  late TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller =
        TextEditingController(text: widget.selectedValueNotifier.value ?? '');
    widget.selectedValueNotifier.addListener(_onNotifierChanged);
  }

  @override
  void didUpdateWidget(covariant SearchableRouteDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedValueNotifier != oldWidget.selectedValueNotifier) {
      oldWidget.selectedValueNotifier.removeListener(_onNotifierChanged);
      widget.selectedValueNotifier.addListener(_onNotifierChanged);
      final newValue = widget.selectedValueNotifier.value ?? '';
      if (_controller.text != newValue) {
        _controller.text = newValue;
      }
    } else {
      final newValue = widget.selectedValueNotifier.value ?? '';
      if (_controller.text != newValue) {
        _controller.text = newValue;
      }
    }
  }

  @override
  void dispose() {
    widget.selectedValueNotifier.removeListener(_onNotifierChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onNotifierChanged() {
    final newValue = widget.selectedValueNotifier.value ?? '';
    if (_controller.text != newValue) {
      setState(() {
        _controller.text = newValue;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: Colors.white,
        border: Border.all(color: const Color(0xFF9B9B9B), width: 1),
      ),
      alignment: Alignment.center,
      child: RawAutocomplete<String>(
        textEditingController: _controller,
        focusNode: _focusNode,
        optionsBuilder: (TextEditingValue textEditingValue) {
          if (textEditingValue.text.isEmpty) {
            return widget.items;
          }
          return widget.items.where((String option) {
            return option
                .toLowerCase()
                .contains(textEditingValue.text.toLowerCase());
          });
        },
        displayStringForOption: (String option) => option,
        fieldViewBuilder: (
            BuildContext context,
            TextEditingController fieldTextEditingController,
            FocusNode fieldFocusNode,
            VoidCallback onFieldSubmitted,
            ) {
          return TextField(
            controller: fieldTextEditingController,
            focusNode: fieldFocusNode,
            decoration: InputDecoration(
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              border: InputBorder.none,
              hintText: widget.label,
              hintStyle: GoogleFonts.poppins(
                color: const Color(0xFF545454),
                fontWeight: FontWeight.w500,
                fontSize: widget.fontSize,
              ),
              suffixIcon: ValueListenableBuilder<TextEditingValue>(
                valueListenable: fieldTextEditingController,
                builder: (context, value, child) {
                  return value.text.isNotEmpty
                      ? GestureDetector(
                    onTap: () {
                      fieldTextEditingController.clear();
                      widget.selectedValueNotifier.value = null;
                      widget.onChanged(null);
                    },
                    child: Icon(
                      Icons.clear,
                      size: widget.iconSize,
                      color: const Color(0xFF545454),
                    ),
                  )
                      : Icon(
                    Icons.keyboard_arrow_down,
                    size: widget.iconSize,
                    color: const Color(0xFF545454),
                  );
                },
              ),
            ),
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontWeight: FontWeight.w500,
              fontSize: widget.fontSize,
            ),
            onChanged: (val) {
              widget.selectedValueNotifier.value = val.isEmpty ? null : val;
              widget.onChanged(val.isEmpty ? null : val);
            },
          );
        },
        optionsViewBuilder: (
            BuildContext context,
            AutocompleteOnSelected<String> onSelected,
            Iterable<String> options,
            ) {
          return Align(
            alignment: Alignment.topLeft,
            child: Material(
              elevation: 4.0,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: widget.width,
                constraints: const BoxConstraints(maxHeight: 200),
                color: Colors.white,
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  itemCount: options.length,
                  itemBuilder: (BuildContext context, int index) {
                    final String option = options.elementAt(index);
                    return InkWell(
                      onTap: () => onSelected(option),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom:
                            BorderSide(color: Color(0xFFF2F2F2), width: 1),
                          ),
                        ),
                        child: Text(
                          option,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: widget.fontSize,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        },
        onSelected: (String selection) {
          _controller.text = selection;
          widget.selectedValueNotifier.value = selection;
          widget.onChanged(selection);
          _focusNode.unfocus();
        },
      ),
    );
  }
}
