import 'dart:collection';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../models/adminModels.dart';

class DatabaseFunctionProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final TextEditingController addNewRouteController = TextEditingController();
  DatabaseFunctionProvider() {
    getRouteDetails();
    getRegionsForAdmin();
    getJobRollForAdmin();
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
    notifyListeners();
    List<String> getRouteNumbers() {
      return routeDetailsList.map((route) => route.routeNo).toList();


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

  TextEditingController jobRollNameController = TextEditingController();

  String? editingJobRollId; //editing an existing region or adding a new one.
  String? selectedJobRollId;
  void editJobRollForAdmin(BuildContext context, String jobRollId) {
    db.collection("JOBROLLS").doc(jobRollId).get().then(
      (value) {
        Map<dynamic, dynamic> region = value.data() as Map;
        if (value.exists) {
          jobRollNameController.text = region["JOBROLL_TITLE"].toString();
          editingJobRollId = jobRollId;
        }
      },
    );
  }

  List<JobRollModel> jobRollModelList = [];

  void getJobRollForAdmin() {
    db.collection("JOBROLLS").get().then(
          (value) {
        if (value.docs.isNotEmpty) {
          jobRollModelList.clear();
          print("Fetched Job Roles from Firebase");

          value.docs.forEach((element) {
            Map<String, dynamic> reg = element.data();

            // Add to list
            jobRollModelList.add(JobRollModel(
                element.id, reg["JOBROLL_TITLE"].toString() ?? ""));

            // // Print Each Job Roll
            // print("JobRoll ID: ${element.id}, Title: ${reg["JOBROLL_TITLE"]}");
          });

          print("Total Job Roles: ${jobRollModelList.length}");
        } else {
          print("No Job Roles found in Firebase.");
        }
      },
    ).catchError((error) {
      print("Error fetching Job Roles: $error");
    });
  }


  void toggleJobRollSelection(String jobRollId) {
    if (selectedJobRollId == jobRollId) {
      selectedJobRollId = null;
    } else {
      selectedJobRollId = jobRollId;
    }
    notifyListeners();
  }

  void deleteJobRoll(String jobRollId) async {
    await db.collection("JOBROLLS").doc(jobRollId).delete();
    getJobRollForAdmin();
    notifyListeners();
  }

  void addJobRollsForAdmin(BuildContext context, String from, String oldId) {
    String id = oldId;
    HashMap<String, Object> addJobRoll = HashMap();

    if (from == "NEW") {
      id = 'JOBROLL${DateTime.now().microsecondsSinceEpoch.toString()}';
      addJobRoll["JOBROLL_ID"] = "R" + id;
      addJobRoll["ADDED_DATE"] = DateTime.now();
    }
    addJobRoll["JOBROLL_TITLE"] = jobRollNameController.text;
    addJobRoll["ADDED_BY"] = "";

    db
        .collection("JOBROLLS")
        .doc(id)
        .set(addJobRoll, SetOptions(merge: true))
        .then(
      (value) {
        if (from == "NEW") {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("Successfully Added New Job Roll"),
            backgroundColor: Colors.grey,
          ));
        } else {
          HashMap<String, Object> logmap = HashMap();
          logmap["EDITED_BY"] = "";
          logmap["EDITED_TIME"] = DateTime.now();
          db
              .collection("JOBROLLS")
              .doc(oldId)
              .collection("LOGS")
              .doc(id)
              .set(logmap, SetOptions(merge: true));
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("Job Roll Edited successfully"),
            backgroundColor: Colors.grey,
          ));
        }
      },
    );

    // getJobRollForAdmin();
    notifyListeners();
  }

  void clearJobRollForAdmin() {
    jobRollNameController.clear();
  }


  ///---------------------------------ADD LOCATIONS--------------------------------------------

  String _selectedLocRegion = '';
  String get selectedLocRegion => _selectedLocRegion;
  void updateLocRegion(String newRegion) {
    _selectedLocRegion = newRegion;


    notifyListeners();
    notifyListeners();
  }

  String _selectedLocRoute = '';
  String get selectedLocRoute => _selectedLocRoute;
  void updateLocRoute(String newRoute) {
    _selectedLocRoute = newRoute;

    notifyListeners();
    notifyListeners();
  }

  TextEditingController locationNameController=TextEditingController();
  void addLocationsForAdmin( BuildContext context,String from,String oldId){

  String id=oldId;
  HashMap<String,Object> addLoc=HashMap();
  if(from=="NEW"){
    id=DateTime.now().microsecondsSinceEpoch.toString();
    addLoc["LOCATION_ID"]="L"+id;
    addLoc["ADDED_DATE"] = DateTime.now();
  }
  addLoc["LOCATION_NAME"]=locationNameController.text;
  addLoc["LOCATION_REGION"]=selectedLocRegion;
  addLoc["LOCATION_ROUTE"]=selectedLocRoute;
  addLoc["ADDED_BY"] = "";

  db.collection("LOCATIONS").doc(id).set(addLoc,SetOptions(merge:  true));
  if (from == "NEW") {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text("Successfully Added"),
      backgroundColor: Colors.green,
    ));
    back(context);
  } else {
    HashMap<String, Object> logmap = HashMap();
    logmap["EDITED_BY"] = "";
    logmap["EDITED_TIME"] = DateTime.now();
    db
        .collection("LOCATIONS")
        .doc(oldId)
        .collection("LOGS")
        .doc(id)
        .set(logmap, SetOptions(merge: true));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text("Edited successfully"),
      backgroundColor: Colors.green,
    ));
    back(context);
  }
  getLocationsForAdmin();
  notifyListeners();
  }


  ///get Locations

  List<LocationsModel> locationsModelList = [];
  void getLocationsForAdmin() {
    db
        .collection("LOCATIONS")
        .orderBy("ADDED_DATE", descending: true)
        .get()
        .then(
          (value) {
        if (value.docs.isNotEmpty) {
          locationsModelList.clear();
          for (var element in value.docs) {
            Map<String, dynamic> loc = element.data();

            locationsModelList.add(LocationsModel(
                element.id,
                loc["LOCATION_NAME"].toString(),
                loc["LOCATION_REGION"].toString(),
                loc["LOCATION_ROUTE"].toString(),
            ));
          }
          notifyListeners();
        }
      },
    );
  }

  ///clear Locations
  void clearLocationsForAdmin() {
    locationNameController.clear();
    _selectedLocRoute="";
    _selectedLocRegion="";
  }

  ///delete Locations
  void deleteLocationsForAdmin(BuildContext context, String locId) async {
    DocumentSnapshot value =
    await db.collection("LOCATIONS").doc(locId).get();

    if (value.exists) {
      Map<String, dynamic> delLoc = Map<String, dynamic>.from(value.data() as Map);
      delLoc["DELETED_BY"] = "";
      delLoc["DELETED_TIME"] = DateTime.now();
      await db.collection("DELETED_LOCATIONS").doc(locId).set(delLoc);
      await db.collection("LOCATIONS").doc(locId).delete();
      getLocationsForAdmin();
      notifyListeners();
    }
    notifyListeners();
  }

  void editLocationForAdmin(String locId){
    db.collection("LOCATIONS").doc(locId).get().then(
          (value) {
        Map<dynamic, dynamic> loc = value.data() as Map;
        if (value.exists) {
          locationNameController.text = loc["LOCATION_NAME"].toString();
          _selectedLocRegion=loc["LOCATION_REGION"].toString();
          _selectedLocRoute=loc["LOCATION_ROUTE"].toString();
        }
      },
    );
  }
}
