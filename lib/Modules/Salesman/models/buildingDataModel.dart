import '../../Sales Executive/models/EnquiryModel.dart';

class BuildingsData {
  final Map<String, Building> buildings;

  BuildingsData({required this.buildings});

  BuildingsData copyWith({Map<String, Building>? buildings}) {
    return BuildingsData(
      buildings: buildings ?? this.buildings,
    );
  }

  /// UPDATED: Added selectedIds + shareType maps
  factory BuildingsData.fromEnquiries(
      List<Map<String, dynamic>> rawEnquiries,
      List<String> buildingIdsWithYesStatus,
      Map<String, List<String>> selectedIdsByBuilding,
      Map<String, String> shareTypeByBuilding,
      ) {
    print('📦 BuildingsData.fromEnquiries called with ${rawEnquiries.length} raw enquiries');

    // Convert raw data to EnquiryModel
    List<EnquiryModel> enquiries = rawEnquiries.map((data) {
      try {
        EnquiryModel enquiry = EnquiryModel.fromMap(data);

        if (enquiry.customerId.isEmpty || enquiry.buildingName.trim().isEmpty) {
          return null;
        }
        return enquiry;
      } catch (e) {
        print('❌ Error parsing enquiry: $e');
        return null;
      }
    }).where((e) => e != null).cast<EnquiryModel>().toList();

    print('✅ Valid enquiries after filtering: ${enquiries.length}');

    // 🔥 DON'T FILTER - Keep ALL enquiries
    // The UI will handle showing/hiding based on selectedCustomerIds

    // Organize by building → floors
    Map<String, Map<String, List<EnquiryModel>>> organizedData = {};

    for (var enquiry in enquiries) {
      String building =  "${enquiry.buildingId}_${enquiry.buildingNumber}";
      String floor = enquiry.floor.isNotEmpty ? enquiry.floor : 'Unknown';

      organizedData.putIfAbsent(building, () => {});
      organizedData[building]!.putIfAbsent(floor, () => []);
      organizedData[building]![floor]!.add(enquiry);
    }

    Map<String, Building> buildings = {};

    organizedData.forEach((buildingKey, floorsMap) {
      Map<String, Floor> floors = {};

      floorsMap.forEach((floorName, floorEnquiries) {
        floors[floorName] = Floor(
          name: floorName,
          floorExpanded: false,
          enquiries: floorEnquiries,
        );
      });

      String buildingId = floorsMap.values.first.first.buildingId;
      String name = floorsMap.values.first.first.buildingName;
      String buildingNumber = floorsMap.values.first.first.buildingNumber;
      String section = floorsMap.values.first.first.section;
      String routeNumber = floorsMap.values.first.first.route;
      int sortNumbers = floorsMap.values.first.first.sortNumber;
      String location = floorsMap.values.first.first.location;

      bool hasYes = buildingIdsWithYesStatus.contains(buildingId);
      List<String> selectedIds = selectedIdsByBuilding[buildingId] ?? [];
      String shareType = shareTypeByBuilding[buildingId] ?? "FULL";

      buildings[buildingKey] = Building(
        key:buildingKey ,
        name: name, // 👈 UI shows this
        buildingId: buildingId,
        sortNumber: sortNumbers,
        section: section,
        routeNumber: routeNumber,
        hasYesStatus: hasYes,
        isExpanded: false,
        floors: floors,
        buildingNumber: buildingNumber,
        selectedCustomerIds: selectedIds,
        shareType: shareType,
        location: location,
      );
    });

    return BuildingsData(buildings: buildings);
  }  int get totalBottles =>
      buildings.values.fold(0, (total, building) => total + building.totalBottles);

  List<Building> get buildingsList => buildings.values.toList();

  BuildingsData searchEnquiries(String query, bool isLocationSearch) {
    final trimmedQuery = query.trim().toLowerCase();
    if (trimmedQuery.isEmpty) return this;

    final Map<String, Building> filteredBuildings = {};

    buildings.forEach((buildingName, building) {
      final lowerBuildingName = buildingName.toLowerCase();

      if (lowerBuildingName.contains(trimmedQuery)) {
        filteredBuildings[buildingName] = building;
        return;
      }

      final Map<String, Floor> matchedFloors = {};

      building.floors.forEach((floorName, floor) {
        final matchedEnquiries = floor.enquiries.where((enquiry) {
          final name = enquiry.customerName.toLowerCase();
          final phone = enquiry.customerPhone.toLowerCase();
          final location = enquiry.location.toLowerCase();
          if (isLocationSearch) {
            return location.contains(trimmedQuery);
          }

          return name.contains(trimmedQuery) || phone.contains(trimmedQuery);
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
      final totalCustomers =
      building.floors.values.fold(0, (total, floor) => total + floor.enquiries.length);

      return '''
Building: ${building.name}
- ID: ${building.buildingId}
- Section: ${building.section}
- Route: ${building.routeNumber}
- Floors: $floorCount
- Total Customers: $totalCustomers
- Has Yes Status: ${building.hasYesStatus ? 'Yes' : 'No'}
- SELECTED IDS: ${building.selectedCustomerIds}
- SHARE_TYPE: ${building.shareType}
''';
    }).join('\n');
  }
}

class Building {
  final String key;
  final String name;
  final String buildingId;
  final int sortNumber;
  final String section;
  final String routeNumber;
  final bool hasYesStatus;
  final bool isExpanded;
  final Map<String, Floor> floors;
  final String buildingNumber;
  final String location;

  // ⭐ NEW FIELDS
  final List<String> selectedCustomerIds;
  final String shareType; // FULL / PARTIAL

  Building({
    required this.key,
    required this.name,
    required this.buildingId,
    required this.sortNumber,
    required this.section,
    required this.routeNumber,
    required this.hasYesStatus,
    required this.isExpanded,
    required this.floors,
    required this.buildingNumber,
    required this.selectedCustomerIds,
    required this.shareType,
    required this.location,
  });

  int get totalBottles =>
      floors.values.fold(0, (total, floor) => total + floor.totalBottles);

  List<Floor> get floorsList {
    final list = floors.values.toList();

    list.sort((a, b) {
      int getSortValue(String name) {
        if (name.toUpperCase() == 'G') return 0;
        return int.tryParse(name) ?? 999;
      }

      return getSortValue(a.name).compareTo(getSortValue(b.name));
    });

    return list;
  }

  Building copyWith({
    String? key,
    String? name,
    String? buildingId,
    int? sortNumber,
    String? section,
    String? routeNumber,
    bool? hasYesStatus,
    bool? isExpanded,
    Map<String, Floor>? floors,
    String? buildingNumber,
    List<String>? selectedCustomerIds,
    String? shareType,
    String? location,
  }) {
    return Building(
      key: key??this.key,
      name: name ?? this.name,
      buildingId: buildingId ?? this.buildingId,
      sortNumber: sortNumber ?? this.sortNumber,
      section: section ?? this.section,
      routeNumber: routeNumber ?? this.routeNumber,
      hasYesStatus: hasYesStatus ?? this.hasYesStatus,
      isExpanded: isExpanded ?? this.isExpanded,
      floors: floors ?? this.floors,
      buildingNumber: buildingNumber ?? this.buildingNumber,

      // ⭐ NEW
      selectedCustomerIds: selectedCustomerIds ?? this.selectedCustomerIds,
      shareType: shareType ?? this.shareType,
      location: location ?? this.location,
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
