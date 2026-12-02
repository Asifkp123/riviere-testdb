import 'package:flutter/material.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';

class ReportFilterDialog extends StatefulWidget {
  // ------------------------------------------------------------
  // Which filters should be displayed?
  // ------------------------------------------------------------

  final bool showDate;
  final String? dateHeading;
  final bool showRoute;
  final bool showServiceDay;
  final bool showLocation;
  final bool showStaff;
  final bool showProduct;

  final bool showRegion;
  final bool showShiftedRegion;
  final bool showCustomerCategory;
  final bool showCustomerType;
  final bool showStaffType;
  final bool showCustomerName;
  final bool showStatus;
  final bool showCancelType;

  final bool showBuildingDetails;
  final bool showCreatedDate;
  final bool showPurchaseDate;
  final bool showReactiveDate;
  final bool showInactiveDate;

  // Service Report Filters
  final bool showComplaintType;
  final bool showServiceStatus;
  final bool showCoolerCategory;
  final bool showStandbyStatus;

  final bool showOthers;
  final bool showOneTimeCustomer;
  final bool showFoc;
  final bool showMfoc;
  final bool showConsumptionBottle;
  final bool showDsrBottles;
  final bool showPrice;
  final bool showPetBottleCustomer;
  final bool showPetBottleFoc;

  // ------------------------------------------------------------
  // Dropdown data
  // ------------------------------------------------------------

  final List<String> routes;
  final List<String> Function(String? region)? onGetRoutesByRegion;
  final Future<List<String>> Function(String? region)? onLoadRoutesByRegion;
  final bool showShiftedRoute;
  final List<String> shiftedRoutes;
  final List<String> Function(String? region)? onGetShiftedRoutesByRegion;
  final Future<List<String>> Function(String? region)?
      onLoadShiftedRoutesByRegion;
  final Future<List<String>> Function(String? region, String? staffType)?
      onGetStaffsByRegionAndType;
  final Future<List<String>> Function(
          String? region, String? route, String? staffType)?
      onGetStaffsByRegionRouteAndType;
  final Future<List<String>> Function(String? region, String? route)?
      onGetLocationsByRegionAndRoute;
  final Future<List<String>> Function(String? region, String? route)?
      onGetBuildingNamesByRegionAndRoute;
  final Future<List<String>> Function(String? region, String? route)?
      onGetBuildingNumbersByRegionAndRoute;
  final List<String> serviceDays;
  final List<String> locations;
  final List<String> staffs;
  final String? staffHeading;
  final String? staffHintText;
  final String? staffTypeHeading;
  final List<String> addedByStaffs;
  final String? addedByStaffHeading;
  final String? addedByStaffHintText;
  final String? addedByStaffTypeHeading;
  final List<String> addedByStaffTypes;
  final bool showAddedByStaffType;
  final bool showAddedByStaff;
  final Future<List<String>> Function(String? region, String? type)?
      onGetAddedByStaffsByRegionAndType;
  final Future<List<String>> Function(String? region, String? route, String? type)?
      onGetAddedByStaffsByRegionRouteAndType;
  final List<String> products;
  final Future<List<String>> Function()? onLoadProducts;
  final List<String> buildingNames;
  final List<String> buildingNumbers;

  // ------------------------------------------------------------
  // Chip data
  // ------------------------------------------------------------

  final List<String> regions;
  final List<String>? shiftedRegions;
  final List<String> customerCategories;
  final List<String> customerTypes;
  final List<String> staffTypes;
  final List<String> complaintTypes;
  final List<String> serviceStatuses;
  final List<String> coolerCategories;
  final List<String> standbyStatuses;
  final List<String> statuses;
  final List<String> cancelTypes;

  final ReportFilterModel? initialFilter;

  const ReportFilterDialog({
    super.key,
    this.initialFilter,
    this.shiftedRegions,
    this.showDate = true,
    this.dateHeading,
    this.showRoute = true,
    this.showShiftedRoute = false,
    this.showServiceDay = true,
    this.showLocation = false,
    this.showStaff = true,
    this.showProduct = true,
    this.showRegion = true,
    this.showShiftedRegion = false,
    this.showCustomerCategory = false,
    this.showCustomerType = true,
    this.showStaffType = true,
    this.showAddedByStaffType = false,
    this.showAddedByStaff = false,
    this.showCustomerName = false,
    this.showStatus = false,
    this.showCancelType = false,
    this.showBuildingDetails = true,
    this.showCreatedDate = true,
    this.showPurchaseDate = true,
    this.showReactiveDate = false,
    this.showInactiveDate = false,
    this.showComplaintType = false,
    this.showServiceStatus = false,
    this.showCoolerCategory = false,
    this.showStandbyStatus = false,
    this.showOthers = true,
    this.showOneTimeCustomer = false,
    this.showFoc = true,
    this.showMfoc = true,
    this.showConsumptionBottle = true,
    this.showDsrBottles = true,
    this.showPrice = true,
    this.showPetBottleCustomer = true,
    this.showPetBottleFoc = true,
    this.routes = const [],
    this.onGetRoutesByRegion,
    this.onLoadRoutesByRegion,
    this.shiftedRoutes = const [],
    this.onGetShiftedRoutesByRegion,
    this.onLoadShiftedRoutesByRegion,
    this.onGetStaffsByRegionAndType,
    this.onGetStaffsByRegionRouteAndType,
    this.onGetLocationsByRegionAndRoute,
    this.onGetBuildingNamesByRegionAndRoute,
    this.onGetBuildingNumbersByRegionAndRoute,
    this.serviceDays = const [],
    this.locations = const [],
    this.staffs = const [],
    this.staffHeading,
    this.staffHintText,
    this.staffTypeHeading,
    this.addedByStaffs = const [],
    this.addedByStaffHeading,
    this.addedByStaffHintText,
    this.addedByStaffTypeHeading,
    this.addedByStaffTypes = const [],
    this.onGetAddedByStaffsByRegionAndType,
    this.onGetAddedByStaffsByRegionRouteAndType,
    this.products = const [],
    this.onLoadProducts,
    this.buildingNames = const [],
    this.buildingNumbers = const [],
    this.regions = const [],
    this.customerCategories = const [],
    this.customerTypes = const [],
    this.staffTypes = const [],
    this.complaintTypes = const [],
    this.serviceStatuses = const [],
    this.coolerCategories = const [],
    this.standbyStatuses = const [],
    this.statuses = const ['Saved', 'Saled', 'Cancelled'],
    this.cancelTypes = const [],
  });

  @override
  State<ReportFilterDialog> createState() => _ReportFilterDialogState();
}

class _ReportFilterDialogState extends State<ReportFilterDialog> {
  DateTimeRange? selectedDateRange;
  DateTimeRange? selectedCreatedDateRange;
  DateTimeRange? selectedPurchaseDateRange;
  DateTimeRange? selectedReactiveDateRange;
  DateTimeRange? selectedInactiveDateRange;

  String? selectedRoute;
  String? selectedShiftedRoute;
  String? selectedServiceDay;
  List<String> selectedServiceDays = [];
  String? selectedLocation;
  String? selectedStaff;
  String? selectedProduct;
  String? selectedStatus;
  String? selectedCancelType;

  String? selectedRegion;
  String? selectedShiftedRegion;
  String? selectedCustomerCategory;
  String? selectedCustomerType;
  String? selectedStaffType;
  String? selectedAddedByStaffType;
  String? selectedAddedByStaff;

  String? selectedComplaintType;
  String? selectedServiceStatus;
  String? selectedCoolerCategory;
  String? selectedStandbyStatus;

  String? selectedBuildingName;
  String? selectedBuildingNumber;

  List<String> currentRoutes = [];
  List<String> currentShiftedRoutes = [];
  List<String> currentStaffs = [];
  List<String> currentAddedByStaffs = [];
  List<String> currentLocations = [];
  List<String> currentBuildingNames = [];
  List<String> currentBuildingNumbers = [];
  List<String> currentProducts = [];
  bool isLoadingRoutes = false;
  bool isLoadingShiftedRoutes = false;
  bool isLoadingProducts = false;
  bool isLoadingStaffs = false;
  bool isLoadingAddedByStaffs = false;
  bool isLoadingLocations = false;
  bool isLoadingBuildings = false;

  final TextEditingController customerNameController = TextEditingController();

  bool isFoc = false;
  final TextEditingController focQtyController = TextEditingController();

  bool isMfoc = false;
  final TextEditingController mfocQtyController = TextEditingController();

  final TextEditingController consumptionBottleController =
      TextEditingController();

  bool isOneTimeCustomer = false;
  bool isPetBottleCustomer = false;
  bool isPetBottleFoc = false;
  final TextEditingController petBottleFocQtyController =
      TextEditingController();

  final TextEditingController dsrBottlesController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.initialFilter != null) {
      final f = widget.initialFilter!;
      selectedDateRange = f.dateRange;
      selectedCreatedDateRange = f.createdDateRange;
      selectedPurchaseDateRange = f.purchaseDateRange;
      selectedReactiveDateRange = f.reactiveDateRange;
      selectedInactiveDateRange = f.inactiveDateRange;

      selectedRoute = f.route;
      selectedShiftedRoute = f.shiftedRoute;
      selectedServiceDay = f.serviceDay;
      selectedServiceDays = f.serviceDays.isNotEmpty
          ? List.from(f.serviceDays)
          : (f.serviceDay != null &&
                  f.serviceDay!.isNotEmpty &&
                  f.serviceDay != 'All' &&
                  f.serviceDay != 'Service Day')
              ? f.serviceDay!
                  .split(',')
                  .map((s) => s.trim())
                  .where((s) => s.isNotEmpty)
                  .toList()
              : [];
      selectedLocation = f.location;
      selectedStaff = f.staff;
      selectedProduct = f.product;
      selectedRegion = f.region;
      selectedShiftedRegion = f.shiftedRegion;
      selectedCustomerCategory = f.customerCategory;
      selectedCustomerType = f.customerType;
      if (selectedCustomerType != null &&
          widget.customerTypes.isNotEmpty &&
          !widget.customerTypes.contains(selectedCustomerType)) {
        final match = widget.customerTypes.where((t) =>
            t.toLowerCase() == selectedCustomerType!.toLowerCase() ||
            (t.toLowerCase().contains('pet') &&
                selectedCustomerType!.toLowerCase().contains('pet')) ||
            (t.toLowerCase().contains('credit') &&
                selectedCustomerType!.toLowerCase().contains('credit')) ||
            (t.toLowerCase().contains('one time') &&
                selectedCustomerType!.toLowerCase().contains('one time')));
        if (match.isNotEmpty) {
          selectedCustomerType = match.first;
        }
      }
      selectedStaffType = f.staffType;
      selectedAddedByStaffType = f.addedByStaffType;
      selectedAddedByStaff = f.addedByStaff;
      selectedComplaintType = f.complaintType;
      selectedServiceStatus = f.serviceStatus;
      selectedCoolerCategory = f.coolerCategory;
      selectedStandbyStatus = f.standbyStatus;
      selectedStatus = f.status;
      selectedCancelType = f.cancelType;

      if (f.customerName != null) {
        customerNameController.text = f.customerName!;
      }

      selectedBuildingName = f.buildingName;
      selectedBuildingNumber = f.buildingNumber;

      isOneTimeCustomer = f.isOneTimeCustomer;

      isFoc = f.isFoc;
      if (f.focQty != null) {
        focQtyController.text = f.focQty!;
      }

      isMfoc = f.isMfoc;
      if (f.mfocQty != null) {
        mfocQtyController.text = f.mfocQty!;
      }

      if (f.consumptionBottle != null) {
        consumptionBottleController.text = f.consumptionBottle!;
      }

      isPetBottleCustomer = f.isPetBottleCustomer;
      isPetBottleFoc = f.isPetBottleFoc;
      if (f.petBottleFocQty != null) {
        petBottleFocQtyController.text = f.petBottleFocQty!;
      }

      if (f.dsrBottles != null) {
        dsrBottlesController.text = f.dsrBottles!;
      }
      if (f.price != null) {
        priceController.text = f.price!;
      }
    }

    currentProducts = List.from(widget.products);

    currentRoutes = widget.onLoadRoutesByRegion != null
        ? List.from(widget.routes)
        : (widget.onGetRoutesByRegion != null
            ? widget.onGetRoutesByRegion!(selectedRegion)
            : List.from(widget.routes));

    currentShiftedRoutes = widget.onLoadShiftedRoutesByRegion != null
        ? List.from(widget.shiftedRoutes)
        : (widget.onGetShiftedRoutesByRegion != null
            ? widget.onGetShiftedRoutesByRegion!(selectedShiftedRegion)
            : List.from(widget.shiftedRoutes));

    if (widget.onGetStaffsByRegionRouteAndType != null ||
        widget.onGetStaffsByRegionAndType != null) {
      _loadStaffs(selectedRegion, selectedRoute, selectedStaffType);
    } else {
      currentStaffs = List.from(widget.staffs);
    }

    if (widget.onGetAddedByStaffsByRegionRouteAndType != null ||
        widget.onGetAddedByStaffsByRegionAndType != null) {
      _loadAddedByStaffs(
          selectedRegion, selectedRoute, selectedAddedByStaffType);
    } else {
      currentAddedByStaffs = List.from(widget.addedByStaffs);
    }

    if (widget.onGetLocationsByRegionAndRoute != null) {
      _loadLocations(selectedRegion, selectedRoute);
    } else {
      currentLocations = List.from(widget.locations);
    }

    if (widget.onGetBuildingNamesByRegionAndRoute != null ||
        widget.onGetBuildingNumbersByRegionAndRoute != null) {
      _loadBuildings(selectedRegion, selectedRoute);
    } else {
      currentBuildingNames = List.from(widget.buildingNames);
      currentBuildingNumbers = List.from(widget.buildingNumbers);
    }
  }

  Future<void> _loadRoutes(String? region) async {
    if (widget.onLoadRoutesByRegion == null) return;

    final bool hasRegion = region != null &&
        region.isNotEmpty &&
        region != 'All' &&
        region != 'Region';

    if (!hasRegion) {
      if (mounted) {
        setState(() {
          currentRoutes = [];
          selectedRoute = null;
        });
      }
      return;
    }

    if (currentRoutes.isNotEmpty) return;

    setState(() {
      isLoadingRoutes = true;
    });

    try {
      final list = await widget.onLoadRoutesByRegion!(region);
      if (mounted) {
        setState(() {
          currentRoutes = list;
          if (selectedRoute != null && !currentRoutes.contains(selectedRoute)) {
            selectedRoute = null;
          }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          currentRoutes = [];
          selectedRoute = null;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoadingRoutes = false;
        });
      }
    }
  }

  Future<void> _loadShiftedRoutes(String? region) async {
    if (widget.onLoadShiftedRoutesByRegion == null) return;

    final bool hasRegion = region != null &&
        region.isNotEmpty &&
        region != 'All' &&
        region != 'Region';

    if (!hasRegion) {
      if (mounted) {
        setState(() {
          currentShiftedRoutes = [];
          selectedShiftedRoute = null;
        });
      }
      return;
    }

    if (currentShiftedRoutes.isNotEmpty) return;

    setState(() {
      isLoadingShiftedRoutes = true;
    });

    try {
      final list = await widget.onLoadShiftedRoutesByRegion!(region);
      if (mounted) {
        setState(() {
          currentShiftedRoutes = list;
          if (selectedShiftedRoute != null &&
              !currentShiftedRoutes.contains(selectedShiftedRoute)) {
            selectedShiftedRoute = null;
          }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          currentShiftedRoutes = [];
          selectedShiftedRoute = null;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoadingShiftedRoutes = false;
        });
      }
    }
  }

  Future<void> _loadProducts() async {
    if (widget.onLoadProducts == null || currentProducts.isNotEmpty) return;

    setState(() {
      isLoadingProducts = true;
    });

    try {
      final list = await widget.onLoadProducts!();
      if (mounted) {
        setState(() {
          currentProducts = list;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          currentProducts = [];
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoadingProducts = false;
        });
      }
    }
  }

  Future<void> _loadBuildings(String? region, String? route) async {
    if (widget.onGetBuildingNamesByRegionAndRoute == null &&
        widget.onGetBuildingNumbersByRegionAndRoute == null) {
      return;
    }

    final bool hasRegion = region != null &&
        region.isNotEmpty &&
        region != 'All' &&
        region != 'Region';
    final bool hasRoute = route != null &&
        route.isNotEmpty &&
        route != 'All' &&
        route != 'Route';

    if (!hasRegion && !hasRoute) {
      if (mounted) {
        setState(() {
          currentBuildingNames = [];
          currentBuildingNumbers = [];
          selectedBuildingName = null;
          selectedBuildingNumber = null;
        });
      }
      return;
    }

    setState(() {
      isLoadingBuildings = true;
    });

    try {
      final namesFuture = widget.onGetBuildingNamesByRegionAndRoute != null
          ? widget.onGetBuildingNamesByRegionAndRoute!(region, route)
          : Future.value(<String>[]);
      final numbersFuture = widget.onGetBuildingNumbersByRegionAndRoute != null
          ? widget.onGetBuildingNumbersByRegionAndRoute!(region, route)
          : Future.value(<String>[]);

      final results = await Future.wait([namesFuture, numbersFuture]);
      final names = results[0];
      final numbers = results[1];

      if (mounted) {
        setState(() {
          currentBuildingNames = names;
          currentBuildingNumbers = numbers;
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
    } catch (e) {
      if (mounted) {
        setState(() {
          currentBuildingNames = [];
          currentBuildingNumbers = [];
          selectedBuildingName = null;
          selectedBuildingNumber = null;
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

  Future<void> _loadLocations(String? region, String? route) async {
    if (widget.onGetLocationsByRegionAndRoute == null) return;

    final bool hasRegion = region != null &&
        region.isNotEmpty &&
        region != 'All' &&
        region != 'Region';
    final bool hasRoute = route != null &&
        route.isNotEmpty &&
        route != 'All' &&
        route != 'Route';

    if (!hasRegion && !hasRoute) {
      if (mounted) {
        setState(() {
          currentLocations = [];
          selectedLocation = null;
        });
      }
      return;
    }

    setState(() {
      isLoadingLocations = true;
    });

    try {
      final list = await widget.onGetLocationsByRegionAndRoute!(region, route);
      if (mounted) {
        setState(() {
          currentLocations = list;
          if (selectedLocation != null &&
              !currentLocations.contains(selectedLocation)) {
            selectedLocation = null;
          }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          currentLocations = [];
          selectedLocation = null;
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

  Future<void> _loadStaffs(
      String? region, String? route, String? staffType) async {
    if (widget.onGetStaffsByRegionRouteAndType == null &&
        widget.onGetStaffsByRegionAndType == null) {
      return;
    }

    final bool hasRegion = region != null &&
        region.isNotEmpty &&
        region != 'All' &&
        region != 'Region';
    final bool hasRoute = route != null &&
        route.isNotEmpty &&
        route != 'All' &&
        route != 'Route';
    final bool hasStaffType = staffType != null &&
        staffType.isNotEmpty &&
        staffType != 'All' &&
        staffType != 'Staff Type';

    if (!hasRegion && !hasRoute && !hasStaffType) {
      if (mounted) {
        setState(() {
          currentStaffs = List.from(widget.staffs);
        });
      }
      return;
    }

    setState(() {
      isLoadingStaffs = true;
    });

    try {
      List<String> list = [];
      if (widget.onGetStaffsByRegionRouteAndType != null) {
        list = await widget.onGetStaffsByRegionRouteAndType!(
            region, route, staffType);
      } else if (widget.onGetStaffsByRegionAndType != null) {
        list = await widget.onGetStaffsByRegionAndType!(region, staffType);
      }

      if (mounted) {
        setState(() {
          currentStaffs = list;
          if (selectedStaff != null && !currentStaffs.contains(selectedStaff)) {
            selectedStaff = null;
          }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          currentStaffs = [];
          selectedStaff = null;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoadingStaffs = false;
        });
      }
    }
  }

  Future<void> _loadAddedByStaffs(
      String? region, String? route, String? staffType) async {
    if (widget.onGetAddedByStaffsByRegionRouteAndType == null &&
        widget.onGetAddedByStaffsByRegionAndType == null) {
      return;
    }

    final bool hasRegion = region != null &&
        region.isNotEmpty &&
        region != 'All' &&
        region != 'Region';
    final bool hasRoute = route != null &&
        route.isNotEmpty &&
        route != 'All' &&
        route != 'Route';
    final bool hasStaffType = staffType != null &&
        staffType.isNotEmpty &&
        staffType != 'All' &&
        staffType != 'Staff Type';

    if (!hasRegion && !hasRoute && !hasStaffType) {
      if (mounted) {
        setState(() {
          currentAddedByStaffs = List.from(widget.addedByStaffs);
        });
      }
      return;
    }

    setState(() {
      isLoadingAddedByStaffs = true;
    });

    try {
      List<String> list = [];
      if (widget.onGetAddedByStaffsByRegionRouteAndType != null) {
        list = await widget.onGetAddedByStaffsByRegionRouteAndType!(
            region, route, staffType);
      } else if (widget.onGetAddedByStaffsByRegionAndType != null) {
        list = await widget.onGetAddedByStaffsByRegionAndType!(
            region, staffType);
      }

      if (mounted) {
        setState(() {
          currentAddedByStaffs = list;
          if (selectedAddedByStaff != null &&
              !currentAddedByStaffs.contains(selectedAddedByStaff)) {
            selectedAddedByStaff = null;
          }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          currentAddedByStaffs = [];
          selectedAddedByStaff = null;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoadingAddedByStaffs = false;
        });
      }
    }
  }

  @override
  void dispose() {
    customerNameController.dispose();
    focQtyController.dispose();
    mfocQtyController.dispose();
    consumptionBottleController.dispose();
    petBottleFocQtyController.dispose();
    dsrBottlesController.dispose();
    priceController.dispose();
    super.dispose();
  }

  bool get _hasAnyOtherFilters =>
      widget.showOthers &&
      (widget.showFoc ||
          widget.showMfoc ||
          widget.showConsumptionBottle ||
          widget.showOneTimeCustomer ||
          widget.showPetBottleCustomer ||
          widget.showPetBottleFoc ||
          widget.showDsrBottles ||
          widget.showPrice);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 15,
      ),
      child: Container(
        width: 850,
        constraints: const BoxConstraints(
          maxHeight: 630,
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
              height: 70,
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

                  const Text(
                    'Filters',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const Spacer(),

                  // Keeps title centered
                  const SizedBox(width: 28),
                ],
              ),
            ),

            // ========================================================
            // FILTER CONTENT (REARRANGED FLOW)
            // ========================================================

            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  35,
                  20,
                  35,
                  20,
                ),
                child: Align(
                  alignment: AlignmentDirectional.topStart,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    // 1. DATE
                    if (widget.showDate) ...[
                      DateFilterWidget(
                        width: 175,
                        heading: widget.dateHeading ?? 'Date',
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

                    // RE-ACTIVE & INACTIVE DATE (MUTUALLY EXCLUSIVE)
                    if (widget.showReactiveDate || widget.showInactiveDate) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (widget.showReactiveDate)
                            DateFilterWidget(
                              width: 175,
                              heading: 'Re-Active Date',
                              hintText: 'Select Re-Active Date',
                              selectedDateRange: selectedReactiveDateRange,
                              onChanged: (value) {
                                setState(() {
                                  selectedReactiveDateRange = value;
                                  if (value != null) {
                                    selectedInactiveDateRange = null;
                                  }
                                });
                              },
                            ),
                          if (widget.showReactiveDate &&
                              widget.showInactiveDate)
                            const SizedBox(width: 16),
                          if (widget.showInactiveDate)
                            DateFilterWidget(
                              width: 175,
                              heading: 'Inactive Date',
                              hintText: 'Select Inactive Date',
                              selectedDateRange: selectedInactiveDateRange,
                              onChanged: (value) {
                                setState(() {
                                  selectedInactiveDateRange = value;
                                  if (value != null) {
                                    selectedReactiveDateRange = null;
                                  }
                                });
                              },
                            ),
                        ],
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 2. REGION
                    if (widget.showRegion) ...[
                      ChipFilterWidget(
                        heading: 'Region',
                        items: widget.regions,
                        selectedValue: selectedRegion,
                        onChanged: (value) {
                          setState(() {
                            selectedRegion = value;
                            if (widget.onLoadRoutesByRegion != null) {
                              currentRoutes = [];
                              selectedRoute = null;
                            } else if (widget.onGetRoutesByRegion != null) {
                              currentRoutes =
                                  widget.onGetRoutesByRegion!(selectedRegion);
                              if (selectedRoute != null &&
                                  !currentRoutes.contains(selectedRoute)) {
                                selectedRoute = null;
                              }
                            }
                          });
                          if (widget.onGetLocationsByRegionAndRoute != null) {
                            _loadLocations(selectedRegion, selectedRoute);
                          }
                          if (widget.onGetBuildingNamesByRegionAndRoute !=
                                  null ||
                              widget.onGetBuildingNumbersByRegionAndRoute !=
                                  null) {
                            _loadBuildings(selectedRegion, selectedRoute);
                          }
                          if (widget.onGetStaffsByRegionRouteAndType != null ||
                              widget.onGetStaffsByRegionAndType != null) {
                            _loadStaffs(selectedRegion, selectedRoute,
                                selectedStaffType);
                          }
                          if (widget.onGetAddedByStaffsByRegionRouteAndType !=
                                  null ||
                              widget.onGetAddedByStaffsByRegionAndType != null) {
                            _loadAddedByStaffs(selectedRegion, selectedRoute,
                                selectedAddedByStaffType);
                          }
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 3. ROUTE & LOCATION
                    if (widget.showRoute || widget.showLocation) ...[
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          if (widget.showRoute)
                            SearchableDropdownFilterWidget(
                              width: 170,
                              heading: 'Route',
                              hintText: isLoadingRoutes
                                  ? 'Loading...'
                                  : (widget.onLoadRoutesByRegion != null &&
                                          (selectedRegion == null ||
                                              selectedRegion!.isEmpty ||
                                              selectedRegion == 'All' ||
                                              selectedRegion == 'Region')
                                      ? 'Select Region first'
                                      : 'Select Route'),
                              items: currentRoutes,
                              selectedValue: selectedRoute,
                              isLoading: isLoadingRoutes,
                              onOpen: widget.onLoadRoutesByRegion != null
                                  ? () => _loadRoutes(selectedRegion)
                                  : null,
                              onChanged: (value) {
                                setState(() {
                                  selectedRoute = value;
                                });
                                if (widget.onGetLocationsByRegionAndRoute !=
                                    null) {
                                  _loadLocations(selectedRegion, selectedRoute);
                                }
                                if (widget.onGetBuildingNamesByRegionAndRoute !=
                                        null ||
                                    widget.onGetBuildingNumbersByRegionAndRoute !=
                                        null) {
                                  _loadBuildings(selectedRegion, selectedRoute);
                                }
                                if (widget.onGetStaffsByRegionRouteAndType !=
                                        null ||
                                    widget.onGetStaffsByRegionAndType != null) {
                                  _loadStaffs(selectedRegion, selectedRoute,
                                      selectedStaffType);
                                }
                                if (widget.onGetAddedByStaffsByRegionRouteAndType !=
                                        null ||
                                    widget.onGetAddedByStaffsByRegionAndType !=
                                        null) {
                                  _loadAddedByStaffs(selectedRegion,
                                      selectedRoute, selectedAddedByStaffType);
                                }
                              },
                            ),
                          if (widget.showLocation)
                            SearchableDropdownFilterWidget(
                              width: 220,
                              heading: 'Location',
                              hintText: isLoadingLocations
                                  ? 'Loading...'
                                  : (currentLocations.isNotEmpty
                                      ? 'Select Location'
                                      : (widget.onGetLocationsByRegionAndRoute !=
                                              null
                                          ? 'Select Region or Route first'
                                          : 'Select Location')),
                              items: currentLocations,
                              selectedValue: selectedLocation,
                              onChanged: (value) {
                                setState(() {
                                  selectedLocation = value;
                                });
                              },
                            ),
                        ],
                      ),
                      const SizedBox(height: 18),
                    ],

                    // STATUS
                    if (widget.showStatus) ...[
                      ChipFilterWidget(
                        heading: 'Status',
                        items: widget.statuses,
                        selectedValue: selectedStatus,
                        onChanged: (value) {
                          setState(() {
                            selectedStatus = value;
                          });
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // CUSTOMER NAME
                    if (widget.showCustomerName) ...[
                      const Text(
                        'Customer Name',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 7),
                      PillTextFieldWidget(
                        controller: customerNameController,
                        hintText: 'Enter Customer Name',
                        width: 220,
                      ),
                      const SizedBox(height: 18),
                    ],

                    // SHIFTED REGION
                    if (widget.showShiftedRegion) ...[
                      ChipFilterWidget(
                        heading: 'Shifted Region',
                        items: widget.shiftedRegions ?? widget.regions,
                        selectedValue: selectedShiftedRegion,
                        onChanged: (value) {
                          setState(() {
                            selectedShiftedRegion = value;
                            if (widget.onLoadShiftedRoutesByRegion != null) {
                              currentShiftedRoutes = [];
                              selectedShiftedRoute = null;
                            } else if (widget.onGetShiftedRoutesByRegion != null) {
                              currentShiftedRoutes = widget
                                  .onGetShiftedRoutesByRegion!(
                                      selectedShiftedRegion);
                              if (selectedShiftedRoute != null &&
                                  !currentShiftedRoutes
                                      .contains(selectedShiftedRoute)) {
                                selectedShiftedRoute = null;
                              }
                            }
                          });
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // SHIFTED ROUTE
                    if (widget.showShiftedRoute) ...[
                      SearchableDropdownFilterWidget(
                        width: 170,
                        heading: 'Shifted Route',
                        hintText: isLoadingShiftedRoutes
                            ? 'Loading...'
                            : (widget.onLoadShiftedRoutesByRegion != null &&
                                    (selectedShiftedRegion == null ||
                                        selectedShiftedRegion!.isEmpty ||
                                        selectedShiftedRegion == 'All' ||
                                        selectedShiftedRegion == 'Region')
                                ? 'Select Region first'
                                : 'Select Shifted Route'),
                        items: currentShiftedRoutes,
                        selectedValue: selectedShiftedRoute,
                        isLoading: isLoadingShiftedRoutes,
                        onOpen: widget.onLoadShiftedRoutesByRegion != null
                            ? () => _loadShiftedRoutes(selectedShiftedRegion)
                            : null,
                        onChanged: (value) {
                          setState(() {
                            selectedShiftedRoute = value;
                          });
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // CUSTOMER CATEGORY
                    if (widget.showCustomerCategory) ...[
                      ChipFilterWidget(
                        heading: 'Customer Category',
                        items: widget.customerCategories,
                        selectedValue: selectedCustomerCategory,
                        onChanged: (value) {
                          setState(() {
                            selectedCustomerCategory = value;
                          });
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 4. CUSTOMER TYPE
                    if (widget.showCustomerType) ...[
                      ChipFilterWidget(
                        heading: 'Customer Type',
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

                    // COMPLAINT TYPE
                    if (widget.showComplaintType) ...[
                      ChipFilterWidget(
                        heading: 'Complaint Type',
                        items: widget.complaintTypes,
                        selectedValue: selectedComplaintType,
                        onChanged: (value) {
                          setState(() {
                            selectedComplaintType = value;
                          });
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // SERVICE STATUS
                    if (widget.showServiceStatus) ...[
                      ChipFilterWidget(
                        heading: 'Service Status',
                        items: widget.serviceStatuses,
                        selectedValue: selectedServiceStatus,
                        onChanged: (value) {
                          setState(() {
                            selectedServiceStatus = value;
                          });
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 5. STAFF TYPE
                    if (widget.showStaffType) ...[
                      ChipFilterWidget(
                        heading: widget.staffTypeHeading ?? 'Staff Type',
                        items: widget.staffTypes,
                        selectedValue: selectedStaffType,
                        onChanged: (value) {
                          setState(() {
                            selectedStaffType = value;
                          });
                          if (widget.onGetStaffsByRegionRouteAndType != null ||
                              widget.onGetStaffsByRegionAndType != null) {
                            _loadStaffs(selectedRegion, selectedRoute,
                                selectedStaffType);
                          }
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // CANCEL TYPE (Customer Cancel / Customer Unavailable)
                    if (widget.showCancelType) ...[
                      ChipFilterWidget(
                        heading: 'Cancel Type',
                        items: const [
                          'Customer Cancel',
                          'Customer Unavailable',
                        ],
                        selectedValue: (selectedCancelType?.toLowerCase() == 'customer cancel' ||
                                selectedCancelType?.toLowerCase() == 'customer cancelled')
                            ? 'Customer Cancel'
                            : (selectedCancelType?.toLowerCase() == 'customer unavailable' ||
                                    selectedCancelType?.toLowerCase() == 'unavailable')
                                ? 'Customer Unavailable'
                                : null,
                        onChanged: (value) {
                          setState(() {
                            if (value == 'Customer Cancel') {
                              selectedCancelType = 'Customer Cancelled';
                            } else {
                              selectedCancelType = value;
                            }
                          });
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // ADDED BY STAFF TYPE
                    if (widget.showAddedByStaffType) ...[
                      ChipFilterWidget(
                        heading: widget.addedByStaffTypeHeading ??
                            'Added By Staff Type',
                        items: widget.addedByStaffTypes,
                        selectedValue: selectedAddedByStaffType,
                        onChanged: (value) {
                          setState(() {
                            selectedAddedByStaffType = value;
                          });
                          if (widget.onGetAddedByStaffsByRegionRouteAndType !=
                                  null ||
                              widget.onGetAddedByStaffsByRegionAndType !=
                                  null) {
                            _loadAddedByStaffs(selectedRegion, selectedRoute,
                                selectedAddedByStaffType);
                          }
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // COOLER CATEGORY
                    if (widget.showCoolerCategory) ...[
                      ChipFilterWidget(
                        heading: 'Cooler Category',
                        items: widget.coolerCategories,
                        selectedValue: selectedCoolerCategory,
                        onChanged: (value) {
                          setState(() {
                            selectedCoolerCategory = value;
                          });
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // STANDBY STATUS
                    if (widget.showStandbyStatus) ...[
                      ChipFilterWidget(
                        heading: 'Standby Status',
                        items: widget.standbyStatuses,
                        selectedValue: selectedStandbyStatus,
                        onChanged: (value) {
                          setState(() {
                            selectedStandbyStatus = value;
                          });
                        },
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 6. SELECT STAFF + 7. SERVICE DAY + 9. PRODUCTS + CANCEL TYPE
                    if (widget.showStaff ||
                        widget.showAddedByStaff ||
                        widget.showServiceDay ||
                        widget.showProduct ||
                        widget.showCancelType) ...[
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          if (widget.showStaff)
                            SearchableDropdownFilterWidget(
                              width: 220,
                              heading: widget.staffHeading ?? 'Select Staff',
                              hintText: isLoadingStaffs
                                  ? 'Loading...'
                                  : (widget.staffHintText ??
                                      widget.staffHeading ??
                                      'Select Staff'),
                              items: currentStaffs,
                              selectedValue: selectedStaff,
                              onChanged: (value) {
                                setState(() {
                                  selectedStaff = value;
                                });
                              },
                            ),
                          if (widget.showAddedByStaff)
                            SearchableDropdownFilterWidget(
                              width: 220,
                              heading: widget.addedByStaffHeading ??
                                  'Select Added By Staff',
                              hintText: isLoadingAddedByStaffs
                                  ? 'Loading...'
                                  : (widget.addedByStaffHintText ??
                                      widget.addedByStaffHeading ??
                                      'Select Added By Staff'),
                              items: currentAddedByStaffs,
                              selectedValue: selectedAddedByStaff,
                              onChanged: (value) {
                                setState(() {
                                  selectedAddedByStaff = value;
                                });
                              },
                            ),
                          if (widget.showServiceDay)
                            MultiSelectSearchableDropdownFilterWidget(
                              width: 180,
                              heading: 'Service Day',
                              hintText: 'Select Service Day',
                              items: widget.serviceDays,
                              selectedValues: selectedServiceDays,
                              onChanged: (values) {
                                setState(() {
                                  selectedServiceDays = values;
                                });
                              },
                            ),
                          if (widget.showProduct)
                            SearchableDropdownFilterWidget(
                              width: 220,
                              heading: 'Products',
                              hintText: isLoadingProducts
                                  ? 'Loading...'
                                  : 'Select Product',
                              items: currentProducts,
                              selectedValue: selectedProduct,
                              isLoading: isLoadingProducts,
                              onOpen: widget.onLoadProducts != null
                                  ? _loadProducts
                                  : null,
                              onChanged: (value) {
                                setState(() {
                                  selectedProduct = value;
                                });
                              },
                            ),
                          if (widget.showCancelType)
                            SearchableDropdownFilterWidget(
                              width: 260,
                              heading: 'Cancel Reason',
                              hintText: 'Select Cancel Reason',
                              items: widget.cancelTypes,
                              selectedValue: selectedCancelType,
                              onChanged: (value) {
                                setState(() {
                                  selectedCancelType = value;
                                });
                              },
                            ),
                        ],
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 8. BUILDINGS
                    if (widget.showBuildingDetails) ...[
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
                                : (currentBuildingNames.isNotEmpty
                                    ? 'Enter Building Name'
                                    : (widget.onGetBuildingNamesByRegionAndRoute !=
                                            null
                                        ? 'Select Region or Route first'
                                        : 'Enter Building Name')),
                            items: currentBuildingNames,
                            selectedValue: selectedBuildingName,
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
                                : (currentBuildingNumbers.isNotEmpty
                                    ? 'Enter Building No.'
                                    : (widget.onGetBuildingNumbersByRegionAndRoute !=
                                            null
                                        ? 'Select Region or Route first'
                                        : 'Enter Building No.')),
                            items: currentBuildingNumbers,
                            selectedValue: selectedBuildingNumber,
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

                    // 13. CREATED DATE & 14. PURCHASE DATE
                    if (widget.showCreatedDate || widget.showPurchaseDate) ...[
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          if (widget.showCreatedDate)
                            DateFilterWidget(
                              width: 185,
                              heading: 'Created Date (From - To)',
                              hintText: 'Select Date Range',
                              selectedDateRange: selectedCreatedDateRange,
                              onChanged: (value) {
                                setState(() {
                                  selectedCreatedDateRange = value;
                                });
                              },
                            ),
                          if (widget.showPurchaseDate)
                            DateFilterWidget(
                              width: 185,
                              heading: 'Purchase Date (From - To)',
                              hintText: 'Select Date Range',
                              selectedDateRange: selectedPurchaseDateRange,
                              onChanged: (value) {
                                setState(() {
                                  selectedPurchaseDateRange = value;
                                });
                              },
                            ),
                        ],
                      ),
                      const SizedBox(height: 18),
                    ],

                    // 10. FOC, 11. MFOC, 12. CONSUMPTION BOTTLE, 15. PET BOTTLE CUSTOMER, 16. PET BOTTLE FOC, ONE TIME CUSTOMER
                    if (_hasAnyOtherFilters) ...[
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
                          // 10. FOC
                          if (widget.showFoc)
                            ChipWithQtyWidget(
                              title: 'FOC',
                              isSelected: isFoc,
                              qtyController: focQtyController,
                              onTap: () {
                                setState(() {
                                  isFoc = !isFoc;
                                  if (!isFoc) {
                                    focQtyController.clear();
                                  }
                                });
                              },
                            ),

                          // 11. MFOC
                          if (widget.showMfoc)
                            ChipWithQtyWidget(
                              title: 'MFOC',
                              isSelected: isMfoc,
                              qtyController: mfocQtyController,
                              onTap: () {
                                setState(() {
                                  isMfoc = !isMfoc;
                                  if (!isMfoc) {
                                    mfocQtyController.clear();
                                  }
                                });
                              },
                            ),

                          // 12. Consumption Bottle
                          if (widget.showConsumptionBottle)
                            PillTextFieldWidget(
                              controller: consumptionBottleController,
                              hintText: 'Consumption Bottle',
                              width: 160,
                              keyboardType: TextInputType.number,
                            ),

                          // One Time Customer
                          if (widget.showOneTimeCustomer)
                            SelectableChipWidget(
                              label: 'One Time Customer',
                              isSelected: isOneTimeCustomer,
                              onTap: () {
                                setState(() {
                                  isOneTimeCustomer = !isOneTimeCustomer;
                                });
                              },
                            ),

                          // 15. Pet Bottle Customer
                          if (widget.showPetBottleCustomer)
                            SelectableChipWidget(
                              label: 'Pet Bottle Customer',
                              isSelected: isPetBottleCustomer,
                              onTap: () {
                                setState(() {
                                  isPetBottleCustomer = !isPetBottleCustomer;
                                });
                              },
                            ),

                          // 16. Pet Bottle FOC
                          if (widget.showPetBottleFoc)
                            ChipWithQtyWidget(
                              title: 'Pet Bottle FOC',
                              isSelected: isPetBottleFoc,
                              qtyController: petBottleFocQtyController,
                              onTap: () {
                                setState(() {
                                  isPetBottleFoc = !isPetBottleFoc;
                                  if (!isPetBottleFoc) {
                                    petBottleFocQtyController.clear();
                                  }
                                });
                              },
                            ),

                          // Enter DSR Bottles
                          if (widget.showDsrBottles)
                            PillTextFieldWidget(
                              controller: dsrBottlesController,
                              hintText: 'Enter DSR Bottles',
                              width: 155,
                              keyboardType: TextInputType.number,
                            ),

                          // Enter Price
                          if (widget.showPrice)
                            PillTextFieldWidget(
                              controller: priceController,
                              hintText: 'Enter Price',
                              width: 120,
                              keyboardType: TextInputType.number,
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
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
                    width: 116,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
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
                        final result = ReportFilterModel(
                          dateRange: selectedDateRange,
                          createdDateRange: selectedCreatedDateRange,
                          purchaseDateRange: selectedPurchaseDateRange,
                          reactiveDateRange: selectedReactiveDateRange,
                          inactiveDateRange: selectedInactiveDateRange,
                          route: selectedRoute,
                          shiftedRoute: selectedShiftedRoute,
                          serviceDays: selectedServiceDays,
                          serviceDay: selectedServiceDays.isNotEmpty
                              ? selectedServiceDays.join(',')
                              : null,
                          location: selectedLocation,
                          staff: selectedStaff,
                          product: selectedProduct,
                          customerName:
                              customerNameController.text.trim().isNotEmpty
                                  ? customerNameController.text.trim()
                                  : null,
                          status: selectedStatus,
                          region: selectedRegion,
                          shiftedRegion: selectedShiftedRegion,
                          customerCategory: selectedCustomerCategory,
                          customerType: selectedCustomerType,
                          staffType: selectedStaffType,
                          addedByStaffType: selectedAddedByStaffType,
                          addedByStaff: selectedAddedByStaff,
                          cancelType: selectedCancelType,
                          technicianName: widget.initialFilter?.technicianName,
                          complaintType: selectedComplaintType,
                          serviceStatus: selectedServiceStatus,
                          coolerCategory: selectedCoolerCategory,
                          standbyStatus: selectedStandbyStatus,
                          buildingName: selectedBuildingName,
                          buildingNumber: selectedBuildingNumber,
                          isOneTimeCustomer: isOneTimeCustomer,
                          isFoc: isFoc,
                          focQty: focQtyController.text.trim().isNotEmpty
                              ? focQtyController.text.trim()
                              : null,
                          isMfoc: isMfoc,
                          mfocQty: mfocQtyController.text.trim().isNotEmpty
                              ? mfocQtyController.text.trim()
                              : null,
                          consumptionBottle:
                              consumptionBottleController.text.trim().isNotEmpty
                                  ? consumptionBottleController.text.trim()
                                  : null,
                          isPetBottleCustomer: isPetBottleCustomer,
                          isPetBottleFoc: isPetBottleFoc,
                          petBottleFocQty:
                              petBottleFocQtyController.text.trim().isNotEmpty
                                  ? petBottleFocQtyController.text.trim()
                                  : null,
                          dsrBottles:
                              dsrBottlesController.text.trim().isNotEmpty
                                  ? dsrBottlesController.text.trim()
                                  : null,
                          price: priceController.text.trim().isNotEmpty
                              ? priceController.text.trim()
                              : null,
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
