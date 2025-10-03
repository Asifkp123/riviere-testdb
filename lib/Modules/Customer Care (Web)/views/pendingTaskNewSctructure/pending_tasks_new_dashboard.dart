import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/myColors.dart' as myColors;
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../../Widgets/showDialogs/raise_a_ticket.dart';
import '../../Widgets/showDialogs/ShiftCustomer_showDialogue.dart';
import '../../Widgets/showDialogs/returnProduct_showDialog.dart';
import '../../Widgets/serviceRequestForCustomerCare.dart';
import '../../modalClass/activityModel.dart';
import '../PendingTasksForCustomerCare/editPendingTasks.dart';
import '../PendingTasksForCustomerCare/loadMoreForPendingTask.dart';
import '../PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';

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

// Provider for state management
class PendingTaskProvider extends ChangeNotifier {
  String _selectedCategory = 'All';
  int _currentPage = 1;
  int _totalPages = 10;
  String _searchQuery = '';
  bool _isCollapsed = false;

  String get selectedCategory => _selectedCategory;
  int get currentPage => _currentPage;
  int get totalPages => _totalPages;
  String get searchQuery => _searchQuery;
  bool get isCollapsed => _isCollapsed;

  int selectedTaskIndex = 0;

  ValueNotifier<String> thisPage = ValueNotifier("listing");

  // Tab options with fetch actions
  final List<Map<String, dynamic>> tabOptions = [
    {
      'label': 'Tickets Raised',
      'Image': 'assets/icons/ticketRaiseBlackColor.png',
      'tab': 'TICKET',
      'action': (CustomerCareWebMainProvider carePro, PendingTasksProvider pendingPro, BuildContext context) {
        carePro.fetchActivityRegions();
        carePro.fetchTicketCounts();
        pendingPro.fetchInitalPendingTasks("TICKET", context);
      },
    },
    {
      'label': 'Phone Orders',
      'Image': 'assets/icons/phoneoRDERbLACKcOLOR.png',
      'tab': 'PHONEORDER',
      'action': (CustomerCareWebMainProvider carePro, PendingTasksProvider pendingPro, BuildContext context) {
        // carePro.fetchActivityRegions();
        pendingPro.fetchInitalPendingTasks("PHONEORDER", context);
      },
    },
    {
      'label': 'Location Shifted',
      'Image': 'assets/icons/locationShiftedBlbColor.jpg',
      'tab': 'SHIFT_LOCATION',
      'action': (CustomerCareWebMainProvider carePro, PendingTasksProvider pendingPro, BuildContext context) {
        carePro.fetchActivityRegions();
        pendingPro.fetchInitalPendingTasks("SHIFT_LOCATION", context);
      },
    },
    {
      'label': 'Other',
      'Image': 'assets/icons/otherIconBlkColor.png',
      'tab': 'OTHERCALL',
      'action': (CustomerCareWebMainProvider carePro, PendingTasksProvider pendingPro, BuildContext context) {
        carePro.fetchActivityRegions();
        pendingPro.fetchInitalPendingTasks("OTHERCALL", context);
      },
    },
    {
      'label': 'New Customer',
      'Image': 'assets/icons/newCusBlkColor.jpg',
      'tab': 'NEW CUSTOMER',
      'action': (CustomerCareWebMainProvider carePro, PendingTasksProvider pendingPro, BuildContext context) {
        carePro.fetchActivityRegions();
        carePro.fetchAllActivitiesNewCustomerCount();
        pendingPro.fetchInitalPendingTasks("NEW CUSTOMER", context);
      },
    },
    {
      'label': 'Return Product',
      'Image': 'assets/icons/newCusBlkColor.jpg',
      'tab': 'PRODUCT RETURN',
      'action': (CustomerCareWebMainProvider carePro, PendingTasksProvider pendingPro, BuildContext context) {
        carePro.fetchActivityRegions();
        pendingPro.fetchInitalPendingTasks("PRODUCT RETURN", context);
      },
    },
    {
      'label': 'Service Request',
      'Image':'assets/icons/serviceBlKcOLORIcons.jpg',
      'tab': 'SERVICE_REQUEST',
      'action': (CustomerCareWebMainProvider carePro, PendingTasksProvider pendingPro, BuildContext context) {
        carePro.fetchActivityRegions();
        carePro.fetchAllActivitiesServiceRequestCount();
        pendingPro.fetchInitalPendingTasks("SERVICE_REQUEST", context);
      },
    },
    {
      'label': 'New Connection',
      'Image': 'assets/icons/newCustomerBlkColor.png',
      'tab': 'NEW_CONNECTION',
      'action': (CustomerCareWebMainProvider carePro, PendingTasksProvider pendingPro, BuildContext context) {
        carePro.fetchActivityRegions();
        pendingPro.fetchInitalPendingTasks("NEW_CONNECTION", context);
      },
    },
  ];

  changeThisPageValue(String page){
    thisPage.value = page.toLowerCase();
    if(page == 'description' ){
      _isCollapsed = true;
    }
    // Remove notifyListeners() since we're using ValueNotifier
    // The ValueNotifier will automatically notify its listeners
  }

  void selectCategory(String category, BuildContext context) {
    thisPage.value = 'listing';
    _selectedCategory = category;
    _currentPage = 1;

    // Execute fetch action for the selected category
    executeFetchAction(category, context);

    // Only notify listeners for ChangeNotifier properties, not ValueNotifier
    notifyListeners();
  }

  void setCurrentPage(int page) {
    _currentPage = page;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void toggleCollapse() {
    _isCollapsed = !_isCollapsed;
    notifyListeners();
  }

  void selectTask(int index) {
    // Validate index before setting
    if (index >= 0) {
      selectedTaskIndex = index;
      notifyListeners();
    }
  }

  // Helper method to safely get string values with fallbacks
  String getSafeString(String? value, String fallback) {
    return (value?.isNotEmpty == true) ? value! : fallback;
  }

  // Method to execute fetch actions for a specific category
  Future<void> executeFetchAction(String category, BuildContext context) async {
    try {
      // Debug: Print the category being processed
      print('executeFetchAction called with category: "$category"');
      
      // Get the providers
      final carePro = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      final pendingPro = Provider.of<PendingTasksProvider>(context, listen: false);
      
      // Handle special cases
      if (category == 'All' || category.trim() == 'All') {
        // For "All", fetch all pending tasks without filtering by call type
        print('Processing All category - fetching all tasks');
        pendingPro.selectedCallTypeNotifier.value = 'ALL';
        print('Set selectedCallTypeNotifier to: ${pendingPro.selectedCallTypeNotifier.value}');
        await pendingPro.fetchInitalPendingTasks("ALL", context);
        print('Fetch action executed for All categories');
        return;
      }
      
      if (category == 'Call Back') {
        pendingPro.selectedCallTypeNotifier.value = 'CALL_BACK';
        await pendingPro.fetchInitalPendingTasks("CALL_BACK", context);
        print('Fetch action executed for Call Back');
        return;
      }
      
      if (category == 'Cancelled Orders') {
        pendingPro.selectedCallTypeNotifier.value = 'Cancelled';
        await pendingPro.fetchInitalPendingTasks("Cancelled", context);
        print('Fetch action executed for Cancelled Orders');
        return;
      }
      
      if (category == 'Rescheduled Orders') {
        pendingPro.selectedCallTypeNotifier.value = 'Rescheduled';
        await pendingPro.fetchInitalPendingTasks("Rescheduled", context);
        print('Fetch action executed for Rescheduled Orders');
        return;
      }
      
      if (category == 'Assigned to Call Centre') {
        // This is handled by the sub-menu items
        print('Assigned to Call Centre selected - sub-menu will handle specific actions');
        return;
      }
      
      // Find the tab option for the selected category
      final tabOption = tabOptions.firstWhere(
        (option) => option['label'] == category,
        orElse: () => {},
      );

      if (tabOption.isNotEmpty && tabOption['action'] != null) {
        // Set the call type based on the tab
        final tab = tabOption['tab'] as String;
        pendingPro.selectedCallTypeNotifier.value = tab;
        
        // Execute the fetch action
        final action = tabOption['action'] as Function;
        await action(carePro, pendingPro, context);
        
        print('Fetch action executed for category: $category');
      } else {
        print('No fetch action found for category: $category');
      }
    } catch (e, stackTrace) {
      print('Error executing fetch action for $category: $e');
      print('Stack trace: $stackTrace');
      
      // Show error to user if context is still mounted
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading $category tasks: ${e.toString()}'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }




  // Method to get icon asset path for call types
  String getIconForCallType(String callType) {
    switch (callType.toUpperCase()) {
      case 'TICKET':
        return 'assets/icons/ticketRaiseBlackColor.png';
      case 'PHONEORDER':
        return 'assets/icons/phoneoRDERbLACKcOLOR.png';
      case 'SHIFT_LOCATION':
        return 'assets/icons/locationShiftedBlbColor.jpg';
      case 'OTHERCALL':
        return 'assets/icons/otherIconBlkColor.png';
      case 'NEW CUSTOMER':
        return 'assets/icons/newCusBlkColor.jpg';
      case 'PRODUCT RETURN':
        return 'assets/icons/return_product_img.png';
      case 'SERVICE_REQUEST':
        return 'assets/icons/serviceBlKcOLORIcons.jpg';
      case 'NEW_CONNECTION':
        return 'assets/icons/newCustomerBlkColor.png';
      case 'CALL_BACK':
        return 'assets/icons/call.png';
      case 'CANCELLED':
        return 'assets/icons/canceldsricon.png';
      case 'RESCHEDULED':
        return 'assets/icons/reschedule.png';
      default:
        return 'assets/icons/otherIconBlkColor.png';
    }
  }

  // Method to get color for call types
  Color getColorForCallType(String callType) {
    switch (callType.toUpperCase()) {
      case 'TICKET':
        return Colors.orange[600]!;
      case 'PHONEORDER':
        return Colors.blue[600]!;
      case 'SHIFT_LOCATION':
        return Colors.green[600]!;
      case 'OTHERCALL':
        return Colors.grey[600]!;
      case 'NEW CUSTOMER':
        return Colors.blue[600]!;
      case 'PRODUCT RETURN':
        return Colors.green[600]!;
      case 'SERVICE_REQUEST':
        return Colors.orange[600]!;
      case 'NEW_CONNECTION':
        return Colors.purple[600]!;
      case 'CALL_BACK':
        return Colors.indigo[600]!;
      case 'CANCELLED':
        return Colors.red[600]!;
      case 'RESCHEDULED':
        return Colors.amber[600]!;
      default:
        return Colors.grey[600]!;
    }
  }

  // Method to get display friendly call type text
  String _getDisplayCallType(String callType) {
    switch (callType.toUpperCase()) {
      case 'TICKET':
        return 'Tickets Raised';
      case 'PHONEORDER':
        return 'Phone Order';
      case 'SHIFT_LOCATION':
        return 'Location Shifted';
      case 'OTHERCALL':
        return 'Other';
      case 'NEW CUSTOMER':
        return 'New Customer';
      case 'PRODUCT RETURN':
        return 'Return Product';
      case 'SERVICE_REQUEST':
        return 'Service Request';
      case 'NEW_CONNECTION':
        return 'New Connection';
      case 'CALL_BACK':
        return 'Call Back';
      case 'CANCELLED':
        return 'Cancelled Orders';
      case 'RESCHEDULED':
        return 'Rescheduled Orders';
      default:
        return callType;
    }
  }

  // Build assignee chip
  Widget _buildAssigneeChip(String assignee) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue[200]!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.account_circle, size: 14, color: Colors.blue[600]),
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

  // Build status chip
  Widget _buildStatusChip(String status) {
    Color backgroundColor;
    Color textColor;
    Color borderColor;
    IconData icon;

    switch (status.toLowerCase()) {
      case 'pending':
        backgroundColor = Colors.orange[50]!;
        textColor = Colors.orange[700]!;
        borderColor = Colors.orange[200]!;
        icon = Icons.pending;
        break;
      case 'attending':
        backgroundColor = Colors.purple[50]!;
        textColor = Colors.purple[700]!;
        borderColor = Colors.purple[200]!;
        icon = Icons.person;
        break;
      case 'completed':
        backgroundColor = Colors.green[50]!;
        textColor = Colors.green[700]!;
        borderColor = Colors.green[200]!;
        icon = Icons.check_circle;
        break;
      default:
        backgroundColor = Colors.grey[50]!;
        textColor = Colors.grey[700]!;
        borderColor = Colors.grey[200]!;
        icon = Icons.info;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: textColor),
          const SizedBox(width: 4),
          Text(
            status,
            style: GoogleFonts.poppins(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 4),
          Icon(Icons.keyboard_arrow_down, size: 14, color: textColor),
        ],
      ),
    );
  }

  // Build edit button with activity parameter for different call type flows
  Widget _buildEditButton(ActivityModel activity, BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider1, child) {
        // Determine button color based on customer status (for new connection)
        Color buttonColor = Colors.blue[600]!;
        Color textColor = Colors.white;
        
        if (activity.callType == "NEW_CONNECTION") {
          buttonColor = activity.customerStatus.trim().toLowerCase() == "resolved" 
              ? const Color(0xFFFC7C7C) // webFC7 equivalent
              : const Color(0xFFBCBCBC); // webBC8 equivalent
          textColor = Colors.black;
        }
        
        return Consumer<CustomerCareWebMainProvider>(
          builder: (context,value10,child) {
            return InkWell(
              onTap: () async {
                // _handleEditFlow(activity, context, value10);
                print('Handling edit flow for call type: ${activity.callType}');

                switch (activity.callType.toUpperCase()) {
                  // case 'TICKET':
                  //   _handleTicketEdit(activity, context, value10);
                  //   break;
                   default:
                     _handleEditFlow(activity, context, value10);
                 }
              },

                child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                color: buttonColor,
                borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                Icon(Icons.edit, size: 14, color: textColor),
                const SizedBox(width: 4),
                Text(
                'Edit',
                style: GoogleFonts.poppins(
                color: textColor,
                fontSize: 12,
                fontWeight: FontWeight.w500,
                ),
                ),
                ],
                ),
                )
            );
          }
        );
      },
    );
  }

  // Handle different edit flows based on call type
  void _handleEditFlow(ActivityModel activity, BuildContext context, CustomerCareWebMainProvider provider) {
    print('Handling edit flow for call type: ${activity.callType}');

    switch (activity.callType.toUpperCase()) {
      case 'TICKET':
        _handleTicketEdit(activity, context, provider);
        break;
      case 'PHONEORDER':
        _handlePhoneOrderEdit(activity, context, provider);
        break;
      case 'SHIFT_LOCATION':
        _handleLocationShiftEdit(activity, context, provider);
        break;
      case 'SERVICE_REQUEST':
        _handleServiceRequestEdit(activity, context, provider);
        break;
      case 'NEW CUSTOMER':
        _handleNewCustomerEdit(activity, context, provider);
        break;
      case 'PRODUCT RETURN':
        _handleProductReturnEdit(activity, context, provider);
        break;
      case 'NEW_CONNECTION':
        _handleNewConnectionEdit(activity, context, provider);
        break;
      case 'OTHERCALL':
        _handleOtherCallEdit(activity, context, provider);
        break;
      case 'CALL_BACK':
        _handleCallBackEdit(activity, context, provider);
        break;
      default:
        _showDefaultEditDialog(activity, context);
    }
  }

  // TICKET edit flow - using raise_a_ticket dialog
  void _handleTicketEdit(ActivityModel activity, BuildContext context, CustomerCareWebMainProvider provider) {
    provider.initializeTicketData(
      mainIssue: activity.mainIssue,
      subIssue: activity.subIssue,
      subDetailsIssue: activity.subDetailIssue,
      briefComplaint: activity.complaintBrief,
      customerMessage: activity.customerMessage,
      assignedTo: activity.assignedTo,
      photo: activity.photo,
    );

    showDialog(
      context: context,
      builder: (context) {
        return raise_a_ticket(
          id: activity.id,
          customerMessage: activity.customerMessage,
          mainIssue: activity.mainIssue,
          subIssue: activity.subIssue,
          subDetailsIssue: activity.subDetailIssue,
          briefComplaint: activity.complaintBrief,
          assignedTo: activity.assignedTo,
          photo: activity.photo,
        );
      },
    );
  }

  // Phone Order edit flow - using PhoneOrderPage_CustomerCareWeb
  void _handlePhoneOrderEdit(ActivityModel activity, BuildContext context, CustomerCareWebMainProvider provider) async {
    print("🔵 Step 1: Starting phone order edit");
    
    // Update phone order data in provider
    await provider.updatePhoneOrder(activity);
    print("🔵 Step 2: updatePhoneOrder completed");
    
    // Verify the data is actually set
    if (provider.selectedProductsForCC.isNotEmpty) {
      for (int i = 0; i < provider.selectedProductsForCC.length; i++) {
        print("🔵 Product ${i}: ${provider.selectedProductsForCC[i].productName}, Controller: '${provider.selectedProductsForCC[i].proQuantity.text}'");
      }
    }
    
    // Force multiple notifyListeners to ensure all consumers update
    provider.notifyListeners();
    await Future.delayed(const Duration(milliseconds: 50));
    provider.notifyListeners();
    await Future.delayed(const Duration(milliseconds: 50));
    provider.notifyListeners();
    
    print("🔵 Step 3: Multiple notifyListeners called");
    
    // Get ActivityLogsProvider and set selected customer details
    final activityPro = Provider.of<ActivityLogsProvider>(context, listen: false);
    activityPro.selectedCustomerRegion = activity.customerRegion;
    activityPro.selectedCustomerID = activity.customerId;
    activityPro.selectedCustomerRouteId = activity.customerRoute;

    print("🔵 Step 4: About to navigate - final check:");
    if (provider.selectedProductsForCC.length > 2) {
      print("🔵 Five Gallon Bottle quantity before nav: '${provider.selectedProductsForCC[2].proQuantity.text}'");
    }

    // Navigate to phone order edit screen
    callNext(
      PhoneOrderPage_CustomerCareWeb(
        region: activity.customerRegion,
        cusID: activity.customerId,
        docID: activity.id,
        isEdit: true,
        routeId: activity.customerRoute,
        cusDsrBottles: activity.customerDsrBottles ?? 0,
        routeNo: activity.customerRoute,
      ),
      context,
    );
  }

  // Shift Location edit flow - using ShiftCustomer_showDialogue
  void _handleLocationShiftEdit(ActivityModel activity, BuildContext context, CustomerCareWebMainProvider provider) {
    print("Tapped  shiftlocation ");
    print("dddddd+${activity.id}");
    print("agfsgshgjshassigned to+${activity.assignedTo}");
    print("dddddd-----------+${activity.customerId}");
    
    // Update shift location data in provider
    provider.updateShiftLocation(activity);
    provider.isEditing = true;
    provider.fetchShiftLocationJobRoles();

    // Show shift customer dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return ShiftCustomer_showDialogue(
          cusID: activity.customerId,
          docId: activity.id,
          isEditing: true,
          region: activity.customerRegion!,
          routeId: activity.assignedRoute,
        );
      },
    );
  }

  // Service Request edit flow - using ServiceRequestForCustomerCare
  void _handleServiceRequestEdit(ActivityModel activity, BuildContext context, CustomerCareWebMainProvider provider) {
    // Fetch complaint categories and service request data for editing
    provider.fetchComplaintCategories();
    provider.fetchServiceRequestDataToEdit(activity.id);
    
    // Navigate to ServiceRequestForCustomerCare screen
    callNext(
      ServiceRequestForCustomerCare(
        cusID: activity.customerId,
        requestId: activity.id,
      ),
      context,
    );
    
    print("Service request edit initiated for: ${activity.id}");
  }

  // New Customer edit flow - using CustomerFormScreen
  void _handleNewCustomerEdit(ActivityModel activity, BuildContext context, CustomerCareWebMainProvider provider) async {
    // Fetch data for editing the customer
    await provider.fetchDataForEdit(context, activity.id);
    
    // Print debug information
    print("${activity.id} trestttttttttt ${provider.bottlePriceController.text}  ${provider.weeklyConsumptionController.text}   ${provider.regionName}");
    
    // Fetch routes for the selected region
    provider.fetchRoutes(context, provider.regionName);
    
    // Fetch bottle price calculation based on weekly consumption
    provider.fetchBottlePriceCalculation(provider.weeklyConsumptionController.text);
    
    // Navigate to CustomerFormScreen for editing
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CustomerFormScreen(
          id: activity.id,
          from: "New",
          isEditing: true,
          existingMobileNumbers: provider.fetchedMobileNumbers,
          existingWhatsAppIndexes: {}, // First mobile number is WhatsApp
          existingManualWhatsApp: provider.fetchedWhatsAppNumbers,
        ),
      ),
    );
  }

  // Product Return edit flow - using ReturnProductShowDialog
  void _handleProductReturnEdit(ActivityModel activity, BuildContext context, CustomerCareWebMainProvider provider) async {
    // Check if editing is allowed for completed orders
    if (activity.phoneOrderDeliveryStatus.toUpperCase() == "COMPLETED") {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Editing is not allowed for completed orders."),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
      return; // Exit early
    }

    // Load in-hand product data and initialize return product
    final custPro = Provider.of<CustomerDetailsProvider>(context, listen: false);
    await custPro.loadInHandProductData(activity.customerId);
    provider.initializeReturnProduct(activity.customerId, activity.id, activity);

    // Show return product dialog
    showDialog(
      context: context,
      builder: (context) {
        return ReturnProductShowDialog(
          routeID: activity.assignedRoute,
          customerId: activity.customerId,
          docId: activity.id,
          routeNo: activity.customerRoute,
        );
      },
    );
  }

  // New Connection edit flow - using CustomerFormScreen
  void _handleNewConnectionEdit(ActivityModel activity, BuildContext context, CustomerCareWebMainProvider provider) {
    // Fetch data for editing the new connection
    provider.fetchDataForEdit(context, activity.id);
    
    // Print debug information
    print(activity.id + "trestttttttttt");
    
    // Fetch bottle price calculation
    provider.fetchBottlePriceCalculation(provider.bottlePriceController.text);
    
    // Navigate to CustomerFormScreen for new connection editing
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CustomerFormScreen(
          id: activity.id,
          from: "New Connection",
          isEditing: true,
          existingMobileNumbers: provider.fetchedMobileNumbers,
          existingWhatsAppIndexes: {}, // First mobile number is WhatsApp
          existingManualWhatsApp: provider.fetchedWhatsAppNumbers,
        ),
      ),
    );
  }

  void _handleOtherCallEdit(ActivityModel activity, BuildContext context, CustomerCareWebMainProvider provider) {
    // TODO: Implement other call edit flow
    _showComingSoonDialog(context, 'Other Call Edit');
  }

  void _handleCallBackEdit(ActivityModel activity, BuildContext context, CustomerCareWebMainProvider provider) {
    // TODO: Implement call back edit flow
    _showComingSoonDialog(context, 'Call Back Edit');
  }

  void _showDefaultEditDialog(ActivityModel activity, BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Task'),
        content: Text('Edit functionality for ${activity.callType} is not yet implemented.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showComingSoonDialog(BuildContext context, String feature) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Coming Soon'),
        content: Text('$feature functionality will be implemented soon.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

// Demo data

// Main Pending Tasks Dashboard
class PendingTasksDashboard extends StatelessWidget {
  const   PendingTasksDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PendingTaskProvider()),
        // Use existing CustomerCareWebMainProvider from parent instead of creating new instance
        ChangeNotifierProvider.value(value: Provider.of<CustomerCareWebMainProvider>(context, listen: false)),
        ChangeNotifierProvider(create: (_) => PendingTasksProvider()),
      ],
      child: const PendingTasksScreen(),
    );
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
          Consumer<PendingTaskProvider>(
            builder: (context1, provider, child) {
              return ValueListenableBuilder<String>(
                valueListenable: provider.thisPage,
                builder: (context, pageValue, child) {
                  return pageValue == 'listing' ?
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
                  : const PendingTaskCallTypeDescription();
                },
              );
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
    return Consumer<PendingTaskProvider>(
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
                        child: InkWell(
                          onTap: () {
                            provider.changeThisPageValue('listing');

                          },
                            child: Icon(Icons.arrow_back, color: Colors.grey[700], size: 20)),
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
                                  color: Colors.grey[800],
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
                        return pageValue == 'listing' ?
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
                          ) : const SizedBox.shrink();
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
                      _buildMenuItem(
                      icon: "assets/icons/all.png",
                      title: 'All',
                      count: 150,
                      isSelected: provider.selectedCategory == 'All',
                      onTap: () => provider.selectCategory('All', context),
                    ),

                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey[300]!,
                          width: 1,
                        ),
borderRadius: BorderRadius.circular(8
                        ),
                      ),

                      child: Column(
                        children: [
                          _buildMenuItem(
                            icon: "assets/icons/pendingTaskSupport.png",
                            title: 'Assigned to Call Centre',
                            count: 90,
                            isSelected: provider.selectedCategory == 'Assigned to Call Centre',
                            onTap: () => provider.selectCategory('Assigned to Call Centre', context),
                          ),
                          const Divider(height: 2),

                          _buildMenuItem(
                            icon: "assets/icons/phoneoRDERbLACKcOLOR.png",
                            title: 'Phone Orders',
                            count: 10,
                            isSelected: provider.selectedCategory == 'Phone Orders',
                            onTap: () => provider.selectCategory('Phone Orders', context),
                          ),


                          _buildMenuItem(
                            icon: "assets/icons/ticket.png",
                            title: 'Tickets Raised',
                            count: 10,
                            isSelected: provider.selectedCategory == 'Tickets Raised',
                            onTap: () => provider.selectCategory('Tickets Raised', context),
                          ),
                          _buildMenuItem(
                            icon: "assets/icons/locationShiftedBlbColor.jpg",
                            title: 'Shift Location',
                            count: 10,
                            isSelected: provider.selectedCategory == 'Location Shifted',
                            onTap: () => provider.selectCategory('Location Shifted', context),
                          ),
                          _buildMenuItem(
                            icon: "assets/icons/return_product_img.png",
                            title: 'Return Product',
                            count: 10,
                            isSelected: provider.selectedCategory == 'Return Product',
                            onTap: () => provider.selectCategory('Return Product', context),
                          ),
                          _buildMenuItem(
                            icon: "assets/icons/serviceBlKcOLORIcons.jpg",
                            title: 'Service Request',
                            count: 10,
                            isSelected: provider.selectedCategory == 'Service Request',
                            onTap: () => provider.selectCategory('Service Request', context),
                          ),
                          _buildMenuItem(
                            icon: "assets/icons/newCustomerBlkColor.png",
                            title: 'New Customer',
                            count: 10,
                            isSelected: provider.selectedCategory == 'New Customer',
                            onTap: () => provider.selectCategory('New Customer', context),
                          ),
                          _buildMenuItem(
                            icon: "assets/icons/newCusBlkColor.jpg",
                            title: 'New Connection',
                            count: 10,
                            isSelected: provider.selectedCategory == 'New Connection',
                            onTap: () => provider.selectCategory('New Connection', context),
                          ),
                          _buildMenuItem(
                            icon: "assets/icons/otherIconBlkColor.png",
                            title: 'Other',
                            count: 10,
                            isSelected: provider.selectedCategory == 'Other',
                            onTap: () => provider.selectCategory('Other', context),
                          ),
                          // _buildMenuItem(
                          //   icon: "assets/icons/all.png",
                          //   title: 'Split Account',
                          //   count: 10,
                          //   isSelected: provider.selectedCategory == 'Split Account',
                          //   onTap: () => provider.selectCategory('Split Account'),
                          // ),
                          _buildMenuItem(
                            icon: "assets/icons/call.png",
                            title: 'Call Back',
                            count: 20,
                            isSelected: provider.selectedCategory == 'Call Back',
                            onTap: () => provider.selectCategory('Call Back', context),
                          ),

                        ],
                      ),
                    ),
                    _buildMenuItem(
                      icon: "assets/icons/canceldsricon.png",
                      title: 'Cancelled Orders',
                      count: 20,
                      isSelected: provider.selectedCategory == 'Cancelled Orders',
                      onTap: () => provider.selectCategory('Cancelled Orders', context),
                    ),
                    _buildMenuItem(
                      icon: "assets/icons/reschedule.png",
                      title: 'Rescheduled Orders',
                      count: 20,
                      isSelected: provider.selectedCategory == 'Rescheduled Orders',
                      onTap: () => provider.selectCategory('Rescheduled Orders', context),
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
    required String  icon,
    required String title,
    required int count,
    bool isSelected = false,
    required VoidCallback onTap,
  }) {
    return Consumer<PendingTaskProvider>(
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
                Image.asset(
                  icon,
                  width: 20,
                  height: 20,
                  color: isSelected ? Colors.white : Colors.grey[600],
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
                
                // Count (always visible)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: provider.isCollapsed ? 4 : 6, 
                    vertical: provider.isCollapsed ? 1 : 2,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : Colors.red[50],
                    borderRadius: BorderRadius.circular(provider.isCollapsed ? 8 : 10),
                    border: Border.all(
                      color: isSelected ? Colors.red[300]! : Colors.red[200]!,
                      width: 1,
                    ),
                  ),
                  child: Text(
                    count.toString(),
                    style: GoogleFonts.poppins(
                      color: Colors.red[600],
                      fontSize: provider.isCollapsed ? 10 : 11,
                      fontWeight: FontWeight.bold,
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
                            const SizedBox(width: 10),

                            // Status Filter
                            Consumer<CustomerCareWebMainProvider>(
                              builder: (context, careProvider, child) {
                                final selectedValueNotifier = ValueNotifier<String>(
                                  careProvider.selectedStatusFilter ?? 'Status',
                                );

                                return buildDropdownFieldService(
                                  label: 'Status',
                                  items: const ['Status', 'Pending', 'Attending', 'Completed'],
                                  selectedValueNotifier: selectedValueNotifier,
                                  onChanged: (String? value) {
                                    selectedValueNotifier.value = value!;
                                    careProvider.setStatusFilter(value == 'Status' ? null : value);
                                  },
                                  width: 120,
                                  height: 40,
                                  fontSize: baseFontSize,
                                  iconSize: 20,
                                );
                              },
                            ),
                            const SizedBox(width: 10),

                            // Channel Filter
                            Consumer<PendingTasksProvider>(
                              builder: (context, pendingProvider, child) {
                                final selectedValueNotifier = ValueNotifier<String>(
                                  pendingProvider.selectedChannelFilter ?? 'Channel',
                                );

                                return buildDropdownFieldService(
                                  label: 'Channel',
                                  items: const ['Channel', 'Call', 'Wati', 'Mail', 'App', 'Other'],
                                  selectedValueNotifier: selectedValueNotifier,
                                  onChanged: (String? value) {
                                    selectedValueNotifier.value = value!;
                                    pendingProvider.setChannelFilter(value == 'Channel' ? null : value);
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
                            Consumer<PendingTasksProvider>(
                              builder: (context, pendingProvider, child) {
                                final selectedValueNotifier = ValueNotifier<String>(
                                  pendingProvider.selectedAgentFilter ?? 'Agent',
                                );

                                return buildDropdownFieldService(
                                  label: 'Agent',
                                  items: const ['Agent', 'Rashid', 'Muhammed Raheem K', 'Dilshad C', 'Jasim CT'],
                                  selectedValueNotifier: selectedValueNotifier,
                                  onChanged: (String? value) {
                                    selectedValueNotifier.value = value!;
                                    pendingProvider.setAgentFilter(value == 'Agent' ? null : value);
                                  },
                                  width: 140,
                                  height: 40,
                                  fontSize: baseFontSize,
                                  iconSize: 20,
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
                  Image.asset("assets/images/excel icon.png",scale:4.5,                  color: const Color(0xff238D3E),
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: "Download",
                    fontSize: width/108,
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
            // List
            Expanded(
              child: ListView.builder(
                itemCount: pendingTasksProvider.pendingTaskList.length,
                itemBuilder: (context, index) {
                  final task = pendingTasksProvider.pendingTaskList[index];
                  final taskProvider = Provider.of<PendingTaskProvider>(context, listen: false);
                  return InkWell(
                    onTap: (){
                      // Get the PendingTaskProvider to update selection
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
                        children: [
                          // Task Icon
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: taskProvider.getColorForCallType(task.callType).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ColorFiltered(
                                colorFilter: ColorFilter.mode(
                                  taskProvider.getColorForCallType(task.callType),
                                  BlendMode.srcIn,
                                ),
                                child: Image.asset(
                                  taskProvider.getIconForCallType(task.callType),
                                  width: 24,
                                  height: 24,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Icon(
                                      Icons.help_outline,
                                      size: 24,
                                      color: taskProvider.getColorForCallType(task.callType),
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
                          Row(
                            children: [
                                    // Task ID
                                    Text(
                                      "#${task.id}",
                                style: GoogleFonts.poppins(
                                        color: Colors.grey[600],
                                  fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      ),
                                    ),
                                    const SizedBox(width: 24),
                                    
                                    // Call Type
                                    Text(
                                      taskProvider._getDisplayCallType(task.callType),
                                style: GoogleFonts.poppins(
                                        color: Colors.grey[600],
                                  fontWeight: FontWeight.w400,
                                        fontSize: 13,
                                      ),
                                    ),
                                    const SizedBox(width: 24),
                                    
                                    // Call Icon
                                    Icon(Icons.call, size: 16, color: Colors.grey[600]),
                                    const SizedBox(width: 4),
                                    Text(
                                      "Call",
                                style: GoogleFonts.poppins(
                                        color: Colors.grey[600],
                                  fontWeight: FontWeight.w400,
                                        fontSize: 13,
                                      ),
                                    ),
                                    const SizedBox(width: 24),
                                    
                                    // Agent Name
                                    Icon(Icons.person, size: 16, color: Colors.grey[600]),
                                    const SizedBox(width: 4),
                                    Text(
                                      (task.customerName?.isNotEmpty == true) ? task.customerName! : "N/A",
                                style: GoogleFonts.poppins(
                                        color: Colors.grey[600],
                                  fontWeight: FontWeight.w400,
                                        fontSize: 13,
                                      ),
                                    ),
                                    const SizedBox(width: 24),
                                    
                                    // Date
                                    Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                                    const SizedBox(width: 4),
                                    Text(
                                      task.date,
                                      style: GoogleFonts.poppins(
                                        color: Colors.grey[600],
                                        fontWeight: FontWeight.w400,
                                        fontSize: 13,
                                      ),
                                    ),
                                    const SizedBox(width: 24),
                                    
                                    // Time
                                    Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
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
                              ],
                            ),
                          ),
                          
                          const SizedBox(width: 16),
                          
                          // Assignee
                          taskProvider._buildAssigneeChip((task.agentName?.isNotEmpty == true) ? task.agentName! : ""),
                          
                          const SizedBox(width: 12),
                          
                          // Status Button
                          taskProvider._buildStatusChip("Pending"),
                          
                          const SizedBox(width: 12),
                          
                          // Edit Button
                          taskProvider._buildEditButton(task, context),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            // Pagination
            Consumer<PendingTasksProvider>(
              builder: (context, pendingTasksProvider, child) {
                // Get the current call type, default to ALL if not set
                String callType = pendingTasksProvider.selectedCallTypeNotifier.value ?? 'ALL';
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

// Task List Item
class TaskListItem extends StatelessWidget {
  final PendingTask task;

  const TaskListItem({super.key, required this.task});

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
          _buildTaskIcon(task.type),

          // Icon and Serial

          const SizedBox(width: 16),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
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
                      '#${task.id} ${task.type}',
                      style: GoogleFonts.poppins(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                    // const SizedBox(height: 8),
                    const SizedBox(width: 4),

                    Icon(Icons.person, size: 14, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      task.assignee,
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
                    _buildStatusButton(task.status),
                    const SizedBox(width: 20),
                    _buildEditButton(context),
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
    String iconPath;
    Color color;

    // Map the type to call type format and get the appropriate icon
    String callType;
    switch (type) {
      case 'Phone Orders':
        callType = 'PHONEORDER';
        break;
      case 'Tickets Raised':
        callType = 'TICKET';
        break;
      case 'Service Request':
        callType = 'SERVICE_REQUEST';
        break;
      case 'New Customer':
        callType = 'NEW CUSTOMER';
        break;
      case 'Location Shifted':
        callType = 'SHIFT_LOCATION';
        break;
      case 'Return Product':
        callType = 'PRODUCT RETURN';
        break;
      case 'New Connection':
        callType = 'NEW_CONNECTION';
        break;
      case 'Other':
        callType = 'OTHERCALL';
        break;
      default:
        callType = 'OTHERCALL';
    }

    // Get the icon path and color using the existing methods
    final provider = PendingTaskProvider();
    iconPath = provider.getIconForCallType(callType);
    color = provider.getColorForCallType(callType);

    return Container(
      width: 51,
      height: 51,
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ColorFiltered(
          colorFilter: ColorFilter.mode(
            color,
            BlendMode.srcIn,
          ),
          child: Image.asset(
            iconPath,
            width: 27,
            height: 27,
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                Icons.help_outline,
                color: color,
                size: 27,
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildStatusButton(String status) {
    Color backgroundColor;
    Color textColor;
    IconData icon;

    switch (status) {
      case 'Pending':
        backgroundColor = Colors.orange[100]!;
        textColor = Colors.orange[800]!;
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
        borderRadius: BorderRadius.circular(6),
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



///description widget
class PendingTaskCallTypeDescription extends StatelessWidget {

  const PendingTaskCallTypeDescription({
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
                child: Consumer<PendingTaskProvider>(
                  builder: (context1, val, child) {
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
                                Icon(Icons.inbox_outlined, size: 64,
                                    color: Colors.grey),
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

                        return ListView.builder(
                          itemCount: pendingTasksProvider.pendingTaskList
                              .length,
                          itemBuilder: (context, index) {
                            // Get the actual pending tasks from the PendingTasksProvider
                            final task = pendingTasksProvider
                                .pendingTaskList[index];
                            final isSelected = index == val.selectedTaskIndex;

                            return InkWell(
                              onTap: () {
                                val.selectTask(index);
                              },
                              child: Container(
                                height: 140,
                                decoration: BoxDecoration(
                                    color: isSelected ? stockblue : clFFFFFF,
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                        color: isSelected ? blue008E : clFFFFFF)
                                ),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 14, horizontal: 10),
                                margin: const EdgeInsets.only(bottom: 10,),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Task Icon
                                    Container(
                                      width: 40,
                                      height: 40,
                                      margin: const EdgeInsets.only(right: 12),
                                      decoration: BoxDecoration(
                                        color: val.getColorForCallType(task.callType).withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: ColorFiltered(
                                          colorFilter: ColorFilter.mode(
                                            val.getColorForCallType(task.callType),
                                            BlendMode.srcIn,
                                          ),
                                          child: Image.asset(
                                            val.getIconForCallType(task.callType),
                                            width: 24,
                                            height: 24,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Icon(
                                                Icons.help_outline,
                                                size: 24,
                                                color: isSelected 
                                                  ? Colors.white 
                                                  : val.getColorForCallType(task.callType),
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                    // Task Content
                                    Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      (task.customerMessage?.isNotEmpty == true)
                                          ? task.customerMessage!
                                          : "No message available",
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 15),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment
                                          .start,
                                      crossAxisAlignment: CrossAxisAlignment
                                          .start,
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment
                                              .start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .spaceBetween,
                                              children: [
                                                Text("#${task.id}",
                                                  style: GoogleFonts.poppins(
                                                    color: black5454,
                                                    fontWeight: FontWeight
                                                        .w400,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                                const SizedBox(width: 30),
                                                Text(task.callType,
                                                  style: GoogleFonts.poppins(
                                                    color: black5454,
                                                    fontWeight: FontWeight
                                                        .w400,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                const Icon(
                                                    Icons.calendar_month,
                                                    color: black5454,
                                                    size: 14),
                                                Text(task.date,
                                                  style: GoogleFonts.poppins(
                                                    color: black5454,
                                                    fontWeight: FontWeight
                                                        .w400,
                                                    fontSize: 12,
                                                  ),
                                                ),

                                                const Icon(
                                                    Icons.access_time_rounded,
                                                    color: black5454, size: 14),
                                                Text(task.time,
                                                  style: GoogleFonts.poppins(
                                                    color: black5454,
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 12,
                                                  ),
                                                ),

                                              ],
                                            ),

                                            Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .spaceEvenly,
                                              children: [
                                                const Icon(Icons.person_outline,
                                                    color: black5454, size: 14),
                                                Text(
                                                  (task.agentName?.isNotEmpty ==
                                                      true)
                                                      ? task.agentName!
                                                      : "Unassigned",
                                                  style: GoogleFonts.poppins(
                                                    color: black5454,
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                                const SizedBox(width: 30),

                                              ],
                                            ),

                                          ],
                                        ),
                                        const SizedBox(width: 50),
                                      ],
                                    )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      });
                  },
                ),
                ),
              const SizedBox(width: 12,),
              /// RIGHT PANEL - Task details
              Expanded(
                flex: 3,
                child: Consumer<PendingTaskProvider>(
                  builder: (context11, val, child) {
                    return Container(
                      color: clFFFFFF,
                      padding: const EdgeInsets.only(top: 10, left: 12),
                      child: Consumer<PendingTasksProvider>(
                        builder: (context1, pendingTasksProvider, child) {
                            // Check if we have tasks and valid selection
                            if (pendingTasksProvider.pendingTaskList.isEmpty) {
                              return const Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.info_outline, size: 64, color: Colors.grey),
                                    SizedBox(height: 16),
                                    Text(
                                      'No tasks to display',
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
                            
                            if (val.selectedTaskIndex < 0 || val.selectedTaskIndex >= pendingTasksProvider.pendingTaskList.length) {
                              return const Center(
                                child: Text(
                                  "Select a task to view details",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              );
                            }
                            
                            final selectedTask = pendingTasksProvider.pendingTaskList[val.selectedTaskIndex];
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Customer Message Section
                                _buildCustomerMessageCard(selectedTask),
                                const SizedBox(height: 10),
                                // Phone Order Details Section
                                _buildPhoneOrderDetailsCard(selectedTask,context),
                                const SizedBox(height: 16),
                                // Customer Details Section
                                _buildCustomerDetailsCard(selectedTask),
                              ],
                            );
                          },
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

  Widget _buildCustomerMessageCard(ActivityModel task) {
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
              Consumer<PendingTaskProvider>(
                builder: (context, taskProvider, child) {
                  return Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                      color: taskProvider.getColorForCallType(task.callType).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                    child: ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        taskProvider.getColorForCallType(task.callType),
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(
                        taskProvider.getIconForCallType(task.callType),
                        width: 20,
                        height: 20,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.help_outline,
                            color: taskProvider.getColorForCallType(task.callType),
                  size: 20,
                          );
                        },
                ),
                    ),
                  );
                },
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
                    (task.customerMessage?.isNotEmpty == true) ? task.customerMessage! : "No message available",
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

  Widget _buildPhoneOrderDetailsCard(ActivityModel task,BuildContext context) {
    print(task.callType.toUpperCase());
    print(task.phoneOrderDeliveryStatus.toUpperCase());
    print("task.callType.toUpperCase()");
    // Determine the appropriate title based on call type
    String title = _getOrderDetailsTitle(task.callType);
    
    return Container(
      padding: const EdgeInsets.only(bottom: 15),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey, width: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              color:black1111,
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),

          // Handle different call types with different layouts
          if (task.callType.toUpperCase() == 'TICKET')
            _buildTicketDetailsLayout(task,context)
          else if (task.callType.toUpperCase() == 'SERVICE_REQUEST')
            _buildServiceRequestDetailsLayout(task,context)
          else if (task.callType.toUpperCase() == 'SHIFT_LOCATION')
            _buildShiftLocationDetailsLayout(task,context)
          else if (task.callType.toUpperCase() == 'PRODUCT RETURN')
            _buildReturnProductDetailsLayout(task,context)
          else if (task.callType.toUpperCase() == 'NEW_CONNECTION')
            _buildNewConnectionDetailsLayout(task,context)
            else if (task.callType.toUpperCase() == 'NEW CUSTOMER')
              // _buildNewCustomerDetailsLayout(task,context)
              const SizedBox(height: 0)
            else if (task.callType.toUpperCase() == 'OTHERCALL')
              _buildOtherCallDetailsLayout(task,context)
            else if (task.callType.toUpperCase() == 'CALL BACK')
              _buildCallBackDetailsLayout(task,context)
            else if (task.callType.toUpperCase() == 'PHONEORDER' && task.phoneOrderDeliveryStatus.toUpperCase() == 'CANCELLED')
              _buildCancelledOrderDetailsLayout(task,context)
            else if (task.callType.toUpperCase() == 'PHONEORDER' && task.phoneOrderDeliveryStatus.toUpperCase() == 'RESCHEDULED')
              _buildRescheduledOrderDetailsLayout(task,context)
            else
              _buildOrderDetailsLayout(task),
        ],
      ),
    );
  }

  Widget _buildTicketDetailsLayout(ActivityModel task,BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Ticket-specific details
        Row(
          children: [
            Expanded(child: _buildDetailItem('Complaint Category', _getSafeString(task.mainIssue))),
            Expanded(child: _buildDetailItem('Quality Type', _getSafeString(task.subIssue))),
            Expanded(child: _buildDetailItem('Water quality issue', _getSafeString(task.subDetailIssue))),
            Expanded(child: _buildDetailItem('Added Agent', _getAgentName(task))),
            Expanded(
              child: task.photo != null 
                ? InkWell(
                    onTap: () => _showImageViewer(context, task.photo!, task.id),
                    child: Container(
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        color: Color(0xffDBF3FF)
                      ),
                      width: 181,
                      height: 41,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.image,
                            color: Color(0xff2C3F9D),
                          ),
                          const SizedBox(width: 8),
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
                : _buildDetailItem('Image', 'No image'),
            ),
            const SizedBox(width: 10),

          ],
        ),
        const SizedBox(height: 16),
        
        // Complaint Brief section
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
              task.complaintBrief.isNotEmpty
                  ? task.complaintBrief
                  : 'No complaint brief available',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildServiceRequestDetailsLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Service Request specific details
        Row(
          children: [
            Expanded(child: _buildDetailItem('Complaint Category', _getSafeString(task.mainIssue))),
            Expanded(child: _buildDetailItem('Added Agent', _getAgentName(task))),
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
                    child: Container(
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        color: Color(0xffDBF3FF)
                      ),
                      width: 181,
                      height: 41,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.image,
                            color: Color(0xff2C3F9D),
                          ),
                          const SizedBox(width: 8),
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
                : _buildDetailItem('Image', 'No image'),
            ),
            const SizedBox(width: 10),
          ],
        ),
        const SizedBox(height: 16),
        
        // Complaint Brief section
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
              task.complaintBrief.isNotEmpty
                  ? task.complaintBrief
                  : 'No complaint brief available',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildShiftLocationDetailsLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Shifting Location Details Section
        Column(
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

            // First Row
            Row(
              children: [
                Expanded(child: _buildDetailItem('Region', _getSafeString(task.shiftedRegion))),
                Expanded(child: _buildDetailItem('Route', _getSafeString(task.shiftedRoute))),
                Expanded(child: _buildDetailItem('Building Location', _getSafeString(task.shiftingLocation))),
                Expanded(child: _buildDetailItem('Building Name', _getSafeString(task.shiftedBuildingName))),
                Expanded(child: _buildDetailItem('Floor Number', _getSafeString(task.shiftedFloor))),
              ],
            ),
            const SizedBox(height: 16),

            // Second Row
            Row(
              children: [
                Expanded(child: _buildDetailItem('Room Number', _getSafeString(task.shiftedRoomNo))),
                Expanded(child: _buildDetailItem('Bottles Carried During Shift', _getSafeString(task.dsrBottles))),
                Expanded(child: _buildDetailItem('Landmark', _getSafeString(task.shiftedLandmark))),
                Expanded(child: _buildDetailItem('Shifting Date', _getSafeString(task.shiftedDate))),
                Expanded(child: _buildDetailItem('Bottle needed in new location', '0')), // This might need to be mapped to a specific field
              ],
            ),
            const SizedBox(height: 16),

            // Third Row
            Row(
              children: [
                Expanded(child: _buildDetailItem('Added Agent', _getAgentName(task))),
                const Expanded(child: SizedBox()), // Empty space
                const Expanded(child: SizedBox()), // Empty space
                const Expanded(child: SizedBox()), // Empty space
                const Expanded(child: SizedBox()), // Empty space
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildReturnProductDetailsLayout(ActivityModel task, BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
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
                        color: black5454,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      'Quantity',
                      style: GoogleFonts.poppins(
                        color: black5454,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                // Display return product data
                ..._buildReturnProductRows(task),
              ],
            ),
          ),
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailItem('Return Date', _getReturnDate(task)),
                const SizedBox(height: 16),
                
                // View Image button
                task.photo != null 
                  ? InkWell(
                      onTap: () {
                        try {
                          _showImageViewer(context, task.photo!, task.id);
                        } catch (e) {
                          print('Error showing image viewer: $e');
                        }
                      },
                      child: Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          color: Color(0xffDBF3FF)
                        ),
                        width: 181,
                        height: 41,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.image,
                              color: Color(0xff2C3F9D),
                            ),
                            const SizedBox(width: 8),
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
                  : _buildDetailItem('Image', 'No image'),
                
                const SizedBox(height: 16),
                _buildDetailItem('Added Agent', _getAgentName(task)),
              ],
            ),
          ),
        )
      ],
    );
  }

  List<Widget> _buildReturnProductRows(ActivityModel task) {
    List<Widget> rows = [];
    
    try {
      // Display return product data
      if (task.productReturnData != null) {
        print('Product return data: ${task.productReturnData}');
        
        // Handle five gallon bottle returns
        final fiveGallonData = task.productReturnData!['fiveGallonBottle'];
        if (fiveGallonData != null && fiveGallonData is Map) {
          // Check for 'return' field (as shown in database)
          final returnQuantity = fiveGallonData['return'];
          if (returnQuantity != null && returnQuantity > 0) {
            rows.add(_buildOrderRow('Five Gallon Bottle', returnQuantity.toString()));
          }
          // Also check for 'quantity' field (fallback)
          else {
            final quantity = fiveGallonData['quantity'];
            if (quantity != null && quantity > 0) {
              rows.add(_buildOrderRow('Five Gallon Bottle', quantity.toString()));
            }
          }
        }
        
        // Handle other product returns
        final products = task.productReturnData!['products'];
        if (products != null && products is Map) {
          products.forEach((productName, productData) {
            if (productData is Map) {
              // Check for 'return' field (as shown in database)
              final returnQuantity = productData['return'];
              if (returnQuantity != null && returnQuantity > 0) {
                rows.add(_buildOrderRow(
                  productName.toString(),
                  returnQuantity.toString(),
                ));
              }
              // Also check for 'quantity' field (fallback)
              else {
                final quantity = productData['quantity'];
                if (quantity != null && quantity > 0) {
                  rows.add(_buildOrderRow(
                    productName.toString(),
                    quantity.toString(),
                  ));
                }
              }
            }
          });
        }
      } else {
        // Fallback to individual product fields if productReturnData is empty
        if (task.fiveGallon.isNotEmpty && task.fiveGallon != '0') {
          rows.add(_buildOrderRow('Five Gallon Bottle', task.fiveGallon));
        }
        if (task.minidispenser.isNotEmpty && task.minidispenser != '0') {
          rows.add(_buildOrderRow('Mini Dispenser', task.minidispenser));
        }
        if (task.bottleRack.isNotEmpty && task.bottleRack != '0') {
          rows.add(_buildOrderRow('Bottle Rack', task.bottleRack));
        }
        if (task.hotcoolDispenser.isNotEmpty && task.hotcoolDispenser != '0') {
          rows.add(_buildOrderRow('Hot & Cool Dispenser', task.hotcoolDispenser));
        }
      }
    } catch (e) {
      print('Error building return product rows: $e');
      // Add a fallback row if there's an error
      rows.add(_buildOrderRow('Error loading products', 'N/A'));
    }
    
    // If no products found, show a message
    if (rows.isEmpty) {
      rows.add(_buildOrderRow('No products to return', 'N/A'));
    }
    
    return rows;
  }

  String _getReturnDate(ActivityModel task) {
    try {
      if (task.returnDate != null) {
        return task.returnDate!.toString().split(' ')[0];
      }
    } catch (e) {
      print('Error getting return date: $e');
    }
    return 'Not specified';
  }

  Widget _buildOrderDetailsLayout(ActivityModel task) {
    return Row(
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
                  ],
                ),
                // Display real product data
                ..._buildProductRows(task),
              ],
            ),
          ),
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildDetailItem('Delivery Date', _getDeliveryDate(task)),
                    const SizedBox(height: 30),
                    _buildDetailItem('Urgent Order', _getUrgentOrderStatus(task)),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildDetailItem('Payment Type', _getPaymentType(task)),
                    const SizedBox(height: 30),
                    _buildDetailItem('Added Agent', _getAgentName(task)),
                  ]
                )
              ]
            )
          ),
        )
      ],
    );
  }

  Widget _buildNewConnectionDetailsLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Row 1: Region, Route, Location, Customer Type, Customer Name
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', _getSafeString(task.newRegion))),
            Expanded(child: _buildDetailItem('Route', _getSafeString(task.newRoute))),
            Expanded(child: _buildDetailItem('Location', _getSafeString(task.location))),
            Expanded(child: _buildDetailItem('Customer Type', _getSafeString(task.newCustomerCategory))),
            Expanded(child: _buildDetailItem('Customer Name', _getSafeString(task.newCustomerName))),
          ],
        ),
        const SizedBox(height: 16),
        
        // Row 2: Mobile Number, WhatsApp Number, Service Day, Required Bottles, Building Name
        Row(
          children: [
            Expanded(child: _buildDetailItem('Mobile Number', _getSafeString(task.customerMainPhoneNumber))),
            Expanded(child: _buildDetailItem('WhatsApp Number', _getSafeString(task.customerMainPhoneNumber))),
            Expanded(child: _buildDetailItem('Service Day', _getSafeString(task.customerDeliveryDay))),
            Expanded(child: _buildDetailItem('Required Bottles', task.requiredBottles.toString())),
            Expanded(child: _buildDetailItem('Building Name', _getSafeString(task.newBuildingName))),
          ],
        ),
        const SizedBox(height: 16),
        
        // Row 3: Building Number, Floor Number, Room Number, Building Location, Street Name
        Row(
          children: [
            Expanded(child: _buildDetailItem('Building Number', _getSafeString(task.customerBuildingName))),
            Expanded(child: _buildDetailItem('Floor Number', _getSafeString(task.customerFloorNo))),
            Expanded(child: _buildDetailItem('Room Number', _getSafeString(task.customerRoomNo))),
            Expanded(
              child: InkWell(
                onTap: () {
                  // Handle building location click - could open map or show more details
                  print('Building location clicked: ${task.location}');
                },
                child: _buildDetailItem('Building Location', _getSafeString(task.location), isClickable: true),
              ),
            ),
            Expanded(child: _buildDetailItem('Street Name', _getSafeString(task.streetName))),
          ],
        ),
        const SizedBox(height: 16),
        
        // Row 4: Email, Current Consumption, Current Amount, DND Status, Current Supplier
        Row(
          children: [
            Expanded(child: _buildDetailItem('Email', _getSafeString(task.customerMainPhoneNumber))), // Using phone as email placeholder
            Expanded(child: _buildDetailItem('Current Consumption', task.requiredBottles.toString())),
            Expanded(child: _buildDetailItem('Current Amount', '6.5 AED')), // Placeholder - not in model
            Expanded(child: _buildDetailItem('DND Status', 'On')), // Placeholder - not in model
            Expanded(child: _buildDetailItem('Current Supplier', 'Alalin Water')), // Placeholder - not in model
          ],
        ),
        const SizedBox(height: 16),
        
        // Row 5: Remarks, Added Agent, View Image Button
        Row(
          children: [
            Expanded(child: _buildDetailItem('Remarks', _getSafeString(task.remarks))),
            Expanded(child: _buildDetailItem('Added Agent', _getAgentName(task))),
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
                    child: Container(
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        color: Color(0xffDBF3FF)
                      ),
                      width: 181,
                      height: 41,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.image,
                            color: Color(0xff2C3F9D),
                          ),
                          const SizedBox(width: 8),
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
                : _buildDetailItem('Image', 'No image'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildNewCustomerDetailsLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Row 1: Region, Route, Location, Customer Type, Customer Name
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', _getSafeString(task.customerRegion))),
            Expanded(child: _buildDetailItem('Route', _getSafeString(task.customerRoute))),
            Expanded(child: _buildDetailItem('Location', _getSafeString(task.location))),
            Expanded(child: _buildDetailItem('Customer Type', _getSafeString(task.customerCategory))),
            Expanded(child: _buildDetailItem('Customer Name', _getSafeString(task.customerName))),
          ],
        ),
        const SizedBox(height: 16),
        
        // Row 2: Mobile Number, WhatsApp Number, Service Day, Required Bottles, Building Name
        Row(
          children: [
            Expanded(child: _buildDetailItem('Mobile Number', _getSafeString(task.customerMainPhoneNumber))),
            Expanded(child: _buildDetailItem('WhatsApp Number', _getSafeString(task.customerMainPhoneNumber))),
            Expanded(child: _buildDetailItem('Service Day', _getSafeString(task.customerDeliveryDay))),
            Expanded(child: _buildDetailItem('Required Bottles', task.requiredBottles.toString())),
            Expanded(child: _buildDetailItem('Building Name', _getSafeString(task.customerBuildingName))),
          ],
        ),
        const SizedBox(height: 16),
        
        // Row 3: Building Number, Floor Number, Room Number, Building Location, Street Name
        Row(
          children: [
            Expanded(child: _buildDetailItem('Building Number', _getSafeString(task.customerBuildingName))),
            Expanded(child: _buildDetailItem('Floor Number', _getSafeString(task.customerFloorNo))),
            Expanded(child: _buildDetailItem('Room Number', _getSafeString(task.customerRoomNo))),
            Expanded(
              child: InkWell(
                onTap: () {
                  // Handle building location click - could open map or show more details
                  print('Building location clicked: ${task.location}');
                },
                child: _buildDetailItem('Building Location', _getSafeString(task.location), isClickable: true),
              ),
            ),
            Expanded(child: _buildDetailItem('Street Name', _getSafeString(task.streetName))),
          ],
        ),
        const SizedBox(height: 16),
        
        // Row 4: Email, Current Consumption, Current Amount, DND Status, Current Supplier
        Row(
          children: [
            Expanded(child: _buildDetailItem('Email', _getSafeString(task.customerMainPhoneNumber))), // Using phone as email placeholder
            Expanded(child: _buildDetailItem('Current Consumption', task.requiredBottles.toString())),
            Expanded(child: _buildDetailItem('Current Amount', '6.5 AED')), // Placeholder - not in model
            Expanded(child: _buildDetailItem('DND Status', 'On')), // Placeholder - not in model
            Expanded(child: _buildDetailItem('Current Supplier', 'Alalin Water')), // Placeholder - not in model
          ],
        ),
        const SizedBox(height: 16),
        
        // Row 5: Remarks, Added Agent, View Image Button
        Row(
          children: [
            Expanded(child: _buildDetailItem('Remarks', _getSafeString(task.remarks))),
            Expanded(child: _buildDetailItem('Added Agent', _getAgentName(task))),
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
                    child: Container(
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        color: Color(0xffDBF3FF)
                      ),
                      width: 181,
                      height: 41,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.image,
                            color: Color(0xff2C3F9D),
                          ),
                          const SizedBox(width: 8),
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
                : _buildDetailItem('Image', 'No image'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildOtherCallDetailsLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Details Section
        Column(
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

            // Added Agent and View Image Button
            Row(
              children: [
                Expanded(
                  child: _buildDetailItem('Added Agent', _getAgentName(task)),
                ),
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
                        child: Container(
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                            color: Color(0xffDBF3FF)
                          ),
                          width: 181,
                          height: 41,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.image,
                                color: Color(0xff2C3F9D),
                              ),
                              const SizedBox(width: 8),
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
                    : _buildDetailItem('Image', 'No image'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Remarks section
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Remarks',
                  style: GoogleFonts.poppins(
                    color: black5454,
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  task.remarks.isNotEmpty
                      ? task.remarks
                      : 'No remarks available',
                  style: GoogleFonts.poppins(
                    color: black1111,
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ],
        ),
        
        const SizedBox(height: 24),
        

      ],
    );
  }

  Widget _buildCallBackDetailsLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Call Back Details Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Call Back Details',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),
            
            // Added Agent and Assigned To
            Row(
              children: [
                Expanded(
                  child: _buildDetailItem('Added Agent', _getAgentName(task)),
                ),
                Expanded(
                  child: _buildDetailItem('Assigned to', _getSafeString(task.assignedTo)),
                ),
              ],
            ),
          ],
        ),
        
        const SizedBox(height: 24),
        
        // Customer Details Section
        Column(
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
            
            // Column-based layout to match the image
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Column 1: Region, Customer ID, Floor Number
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Region', _getSafeString(task.customerRegion)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Customer ID', _getSafeString(task.customerId)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Floor Number', _getSafeString(task.customerFloorNo)),
                    ],
                  ),
                ),
                
                // Column 2: Route, Mobile Number, Room Number
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Route', _getSafeString(task.customerRoute)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Mobile Number', _getSafeString(task.customerMainPhoneNumber)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Room Number', _getSafeString(task.customerRoomNo)),
                    ],
                  ),
                ),
                
                // Column 3: Location, Service Day
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Location', _getSafeString(task.location)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Service Day', _getSafeString(task.customerDeliveryDay)),
                    ],
                  ),
                ),
                
                // Column 4: Customer Type, DSR Bottles
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Customer Type', _getSafeString(task.customerCategory)),
                      const SizedBox(height: 16),
                      _buildDetailItem('DSR Bottles', task.customerDsrBottles.toString()),
                    ],
                  ),
                ),
                
                // Column 5: Customer Name, Building Name
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Customer Name', _getSafeString(task.customerName)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Building Name', _getSafeString(task.customerBuildingName)),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCancelledOrderDetailsLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Cancelled Order Details Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Cancelled Order Details',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),
            
            // Three-column layout: Products, Delivery Info, Payment Info
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Column: Products and Quantity
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(15),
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
                        const SizedBox(height: 8),
                        Text(
                          'Quantity',
                          style: GoogleFonts.poppins(
                            color: black5454,
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Display real product data
                        ..._buildProductRows(task),
                      ],
                    ),
                  ),
                ),
                
                // Middle Column: Delivery Information
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: const BoxDecoration(
                      border: Border(
                        right: BorderSide(color: Colors.grey, width: 0.2),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildDetailItem('Delivery Date', _getDeliveryDate(task)),
                        const SizedBox(height: 30),
                        _buildDetailItem('Urgent Order', _getUrgentOrderStatus(task)),
                        const SizedBox(height: 30),
                        _buildDetailItem('Added Agent', _getAgentName(task)),
                      ],
                    ),
                  ),
                ),
                
                // Right Column: Payment and Assignment
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildDetailItem('Payment Type', _getPaymentType(task)),
                        const SizedBox(height: 30),
                        _buildDetailItem('Assigned to', _getSafeString(task.assignedTo)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        
        const SizedBox(height: 24),
        
        // Cancel Reason Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Cancel Reason',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              task.cancellationReason.isNotEmpty
                  ? task.cancellationReason
                  : 'No cancellation reason provided',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 24),
        
        // Customer Details Section
        Column(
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
            
            // Row 1: Region, Route, Location, Customer Type, Customer Name
            Row(
              children: [
                Expanded(child: _buildDetailItem('Region', _getSafeString(task.customerRegion))),
                Expanded(child: _buildDetailItem('Route', _getSafeString(task.customerRoute))),
                Expanded(child: _buildDetailItem('Location', _getSafeString(task.location))),
                Expanded(child: _buildDetailItem('Customer Type', _getSafeString(task.customerCategory))),
                Expanded(child: _buildDetailItem('Customer Name', _getSafeString(task.customerName))),
              ],
            ),
            const SizedBox(height: 16),
            
            // Row 2: Customer ID, Mobile Number, Service Day, DSR Bottles, Building Name
            Row(
              children: [
                Expanded(child: _buildDetailItem('Customer ID', _getSafeString(task.customerId))),
                Expanded(child: _buildDetailItem('Mobile Number', _getSafeString(task.customerMainPhoneNumber))),
                Expanded(child: _buildDetailItem('Service Day', _getSafeString(task.customerDeliveryDay))),
                Expanded(child: _buildDetailItem('DSR Bottles', task.customerDsrBottles.toString())),
                Expanded(child: _buildDetailItem('Building Name', _getSafeString(task.customerBuildingName))),
              ],
            ),
            const SizedBox(height: 16),
            
            // Row 3: Floor Number, Room Number
            Row(
              children: [
                Expanded(child: _buildDetailItem('Floor Number', _getSafeString(task.customerFloorNo))),
                Expanded(child: _buildDetailItem('Room Number', _getSafeString(task.customerRoomNo))),
                const Expanded(child: SizedBox()), // Empty space
                const Expanded(child: SizedBox()), // Empty space
                const Expanded(child: SizedBox()), // Empty space
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRescheduledOrderDetailsLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Rescheduled Order Details Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Rescheduled Order Details',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),
            
            // Three-column layout: Products, Delivery Info, Payment Info
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Column: Products and Quantity
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(15),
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
                        const SizedBox(height: 8),
                        Text(
                          'Quantity',
                          style: GoogleFonts.poppins(
                            color: black5454,
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Display real product data
                        ..._buildProductRows(task),
                      ],
                    ),
                  ),
                ),
                
                // Middle Column: Delivery Information
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: const BoxDecoration(
                      border: Border(
                        right: BorderSide(color: Colors.grey, width: 0.2),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildDetailItem('Delivery Date', _getDeliveryDate(task)),
                        const SizedBox(height: 30),
                        _buildDetailItem('Urgent Order', _getUrgentOrderStatus(task)),
                        const SizedBox(height: 30),
                        _buildDetailItem('Added Agent', _getAgentName(task)),
                      ],
                    ),
                  ),
                ),
                
                // Right Column: Payment and Assignment
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildDetailItem('Payment Type', _getPaymentType(task)),
                        const SizedBox(height: 30),
                        _buildDetailItem('Assigned to', _getSafeString(task.assignedTo)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        
        const SizedBox(height: 24),
        
        // Reschedule Reason Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Reschedule Reason',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              task.rescheduledDate.isNotEmpty
                  ? 'Order rescheduled to ${task.rescheduledDate}'
                  : 'No reschedule reason provided',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 24),
        
        // Customer Details Section
        Column(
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
            
            // Column-based layout to match the image
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Column 1: Region, Customer ID, Floor Number
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Region', _getSafeString(task.customerRegion)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Customer ID', _getSafeString(task.customerId)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Floor Number', _getSafeString(task.customerFloorNo)),
                    ],
                  ),
                ),
                
                // Column 2: Route, Mobile Number, Room Number
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Route', _getSafeString(task.customerRoute)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Mobile Number', _getSafeString(task.customerMainPhoneNumber)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Room Number', _getSafeString(task.customerRoomNo)),
                    ],
                  ),
                ),
                
                // Column 3: Location, Service Day
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Location', _getSafeString(task.location)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Service Day', _getSafeString(task.customerDeliveryDay)),
                    ],
                  ),
                ),
                
                // Column 4: Customer Type, DSR Bottles
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Customer Type', _getSafeString(task.customerCategory)),
                      const SizedBox(height: 16),
                      _buildDetailItem('DSR Bottles', task.customerDsrBottles.toString()),
                    ],
                  ),
                ),
                
                // Column 5: Customer Name, Building Name
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Customer Name', _getSafeString(task.customerName)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Building Name', _getSafeString(task.customerBuildingName)),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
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

  // Helper methods to extract real data from ActivityModel
  String _getOrderDetailsTitle(String callType) {
    switch (callType.toUpperCase()) {
      case 'PHONEORDER':
        return 'Phone Order Details';
      case 'TICKET':
        return 'Ticket Details';
      case 'SERVICE_REQUEST':
        return 'Service Request Details';
      case 'NEW CUSTOMER':
        return 'New Customer Details';
      case 'PRODUCT RETURN':
        return 'Product Return Details';
      case 'NEW_CONNECTION':
        return 'New Connection Details';
      case 'SHIFT_LOCATION':
        return 'Location Shift Details';
      case 'OTHERCALL':
        return 'Other Call Details';
      default:
        return 'Order Details';
    }
  }

  List<Widget> _buildProductRows(ActivityModel task) {
    List<Widget> rows = [];
    
    // Handle different call types
    switch (task.callType.toUpperCase()) {
      case 'PHONEORDER':
        // Display products from productModel
        if (task.productModel.isNotEmpty) {
          for (var product in task.productModel) {
            rows.add(_buildOrderRow(
              product.productName,
              product.quantity.toString(),
            ));
          }
        } else {
          // Fallback to individual product fields if productModel is empty
          if (task.fiveGallon.isNotEmpty && task.fiveGallon != '0') {
            rows.add(_buildOrderRow('Five Gallon Bottle', task.fiveGallon));
          }
          if (task.minidispenser.isNotEmpty && task.minidispenser != '0') {
            rows.add(_buildOrderRow('Mini Dispenser', task.minidispenser));
          }
          if (task.bottleRack.isNotEmpty && task.bottleRack != '0') {
            rows.add(_buildOrderRow('Bottle Rack', task.bottleRack));
          }
          if (task.hotcoolDispenser.isNotEmpty && task.hotcoolDispenser != '0') {
            rows.add(_buildOrderRow('Hot/Cool Dispenser', task.hotcoolDispenser));
          }
        }
        break;
        
      case 'PRODUCT RETURN':
        // Display return product data
        if (task.productReturnData != null) {
          final fiveGallonData = task.productReturnData!['fiveGallonBottle'];
          if (fiveGallonData != null && fiveGallonData['quantity'] > 0) {
            rows.add(_buildOrderRow('Five Gallon Bottle', fiveGallonData['quantity'].toString()));
          }
          
          final products = task.productReturnData!['products'];
          if (products != null) {
            products.forEach((productId, productData) {
              if (productData['quantity'] > 0) {
                rows.add(_buildOrderRow(
                  productData['name'] ?? 'Product $productId',
                  productData['quantity'].toString(),
                ));
              }
            });
          }
        }
        break;
        
      case 'NEW CUSTOMER':
      case 'NEW_CONNECTION':
        // Display required bottles
        if (task.requiredBottles > 0) {
          rows.add(_buildOrderRow('Required Bottles', task.requiredBottles.toString()));
        }
        if (task.dsrBottles.isNotEmpty && task.dsrBottles != '0') {
          rows.add(_buildOrderRow('DSR Bottles', task.dsrBottles));
        }
        break;
        
      default:
        // For other call types, show a generic message
        rows.add(_buildOrderRow('No products', 'N/A'));
    }
    
    // If no products found, show a message
    if (rows.isEmpty) {
      rows.add(_buildOrderRow('No products available', 'N/A'));
    }
    
    return rows;
  }

  String _getDeliveryDate(ActivityModel task) {
    switch (task.callType.toUpperCase()) {
      case 'PHONEORDER':
        return task.phoneOrderDeliveryDate.isNotEmpty 
            ? task.phoneOrderDeliveryDate 
            : 'Not specified';
      case 'NEW CUSTOMER':
      case 'NEW_CONNECTION':
        return task.deliveryDate.isNotEmpty 
            ? task.deliveryDate 
            : 'Not specified';
      case 'SHIFT_LOCATION':
        return task.shiftedDate.isNotEmpty 
            ? task.shiftedDate 
            : 'Not specified';
      default:
        return 'N/A';
    }
  }

  String _getUrgentOrderStatus(ActivityModel task) {
    switch (task.callType.toUpperCase()) {
      case 'PHONEORDER':
        return task.urgentOrder ? 'Yes' : 'No';
      default:
        return 'N/A';
    }
  }

  String _getPaymentType(ActivityModel task) {
    switch (task.callType.toUpperCase()) {
      case 'PHONEORDER':
      case 'NEW CUSTOMER':
      case 'NEW_CONNECTION':
        return task.paymentType.isNotEmpty 
            ? task.paymentType 
            : 'Not specified';
      default:
        return 'N/A';
    }
  }

  String _getAgentName(ActivityModel task) {
    return task.agentName.isNotEmpty 
        ? task.agentName 
        : 'Unassigned';
  }

  Widget _buildCustomerDetailsCard(ActivityModel task) {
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

        // First Row - Basic Customer Info
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', _getSafeString(task.customerRegion))),
            Expanded(child: _buildDetailItem('Route', _getSafeString(task.customerRoute))),
            Expanded(child: _buildDetailItem('Location', _getSafeString(task.location))),
            Expanded(child: _buildDetailItem('Customer Type', _getSafeString(task.customerCategory))),
            Expanded(child: _buildDetailItem('Customer Name', _getSafeString(task.customerName))),
          ],
        ),
        const SizedBox(height: 16),

        // Second Row - Contact & Service Info
        Row(
          children: [
            Expanded(child: _buildDetailItem('Customer ID', _getSafeString(task.customerId))),
            Expanded(child: _buildDetailItem('Mobile Number', _getSafeString(task.customerMainPhoneNumber))),
            Expanded(child: _buildDetailItem('Service Day', _getSafeString(task.customerDeliveryDay))),
            Expanded(child: _buildDetailItem('DSR Bottles', _getSafeString(task.dsrBottles))),
            Expanded(child: _buildDetailItem('Building Name', _getSafeString(task.customerBuildingName))),
          ],
        ),
        const SizedBox(height: 16),

        // Third Row - Address Details
        Row(
          children: [
            Expanded(child: _buildDetailItem('Floor Number', _getSafeString(task.customerFloorNo))),
            Expanded(child: _buildDetailItem('Room Number', _getSafeString(task.customerRoomNo))),
            Expanded(child: _buildDetailItem('Street Name', _getSafeString(task.streetName))),
            Expanded(child: _buildDetailItem('Landmark', _getSafeString(task.landMark))),
            Expanded(child: _buildDetailItem('Status', _getSafeString(task.customerStatus))),
          ],
        ),
        
        // Additional rows based on call type
        ..._buildCallTypeSpecificDetails(task),
      ],
    );
  }

  // Helper method to safely get string values
  String _getSafeString(String? value) {
    return (value?.isNotEmpty == true) ? value! : 'N/A';
  }

  // Build call type specific details
  List<Widget> _buildCallTypeSpecificDetails(ActivityModel task) {
    List<Widget> additionalRows = [];
    
    switch (task.callType.toUpperCase()) {
      case 'TICKET':
        additionalRows.addAll(_buildTicketSpecificDetails(task));
        break;
      case 'SHIFT_LOCATION':
        additionalRows.addAll(_buildLocationShiftDetails(task));
        break;
      case 'SERVICE_REQUEST':
        additionalRows.addAll(_buildServiceRequestDetails(task));
        break;
      case 'PRODUCT RETURN':
        additionalRows.addAll(_buildProductReturnDetails(task));
        break;
      case 'NEW CUSTOMER':
      case 'NEW_CONNECTION':
        additionalRows.addAll(_buildNewCustomerDetails(task));
        break;
    }
    
    return additionalRows;
  }

  List<Widget> _buildTicketSpecificDetails(ActivityModel task) {
    return [
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: _buildDetailItem('Main Issue', _getSafeString(task.mainIssue))),
          Expanded(child: _buildDetailItem('Sub Issue', _getSafeString(task.subIssue))),
          Expanded(child: _buildDetailItem('Sub Detail Issue', _getSafeString(task.subDetailIssue))),
          Expanded(child: _buildDetailItem('Complaint Status', _getSafeString(task.complaintStatus))),
          Expanded(child: _buildDetailItem('Assigned To', _getSafeString(task.assignedTo))),
        ],
      ),
    ];
  }

  List<Widget> _buildLocationShiftDetails(ActivityModel task) {
    return [
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: _buildDetailItem('Shift Date', _getSafeString(task.shiftedDate))),
          Expanded(child: _buildDetailItem('New Region', _getSafeString(task.shiftedRegion))),
          Expanded(child: _buildDetailItem('New Route', _getSafeString(task.shiftedRoute))),
          Expanded(child: _buildDetailItem('New Building', _getSafeString(task.shiftedBuildingName))),
          Expanded(child: _buildDetailItem('Shift Status', _getSafeString(task.shiftedStatus))),
        ],
      ),
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: _buildDetailItem('New Floor', _getSafeString(task.shiftedFloor))),
          Expanded(child: _buildDetailItem('New Room', _getSafeString(task.shiftedRoomNo))),
          Expanded(child: _buildDetailItem('New Street', _getSafeString(task.shiftedStreet))),
          Expanded(child: _buildDetailItem('New Landmark', _getSafeString(task.shiftedLandmark))),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];
  }

  List<Widget> _buildServiceRequestDetails(ActivityModel task) {
    return [
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: _buildDetailItem('Issue', _getSafeString(task.issue))),
          Expanded(child: _buildDetailItem('Complaint Brief', _getSafeString(task.complaintBrief))),
          Expanded(child: _buildDetailItem('Assigned To', _getSafeString(task.assignedTo))),
          Expanded(child: _buildDetailItem('Status', _getSafeString(task.customerStatus))),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];
  }

  List<Widget> _buildProductReturnDetails(ActivityModel task) {
    return [
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: _buildDetailItem('Return Status', _getSafeString(task.returnStatus))),
          Expanded(child: _buildDetailItem('Return Date', task.returnDate?.toString().split(' ')[0] ?? 'N/A')),
          Expanded(child: _buildDetailItem('Assigned Route', _getSafeString(task.assignedRoute))),
          Expanded(child: _buildDetailItem('Remarks', _getSafeString(task.remarks))),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];
  }

  List<Widget> _buildNewCustomerDetails(ActivityModel task) {
    return [
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: _buildDetailItem('Required Bottles', task.requiredBottles.toString())),
          Expanded(child: _buildDetailItem('Customer DSR Bottles', task.customerDsrBottles.toString())),
          Expanded(child: _buildDetailItem('New Region', _getSafeString(task.newRegion))),
          Expanded(child: _buildDetailItem('New Route', _getSafeString(task.newRoute))),
          Expanded(child: _buildDetailItem('New Customer Type', _getSafeString(task.newCustomerCategory))),
        ],
      ),
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: _buildDetailItem('New Building Name', _getSafeString(task.newBuildingName))),
          Expanded(child: _buildDetailItem('New Customer Name', _getSafeString(task.newCustomerName))),
          Expanded(child: _buildDetailItem('Added By Region', _getSafeString(task.addedByRegion))),
          Expanded(child: _buildDetailItem('Added By Route', _getSafeString(task.addedByRoute))),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];
  }

  Widget _buildDetailItem(String label, String value, {bool isClickable = false}) {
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
              color: isClickable ? const Color(0xff2C3F9D) : black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
              decoration: isClickable ? TextDecoration.underline : TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }

  // Image viewer method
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
                // Image container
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
                
                // Close button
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
                
                // Ticket ID overlay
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

