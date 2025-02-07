import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../models/adminModels.dart';

class DatabaseFunctionController with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final TextEditingController addNewRouteController = TextEditingController();
  DatabaseFunctionController() {
    getRouteDetails();
    getRegionsForAdmin();
  }

  /// **Add Route to Firestore**
  void addRoute() {
    String routeId = 'Route${DateTime.now().millisecondsSinceEpoch.toString()}';
    String regionId = '';
    for (RegionModel region in regionModelList) {
      // region id matches the selected region name
      if (region.regionName == _selectedRegion) {
        regionId = region.regionId;
        break;
      }
    }
    Map<String, dynamic> RouteData = {
      "ROUTE_ID": routeId,
      "ROUTE_NO": addNewRouteController.text.trim(),
      "REGION_NAME": _selectedRegion,
      "REGION_ID": regionId,
      "ROUTE_NAME": "",
      "ADDED_BY": "",
      "ADDED_DATE": DateTime.now()
      //"Region_Name": _selectedRegion,
    };
    db.collection("ROUTES").doc(routeId).set(RouteData);
    notifyListeners();
  }

  String _selectedRegion = '';
  String get selectedRegion => _selectedRegion;
  void updateRegion(String newRegion) {
    _selectedRegion = newRegion;
    notifyListeners();
  }

  List<RegionModel> regionModelList = [];
  void getRegionsForAdmin() {
    db.collection("REGIONS").get().then(
      (value) {
        if (value.docs.isNotEmpty) {
          regionModelList.clear();
          for (var element in value.docs) {
            Map<String, dynamic> reg = element.data();
            regionModelList.add(
                RegionModel(element.id, reg["REGION_NAME"].toString() ?? ""));
          }
        }
        notifyListeners();
      },
    );
  }

  String? routeId;
  List<RouteDetails> routeDetailsList = [];

  Future<void> getRouteDetails() async {
    try {
      QuerySnapshot querySnapshot = await db.collection("ROUTES").get();

      if (querySnapshot.docs.isNotEmpty) {
        routeDetailsList.clear(); // ✅ Clear old data

        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

          print("Fetched Route Data: $map"); // ✅ Debugging Print

          routeDetailsList.add(RouteDetails(
            map["ROUTE_ID"] ?? '',
            map["ROUTE_NO"] ?? '',
            map["REGION_NAME"] ?? '',
            map["ROUTE_NAME"] ?? '',
            map["ADDED_BY"] ?? '',
            (map["ADDED_DATE"] as Timestamp?)?.toDate() ?? DateTime.now(),
          ));
        }

        notifyListeners(); // ✅ Notify UI updates
      } else {
        print("No routes found in Firestore.");
      }
    } catch (e) {
      print("Error fetching routes: $e");
    }
  }

  /// **Delete Route from Firestore**
  Future<void> deleteRoute(String routeId) async {
    try {
      await db.collection("ROUTES").doc(routeId).delete();

      // ✅ Remove from local list
      routeDetailsList.removeWhere((route) => route.routeId == routeId);

      notifyListeners(); // ✅ Notify UI to update

      print("Route deleted successfully.");
    } catch (e) {
      print("Error deleting route: $e");
    }
  }
}
