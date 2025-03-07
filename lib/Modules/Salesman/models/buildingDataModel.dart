import '../../Sales Executive/models/EnquiryModel.dart';

class BuildingsData {
  final Map<String, Building> buildings;

  BuildingsData({required this.buildings});
  BuildingsData copyWith({Map<String, Building>? buildings}) {
    return BuildingsData(
      buildings: buildings ?? this.buildings,
    );
  }

  factory BuildingsData.fromEnquiries(List<Map<String, dynamic>> rawEnquiries) {
    // Convert raw data to Enquiry objects
    List<EnquiryModel> enquiries = rawEnquiries.map((data) => EnquiryModel.fromMap(data)).toList();

    // Organize into buildings and floors
    Map<String, Map<String, List<EnquiryModel>>> organizedData = {};

    // First pass: organize enquiries by building and floor
    for (var enquiry in enquiries) {
      String building = enquiry.buildingName;
      String floor = enquiry.floor;

      // Initialize the building if it doesn't exist
      if (!organizedData.containsKey(building)) {
        organizedData[building] = {};
      }

      // Initialize the floor if it doesn't exist
      if (!organizedData[building]!.containsKey(floor)) {
        organizedData[building]![floor] = [];
      }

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
  int get totalBottles => buildings.values.fold(0, (total, building) => total + building.totalBottles);
  List<Building> get buildingsList => buildings.values.toList()
    ..sort((a, b) => a.name.compareTo(b.name));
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

  int get totalBottles => floors.values.fold(0, (total, floor) => total + floor.totalBottles);

  List<Floor> get floorsList => floors.values.toList()
    ..sort((a, b) {
      int? aNum = int.tryParse(a.name);
      int? bNum = int.tryParse(b.name);
      if (aNum != null && bNum != null) {
        return aNum.compareTo(bNum);
      }
      return a.name.compareTo(b.name);
    });

  // Add the missing copyWith method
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

  // Calculate total bottles on this floor
  int get totalBottles => enquiries.fold(0, (sum, enquiry) => sum + enquiry.requiredBottles);

  // Add the missing copyWith method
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


