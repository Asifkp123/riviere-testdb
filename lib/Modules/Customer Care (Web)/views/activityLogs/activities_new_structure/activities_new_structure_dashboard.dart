import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart' as myColors;
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../../Controllers/CustomerCareWebMainProvider.dart';
import '../../../Controllers/pendingTasksProvider.dart';
import '../../../modalClass/activityModel.dart';

///********************************///
// // Data model for pending tasks
// class PendingTask {
//   final String id;
//   final String type;
//   final String title;
//   final String assignee;
//   final String date;
//   final String time;
//   final String status;
//   final String description;
//   final Map<String, String> details;
//
//   PendingTask({
//     required this.id,
//     required this.type,
//     required this.title,
//     required this.assignee,
//     required this.date,
//     required this.time,
//     required this.status,
//     required this.description,
//     required this.details,
//   });
// }
//
// // Provider for state management
// class PendingTaskProviderss extends ChangeNotifier {
//   String _selectedCategory = 'All';
//   int _currentPage = 1;
//   int _totalPages = 10;
//   String _searchQuery = '';
//   bool _isCollapsed = false;
//
//   String get selectedCategory => _selectedCategory;
//   int get currentPage => _currentPage;
//   int get totalPages => _totalPages;
//   String get searchQuery => _searchQuery;
//   bool get isCollapsed => _isCollapsed;
//
//   int selectedTaskIndex = 0;
//
//   ValueNotifier<String> thisPage = ValueNotifier("listing");
//
//   changeThisPageValue(String page){
//     thisPage.value = page.toLowerCase();
//     if(page == 'description' ){
//       _isCollapsed = true;
//     }
//     notifyListeners();
//   }
//
//   void selectCategory(String category) {
//     thisPage.value = 'listing';
//     _selectedCategory = category;
//     _currentPage = 1;
//     notifyListeners();
//   }
//
//   void setCurrentPage(int page) {
//     _currentPage = page;
//     notifyListeners();
//   }
//
//   void setSearchQuery(String query) {
//     _searchQuery = query;
//     notifyListeners();
//   }
//
//   void toggleCollapse() {
//     _isCollapsed = !_isCollapsed;
//     notifyListeners();
//   }
//
//   List<PendingTask> get filteredTasks {
//     List<PendingTask> tasks = _demoTasks;
//
//     if (_selectedCategory != 'All') {
//       tasks = tasks.where((task) => task.type == _selectedCategory).toList();
//     }
//
//     if (_searchQuery.isNotEmpty) {
//       tasks = tasks.where((task) =>
//       task.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
//           task.assignee.toLowerCase().contains(_searchQuery.toLowerCase())
//       ).toList();
//     }
//
//     return tasks;
//   }
//
//   Map<String, int> get categoryCounts {
//     Map<String, int> counts = {};
//     for (var task in _demoTasks) {
//       counts[task.type] = (counts[task.type] ?? 0) + 1;
//     }
//     counts['All'] = _demoTasks.length;
//     return counts;
//   }
// }
//
// // Demo data
// final List<PendingTask> _demoTasks = [
//   PendingTask(
//     id: '1',
//     type: 'Phone Order',
//     title: 'Demo customer message',
//     assignee: 'Ali Khan',
//     date: '21 September 25',
//     time: '10:00 PM',
//     status: 'Pending',
//     description: 'Customer needs assistance with phone order',
//     details: {
//       'Customer ID': 'J257486',
//       'Mobile Number': '59874562',
//       'Region': 'Dubai',
//       'Route': '102',
//     },
//   ),
//   PendingTask(
//     id: '2',
//     type: 'Tickets Raised',
//     title: 'Demo customer message',
//     assignee: 'Maria Gomez',
//     date: '22 September 25',
//     time: '11:15 AM',
//     status: 'Pending',
//     description: 'Customer has raised a ticket for service issue',
//     details: {
//       'Customer ID': 'J257487',
//       'Mobile Number': '59874563',
//       'Region': 'Abu Dhabi',
//       'Route': '105',
//     },
//   ),
//   PendingTask(
//     id: '3',
//     type: 'Service Request',
//     title: 'Demo customer message',
//     assignee: 'Shabeeb',
//     date: '23 September 25',
//     time: '1:30 PM',
//     status: 'Attending',
//     description: 'Customer requesting new service connection',
//     details: {
//       'Customer ID': 'J257488',
//       'Mobile Number': '59874564',
//       'Region': 'Sharjah',
//       'Route': '108',
//     },
//   ),
//   PendingTask(
//     id: '4',
//     type: 'New Customer',
//     title: 'Demo customer message',
//     assignee: 'Shabeeb',
//     date: '24 September 25',
//     time: '3:45 PM',
//     status: 'Attending',
//     description: 'Customer needs assistance with phone order',
//     details: {
//       'Customer ID': 'J257489',
//       'Mobile Number': '59874565',
//       'Region': 'Ajman',
//       'Route': '110',
//     },
//   ),
//   PendingTask(
//     id: '5',
//     type: 'Location Shifted',
//     title: 'Demo customer message',
//     assignee: 'Asif',
//     date: '25 September 25',
//     time: '9:00 AM',
//     status: 'Attending',
//     description: 'Customer location has been shifted',
//     details: {
//       'Customer ID': 'J257490',
//       'Mobile Number': '59874566',
//       'Region': 'Ras Al Khaimah',
//       'Route': '115',
//     },
//   ),
//   PendingTask(
//     id: '6',
//     type: 'Return Product',
//     title: 'Demo customer message',
//     assignee: 'Febil',
//     date: '26 September 25',
//     time: '2:20 PM',
//     status: 'Attending',
//     description: 'Customer wants to return product',
//     details: {
//       'Customer ID': 'J257491',
//       'Mobile Number': '59874567',
//       'Region': 'Fujairah',
//       'Route': '120',
//     },
//   ),
//   PendingTask(
//     id: '7',
//     type: 'New Connection',
//     title: 'Demo customer message',
//     assignee: 'Rhman',
//     date: '27 September 25',
//     time: '12:00 PM',
//     status: 'Attending',
//     description: 'Customer requesting new connection',
//     details: {
//       'Customer ID': 'J257492',
//       'Mobile Number': '59874568',
//       'Region': 'Umm Al Quwain',
//       'Route': '125',
//     },
//   ),
//   PendingTask(
//     id: '8',
//     type: 'Other',
//     title: 'Demo customer message',
//     assignee: 'Ashik KK',
//     date: '28 September 25',
//     time: '4:50 PM',
//     status: 'Attending',
//     description: 'Other customer request',
//     details: {
//       'Customer ID': 'J257493',
//       'Mobile Number': '59874569',
//       'Region': 'Dubai',
//       'Route': '130',
//     },
//   ),
// ];

///********************************///

// Main Pending Tasks Dashboard
class ActivitiesNewStructure extends StatelessWidget {
  const   ActivitiesNewStructure({super.key});

  // @override
  // Widget build(BuildContext context) {
  //   return ChangeNotifierProvider(
  //     create: (_) => PendingTaskProvider(),
  //     child: const ActivitiesNewStructureDashboard(),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return const ActivitiesNewStructureDashboard();
  }
}

class ActivitiesNewStructureDashboard extends StatelessWidget {
  const ActivitiesNewStructureDashboard({super.key});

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
              return provider.thisPage.value == 'listing' ?
                Expanded(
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
                  : const ActivitiesCallTypeDescription();
            }
          ),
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
          color: Colors.white,
          child: Column(
            children: [
              // Header
              Container(

                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(


                ),
                child: Row(
                  children: [
                    // Back icon - fade out when collapsed
                    AnimatedOpacity(
                      duration: const Duration(milliseconds: 300),
                      opacity: 1,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        // width: provider.isCollapsed ? 0 : 20,
                        child: Icon(Icons.arrow_back, color: Colors.grey[700], size: 20),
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
                              color: Colors.grey[800],
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Collapse button
                    if(provider.thisPage.value == 'listing')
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
                              child: Image.asset('assets/menucollapse.png'),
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
                      icon: "assets/icons/phoneoRDERbLACKcOLOR.png",
                      title: 'Phone Orders',
                      count: 10,
                      isSelected: provider.selectedCategory == 'Phone Orders',
                      onTap: () => provider.selectCategory('Phone Orders'),
                    ),
                    _buildMenuItem(
                      icon: "assets/icons/ticketRaisedWhite.png",
                      title: 'Tickets Raised',
                      count: 10,
                      isSelected: provider.selectedCategory == 'Tickets Raised',
                      onTap: () => provider.selectCategory('Tickets Raised'),
                    ),
                    _buildMenuItem(
                      icon: "assets/icons/locationShiftedBlbColor.jpg",
                      title: 'Shift Location',
                      count: 10,
                      isSelected: provider.selectedCategory == 'Location Shifted',
                      onTap: () => provider.selectCategory('Location Shifted'),
                    ),
                    _buildMenuItem(
                      icon: "assets/icons/return_product_white.png",
                      title: 'Return Product',
                      count: 10,
                      isSelected: provider.selectedCategory == 'Return Product',
                      onTap: () => provider.selectCategory('Return Product'),
                    ),
                    _buildMenuItem(
                      icon: "assets/icons/serviceBlKcOLORIcons.jpg",
                      title: 'Service Request',
                      count: 10,
                      isSelected: provider.selectedCategory == 'Service Request',
                      onTap: () => provider.selectCategory('Service Request'),
                    ),
                    _buildMenuItem(
                      icon: "assets/icons/newCusBlkColor.jpg",
                      title: 'New Customer',
                      count: 10,
                      isSelected: provider.selectedCategory == 'New Customer',
                      onTap: () => provider.selectCategory('New Customer'),
                    ),
                    _buildMenuItem(
                      icon: "assets/icons/newCustomerBlkColor.png",
                      title: 'New Connection',
                      count: 10,
                      isSelected: provider.selectedCategory == 'New Connection',
                      onTap: () => provider.selectCategory('New Connection'),
                    ),
                    _buildMenuItem(
                      icon: "assets/icons/otherIconBlkColor.png",
                      title: 'Other',
                      count: 10,
                      isSelected: provider.selectedCategory == 'Other',
                      onTap: () => provider.selectCategory('Other'),
                    ),
                    // _buildMenuItem(
                    //   icon: "assets/icons/all.png",
                    //   title: 'Split Account',
                    //   count: 10,
                    //   isSelected: provider.selectedCategory == 'Split Account',
                    //   onTap: () => provider.selectCategory('Split Account'),
                    // ),
                    _buildMenuItem(
                      icon: "assets/icons/vacation_white.png",
                      title: 'On Vacation',
                      count: 10,
                      isSelected: provider.selectedCategory == 'On Vacation',
                      onTap: () => provider.selectCategory('On Vacation'),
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
    required String  icon,
    required String title,
    required int count,
    bool isSelected = false,
    required VoidCallback onTap,
  }) {
    return Consumer<CustomerCareWebMainProvider>(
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
                // Icon (always visible)
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: provider.isCollapsed  ? 20 : 0),
                  child: Image.asset(
                    icon,
                    width: 20,
                    height: 20,
                    color: isSelected ? Colors.white : Colors.grey[600],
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
                          color: isSelected ? Colors.white : Colors.grey[800],
                          fontSize: 13,
                          fontWeight: isSelected ? FontWeight.w400 : FontWeight.normal,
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
    return Consumer3<PendingTasksProvider,CustomerCareWebMainProvider,MainProvider>(
      builder: (context,care2,val4,mProvider,child) {
        return Container(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          child: Row(
            children: [
              // Search bar
              Expanded(
                child:

                Container(
                  // width: width / 6.99,
                  width: width / 7.4,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: const Color(0xfff9B9B9B)),                                      // boxShadow: [
                    //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                    //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                    // ],
                  ),
                  child: TextFormField(
                    // controller: provider.pendingSearchController,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search, color: Colors.grey, size: width / 70),
                      hintText: "Search Customer Name, ID",
                      hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                    ),
                  ),
                ),


              ),
              const SizedBox(width: 10),

              Consumer<PendingTasksProvider>(
                  builder: (context,pendPro,child) {
                    return Row(
                      children: [

                        GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text(" Date ",style:
                                TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,

                                  color: Colors.black,
                                )

                                ),
                                content: SizedBox(
                                  height: 300,
                                  width: 300,
                                  child: SfDateRangePicker(

                                    // maxDate: mProvider.selectedCategoryNotifier.value == "Assigned to Call Center" && mProvider.selectedSecondNotifier.value=="New Customer"?DateTime.now():DateTime(2100),
                                    selectionMode: DateRangePickerSelectionMode.range,
                                    onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                                      if (args.value is PickerDateRange) {
                                        pendPro.setActivityAllDate(args);
                                      }
                                    },
                                    initialSelectedRange: PickerDateRange(pendPro.fromDate, pendPro.toDate),
                                    maxDate: DateTime.now(),
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text("OK"),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      pendPro.setActivityAllDateClear();
                                    },
                                    child: const Text("Clear"),
                                  ),
                                ],
                              ),
                            );
                          },
                          child: Container(
                            height: 40,
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            decoration: BoxDecoration(
                              border: Border.all(color: const Color(0xfff9B9B9B)),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.calendar_month, size: 16, color: Colors.black),
                                const SizedBox(width: 5),
                                Text(
                                  pendPro.fromDate != null && pendPro.toDate != null
                                      ? "${pendPro.fromDate!.day}/${pendPro.fromDate!.month}/${pendPro.fromDate!.year} - ${pendPro.toDate!.day}/${pendPro.toDate!.month}/${pendPro.toDate!.year}"
                                      : " Date ",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: pendPro.fromDate != null && pendPro.toDate != null ? Colors.black : myColors.grey9B9B,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Row (
                          children: [

                            // sizedBoxWT5,
                            Consumer<PendingTasksProvider>(
                              builder: (context, value100, child) {
                                return buildDropdownField(
                                    'Region',
                                    value100.regionModelList.map((e) => e.regionName).toList(),
                                    value100.selectedPendingTaskRegion,
                                        (value) {
                                      value100.selectedPendingTaskRegion.value = value;
                                      value100.fetchRoutesByRegion(value!);
                                      // print("Selected status: $value");
                                    },
                                    120,
                                    40,
                                    baseFontSize,
                                    20//baseIconSize,
                                );
                              },
                            ),
                            // sizedBoxWT5,

                            const SizedBox(width: 10),
                            Consumer<PendingTasksProvider>(
                              builder: (context, value123, child) {
                                return buildDropdownField(
                                    'Route',
                                    value123.routeList,
                                    value123.selectedPendingTaskRoute,
                                        (value) {
                                      value123.setSelectedRoute(value); // Use the provider method to update the value
                                      // print("Selected status: $value");
                                    },
                                    120,
                                    40,
                                    baseFontSize,
                                    20//baseIconSize,

                                );
                              },
                            ),


                            Consumer3<PendingTasksProvider,CustomerCareWebMainProvider,MainProvider>(
                                builder: (context,care2,val4,mProvider,child) {
                                  print( mProvider.selectedCategoryNotifier.value);
                                  print(" mProvider.selectedCategoryNotifier.value");
                                  return
                                    mProvider.selectedCategoryNotifier.value == "Assigned to Call Center" &&
                                        mProvider.selectedSecondNotifier.value == "Phone Orders" ?
                                    Row(
                                      children: [
                                        const SizedBox(width: 10),
                                        buildProductDropdownField(
                                          'Products',
                                          val4.allProductNames, // List of categories
                                          val4.selectedProductName, // ValueNotifier for selected category
                                              (value) {
                                            // val4.selectedProductName.value = value; // Update selected category
                                            val4.selectedProductName.value = value; // Update selected category
                                          },
                                          110, // Width
                                          40, // Height
                                          baseFontSize, // Font size
                                          16, // Icon size
                                        ),
                                      ],
                                    ):const SizedBox();
                                }
                            )

                          ],
                        ),

                      ],
                    );
                  }
              ),
              const SizedBox(width: 16),

              Row(
                children: [
                  // sizedBoxWT5,
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: () {
                      care2.fetchInitalPendingTasks( care2.selectedCallTypeNotifier.value! ,context);
                    },
                    child: Container(
                      width: 100,
                      height: 40,
                      decoration: BoxDecoration(
                        color: care2.isPendingTskFilterActive?myColors.blue3F9D:myColors.clr818181,
                        borderRadius: BorderRadius.circular(28),
                        // boxShadow: [
                        //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                        //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                        // ],
                      ),
                      child:  Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Icon(Icons.search, color: whiteFFFF,size: 15, ),
                          // sizedBoxWT5,
                          Text_Widget(text: "Apply", fontSize: 14, fontweight: wt500, color: Colors.white),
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
                        shape: const CircleBorder()
                    ),
                    onPressed: () {
                      try {
                        care2.resetAndFetchPendingTaskProvider( care2.selectedCallTypeNotifier.value!,context);
                      } catch (e, stack) {
                        print('Error in resetPendingFilters: $e\n$stack');
                      }
                    },
                    child: Container(
                      width:40,
                      height: height / 17,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: myColors.blue3F9D,
                        // boxShadow: [
                        //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                        //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                        // ],
                      ),
                      child: const Icon(Icons.replay, color: myColors.whiteFFFF, size: 20),
                    ),
                  ),
                ],
              ),




              // Filter buttons

              const SizedBox(width: 16),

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
            style: GoogleFonts.poppins(
                color: Colors.grey[700], fontSize: 12),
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

    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          height: height/16.5,
          width: width/6,
          decoration: BoxDecoration(
              color: myColors.blueF3FF,
              borderRadius: BorderRadius.circular(8)
          ),
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: Row(mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(child: Text_Widget(text: "Total Tickets Raised", fontSize: width/100,fontweight: FontWeight.w500,)),
                sizedBoxWT30,
                // Text_Widget(text: val.ticketRaisedCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                Text_Widget(text:"7", fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
              ],
            ),
          ),
        ),
        sizedBoxWT5,
        Container(
          height: height/16.5,
          width: width/5,
          decoration: BoxDecoration(
              color: blueF3FF,
              borderRadius: BorderRadius.circular(8)
          ),
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: Row(mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(child: Text_Widget(text: "Completed", fontSize: width/100,fontweight: FontWeight.w500,)),
                sizedBoxWT30,
                // Text_Widget(text: val.ticketRaised_ResolvedCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                Text_Widget(text:"6", fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
              ],
            ),
          ),
        ),
        sizedBoxWT5,
        Container(
          height: height/16.5,
          width: width/6,
          decoration: BoxDecoration(
              color: blueF3FF,
              borderRadius: BorderRadius.circular(8)
          ),
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: Row(mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(child: Text_Widget(text: "Attending", fontSize: width/100,fontweight: FontWeight.w500,)),
                sizedBoxWT30,
                // Text_Widget(text: val.ticketRaised_AttendingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                Text_Widget(text: "5", fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
              ],
            ),
          ),
        ),
        sizedBoxWT5,
        Container(
          height: height/16.5,
          width: width/6,
          decoration: BoxDecoration(
              color: blueF3FF,
              borderRadius: BorderRadius.circular(8)
          ),
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: Row(mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(child: Text_Widget(text: "Pending", fontSize: width/100,fontweight: FontWeight.w500,)),
                sizedBoxWT30,
                // Text_Widget(text:  pendingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                Text_Widget(text:

                "2",

                  fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
              ],
            ),
          ),
        ),
        sizedBoxWT5,
        InkWell(
          onTap: () {
            print("dowmloadddd..");
            // val.exportActivityReportToExcel("TICKET",context);
          },
          child: Container(
            height: height/16.5,
            width: width/10,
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
                Image.asset("assets/images/excel icon.png",scale:4.5,                  color: Color(0xff238D3E),
                ),
                sizedBoxWT5,
                Text_Widget(
                  text: "Download",
                  fontSize: width/108,
                  fontweight: wt500,
                  color: Color(0xff238D3E),
                ),
              ],
            ),
          ),
        ),
      ],
            ),
    );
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

        return Column(
          children: [
            // List
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final task = tasks[index];
                  return InkWell(
                    onTap: (){
                      provider.changeThisPageValue('description');
                    },
                      child: TaskListItem(task: task));
                },
              ),
            ),
            // Pagination
            const PaginationWidget(),
          ],
        );
      },
    );
  }
}

// Task List Item
class TaskListItem extends StatelessWidget {
  final ActivityModel task;
  // final PendingTask task;

  const TaskListItem({super.key, required this.task});

  String getActivityType(String type){
    String activityType = '';
    switch(type){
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

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildTaskIcon(getActivityType(task.callType)),

          // Icon and Serial

          const SizedBox(width: 16),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.customerMessage,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),

                Row(
                  children: [
                    Text(
                      '#${task.sl} ${getActivityType(task.callType)}',
                      style: GoogleFonts.poppins(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                    // const SizedBox(height: 8),
                    const SizedBox(width: 16),

                    Icon(Icons.person, size: 14, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      task.assignedTo,
                      style: GoogleFonts.poppins(

                          color: Colors.grey[600], fontSize: 12),
                    ),
                    const SizedBox(width: 16),
                    Icon(Icons.calendar_today, size: 14, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      task.date,
                      style: GoogleFonts.poppins(
                          color: Colors.grey[600], fontSize: 12),
                    ),
                    const SizedBox(width: 16),
                    Icon(Icons.access_time, size: 14, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      task.time,
                      style: GoogleFonts.poppins(
                          color: Colors.grey[600], fontSize: 12),
                    ),
                    const SizedBox(width: 4),
                    const Spacer(),
                    _buildStatusButton(task ),
                    const SizedBox(width: 20),
                  ],
                ),
              ],
            ),
          ),
          // Status and Edit Button

        ],
      ),
    );
  }

  Widget _buildTaskIcon(String type) {
    IconData icon;
    Color color;

    switch (type) {
      case 'Phone Orders':
        icon = Icons.shopping_cart;
        color = Colors.blue[700]!;
        break;
      case 'Tickets Raised':
        icon = Icons.shield_outlined;
        color = Colors.orange[700]!;
        break;
      case 'Service Request':
        icon = Icons.settings_outlined;
        color = Colors.orange[700]!;
        break;
      case 'New Customer':
        icon = Icons.person_add_alt_1;
        color = Colors.blue[700]!;
        break;
      case 'Location Shifted':
        icon = Icons.swap_horiz;
        color = Colors.green[700]!;
        break;
      case 'Return Product':
        icon = Icons.inventory_2_outlined;
        color = Colors.green[700]!;
        break;
      case 'New Connection':
        icon = Icons.people_outline;
        color = Colors.purple[700]!;
        break;
      case 'Other':
        icon = Icons.more_horiz;
        color = Colors.grey[700]!;
        break;
      default:
        icon = Icons.help;
        color = Colors.grey[700]!;
    }

    return Container(
      width: 51,
      height: 51,
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        shape: BoxShape.circle ,
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }

  Widget _buildStatusButton(ActivityModel task) {
    Color backgroundColor;
    Color textColor;
    IconData icon;
    String status = "";
print("task.vacationStatus... ${task.vacationStatus}");
    switch (getActivityType(task.callType)) {
      case 'Phone Orders':
        status = task.phoneOrderDeliveryStatus;
        break;
      case 'Tickets Raised':
        status = task.customerStatus;
        break;
      case 'Service Request':
        status = task.customerStatus;
        break;
      case 'New Customer':
        status = task.customerStatus;
        break;
      case 'Location Shifted':
        status = task.shiftedStatus;
        break;
      case 'Return Product':
        status = task.returnStatus;
        break;
      case 'New Connection':
        status = task.customerStatus;
        break;
      case 'Other':
        status = task.customerStatus;
        break;
      case 'On Vacation':
        status = task.vacationStatus;
        break;
      default:
        status = task.customerStatus;
    }

    switch (status) {
      case 'PENDING':
        backgroundColor = Color(0xffFFF5CC);
        textColor = Color(0xffE5B800);
        icon = Icons.warning;
        break;
      case 'Pending':
        backgroundColor = Color(0xffFFF5CC);
        textColor = Color(0xffE5B800);
        icon = Icons.warning;
        break;
      case 'Attending':
        backgroundColor = Colors.purple[100]!;
        textColor = Colors.purple[800]!;
        icon = Icons.person;
        break;
      case 'Completed':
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
              color: textColor,
              shape: BoxShape.circle,
            ),
            child: Icon(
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
          const SizedBox(width: 4),
          Icon(
            Icons.keyboard_arrow_down,
            size: 14,
            color: textColor,
          ),
        ],
      ),
    );
  }

  Widget _buildEditButton(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.blue[600],
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.edit,
            size: 14,
            color: Colors.white,
          ),
          const SizedBox(width: 4),
          Text(
            'Edit',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// Pagination Widget
class PaginationWidget extends StatelessWidget {
  const PaginationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: provider.currentPage > 1
                    ? () => provider.setCurrentPage(provider.currentPage - 1)
                    : null,
                icon: const Icon(Icons.chevron_left),
              ),
              const SizedBox(width: 8),
              _buildPageNumber(1, provider.currentPage, provider),
              const SizedBox(width: 4),
              _buildPageNumber(2, provider.currentPage, provider),
              const SizedBox(width: 4),
              _buildPageNumber(3, provider.currentPage, provider),
              const SizedBox(width: 4),
              const Text('...'),
              const SizedBox(width: 4),
              _buildPageNumber(9, provider.currentPage, provider),
              const SizedBox(width: 4),
              _buildPageNumber(10, provider.currentPage, provider),
              const SizedBox(width: 8),
              IconButton(
                onPressed: provider.currentPage < provider.totalPages
                    ? () => provider.setCurrentPage(provider.currentPage + 1)
                    : null,
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPageNumber(int page, int currentPage, CustomerCareWebMainProvider provider) {
    final isSelected = page == currentPage;
    return InkWell(
      onTap: () => provider.setCurrentPage(page),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue[600] : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Center(
          child: Text(
            page.toString(),
            style: GoogleFonts.poppins(
              color: isSelected ? Colors.white : Colors.black,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}

//description widget
class ActivitiesCallTypeDescription extends StatelessWidget {

  const ActivitiesCallTypeDescription({
    super.key,

  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: screenWidth/1.08,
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
                  builder: (context1,val,child) {
                    return ListView.builder(
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        // final task = val.pendingTaskList[index];
                        final isSelected = index == val.selectedTaskIndex;

                        return Container(
                          height: 140,
                          decoration: BoxDecoration(
                              color: isSelected?stockblue:clFFFFFF,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: isSelected?blue008E:clFFFFFF)
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
                          margin: const EdgeInsets.only(bottom: 10,),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Demo customer message customer message cuss",overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.poppins(
                                  color:Colors.black,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15,

                                ),),
                              const SizedBox(height: 15),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text("#1",
                                              style: GoogleFonts.poppins(
                                                color:black5454,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 13,
                                              ),),
                                            const SizedBox(width: 30),
                                            Text("Phone Order",
                                              style: GoogleFonts.poppins(
                                                color:black5454,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 13,
                                              ),),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            const Icon(Icons.calendar_month, color: black5454,size: 14,),
                                            Text("22 September 25 ",
                                              style: GoogleFonts.poppins(
                                                color:black5454,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 13,
                                              ),),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 50,),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(Icons.person_outline,color: black5454,size: 14,),
                                          Text("Maria Gomez",
                                            style: GoogleFonts.poppins(
                                              color:black5454,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 13,
                                            ),),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          const Icon(Icons.access_time_rounded,color: black5454,size: 14,),
                                          Text("10:00 PM",
                                            style: GoogleFonts.poppins(
                                              color:black5454,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 13,
                                            ),),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              )
                            ],
                          ),
                        );
                      },
                    );
                  }
              ),
            ),
            const SizedBox(width: 12,),
            /// RIGHT PANEL - Task details
            Expanded(
              flex: 3,
              child: Consumer<CustomerCareWebMainProvider>(
                  builder: (context11,val,child) {
                    return Container(
                      color: clFFFFFF,
                      padding: const EdgeInsets.only(top: 10, left:12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Customer Message Section
                          _buildCustomerMessageCard(),
                          const SizedBox(height: 10),



                          // Phone Order Details Section
                          _buildPhoneOrderDetailsCard(),
                          const SizedBox(height: 16),

                          // Customer Details Section
                          _buildCustomerDetailsCard(),
                        ],
                      ),
                    );
                    // return val.selectedTaskIndex >= 0 && val.selectedTaskIndex < val.pendingTaskList.length
                    //     ? _buildDetailsCard(val.pendingTaskList[val.selectedTaskIndex])
                    //     : const Center(
                    //   child: Text(
                    //     "Select a task to view details",
                    //     style: TextStyle(color: Colors.grey),
                    //   ),
                    // );
                  }
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerMessageCard() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey, width: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.shopping_cart,
                  color: Colors.blue[600],
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Customer Message',
                    style: GoogleFonts.poppins(
                      color:black5454,
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Demo customer message',
                    style: GoogleFonts.poppins(
                      color:black1111,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildPhoneOrderDetailsCard() {
    return Container(
      padding: EdgeInsets.only(bottom: 15),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey, width: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Phone order Details',
            style: GoogleFonts.poppins(
              color:black1111,
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),

          // Table Header
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric( horizontal: 15),
                  decoration: const BoxDecoration(
                    border: Border(
                      right: BorderSide(color: Colors.grey, width: 0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Products',
                            style: GoogleFonts.poppins(
                              color:black5454,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            'Quantity',
                            style: GoogleFonts.poppins(
                              color:black5454,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          // Expanded(
                          //   flex: 2,
                          //   child: Text(
                          //     'Delivery Date',
                          //     style: TextStyle(fontWeight: FontWeight.w600),
                          //     textAlign: TextAlign.center,
                          //   ),
                          // ),
                          // Expanded(
                          //   flex: 2,
                          //   child: Text(
                          //     'Payment Type',
                          //     style: TextStyle(fontWeight: FontWeight.w600),
                          //     textAlign: TextAlign.center,
                          //   ),
                          // ),
                        ],
                      ),
                      _buildOrderRow('Five Gallon Bottle', '2'),
                      _buildOrderRow('220 ml (1 Carton)', '1'),
                      _buildOrderRow('330 ml (1 Carton)', '1'),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),

                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children :[
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildDetailItem('Delivery Date', '24 December 2025'),
                              SizedBox(height: 30,),
                              _buildDetailItem('Urgent Order', 'No'),
                            ],
                          ),
                          Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children:[
                                _buildDetailItem('Payment Type', 'Cash'),
                                SizedBox(height: 30,),
                                _buildDetailItem('Added Agent', 'Rashid Ali'),
                              ]
                          )
                        ]
                    )

                ),
              )
            ],
          ),

          // Table Rows

        ],
      ),
    );
  }

  Widget _buildOrderRow(String product, String quantity,) {
    return Container(
      padding: const EdgeInsets.only(top: 12, bottom : 12, right: 25),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            product,
            style: GoogleFonts.poppins(
              color:black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
          Text(
            quantity,
            style: GoogleFonts.poppins(
              color:black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),

        ],
      ),
    );
  }

  Widget _buildCustomerDetailsCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer Details',
          style: GoogleFonts.poppins(
            color:black1111,
            fontWeight: FontWeight.w400,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 16),

        // First Row
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', 'Dubai')),
            Expanded(child: _buildDetailItem('Route', '102')),
            Expanded(child: _buildDetailItem('Location', 'Demo Location')),
            Expanded(child: _buildDetailItem('Customer Type', 'Residence')),
            Expanded(child: _buildDetailItem('Customer Name', 'Ali Khan')),
          ],
        ),
        const SizedBox(height: 16),

        // Second Row
        Row(
          children: [
            Expanded(child: _buildDetailItem('Customer ID', 'J257486')),
            Expanded(child: _buildDetailItem('Mobile Number', '59874562')),
            Expanded(child: _buildDetailItem('Service Day', 'Monday')),
            Expanded(child: _buildDetailItem('DSR Bottles', '5')),
            Expanded(child: _buildDetailItem('Building Name', 'Ak Residence')),
          ],
        ),
        const SizedBox(height: 16),

        // Third Row
        Row(
          children: [
            Expanded(child: _buildDetailItem('Floor Number', '2')),
            Expanded(child: _buildDetailItem('Room Number', '204')),
            const Expanded(child: SizedBox()), // Empty space
            const Expanded(child: SizedBox()), // Empty space
            const Expanded(child: SizedBox()), // Empty space
          ],
        ),
      ],
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              color:black5454,
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.poppins(
              color:black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
