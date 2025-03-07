import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class DatabaseFunctionProviders with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  // DatabaseFunctionProvider() {
  //   fetchRegions();
  //   getRouteDetails();
  //   getRegionsForAdmin();
  //   getJobRollForAdmin();
  //   getLocations(); // Add this line to fetch locations when provider is initialized
  //   getSuppliers(); // Add this line
  //   getBuildings(); // Add this line
  //   getCustomerTypes();
  //   getCustomers();
  //   fetchJobRoles();
  //   _filterCustomers();
  // }

  /// **Add Route to Firestore**

  // Optional: Method to get routes for a specific region

  // for SalesManager.. AddCustomer.......

  /// **Delete Route from Firestore**
}
