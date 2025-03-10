import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../Sales Executive/models/EnquiryModel.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../models/buildingDataModel.dart';

class SalesManProvider extends ChangeNotifier{
  final FirebaseFirestore db = FirebaseFirestore.instance;

  BuildingsData? buildingsData;

  String selectedCategory = "Customers";
  categorySelection(String category){
    selectedCategory=category;
    notifyListeners();
  }
  bool isBuildingExpanded(String buildingName) {
    return buildingsData?.buildings[buildingName]?.isExpanded ?? false;
  }  // Method to toggle building expansion
  void toggleBuilding(String buildingName) {
    if (buildingsData == null) return;

    final building = buildingsData!.buildings[buildingName];
    if (building == null) return;

    // Use immutable update pattern with copy constructor for efficiency
    final updatedBuilding = building.copyWith(isExpanded: !building.isExpanded);

    // Create a new map only for the changed building
    final newBuildings = Map<String, Building>.from(buildingsData!.buildings);
    newBuildings[buildingName] = updatedBuilding;

    // Update state with a single assignment
    buildingsData = buildingsData!.copyWith(buildings: newBuildings);

    // Only notify listeners once
    notifyListeners();
  }


  bool isFloorExpanded(String buildingName, String floorName) {

    return buildingsData?.buildings[buildingName]?.floors[floorName]?.floorExpanded ?? false;
  }
  void toggleFloor(String buildingName, String floorName) {
    if (buildingsData == null) return;

    final building = buildingsData!.buildings[buildingName];
    if (building == null) return;

    final floor = building.floors[floorName];
    if (floor == null) return;
    final updatedFloor = floor.copyWith(floorExpanded: !floor.floorExpanded);
    final updatedFloors = Map<String, Floor>.from(building.floors);
    updatedFloors[floorName] = updatedFloor;
    final updatedBuilding = building.copyWith(floors: updatedFloors);
    final updatedBuildings = Map<String, Building>.from(buildingsData!.buildings);
    updatedBuildings[buildingName] = updatedBuilding;
    buildingsData = buildingsData!.copyWith(buildings: updatedBuildings);
    notifyListeners();
  }
  bool isExpanding=false;
  notifyIsExpandingList(bool value){
    isExpanding=value;
    notifyListeners();
  }

  void expandAllBuildings() {
    print("expandAllBuildings : ");
    notifyIsExpandingList(true);
    if (buildingsData == null || buildingsData!.buildings.isEmpty) return;
    final updatedBuildings = buildingsData!.buildings.map((key, building) {
      final updatedFloors = building.floors.map((floorKey, floor) {
        return MapEntry(floorKey, floor.copyWith(floorExpanded: true));
      });

      return MapEntry(key, building.copyWith(
          isExpanded: true,
          floors: updatedFloors
      ));
    });

    buildingsData = buildingsData!.copyWith(buildings: updatedBuildings);
    notifyIsExpandingList(false);
    notifyListeners();
  }

  void collapseAllBuildings() {
    print("collapseAllBuildings : ");
    notifyIsExpandingList(true);
    if (buildingsData == null || buildingsData!.buildings.isEmpty) return;
    final updatedBuildings = buildingsData!.buildings.map((key, building) {
      final updatedFloors = building.floors.map((floorKey, floor) {
        return MapEntry(floorKey, floor.copyWith(floorExpanded: false));
      });

      return MapEntry(key, building.copyWith(
          isExpanded: false,
          floors: updatedFloors
      ));
    });

    buildingsData = buildingsData!.copyWith(buildings: updatedBuildings);
    notifyIsExpandingList(false);
    notifyListeners();
  }

  bool isBuildingLoad = false;
  Future<void> fetchRequiredBottlesForBuilding (var startDate,var endDate) async {
    buildingsData = await fetchBuildingFloorEnquiry(startDate,endDate);
    print("dddddddddddddddddd "+buildingsData!.buildings.length.toString());

  }

  Future<BuildingsData> fetchBuildingFloorEnquiry(var startDate,var endDate) async {
    isBuildingLoad = true;
    notifyListeners();
    final querySnapshot = await db.collection('enquiries_test')
        .where("timestamp", isGreaterThanOrEqualTo: startDate)
        .where("timestamp", isLessThanOrEqualTo: endDate).orderBy("timestamp",descending: true).get();
    List<Map<String, dynamic>> rawData = querySnapshot.docs.map((doc) {
      Map<String, dynamic> data = doc.data();
      data['id'] = doc.id; // Add the document ID
      return data;
    }).toList();
    isBuildingLoad = false;
    notifyListeners();
    return BuildingsData.fromEnquiries(rawData);

  }

   TextEditingController dateController = TextEditingController(text: DateFormat('dd-MM-yyyy').format(DateTime.now()),);

  Future<void> selectDateDialogue({
    required BuildContext context,
    Color? iconColor,
    Function(DateTime)? onDateSelected,
  }) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      lastDate: DateTime.now(),
      firstDate: DateTime(2015),
      initialDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: iconColor != null
                ? ColorScheme.light(primary: iconColor)
                : Theme.of(context).colorScheme,
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('dd-MM-yyyy').format(pickedDate);
      dateController.text = formattedDate;
        notifyListeners();
      if (onDateSelected != null) {
        onDateSelected(pickedDate);
      }
    }
    return;
  }

  TextEditingController searchController = TextEditingController();
  Future<CustomerDetailsModel?> searchPhoneOrCustomerIdForDetails(String route,String regionId,String query) async {
    print("pppppppppppppppppp : "+route);
    print("wwwwwwwwwwwwww : "+regionId);
    print("cccccccccccccccc : "+query);
    try {
      final phoneSnapshot = await db
          .collection('CUSTOMERS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE", isEqualTo: route)
          .where('PHONE', isEqualTo: query.trim())
          // .where('PHONE', isGreaterThanOrEqualTo: query.trim())
          // .where('PHONE', isLessThanOrEqualTo: '$query\uf8ff'.trim())
          .get();
      if (phoneSnapshot.docs.first.exists) {
        debugPrint('Customer with phone  exist');
        try{
          return CustomerDetailsModel.fromMap(phoneSnapshot.docs.first.data(), phoneSnapshot.docs.first.id);
        }
        catch(e){
          print(e.toString()+"wwwwwwwwwwwwwwwwwwwww");
        }
      } else {
        debugPrint('Customer with phone does not exist');
        return null;
      }

    } catch (e) {
      debugPrint('Error getting customer profile: $e');
      return null;
    }
    return null;
  }


}

