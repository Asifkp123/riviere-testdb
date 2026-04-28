import 'package:flutter/material.dart';

class CustomerFormData {
  // Existing controllers
  final TextEditingController customerNameController = TextEditingController();
  final TextEditingController mobileNumberController = TextEditingController();
  final TextEditingController whatsappNumberController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController streetNameController = TextEditingController();
  final TextEditingController landmarkController = TextEditingController();
  final TextEditingController buildingNameController = TextEditingController();
  final TextEditingController buildingNumberController = TextEditingController();
  final TextEditingController floorController = TextEditingController();
  final TextEditingController roomNumberController = TextEditingController();
  final TextEditingController currentSupplierController = TextEditingController();
  final TextEditingController currentSupplierNewController = TextEditingController();
  final TextEditingController currentWeeklyConsumptionController = TextEditingController();
  final TextEditingController weeklyConsumptionController = TextEditingController();
  final TextEditingController previousAmountController = TextEditingController();
  final TextEditingController bottlePrizeController = TextEditingController();
  final TextEditingController numberOfDispenseController = TextEditingController();
  final TextEditingController remarkController = TextEditingController();
  final TextEditingController buildingLocationController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController mainRoadController = TextEditingController();
  final TextEditingController fiveGallonDepositController = TextEditingController();
  final TextEditingController fiveGallonFacilityController = TextEditingController();
  final TextEditingController miniDispenserSaleController = TextEditingController();
  final TextEditingController miniDispenserFacilityController = TextEditingController();
  final TextEditingController hotCoolDispenserSaleController = TextEditingController();
  final TextEditingController hotCoolDispenserFacilityController = TextEditingController();
  final TextEditingController manualPumpSaleController = TextEditingController();
  final TextEditingController manualPumpFacilityController = TextEditingController();
  final TextEditingController bottleRackSaleController = TextEditingController();
  final TextEditingController bottleRackFacilityController = TextEditingController();
  final TextEditingController serviceDayController = TextEditingController();

  // Existing focus nodes
  final FocusNode customerNameFocus = FocusNode();
  final FocusNode mobileNumberFocus = FocusNode();
  final FocusNode whatsappNumberFocus = FocusNode();
  final FocusNode emailFocus = FocusNode();
  final FocusNode streetNameFocus = FocusNode();
  final FocusNode landMarkFocusNew = FocusNode();
  final FocusNode landmarkFocus = FocusNode();
  final FocusNode buildingNameFocus = FocusNode();
  final FocusNode buildingNumberFocus = FocusNode();
  final FocusNode floorFocus = FocusNode();
  final FocusNode focFocus = FocusNode();
  final FocusNode roomNumberFocus = FocusNode();
  final FocusNode currentSupplierFocus = FocusNode();
  final FocusNode currentWeeklyConsumptionFocus = FocusNode();
  final FocusNode currentAmountFocus = FocusNode();
  final FocusNode weeklyConsumptionFocus = FocusNode();
  final FocusNode bottlePrizeFocus = FocusNode();
  final FocusNode previousPrizeFocus = FocusNode();
  final FocusNode numberofDispenserFocus = FocusNode();
  final FocusNode remarkFocus = FocusNode();
  final FocusNode buildingLocationFocus = FocusNode();
  final FocusNode locationFocus = FocusNode();
  final FocusNode mainRoadFocus = FocusNode();
  final FocusNode fiveGalloneDepositFocusNode = FocusNode();
  final FocusNode fiveGallonFacilityFocusNode = FocusNode();
  final FocusNode miniDispenserSaleFocusNode = FocusNode();
  final FocusNode miniDispenserFacilityFocusNode = FocusNode();
  final FocusNode hotCoolSaleFocusNode = FocusNode();
  final FocusNode hotCoolFacilityFocusNode = FocusNode();
  final FocusNode manualPumpSaleFocusNode = FocusNode();
  final FocusNode manualPumpFacilityFocusNode = FocusNode();
  final FocusNode bottleRackSaleFocusNode = FocusNode();
  final FocusNode bottleRackFacilityFocusNode = FocusNode();
  final FocusNode serviceDayFocus = FocusNode();
  final FocusNode customerTypeFocusNode = FocusNode();
  final FocusNode customerfocFocus = FocusNode();
  final FocusNode routeFocus = FocusNode();

  // Corporate-specific focus nodes
  final FocusNode companyNameFocus = FocusNode();
  final FocusNode authorityNameFocus = FocusNode();
  final FocusNode authorityNumberFocus = FocusNode();
  final FocusNode designationFocus = FocusNode();
  final FocusNode creditLimitFocus = FocusNode();
  final FocusNode paymentModeFocus = FocusNode();
  final FocusNode paymentTermFocus = FocusNode();

  // New fields for accessory focus nodes
  List<FocusNode> accessorySaleFocusNodes = [];
  List<FocusNode> accessoryFacilityFocusNodes = [];

  // New fields for coupon focus nodes
  List<FocusNode> couponFocusNodes = [];

// Method to initialize coupon focus nodes
  void initializeCouponFocusNodes(int count) {
    // Dispose existing focus nodes to avoid memory leaks
    for (var node in couponFocusNodes) {
      node.dispose();
    }
    couponFocusNodes.clear();

    // Initialize new focus nodes
    couponFocusNodes = List.generate(count, (_) => FocusNode());
  }

  // Method to initialize accessory focus nodes
  void initializeAccessoryFocusNodes(int count) {
    // Clear existing focus nodes to avoid duplicates
    for (var node in accessorySaleFocusNodes) {
      node.dispose();
    }
    for (var node in accessoryFacilityFocusNodes) {
      node.dispose();
    }
    accessorySaleFocusNodes.clear();
    accessoryFacilityFocusNodes.clear();

    // Initialize new focus nodes based on count
    accessorySaleFocusNodes = List.generate(count, (_) => FocusNode());
    accessoryFacilityFocusNodes = List.generate(count, (_) => FocusNode());
  }

  void dispose() {
    // Dispose controllers
    customerNameController.dispose();
    mobileNumberController.dispose();
    whatsappNumberController.dispose();
    emailController.dispose();
    streetNameController.dispose();
    landmarkController.dispose();
    buildingNameController.dispose();
    buildingNumberController.dispose();
    floorController.dispose();
    roomNumberController.dispose();
    currentSupplierController.dispose();
    currentWeeklyConsumptionController.dispose();
    weeklyConsumptionController.dispose();
    bottlePrizeController.dispose();
    numberOfDispenseController.dispose();
    remarkController.dispose();
    buildingLocationController.dispose();
    locationController.dispose();
    mainRoadController.dispose();
    fiveGallonDepositController.dispose();
    fiveGallonFacilityController.dispose();
    miniDispenserSaleController.dispose();
    miniDispenserFacilityController.dispose();
    hotCoolDispenserSaleController.dispose();
    hotCoolDispenserFacilityController.dispose();
    manualPumpSaleController.dispose();
    manualPumpFacilityController.dispose();
    bottleRackSaleController.dispose();
    bottleRackFacilityController.dispose();
    serviceDayController.dispose();

    // Dispose existing focus nodes
    customerNameFocus.dispose();
    mobileNumberFocus.dispose();
    whatsappNumberFocus.dispose();
    emailFocus.dispose();
    streetNameFocus.dispose();
    landmarkFocus.dispose();
    buildingNameFocus.dispose();
    buildingNumberFocus.dispose();
    floorFocus.dispose();
    roomNumberFocus.dispose();
    currentSupplierFocus.dispose();
    currentWeeklyConsumptionFocus.dispose();
    weeklyConsumptionFocus.dispose();
    bottlePrizeFocus.dispose();
    numberofDispenserFocus.dispose();
    remarkFocus.dispose();
    buildingLocationFocus.dispose();
    locationFocus.dispose();
    mainRoadFocus.dispose();
    fiveGalloneDepositFocusNode.dispose();
    fiveGallonFacilityFocusNode.dispose();
    miniDispenserSaleFocusNode.dispose();
    miniDispenserFacilityFocusNode.dispose();
    hotCoolSaleFocusNode.dispose();
    hotCoolFacilityFocusNode.dispose();
    manualPumpSaleFocusNode.dispose();
    manualPumpFacilityFocusNode.dispose();
    bottleRackSaleFocusNode.dispose();
    bottleRackFacilityFocusNode.dispose();
    serviceDayFocus.dispose();
    customerTypeFocusNode.dispose();
    companyNameFocus.dispose();
    authorityNameFocus.dispose();
    authorityNumberFocus.dispose();
    designationFocus.dispose();
    creditLimitFocus.dispose();
    paymentModeFocus.dispose();
    paymentTermFocus.dispose();

    // Dispose accessory focus nodes
    for (var node in accessorySaleFocusNodes) {
      node.dispose();
    }
    for (var node in accessoryFacilityFocusNodes) {
      node.dispose();
    }
  }
}
