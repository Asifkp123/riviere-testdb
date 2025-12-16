import '../../Sales Executive/models/EnquiryModel.dart';

class BuildingsData {
  final Map<String, Building> buildings;

  BuildingsData({required this.buildings});

  BuildingsData copyWith({Map<String, Building>? buildings}) {
    return BuildingsData(
      buildings: buildings ?? this.buildings,
    );
  }

  factory BuildingsData.fromEnquiries(List<Map<String, dynamic>> rawEnquiries,List<String> buildingIdsWithYesStatus) {
    print('📦 BuildingsData.fromEnquiries called with ${rawEnquiries.length} raw enquiries');
    
    // Convert raw data to Enquiry objects and filter out invalid ones
    List<EnquiryModel> enquiries = rawEnquiries.map((data) {
      try {
        EnquiryModel enquiry = EnquiryModel.fromMap(data);
        // Only skip if customerId OR buildingName is empty
        if (enquiry.customerId.isEmpty || enquiry.buildingName.trim().isEmpty) {
          return null;
        }
        return enquiry;
      } catch (e) {
        print('❌ Error parsing enquiry: $e');
        return null;
      }
    }).where((enquiry) => enquiry != null).cast<EnquiryModel>().toList();
    
    print('✅ Valid enquiries after filtering: ${enquiries.length}');
    
    // Organize into buildings and floors
    Map<String, Map<String, List<EnquiryModel>>> organizedData = {};
    for (var enquiry in enquiries) {
      String building = enquiry.buildingName.isNotEmpty ? enquiry.buildingName : 'Unknown';
      String floor = enquiry.floor.isNotEmpty ? enquiry.floor : 'Unknown';

      // Initialize the building if it doesn't exist
      organizedData.putIfAbsent(building, () => {});
      // Initialize the floor if it doesn't exist
      organizedData[building]!.putIfAbsent(floor, () => []);
      // Add the enquiry to the floor
      organizedData[building]![floor]!.add(enquiry);
    }

    Map<String, Building> buildings = {};
    organizedData.forEach((buildingName, floorsMap) {
      Map<String, Floor> floors = {};
      floorsMap.forEach((floorName, floorEnquiries) {
        floors[floorName] = Floor(
          name: floorName,
          floorExpanded: false,
          enquiries: floorEnquiries,
        );
      });
      // String buildingId = floorsMap.values.first.first.buildingId;
      String buildingId = floorsMap.values.first.first.buildingId;
      String buildingNumber = floorsMap.values.first.first.buildingNumber;
      String section = floorsMap.values.first.first.section;
      String routeNumber = floorsMap.values.first.first.route;
      int sortNumbers = floorsMap.values.first.first.sortNumber;
      bool hasYes = buildingIdsWithYesStatus.contains(buildingId);
      buildings[buildingName] = Building(
        name: buildingName,
        buildingId: buildingId,
        sortNumber: sortNumbers,
        section: section,
        routeNumber:routeNumber,
        hasYesStatus: hasYes,
        isExpanded: false,
        floors: floors,
        buildingNumber: buildingNumber,
      );
    });

    return BuildingsData(buildings: buildings);
  }

  int get totalBottles =>
      buildings.values.fold(0, (total, building) => total + building.totalBottles);

  /// Returns a sorted list of buildings.
  List<Building> get buildingsList {
    final list = buildings.values.toList();
    // list.sort((a, b) => a.sortNumber.compareTo(b.sortNumber));
    // list.sort((a, b) => a.name.compareTo(b.name));
    return list;
  }

  BuildingsData searchEnquiries(String query) {
    final trimmedQuery = query.trim().toLowerCase();
    if (trimmedQuery.isEmpty) return this;

    final Map<String, Building> filteredBuildings = {};

    buildings.forEach((buildingName, building) {
      final lowerBuildingName = buildingName.toLowerCase();

      // Case 1: Building name matches query
      if (lowerBuildingName.contains(trimmedQuery)) {
        filteredBuildings[buildingName] = building;
        return;
      }

      // Case 2: Search in floors' enquiries
      final Map<String, Floor> matchedFloors = {};

      building.floors.forEach((floorName, floor) {
        final matchedEnquiries = floor.enquiries.where((enquiry) {
          // return enquiry.customerName.toLowerCase().contains(trimmedQuery);
          final name = enquiry.customerName.toLowerCase();
          final phone = enquiry.customerPhone.toLowerCase();

          return name.contains(trimmedQuery) ||
              phone.contains(trimmedQuery);
        }).toList();

        if (matchedEnquiries.isNotEmpty) {
          matchedFloors[floorName] = floor.copyWith(enquiries: matchedEnquiries);
        }
      });

      if (matchedFloors.isNotEmpty) {
        filteredBuildings[buildingName] = building.copyWith(floors: matchedFloors);
      }
    });

    return BuildingsData(buildings: filteredBuildings);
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
  final int sortNumber;
  final String section;
  final String routeNumber;
  final bool hasYesStatus;
  final bool isExpanded;
  final Map<String, Floor> floors;
  final String buildingNumber;
  Building({
    required this.name,
    required this.buildingId,
    required this.sortNumber,
    required this.section,
    required this.routeNumber,
    required this.hasYesStatus,
    required this.isExpanded,
    required this.floors,
    required this.buildingNumber,
  });

  int get totalBottles =>
      floors.values.fold(0, (total, floor) => total + floor.totalBottles);

  List<Floor> get floorsList {
    final list = floors.values.toList();

    list.sort((a, b) {
      int getSortValue(String name) {
        if (name.toUpperCase() == 'G') return 0;
        return int.tryParse(name) ?? 999; // Non-numeric values go last
      }

      return getSortValue(a.name).compareTo(getSortValue(b.name));
    });

    return list;
  }


  // List<Floor> get floorsList {
  //   final list = floors.values.toList();
  //   list.sort((a, b) {
  //     int? aNum = int.tryParse(a.name);
  //     int? bNum = int.tryParse(b.name);
  //     if (aNum != null && bNum != null) {
  //       return aNum.compareTo(bNum);
  //     }
  //     return a.name.compareTo(b.name);
  //   });
  //   return list;
  // }

  // Copy the Building with optionally modified properties.
  Building copyWith({
    String? name,
    String? buildingId,
    int? sortNumber,
    String? section,
    String? routeNumber,
    bool? hasYesStatus,
    bool? isExpanded,
    Map<String, Floor>? floors,
    String? buildingNumber,
  }) {
    return Building(
      name: name ?? this.name,
      buildingId: buildingId ?? this.buildingId,
      sortNumber: sortNumber ?? this.sortNumber,
      section: section?? this.section,
      routeNumber: routeNumber?? this.routeNumber,
      hasYesStatus: hasYesStatus ?? this.hasYesStatus,
      isExpanded: isExpanded ?? this.isExpanded,
      floors: floors ?? this.floors,
      buildingNumber: buildingNumber ?? this.buildingNumber,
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

  /// Calculate total bottles on this floor.
  int get totalBottles =>
      enquiries.fold(0, (sum, enquiry) => sum + enquiry.dsrBottles);

  // Copy the Floor with optionally modified properties.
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
