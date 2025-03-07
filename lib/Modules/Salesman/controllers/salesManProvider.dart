import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../Sales Executive/models/EnquiryModel.dart';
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
  Future<void> fetchRequiredBottlesForBuilding () async {
    isBuildingLoad = true;
    notifyListeners();

    buildingsData = await fetchBuildingFloorEnquiry();
    print("dddddddddddddddddd "+buildingsData!.buildings.length.toString());

    isBuildingLoad = false;
    notifyListeners();
  }

  Future<BuildingsData> fetchBuildingFloorEnquiry() async {
    final querySnapshot = await db.collection('enquiries_test').get();
    List<Map<String, dynamic>> rawData = querySnapshot.docs.map((doc) {
      Map<String, dynamic> data = doc.data();
      data['id'] = doc.id; // Add the document ID
      return data;
    }).toList();
    return BuildingsData.fromEnquiries(rawData);
  }
  Future<void> refreshData() async {
    await fetchBuildingFloorEnquiry();
  }
}

