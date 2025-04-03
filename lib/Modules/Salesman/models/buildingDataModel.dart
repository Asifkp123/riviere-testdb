import '../../Sales Executive/models/EnquiryModel.dart';

class BuildingsData {
  final Map<String, Building> buildings;

  BuildingsData({required this.buildings});

  BuildingsData copyWith({Map<String, Building>? buildings}) {
    return BuildingsData(
      buildings: buildings ?? this.buildings,
    );
  }

  /// Create BuildingsData from raw enquiries data.
  factory BuildingsData.fromEnquiries(List<Map<String, dynamic>> rawEnquiries) {
    // Convert raw data to Enquiry objects
    List<EnquiryModel> enquiries =
    rawEnquiries.map((data) => EnquiryModel.fromMap(data)).toList();

    // Organize into buildings and floors
    Map<String, Map<String, List<EnquiryModel>>> organizedData = {};

    // First pass: organize enquiries by building and floor
    for (var enquiry in enquiries) {
      String building = enquiry.buildingName;
      String floor = enquiry.floor;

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
      buildings[buildingName] = Building(
        name: buildingName,
        isExpanded: false,
        floors: floors,
      );
    });

    return BuildingsData(buildings: buildings);
  }

  /// Returns the total bottles across all buildings.
  int get totalBottles =>
      buildings.values.fold(0, (total, building) => total + building.totalBottles);

  /// Returns a sorted list of buildings.
  List<Building> get buildingsList {
    final list = buildings.values.toList();
    list.sort((a, b) => a.name.compareTo(b.name));
    return list;
  }

  BuildingsData searchEnquiries(String query) {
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

    return BuildingsData(buildings: filteredBuildings);
  }
}

class Building {
  final String name;
  final bool isExpanded;
  final Map<String, Floor> floors;

  Building({
    required this.name,
    required this.isExpanded,
    required this.floors,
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

  // Copy the Building with optionally modified properties.
  Building copyWith({
    String? name,
    bool? isExpanded,
    Map<String, Floor>? floors,
  }) {
    return Building(
      name: name ?? this.name,
      isExpanded: isExpanded ?? this.isExpanded,
      floors: floors ?? this.floors,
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
      enquiries.fold(0, (sum, enquiry) => sum + enquiry.requiredBottles);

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
