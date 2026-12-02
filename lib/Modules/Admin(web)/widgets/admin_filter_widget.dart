import 'package:flutter/material.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';

// ==================================================================
// ADMIN FILTER MODEL
// ==================================================================
class AdminFilterModel {
  final DateTimeRange? dateRange;
  final String? region;
  final String? route;
  final String? staffType; // e.g. 'Sales Executive', 'Customer Care', 'Salesman'
  final String? staffTypeHeading;
  final String? staff;
  final String? location;
  final String? buildingName;
  final String? buildingNumber;
  final String? customerType;
  final String? status;
  final String? product;
  final String? serviceDay;
  final bool isFoc;
  final bool isMfoc;
  final bool isPetBottle;
  final String? price;
  final String? dsrBottles;

  const AdminFilterModel({
    this.dateRange,
    this.region,
    this.route,
    this.staffType,
    this.staffTypeHeading,
    this.staff,
    this.location,
    this.buildingName,
    this.buildingNumber,
    this.customerType,
    this.status,
    this.product,
    this.serviceDay,
    this.isFoc = false,
    this.isMfoc = false,
    this.isPetBottle = false,
    this.price,
    this.dsrBottles,
  });

  bool get hasAnyFilter =>
      dateRange != null ||
      (region != null && region!.trim().isNotEmpty && region != 'All') ||
      (route != null && route!.trim().isNotEmpty && route != 'All') ||
      (staffType != null &&
          staffType!.trim().isNotEmpty &&
          staffType != 'All') ||
      (staff != null &&
          staff!.trim().isNotEmpty &&
          staff != 'All' &&
          staff != 'No staff found') ||
      (location != null &&
          location!.trim().isNotEmpty &&
          location != 'All' &&
          location != 'Select Location') ||
      (buildingName != null && buildingName!.trim().isNotEmpty) ||
      (buildingNumber != null && buildingNumber!.trim().isNotEmpty) ||
      (customerType != null &&
          customerType!.trim().isNotEmpty &&
          customerType != 'All') ||
      (status != null && status!.trim().isNotEmpty && status != 'All') ||
      (product != null && product!.trim().isNotEmpty && product != 'All') ||
      (serviceDay != null &&
          serviceDay!.trim().isNotEmpty &&
          serviceDay != 'All') ||
      isFoc ||
      isMfoc ||
      isPetBottle ||
      (price != null && price!.trim().isNotEmpty) ||
      (dsrBottles != null && dsrBottles!.trim().isNotEmpty);
}

// ==================================================================
// ADMIN FILTER WIDGET (MODAL POPUP DIALOG - PAGE CONFIGURABLE)
// ==================================================================
class AdminFilterWidget extends StatefulWidget {
  final AdminFilterModel? initialFilter;
  final String title;

  // Page-based Visibility Flags
  final bool showDate;
  final bool showRegion;
  final bool showRoute;
  final bool showStaffType;
  final bool showStaff;
  final bool showLocation;
  final bool showBuildingDetails;
  final bool requireRegionOrLocationForBuildings;
  final bool showCustomerType;
  final bool showStatus;
  final bool showProduct;
  final bool showServiceDay;
  final bool showFoc;
  final bool showMFoc;
  final bool showPetBottle;
  final bool showPrice;
  final bool showDsrBottles;

  // Custom Headings
  final String dateHeading;
  final String regionHeading;
  final String routeHeading;
  final String staffTypeHeading;
  final String staffHeading;
  final String locationHeading;
  final String customerTypeHeading;
  final String statusHeading;
  final String productHeading;
  final String serviceDayHeading;

  // Option Lists
  final List<String> regions;
  final List<String> routes;
  final List<String> staffTypes;
  final List<String> staffs;
  final List<String> locations;
  final List<String> buildingNames;
  final List<String> buildingNumbers;
  final List<String> customerTypes;
  final List<String> statusList;
  final List<String> products;
  final List<String> serviceDays;

  // Dynamic Callbacks
  final List<String> Function(String? region)? onGetRoutesByRegion;
  final List<String> Function(String? region)? onGetLocationsByRegion;
  final Future<List<String>> Function(String? region, String? route)?
      onGetLocationsByRegionAndRoute;
  final Future<List<String>> Function(String? region, String? route)?
      onGetBuildingNamesByRegionAndRoute;
  final Future<List<String>> Function(String? region, String? route)?
      onGetBuildingNumbersByRegionAndRoute;
  final Future<List<String>> Function(
      String? staffType, String? region, String? route)? onFetchStaffs;
  final ValueChanged<String?>? onRegionChanged;
  final ValueChanged<String?>? onRouteChange;
  final ValueChanged<String?>? onLocationChanged;
  final VoidCallback? onReset;
  final bool showResetButton;

  const AdminFilterWidget({
    super.key,
    this.initialFilter,
    this.title = 'Filters',
    // Visibility flags
    this.showDate = true,
    this.showRegion = true,
    this.showRoute = true,
    this.showStaffType = true,
    this.showStaff = true,
    this.showLocation = true,
    this.showBuildingDetails = true,
    this.requireRegionOrLocationForBuildings = false,
    this.showCustomerType = false,
    this.showStatus = false,
    this.showProduct = false,
    this.showServiceDay = false,
    this.showFoc = false,
    this.showMFoc = false,
    this.showPetBottle = false,
    this.showPrice = false,
    this.showDsrBottles = false,
    this.showResetButton = false,
    // Custom Headings
    this.dateHeading = 'Date',
    this.regionHeading = 'Region',
    this.routeHeading = 'Route',
    this.staffTypeHeading = 'Enquiry By',
    this.staffHeading = 'Select Staff',
    this.locationHeading = 'Location',
    this.customerTypeHeading = 'Customer Type',
    this.statusHeading = 'Status',
    this.productHeading = 'Products',
    this.serviceDayHeading = 'Service Day',
    // Options
    this.regions = const [],
    this.routes = const [],
    this.staffTypes = const [
      'Sales Executive',
      'Customer Care',
      'Salesman',
    ],
    this.staffs = const [],
    this.locations = const [],
    this.buildingNames = const [],
    this.buildingNumbers = const [],
    this.customerTypes = const [],
    this.statusList = const [],
    this.products = const [],
    this.serviceDays = const [
      'Sunday',
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
    ],
    // Callbacks
    this.onGetRoutesByRegion,
    this.onGetLocationsByRegion,
    this.onGetLocationsByRegionAndRoute,
    this.onGetBuildingNamesByRegionAndRoute,
    this.onGetBuildingNumbersByRegionAndRoute,
    this.onFetchStaffs,
    this.onRegionChanged,
    this.onRouteChange,
    this.onLocationChanged,
    this.onReset,
  });

  @override
  State<AdminFilterWidget> createState() => _AdminFilterWidgetState();
}

class _AdminFilterWidgetState extends State<AdminFilterWidget> {
  DateTimeRange? selectedDateRange;
  String? selectedRegion;
  String? selectedRoute;
  String? selectedStaffType;
  String? selectedStaff;
  String? selectedLocation;
  String? selectedBuildingName;
  String? selectedBuildingNumber;
  String? selectedCustomerType;
  String? selectedStatus;
  String? selectedProduct;
  String? selectedServiceDay;
  bool isFoc = false;
  bool isMfoc = false;
  bool isPetBottle = false;
  late TextEditingController priceController;
  late TextEditingController dsrBottlesController;

  List<String> currentRoutes = [];
  List<String> currentLocations = [];
  List<String> currentBuildingNames = [];
  List<String> currentBuildingNumbers = [];
  List<String> currentStaffs = [];
  bool isLoadingLocations = false;
  bool isLoadingBuildings = false;
  bool isLoadingStaffs = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialFilter != null) {
      final f = widget.initialFilter!;
      selectedDateRange = f.dateRange;
      selectedRegion = f.region;
      selectedRoute = f.route;
      selectedStaffType = f.staffType;
      selectedStaff = f.staff;
      selectedLocation = f.location;
      selectedBuildingName = f.buildingName;
      selectedBuildingNumber = f.buildingNumber;
      selectedCustomerType = f.customerType;
      selectedStatus = f.status;
      selectedProduct = f.product;
      selectedServiceDay = f.serviceDay;
      isFoc = f.isFoc;
      isMfoc = f.isMfoc;
      isPetBottle = f.isPetBottle;
      priceController = TextEditingController(text: f.price ?? '');
      dsrBottlesController = TextEditingController(text: f.dsrBottles ?? '');
    } else {
      priceController = TextEditingController();
      dsrBottlesController = TextEditingController();
    }

    currentRoutes = widget.onGetRoutesByRegion != null
        ? widget.onGetRoutesByRegion!(selectedRegion)
        : List.from(widget.routes);

    currentLocations = widget.onGetLocationsByRegion != null
        ? widget.onGetLocationsByRegion!(selectedRegion)
        : List.from(widget.locations);

    currentBuildingNames = List.from(widget.buildingNames);
    currentBuildingNumbers = List.from(widget.buildingNumbers);

    currentStaffs = List.from(widget.staffs);

    if (widget.onFetchStaffs != null && currentStaffs.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _updateStaffs();
      });
    }
  }

  @override
  void didUpdateWidget(covariant AdminFilterWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.routes != oldWidget.routes ||
        widget.onGetRoutesByRegion != oldWidget.onGetRoutesByRegion) {
      currentRoutes = widget.onGetRoutesByRegion != null
          ? widget.onGetRoutesByRegion!(selectedRegion)
          : List.from(widget.routes);
    }
    if (widget.locations != oldWidget.locations ||
        widget.onGetLocationsByRegion != oldWidget.onGetLocationsByRegion) {
      currentLocations = widget.onGetLocationsByRegion != null
          ? widget.onGetLocationsByRegion!(selectedRegion)
          : List.from(widget.locations);
    }
    if (widget.staffs != oldWidget.staffs) {
      currentStaffs = List.from(widget.staffs);
    }
  }

  @override
  void dispose() {
    priceController.dispose();
    dsrBottlesController.dispose();
    super.dispose();
  }

  Future<void> _loadLocations() async {
    if (widget.onGetLocationsByRegionAndRoute == null) return;

    final bool hasRegion = selectedRegion != null &&
        selectedRegion!.isNotEmpty &&
        selectedRegion != 'All' &&
        selectedRegion != 'Region';
    final bool hasRoute = selectedRoute != null &&
        selectedRoute!.isNotEmpty &&
        selectedRoute != 'All' &&
        selectedRoute != 'Route';

    if (!hasRegion && !hasRoute) {
      if (mounted) {
        setState(() {
          currentLocations = List.from(widget.locations);
        });
      }
      return;
    }

    if (currentLocations.isNotEmpty) return;

    setState(() {
      isLoadingLocations = true;
    });

    try {
      final list = await widget.onGetLocationsByRegionAndRoute!(
          selectedRegion, selectedRoute);
      if (mounted) {
        setState(() {
          currentLocations = list;
          if (selectedLocation != null &&
              !currentLocations.contains(selectedLocation)) {
            selectedLocation = null;
          }
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          currentLocations = [];
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoadingLocations = false;
        });
      }
    }
  }

  Future<void> _loadBuildings() async {
    if (widget.onGetBuildingNamesByRegionAndRoute == null &&
        widget.onGetBuildingNumbersByRegionAndRoute == null) {
      return;
    }

    final bool hasRegion = selectedRegion != null &&
        selectedRegion!.isNotEmpty &&
        selectedRegion != 'All' &&
        selectedRegion != 'Region';
    final bool hasRoute = selectedRoute != null &&
        selectedRoute!.isNotEmpty &&
        selectedRoute != 'All' &&
        selectedRoute != 'Route';

    if (!hasRegion && !hasRoute) {
      if (mounted) {
        setState(() {
          currentBuildingNames = List.from(widget.buildingNames);
          currentBuildingNumbers = List.from(widget.buildingNumbers);
        });
      }
      return;
    }

    if (currentBuildingNames.isNotEmpty || currentBuildingNumbers.isNotEmpty) {
      return;
    }

    setState(() {
      isLoadingBuildings = true;
    });

    try {
      final namesFuture = widget.onGetBuildingNamesByRegionAndRoute != null
          ? widget.onGetBuildingNamesByRegionAndRoute!(
              selectedRegion, selectedRoute)
          : Future.value(<String>[]);
      final numbersFuture = widget.onGetBuildingNumbersByRegionAndRoute != null
          ? widget.onGetBuildingNumbersByRegionAndRoute!(
              selectedRegion, selectedRoute)
          : Future.value(<String>[]);

      final results = await Future.wait([namesFuture, numbersFuture]);
      if (mounted) {
        setState(() {
          currentBuildingNames = results[0];
          currentBuildingNumbers = results[1];
          if (selectedBuildingName != null &&
              !currentBuildingNames.contains(selectedBuildingName)) {
            selectedBuildingName = null;
          }
          if (selectedBuildingNumber != null &&
              !currentBuildingNumbers.contains(selectedBuildingNumber)) {
            selectedBuildingNumber = null;
          }
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          currentBuildingNames = [];
          currentBuildingNumbers = [];
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoadingBuildings = false;
        });
      }
    }
  }

  Future<void> _updateStaffs() async {
    if (widget.onFetchStaffs != null) {
      setState(() {
        isLoadingStaffs = true;
      });
      try {
        final fetched = await widget.onFetchStaffs!(
          selectedStaffType,
          selectedRegion,
          selectedRoute,
        );
        if (mounted) {
          setState(() {
            currentStaffs = fetched.isEmpty ? ['No staff found'] : fetched;
            if (selectedStaff != null &&
                !currentStaffs.contains(selectedStaff)) {
              selectedStaff = null;
            }
          });
        }
      } catch (_) {}
      if (mounted) {
        setState(() {
          isLoadingStaffs = false;
        });
      }
    }
  }

  bool get _canShowBuildings =>
      widget.showBuildingDetails &&
      (!widget.requireRegionOrLocationForBuildings ||
          ((selectedRegion != null &&
                  selectedRegion!.isNotEmpty &&
                  selectedRegion != 'All') ||
              (selectedLocation != null &&
                  selectedLocation!.isNotEmpty &&
                  selectedLocation != 'All' &&
                  selectedLocation != 'Select Location')));

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 15,
      ),
      child: Container(
        width: 820,
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.85,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ========================================================
            // HEADER
            // ========================================================
            Container(
              height: 64,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Color(0xFFE5E5E5),
                  ),
                ),
              ),
              child: Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      height: 28,
                      width: 28,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF1F3F5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 17,
                        color: Color(0xFF364152),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(width: 28),
                ],
              ),
            ),

            // ========================================================
            // FILTER CONTENT
            // ========================================================
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  35,
                  20,
                  35,
                  20,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. DATE
                    if (widget.showDate) ...[
                      DateFilterWidget(
                        width: 175,
                        heading: widget.dateHeading,
                        hintText: 'Select Date Range',
                        selectedDateRange: selectedDateRange,
                        onChanged: (value) {
                          setState(() {
                            selectedDateRange = value;
                          });
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 2. REGION
                    if (widget.showRegion && widget.regions.isNotEmpty) ...[
                      ChipFilterWidget(
                        heading: widget.regionHeading,
                        items: widget.regions,
                        selectedValue: selectedRegion,
                        onChanged: (value) {
                          setState(() {
                            selectedRegion = value;
                            if (widget.onGetRoutesByRegion != null) {
                              currentRoutes =
                                  widget.onGetRoutesByRegion!(selectedRegion);
                              if (selectedRoute != null &&
                                  !currentRoutes.contains(selectedRoute)) {
                                selectedRoute = null;
                              }
                            }
                            if (widget.onGetLocationsByRegion != null) {
                              currentLocations = widget
                                  .onGetLocationsByRegion!(selectedRegion);
                              if (selectedLocation != null &&
                                  !currentLocations.contains(selectedLocation)) {
                                selectedLocation = null;
                              }
                            }
                            if (widget.onGetLocationsByRegionAndRoute != null) {
                              currentLocations = [];
                              selectedLocation = null;
                            }
                            if (widget.onGetBuildingNamesByRegionAndRoute !=
                                    null ||
                                widget.onGetBuildingNumbersByRegionAndRoute !=
                                    null) {
                              currentBuildingNames = [];
                              currentBuildingNumbers = [];
                              selectedBuildingName = null;
                              selectedBuildingNumber = null;
                            }
                          });
                          _updateStaffs();
                          widget.onRegionChanged?.call(value);
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 3. STATUS (Optional per page)
                    if (widget.showStatus &&
                        widget.statusList.isNotEmpty) ...[
                      ChipFilterWidget(
                        heading: widget.statusHeading,
                        items: widget.statusList,
                        selectedValue: selectedStatus,
                        onChanged: (value) {
                          setState(() {
                            selectedStatus = value;
                          });
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 4. CUSTOMER TYPE (Optional per page)
                    if (widget.showCustomerType &&
                        widget.customerTypes.isNotEmpty) ...[
                      ChipFilterWidget(
                        heading: widget.customerTypeHeading,
                        items: widget.customerTypes,
                        selectedValue: selectedCustomerType,
                        onChanged: (value) {
                          setState(() {
                            selectedCustomerType = value;
                          });
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 5. ROUTE
                    if (widget.showRoute) ...[
                      SearchableDropdownFilterWidget(
                        width: 170,
                        heading: widget.routeHeading,
                        hintText: 'Select Route',
                        items: currentRoutes,
                        selectedValue: selectedRoute,
                        onChanged: (value) {
                          setState(() {
                            selectedRoute = value;
                            if (widget.onGetLocationsByRegionAndRoute != null) {
                              currentLocations = [];
                              selectedLocation = null;
                            }
                            if (widget.onGetBuildingNamesByRegionAndRoute !=
                                    null ||
                                widget.onGetBuildingNumbersByRegionAndRoute !=
                                    null) {
                              currentBuildingNames = [];
                              currentBuildingNumbers = [];
                              selectedBuildingName = null;
                              selectedBuildingNumber = null;
                            }
                          });
                          _updateStaffs();
                          widget.onRouteChange?.call(value);
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 6. ENQUIRY BY / STAFF TYPE
                    if (widget.showStaffType &&
                        widget.staffTypes.isNotEmpty) ...[
                      ChipFilterWidget(
                        heading: widget.staffTypeHeading,
                        items: widget.staffTypes,
                        selectedValue: selectedStaffType,
                        onChanged: (value) {
                          setState(() {
                            selectedStaffType = value;
                          });
                          _updateStaffs();
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 7. SELECT STAFF, LOCATION, PRODUCTS, SERVICE DAY
                    if (widget.showStaff ||
                        widget.showLocation ||
                        widget.showProduct ||
                        widget.showServiceDay) ...[
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          if (widget.showStaff)
                            SearchableDropdownFilterWidget(
                              width: 220,
                              heading: widget.staffHeading,
                              hintText: isLoadingStaffs
                                  ? 'Loading...'
                                  : 'Select Staff',
                              items: currentStaffs,
                              selectedValue: selectedStaff,
                              onChanged: (value) {
                                setState(() {
                                  selectedStaff = value;
                                });
                              },
                            ),
                          if (widget.showLocation)
                            SearchableDropdownFilterWidget(
                              width: 220,
                              heading: widget.locationHeading,
                              hintText: isLoadingLocations
                                  ? 'Loading...'
                                  : (widget.onGetLocationsByRegionAndRoute !=
                                              null &&
                                          (selectedRegion == null ||
                                              selectedRegion!.isEmpty ||
                                              selectedRegion == 'All') &&
                                          (selectedRoute == null ||
                                              selectedRoute!.isEmpty ||
                                              selectedRoute == 'All')
                                      ? 'Select Region or Route first'
                                      : 'Select Location'),
                              items: currentLocations.isNotEmpty
                                  ? currentLocations
                                  : widget.locations,
                              selectedValue: selectedLocation,
                              isLoading: isLoadingLocations,
                              onOpen:
                                  widget.onGetLocationsByRegionAndRoute != null
                                      ? _loadLocations
                                      : null,
                              onChanged: (value) {
                                setState(() {
                                  selectedLocation = value;
                                });
                                widget.onLocationChanged?.call(value);
                              },
                            ),
                          if (widget.showProduct)
                            SearchableDropdownFilterWidget(
                              width: 220,
                              heading: widget.productHeading,
                              hintText: 'Select Product',
                              items: widget.products,
                              selectedValue: selectedProduct,
                              onChanged: (value) {
                                setState(() {
                                  selectedProduct = value;
                                });
                              },
                            ),
                          if (widget.showServiceDay)
                            SearchableDropdownFilterWidget(
                              width: 180,
                              heading: widget.serviceDayHeading,
                              hintText: 'Select Service Day',
                              items: widget.serviceDays,
                              selectedValue: selectedServiceDay,
                              onChanged: (value) {
                                setState(() {
                                  selectedServiceDay = value;
                                });
                              },
                            ),
                        ],
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 8. BUILDING DETAILS
                    if (_canShowBuildings) ...[
                      const Text(
                        'Building Details',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          SearchableDropdownFilterWidget(
                            width: 175,
                            heading: '',
                            hintText: isLoadingBuildings
                                ? 'Loading...'
                                : 'Enter Building Name',
                            items: currentBuildingNames.isNotEmpty
                                ? currentBuildingNames
                                : widget.buildingNames,
                            selectedValue: selectedBuildingName,
                            isLoading: isLoadingBuildings,
                            onOpen: widget.onGetBuildingNamesByRegionAndRoute !=
                                    null
                                ? _loadBuildings
                                : null,
                            onChanged: (value) {
                              setState(() {
                                selectedBuildingName = value;
                              });
                            },
                          ),
                          SearchableDropdownFilterWidget(
                            width: 160,
                            heading: '',
                            hintText: isLoadingBuildings
                                ? 'Loading...'
                                : 'Enter Building No.',
                            items: currentBuildingNumbers.isNotEmpty
                                ? currentBuildingNumbers
                                : widget.buildingNumbers,
                            selectedValue: selectedBuildingNumber,
                            isLoading: isLoadingBuildings,
                            onOpen:
                                widget.onGetBuildingNumbersByRegionAndRoute !=
                                        null
                                    ? _loadBuildings
                                    : null,
                            onChanged: (value) {
                              setState(() {
                                selectedBuildingNumber = value;
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 9. OTHERS (FOC, MFOC, Pet Bottle Customer, Price, DSR Bottles)
                    if (widget.showFoc ||
                        widget.showMFoc ||
                        widget.showPetBottle ||
                        widget.showPrice ||
                        widget.showDsrBottles) ...[
                      const Text(
                        'Others',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (widget.showFoc)
                            SelectableChipWidget(
                              label: 'FOC',
                              isSelected: isFoc,
                              onTap: () {
                                setState(() {
                                  isFoc = !isFoc;
                                });
                              },
                            ),
                          if (widget.showMFoc)
                            SelectableChipWidget(
                              label: 'MFOC',
                              isSelected: isMfoc,
                              onTap: () {
                                setState(() {
                                  isMfoc = !isMfoc;
                                });
                              },
                            ),
                          if (widget.showPetBottle)
                            SelectableChipWidget(
                              label: 'Pet Bottle Customer',
                              isSelected: isPetBottle,
                              onTap: () {
                                setState(() {
                                  isPetBottle = !isPetBottle;
                                });
                              },
                            ),
                          if (widget.showPrice)
                            PillTextFieldWidget(
                              controller: priceController,
                              hintText: 'Price',
                              width: 140,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                            ),
                          if (widget.showDsrBottles)
                            PillTextFieldWidget(
                              controller: dsrBottlesController,
                              hintText: 'DSR Bottles',
                              width: 140,
                              keyboardType: TextInputType.number,
                            ),
                        ],
                      ),
                      const SizedBox(height: 18),
                    ],
                  ],
                ),
              ),
            ),

            // ========================================================
            // BOTTOM BUTTONS
            // ========================================================
            Container(
              height: 68,
              padding: const EdgeInsets.symmetric(horizontal: 26),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: Color(0xFFE5E5E5),
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // CANCEL
                  SizedBox(
                    height: 43,
                    width: 108,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: Color(0xFF304BA5),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          color: Color(0xFF304BA5),
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),

                  // APPLY
                  SizedBox(
                    height: 43,
                    width: 108,
                    child: ElevatedButton(
                      onPressed: () {
                        final priceText = priceController.text.trim();
                        final dsrText = dsrBottlesController.text.trim();
                        final result = AdminFilterModel(
                          dateRange: selectedDateRange,
                          region: selectedRegion,
                          route: selectedRoute,
                          staffType: selectedStaffType,
                          staffTypeHeading: widget.staffTypeHeading,
                          staff: selectedStaff,
                          location: selectedLocation,
                          buildingName: selectedBuildingName,
                          buildingNumber: selectedBuildingNumber,
                          customerType: selectedCustomerType,
                          status: selectedStatus,
                          product: selectedProduct,
                          serviceDay: selectedServiceDay,
                          isFoc: isFoc,
                          isMfoc: isMfoc,
                          isPetBottle: isPetBottle,
                          price: priceText.isEmpty ? null : priceText,
                          dsrBottles: dsrText.isEmpty ? null : dsrText,
                        );

                        Navigator.pop(context, result);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF304BA5),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),
                      child: const Text(
                        'Apply',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================================================================
// ADMIN APPLIED FILTERS PILLS WIDGET
// ==================================================================
class AdminAppliedFiltersWidget extends StatelessWidget {
  final AdminFilterModel? appliedFilters;

  const AdminAppliedFiltersWidget({
    super.key,
    this.appliedFilters,
  });

  @override
  Widget build(BuildContext context) {
    if (appliedFilters == null) return const SizedBox.shrink();

    final List<String> activeFilters = [];

    if (appliedFilters!.region != null &&
        appliedFilters!.region!.trim().isNotEmpty &&
        appliedFilters!.region != 'All') {
      activeFilters.add('Region: ${appliedFilters!.region}');
    }
    if (appliedFilters!.route != null &&
        appliedFilters!.route!.trim().isNotEmpty &&
        appliedFilters!.route != 'All') {
      activeFilters.add('Route: ${appliedFilters!.route}');
    }
    if (appliedFilters!.status != null &&
        appliedFilters!.status!.trim().isNotEmpty &&
        appliedFilters!.status != 'All') {
      activeFilters.add('Status: ${appliedFilters!.status}');
    }
    if (appliedFilters!.customerType != null &&
        appliedFilters!.customerType!.trim().isNotEmpty &&
        appliedFilters!.customerType != 'All') {
      activeFilters.add('Customer Type: ${appliedFilters!.customerType}');
    }
    if (appliedFilters!.serviceDay != null &&
        appliedFilters!.serviceDay!.trim().isNotEmpty &&
        appliedFilters!.serviceDay != 'All') {
      activeFilters.add('Service Day: ${appliedFilters!.serviceDay}');
    }
    if (appliedFilters!.staffType != null &&
        appliedFilters!.staffType!.trim().isNotEmpty &&
        appliedFilters!.staffType != 'All') {
      final heading = appliedFilters!.staffTypeHeading ?? 'Enquiry By';
      activeFilters.add('$heading: ${appliedFilters!.staffType}');
    }
    if (appliedFilters!.staff != null &&
        appliedFilters!.staff!.trim().isNotEmpty &&
        appliedFilters!.staff != 'All' &&
        appliedFilters!.staff != 'No staff found') {
      activeFilters.add('Staff: ${appliedFilters!.staff}');
    }
    if (appliedFilters!.location != null &&
        appliedFilters!.location!.trim().isNotEmpty &&
        appliedFilters!.location != 'All' &&
        appliedFilters!.location != 'Select Location') {
      activeFilters.add('Location: ${appliedFilters!.location}');
    }
    if (appliedFilters!.product != null &&
        appliedFilters!.product!.trim().isNotEmpty &&
        appliedFilters!.product != 'All') {
      activeFilters.add('Product: ${appliedFilters!.product}');
    }
    if (appliedFilters!.buildingName != null &&
        appliedFilters!.buildingName!.trim().isNotEmpty) {
      activeFilters.add('Building: ${appliedFilters!.buildingName}');
    }
    if (appliedFilters!.buildingNumber != null &&
        appliedFilters!.buildingNumber!.trim().isNotEmpty) {
      activeFilters.add('Building No: ${appliedFilters!.buildingNumber}');
    }
    if (appliedFilters!.isFoc) {
      activeFilters.add('FOC');
    }
    if (appliedFilters!.isMfoc) {
      activeFilters.add('MFOC');
    }
    if (appliedFilters!.isPetBottle) {
      activeFilters.add('Pet Bottle Customer');
    }
    if (appliedFilters!.price != null &&
        appliedFilters!.price!.trim().isNotEmpty) {
      activeFilters.add('Price: ${appliedFilters!.price}');
    }
    if (appliedFilters!.dsrBottles != null &&
        appliedFilters!.dsrBottles!.trim().isNotEmpty) {
      activeFilters.add('DSR Bottles: ${appliedFilters!.dsrBottles}');
    }
    if (appliedFilters!.dateRange != null) {
      final start = appliedFilters!.dateRange!.start;
      final end = appliedFilters!.dateRange!.end;
      final startDay = start.day.toString().padLeft(2, '0');
      final startMonth = start.month.toString().padLeft(2, '0');
      final startYear = start.year.toString();
      final endDay = end.day.toString().padLeft(2, '0');
      final endMonth = end.month.toString().padLeft(2, '0');
      final endYear = end.year.toString();
      activeFilters.add(
        'Date: $startDay/$startMonth/$startYear - $endDay/$endMonth/$endYear',
      );
    }

    if (activeFilters.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: activeFilters.map((filterText) {
            return Container(
              height: 28,
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 9),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F7FA),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFFD9DEE5),
                ),
              ),
              child: Text(
                filterText,
                style: const TextStyle(
                  fontSize: 10,
                  color: Color(0xFF4B5563),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
