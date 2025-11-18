import '../../Sales Executive/models/EnquiryModel.dart';

class BuildingsSMData {
  final Map<String, Building> buildings;

  BuildingsSMData({required this.buildings});

  BuildingsSMData copyWith({Map<String, Building>? buildings}) {
    return BuildingsSMData(
      buildings: buildings ?? this.buildings,
    );
  }

  factory BuildingsSMData.fromEnquiries(
      List<Map<String, dynamic>> rawEnquiries,
      List<String> buildingIdsWithYesStatus) {
    print('Raw Enquiries count: ${rawEnquiries.length}');

    List<EnquiryModel> enquiries = rawEnquiries.map((data) {
      try {
        EnquiryModel enquiry = EnquiryModel.fromMap(data);
        // Skip if customerId, buildingName, OR buildingId is empty
        if (enquiry.customerId.isEmpty || 
            enquiry.buildingName.trim().isEmpty || 
            enquiry.buildingId.trim().isEmpty) {
          print('Skipping empty enquiry - CUSTOMER_ID: ${data["CUSTOMER_ID"]}, buildingName: "${enquiry.buildingName}", buildingId: "${enquiry.buildingId}"');
          return null;
        }
        return enquiry;
      } catch (e) {
        print('Error parsing enquiry with CUSTOMER_ID: ${data["CUSTOMER_ID"]}, Error: $e');
        return null;
      }
    }).where((enquiry) => enquiry != null).cast<EnquiryModel>().toList();
    print('Valid Enquiries count: ${enquiries.length}');

    Map<String, Map<String, List<EnquiryModel>>> organizedData = {};
    for (var enquiry in enquiries) {
      String building = enquiry.buildingName.isNotEmpty ? enquiry.buildingName : 'Unknown';
      String floor = enquiry.floor.isNotEmpty ? enquiry.floor : 'Unknown';

      organizedData.putIfAbsent(building, () => {});
      organizedData[building]!.putIfAbsent(floor, () => []);
      organizedData[building]![floor]!.add(enquiry);
    }

    Map<String, Building> buildings = {};
    organizedData.forEach((buildingName, floorsMap) {
      if (floorsMap.isEmpty) {
        print('Skipping empty floorsMap for building: $buildingName');
        return;
      }
      Map<String, Floor> floors = {};
      floorsMap.forEach((floorName, floorEnquiries) {
        floors[floorName] = Floor(
          name: floorName,
          floorExpanded: false,
          enquiries: floorEnquiries,
        );
      });

      String buildingId = floorsMap.values.first.isNotEmpty
          ? floorsMap.values.first.first.buildingId ?? ''
          : '';
      bool hasYes = buildingIdsWithYesStatus.contains(buildingId);
      buildings[buildingName] = Building(
        name: buildingName,
        buildingId: buildingId,
        hasYesStatus: hasYes,
        isExpanded: false,
        floors: floors,
        routeNumber: floorsMap.values.first.first.route ?? '',
        section: floorsMap.values.first.first.section ?? '',
      );
    });

    print('Buildings count: ${buildings.length}');
    return BuildingsSMData(buildings: buildings);
  }


  int get totalBottles =>
      buildings.values.fold(0, (total, building) => total + building.totalBottles);

  List<Building> get buildingsList {
    final list = buildings.values.toList();
    list.sort((a, b) => a.name.compareTo(b.name));
    return list;
  }

  BuildingsSMData searchEnquiries(String query) {
    if (query.trim().isEmpty) return this;
    final Map<String, Building> filteredBuildings = {};

    buildings.forEach((buildingName, building) {
      bool buildingMatches = buildingName.toLowerCase().contains(query.toLowerCase());

      if (buildingMatches) {
        filteredBuildings[buildingName] = building;
      } else {
        final Map<String, Floor> filteredFloors = {};
        building.floors.forEach((floorName, floor) {
          final matchingEnquiries = floor.enquiries.where((enquiry) {
            return enquiry.customerName.toLowerCase().contains(query.toLowerCase());
          }).toList();
          if (matchingEnquiries.isNotEmpty) {
            filteredFloors[floorName] = floor.copyWith(enquiries: matchingEnquiries);
          }
        });
        if (filteredFloors.isNotEmpty) {
          filteredBuildings[buildingName] = building.copyWith(floors: filteredFloors);
        }
      }
    });

    return BuildingsSMData(buildings: filteredBuildings);
  }
  // 🔵 PRINT DIRECTLY (no return)
  void printBuildingNames() {
    print("------ BUILDINGS LIST ------");
    buildings.keys.forEach((name) => print("Building: $name"));
    print("----------------------------");
  }



  String getBuildingNames() {
    return buildings.entries.map((entry) {
      final building = entry.value;
      final floorCount = building.floors.length;
      final totalCustomers = building.floors.values.fold(
          0,
              (total, floor) => total + floor.enquiries.length
      );

      return '''
Building: ${building.name}
- ID: ${building.buildingId}
- Section: ${building.section}
- Route: ${building.routeNumber}
- Floors: $floorCount
- Total Customers: $totalCustomers
- Has Yes Status: ${building.hasYesStatus ? 'Yes' : 'No'}
''';
    }).join('\n');
  }


}

class Building {
  final String name;
  final String buildingId;
  final bool hasYesStatus;
  final bool isExpanded;
  final Map<String, Floor> floors;
  final String routeNumber;
  final String section;

  Building({
    required this.name,
    required this.buildingId,
    required this.hasYesStatus,
    required this.isExpanded,
    required this.floors,
    this.routeNumber = '',
    this.section = '',
  });

  int get totalBottles =>
      floors.values.fold(0, (total, floor) => total + floor.totalBottles);

  List<Floor> get floorsList {
    final list = floors.values.toList();
    list.sort((a, b) {
      int? aNum = int.tryParse(a.name);
      int? bNum = int.tryParse(b.name);
      if (aNum != null && bNum != null) {
        return aNum.compareTo(bNum);
      }
      return a.name.compareTo(b.name);
    });
    return list;
  }

  Building copyWith({
    String? name,
    String? buildingId,
    bool? hasYesStatus,
    bool? isExpanded,
    Map<String, Floor>? floors,
    String? routeNumber,
    String? section,
  }) {
    return Building(
      name: name ?? this.name,
      buildingId: buildingId ?? this.buildingId,
      hasYesStatus: hasYesStatus ?? this.hasYesStatus,
      isExpanded: isExpanded ?? this.isExpanded,
      floors: floors ?? this.floors,
      routeNumber: routeNumber ?? this.routeNumber,
      section: section ?? this.section,
    );
  }
}

class Floor {
  final String name;
  final bool floorExpanded;
  final List<EnquiryModel> enquiries;

  Floor({
    required this.name,
    required this.floorExpanded,
    required this.enquiries,
  });

  int get totalBottles =>
      enquiries.fold(0, (sum, enquiry) => sum + enquiry.dsrBottles);

  Floor copyWith({
    String? name,
    bool? floorExpanded,
    List<EnquiryModel>? enquiries,
  }) {
    return Floor(
      name: name ?? this.name,
      floorExpanded: floorExpanded ?? this.floorExpanded,
      enquiries: enquiries ?? this.enquiries,
    );
  }
}
