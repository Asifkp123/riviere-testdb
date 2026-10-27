import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ContainerWithBackButton.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/resultContainer.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import 'package:riviere/Modules/Admin(web)/widgets/custom_dropdown_for_add_customer.dart';
import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/activityLogsProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/customer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/modalClass/builidng_model.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/ExistingCustomer_Details.dart';

class AdvanceSearchBigQuary extends StatefulWidget {
  const AdvanceSearchBigQuary({super.key});

  @override
  State<AdvanceSearchBigQuary> createState() => _AdvanceSearchBigQuaryState();
}

class _AdvanceSearchBigQuaryState extends State<AdvanceSearchBigQuary> {
  bool isAltPressed = false;
  bool isCtrlPressed = false;
  bool _isMinimized = true;
  final _customerFormData = CustomerFormData();
  final _customerMessageController = TextEditingController();
  final _customerMessageFocus = FocusNode();
  final formFocusNode = FocusNode();
  // Removed local searchResults and displayedResultsCount - using provider's state instead

  Widget _buildTypeButton({
    required String label,
    required Color color,
    required VoidCallback onTap,
    required double height,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: color, width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSelectedType({
    required String label,
    required Color color,
    required VoidCallback onClose,
    required double height,
  }) {
    return Container(
      height: height,
      padding: const EdgeInsets.only(left: 14, right: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
          const SizedBox(width: 4),
          IconButton(
            onPressed: onClose,
            icon:
                const Icon(Icons.close_rounded, color: Colors.white, size: 18),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            splashRadius: 18,
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider =
          Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      if (provider.regionList.isEmpty) {
        provider.getRegionsForAddNewCustomer();
      }
    });
  }

  @override
  void dispose() {
    _customerFormData.dispose();
    _customerMessageController.dispose();
    _customerMessageFocus.dispose();

    super.dispose();
  }

  void _focusNextField() {
    // Existing code remains unchanged
    if (_customerFormData.phoneNumberFocus.hasFocus) {
      _customerFormData.whatsappNumberFocus.requestFocus();
    } else if (_customerFormData.whatsappNumberFocus.hasFocus) {
      _customerFormData.buildingNameFocus.requestFocus();
    } else if (_customerFormData.buildingNameFocus.hasFocus) {
      _customerFormData.floorNumberFocus.requestFocus();
    } else if (_customerFormData.floorNumberFocus.hasFocus) {
      _customerFormData.roomNumberFocus.requestFocus();
    } else if (_customerFormData.roomNumberFocus.hasFocus) {
      _customerFormData.locationCodeFocus.requestFocus();
    } else if (_customerFormData.locationCodeFocus.hasFocus) {
      _customerFormData.serviceDayFocus.requestFocus();
    } else if (_customerFormData.serviceDayFocus.hasFocus) {
      _customerFormData.weeklyConsumptionFocus.requestFocus();
    } else if (_customerFormData.weeklyConsumptionFocus.hasFocus) {
      _customerFormData.customerIdFocus.requestFocus();
    } else if (_customerFormData.customerIdFocus.hasFocus) {
      _customerFormData.customerCategoryFocus.requestFocus();
    } else if (_customerFormData.customerCategoryFocus.hasFocus) {
      _customerFormData.streetNameFocus.requestFocus();
    } else if (_customerFormData.streetNameFocus.hasFocus) {
      _customerFormData.mainRoadFocus.requestFocus();
    } else if (_customerFormData.mainRoadFocus.hasFocus) {
      _customerFormData.salesManFocus.requestFocus();
    } else if (_customerFormData.salesManFocus.hasFocus) {
      _customerFormData.salesExecutiveFocus.requestFocus();
    } else if (_customerFormData.salesExecutiveFocus.hasFocus) {
      _customerFormData.emiratesFocus.requestFocus();
    } else if (_customerFormData.emiratesFocus.hasFocus) {
      _customerFormData.routeFocus.requestFocus();
    } else if (_customerFormData.routeFocus.hasFocus) {
      _customerFormData.buildingNameSecondFocus.requestFocus();
    } else if (_customerFormData.buildingNameSecondFocus.hasFocus) {
      _customerFormData.landMarkFocus.requestFocus();
    } else if (_customerFormData.landMarkFocus.hasFocus) {
      _customerFormData.locationNameFocus.requestFocus();
    } else if (_customerFormData.locationNameFocus.hasFocus) {
      _customerFormData.customerPrizeFocus.requestFocus();
    } else if (_customerFormData.customerPrizeFocus.hasFocus) {
      _customerFormData.nextServiceDateFocus.requestFocus();
    } else if (_customerFormData.nextServiceDateFocus.hasFocus) {
      _customerFormData.customerNameFocus.requestFocus();
    } else if (_customerFormData.customerNameFocus.hasFocus) {
      _customerFormData.emailFocus.requestFocus();
    } else if (_customerFormData.emailFocus.hasFocus) {
      _customerFormData.joinedDateFocus.requestFocus();
    } else if (_customerFormData.joinedDateFocus.hasFocus) {
      _customerFormData.previousSupplierFocus.requestFocus();
    } else if (_customerFormData.previousSupplierFocus.hasFocus) {
      _customerFormData.previousWeeklyConsumptionFocus.requestFocus();
    }
  }

  void _focusPreviousField() {
    // Existing code remains unchanged
    if (_customerFormData.previousWeeklyConsumptionFocus.hasFocus) {
      _customerFormData.previousSupplierFocus.requestFocus();
    } else if (_customerFormData.previousSupplierFocus.hasFocus) {
      _customerFormData.joinedDateFocus.requestFocus();
    } else if (_customerFormData.joinedDateFocus.hasFocus) {
      _customerFormData.emailFocus.requestFocus();
    } else if (_customerFormData.emailFocus.hasFocus) {
      _customerFormData.customerNameFocus.requestFocus();
    } else if (_customerFormData.customerNameFocus.hasFocus) {
      _customerFormData.nextServiceDateFocus.requestFocus();
    } else if (_customerFormData.nextServiceDateFocus.hasFocus) {
      _customerFormData.customerPrizeFocus.requestFocus();
    } else if (_customerFormData.customerPrizeFocus.hasFocus) {
      _customerFormData.locationNameFocus.requestFocus();
    } else if (_customerFormData.locationNameFocus.hasFocus) {
      _customerFormData.landMarkFocus.requestFocus();
    } else if (_customerFormData.landMarkFocus.hasFocus) {
      _customerFormData.buildingNameSecondFocus.requestFocus();
    } else if (_customerFormData.buildingNameSecondFocus.hasFocus) {
      _customerFormData.routeFocus.requestFocus();
    } else if (_customerFormData.routeFocus.hasFocus) {
      _customerFormData.emiratesFocus.requestFocus();
    } else if (_customerFormData.emiratesFocus.hasFocus) {
      _customerFormData.salesExecutiveFocus.requestFocus();
    } else if (_customerFormData.salesExecutiveFocus.hasFocus) {
      _customerFormData.salesManFocus.requestFocus();
    } else if (_customerFormData.salesManFocus.hasFocus) {
      _customerFormData.mainRoadFocus.requestFocus();
    } else if (_customerFormData.mainRoadFocus.hasFocus) {
      _customerFormData.streetNameFocus.requestFocus();
    } else if (_customerFormData.streetNameFocus.hasFocus) {
      _customerFormData.customerCategoryFocus.requestFocus();
    } else if (_customerFormData.customerCategoryFocus.hasFocus) {
      _customerFormData.customerIdFocus.requestFocus();
    } else if (_customerFormData.customerIdFocus.hasFocus) {
      _customerFormData.weeklyConsumptionFocus.requestFocus();
    } else if (_customerFormData.weeklyConsumptionFocus.hasFocus) {
      _customerFormData.serviceDayFocus.requestFocus();
    } else if (_customerFormData.serviceDayFocus.hasFocus) {
      _customerFormData.locationCodeFocus.requestFocus();
    } else if (_customerFormData.locationCodeFocus.hasFocus) {
      _customerFormData.roomNumberFocus.requestFocus();
    } else if (_customerFormData.roomNumberFocus.hasFocus) {
      _customerFormData.floorNumberFocus.requestFocus();
    } else if (_customerFormData.floorNumberFocus.hasFocus) {
      _customerFormData.buildingNameFocus.requestFocus();
    } else if (_customerFormData.buildingNameFocus.hasFocus) {
      _customerFormData.whatsappNumberFocus.requestFocus();
    } else if (_customerFormData.whatsappNumberFocus.hasFocus) {
      _customerFormData.phoneNumberFocus.requestFocus();
    }
  }

  void _clearFormFields() {
    _customerFormData.clearAll();
    _customerMessageController.clear();
    clearProValuesBigQuery(context);
    // Clear search results through provider
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    provider.clearSearchResults();
    setState(() {
      // No local state to clear - using provider's state
    });
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required FocusNode focusNode,
    FocusNode? nextFocus,
    bool isRequired = false,
    TextInputType keyboardType = TextInputType.text,
    Widget? suffix,
    bool readOnly = false,
    VoidCallback? onTap,
    double? width,
  }) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Container(
        width: width,
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 4),
              child: Row(
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF545454),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFFF4F4F4),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    offset: const Offset(0, 4),
                    blurRadius: 8,
                    spreadRadius: -1,
                  ),
                ],
              ),
              child: TextFormField(
                controller: controller,
                focusNode: focusNode,
                keyboardType: keyboardType,
                readOnly: readOnly,
                onTap: onTap,
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[400],
                    fontFamily: 'Google Popins',
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  border: InputBorder.none,
                  suffixIcon: suffix,
                ),
                validator: isRequired
                    ? (value) => (value == null || value.isEmpty)
                        ? 'This field is required'
                        : null
                    : null,
                onFieldSubmitted: (_) {
                  if (nextFocus != null) {
                    nextFocus.requestFocus();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _performSearch() async {
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    print(_customerFormData.whatsappNumberController.text);
    print("_customerFormData.whatsappNumberController.text");
    final nameQuery = _customerFormData.customerNameController.text.trim();
    final emailQuery = _customerFormData.emailController.text.trim();
    final placeQuery = _customerFormData.locationNameController.text.trim();
    final phoneQuery = _customerFormData.phoneNumberController.text.trim();
    final streetQuery = _customerFormData.streetNameController.text.trim();
    final buildingQuery = _customerFormData.buildingNameController.text.trim();
    final routeQuery = _customerFormData.routeController.text.trim();
    final emiratesQuery = _customerFormData.emiratesController.text.trim();
    final customerIdQuery = _customerFormData.customerIdController.text.trim();
    final floorNumberQuery =
        _customerFormData.floorNumberController.text.trim();
    final serviceDayQuery = _customerFormData.serviceDayController.text.trim();
    final roomNumberQuery = _customerFormData.roomNumberController.text.trim();
    final landmarkQuery = _customerFormData.landMarkController.text.trim();
    final whatsappNumberQuery =
        _customerFormData.whatsappNumberController.text.trim();
    final customerCategoryQuery =
        _customerFormData.customerCategoryController.text.trim() == "Residence"
            ? "Residence Customer"
            : _customerFormData.customerCategoryController.text.trim();
    final buildingNoQuery = _customerFormData.buildingNoController.text.trim();
    final mainRoadQuery = _customerFormData.mainRoadController.text.trim();
    final salesManQuery = _customerFormData.salesManController.text.trim();
    final salesExecutiveQuery =
        _customerFormData.salesExecutiveController.text.trim();
    final customerPriceQuery =
        _customerFormData.customerPrizeController.text.trim();
    final customerTypeQuery = provider.selectedCustomerType?.trim() ?? '';
    print(whatsappNumberQuery + "aslsllslslsslslls");
    if (nameQuery.isEmpty &&
        emailQuery.isEmpty &&
        placeQuery.isEmpty &&
        phoneQuery.isEmpty &&
        streetQuery.isEmpty &&
        buildingQuery.isEmpty &&
        emiratesQuery.isEmpty &&
        customerIdQuery.isEmpty &&
        floorNumberQuery.isEmpty &&
        serviceDayQuery.isEmpty &&
        roomNumberQuery.isEmpty &&
        landmarkQuery.isEmpty &&
        whatsappNumberQuery.isEmpty &&
        customerCategoryQuery.isEmpty &&
        buildingNoQuery.isEmpty &&
        mainRoadQuery.isEmpty &&
        salesManQuery.isEmpty &&
        salesExecutiveQuery.isEmpty &&
        customerPriceQuery.isEmpty &&
        customerTypeQuery.isEmpty &&
        routeQuery.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter at least one field to search.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    List<String> searchCriteria = [];
    if (nameQuery.isNotEmpty) searchCriteria.add('Name: $nameQuery');
    if (emailQuery.isNotEmpty) searchCriteria.add('Email: $emailQuery');
    if (placeQuery.isNotEmpty) searchCriteria.add('Location: $placeQuery');
    if (phoneQuery.isNotEmpty) searchCriteria.add('Phone: $phoneQuery');
    if (streetQuery.isNotEmpty) searchCriteria.add('Street: $streetQuery');
    if (buildingQuery.isNotEmpty)
      searchCriteria.add('Building: $buildingQuery');
    if (routeQuery.isNotEmpty) searchCriteria.add('Route: $routeQuery');
    if (emiratesQuery.isNotEmpty)
      searchCriteria.add('Emirates: $emiratesQuery');
    if (customerIdQuery.isNotEmpty)
      searchCriteria.add('Customer ID: $customerIdQuery');
    if (floorNumberQuery.isNotEmpty)
      searchCriteria.add(' Floor Number: $floorNumberQuery');
    if (serviceDayQuery.isNotEmpty)
      searchCriteria.add(' service day: $serviceDayQuery');
    if (roomNumberQuery.isNotEmpty)
      searchCriteria.add(' Room Number: $roomNumberQuery');
    if (landmarkQuery.isNotEmpty)
      searchCriteria.add(' Landmark: $landmarkQuery');
    if (whatsappNumberQuery.isNotEmpty)
      searchCriteria.add(' whatsapp Number: $whatsappNumberQuery');
    if (customerCategoryQuery.isNotEmpty)
      searchCriteria.add(' Customer Category: $customerCategoryQuery');
    if (buildingNoQuery.isNotEmpty)
      searchCriteria.add(' Building Number: $buildingNoQuery');
    if (mainRoadQuery.isNotEmpty)
      searchCriteria.add('Main Road: $mainRoadQuery');
    if (salesManQuery.isNotEmpty)
      searchCriteria.add('Salesman: $salesManQuery');
    if (salesExecutiveQuery.isNotEmpty)
      searchCriteria.add('Sales Executive: $salesExecutiveQuery');
    if (customerPriceQuery.isNotEmpty)
      searchCriteria.add('Price: $customerPriceQuery');
    if (customerTypeQuery.isNotEmpty)
      searchCriteria.add('Type: $customerTypeQuery');

    try {
      List<Customer> results = [];
      if (provider.selectedSearchType == "ENQUIRY") {
        // ENQUIRY SEARCH: Keep using the existing searchCustomers
        results = await provider.searchCustomers(
          nameQuery: nameQuery.isNotEmpty ? nameQuery : null,
          emailQuery: emailQuery.isNotEmpty ? emailQuery : null,
          placeQuery: placeQuery.isNotEmpty ? null : null,
          phoneQuery: phoneQuery.isNotEmpty ? phoneQuery : null,
          streetQuery: streetQuery.isNotEmpty ? streetQuery : null,
          buildingQuery: buildingQuery.isNotEmpty ? buildingQuery : null,
          routeQuery: routeQuery.isNotEmpty ? routeQuery : null,
          emiratesQuery: emiratesQuery.isNotEmpty ? emiratesQuery : null,
          customerIdQuery: customerIdQuery.isNotEmpty ? customerIdQuery : null,
          floorQuery: floorNumberQuery.isNotEmpty ? floorNumberQuery : null,
          serviceDayQuery: serviceDayQuery.isNotEmpty ? serviceDayQuery : null,
          roomQuery: roomNumberQuery.isNotEmpty ? roomNumberQuery : null,
          landmarkQuery: landmarkQuery.isNotEmpty ? landmarkQuery : null,
          whatsappQuery:
              whatsappNumberQuery.isNotEmpty ? whatsappNumberQuery : null,
          customerCategoryQuery:
              customerCategoryQuery.isNotEmpty ? customerCategoryQuery : null,
          buildingNoQuery: buildingNoQuery.isNotEmpty ? buildingNoQuery : null,
          locationNameQuery: placeQuery.isNotEmpty ? placeQuery : null,
          mainRoadQuery: mainRoadQuery.isNotEmpty ? mainRoadQuery : null,
        );
      } else {
        // =========================================================================
        // ✅ NEW: BIGQUERY CUSTOMER SEARCH (Zero Algolia Bill / Fast Single Scan)
        // =========================================================================
        results = await provider.searchCustomersAdvancedBigQuery(
          nameQuery: nameQuery.isNotEmpty ? nameQuery : null,
          emailQuery: emailQuery.isNotEmpty ? emailQuery : null,
          placeQuery: placeQuery.isNotEmpty ? placeQuery : null,
          phoneQuery: phoneQuery.isNotEmpty ? phoneQuery : null,
          streetQuery: streetQuery.isNotEmpty ? streetQuery : null,
          buildingQuery: buildingQuery.isNotEmpty ? buildingQuery : null,
          routeQuery: routeQuery.isNotEmpty ? routeQuery : null,
          emiratesQuery: emiratesQuery.isNotEmpty ? emiratesQuery : null,
          customerIdQuery: customerIdQuery.isNotEmpty ? customerIdQuery : null,
          floorQuery: floorNumberQuery.isNotEmpty ? floorNumberQuery : null,
          serviceDayQuery: serviceDayQuery.isNotEmpty ? serviceDayQuery : null,
          roomQuery: roomNumberQuery.isNotEmpty ? roomNumberQuery : null,
          landmarkQuery: landmarkQuery.isNotEmpty ? landmarkQuery : null,
          whatsappQuery:
              whatsappNumberQuery.isNotEmpty ? whatsappNumberQuery : null,
          customerCategoryQuery:
              customerCategoryQuery.isNotEmpty ? customerCategoryQuery : null,
          buildingNoQuery: buildingNoQuery.isNotEmpty ? buildingNoQuery : null,
          locationNameQuery: placeQuery.isNotEmpty ? placeQuery : null,
          mainRoadQuery: mainRoadQuery.isNotEmpty ? mainRoadQuery : null,
          salesManQuery: salesManQuery.isNotEmpty ? salesManQuery : null,
          salesExecutiveQuery:
              salesExecutiveQuery.isNotEmpty ? salesExecutiveQuery : null,
          customerPriceQuery:
              customerPriceQuery.isNotEmpty ? customerPriceQuery : null,
          customerTypeQuery:
              customerTypeQuery.isNotEmpty ? customerTypeQuery : null,
          page: provider.searchCurrentPage,
        );

        /*
        // =========================================================================
        // 🔄 REVERT INSTRUCTION: OLD ALGOLIA SEARCH
        // To revert back to Algolia search, uncomment this block and comment out the
        // searchCustomersAdvancedBigQuery call above.
        // =========================================================================
        results = await provider.searchCustomers(
          nameQuery: nameQuery.isNotEmpty ? nameQuery : null,
          emailQuery: emailQuery.isNotEmpty ? emailQuery : null,
          placeQuery: placeQuery.isNotEmpty ? null : null,
          phoneQuery: phoneQuery.isNotEmpty ? phoneQuery : null,
          streetQuery: streetQuery.isNotEmpty ? streetQuery : null,
          buildingQuery: buildingQuery.isNotEmpty ? buildingQuery : null,
          routeQuery: routeQuery.isNotEmpty ? routeQuery : null,
          emiratesQuery: emiratesQuery.isNotEmpty ? emiratesQuery : null,
          customerIdQuery: customerIdQuery.isNotEmpty ? customerIdQuery : null,
          floorQuery: floorNumberQuery.isNotEmpty ? floorNumberQuery : null,
          serviceDayQuery: serviceDayQuery.isNotEmpty ? serviceDayQuery : null,
          roomQuery: roomNumberQuery.isNotEmpty ? roomNumberQuery : null,
          landmarkQuery: landmarkQuery.isNotEmpty ? landmarkQuery : null,
          whatsappQuery:
              whatsappNumberQuery.isNotEmpty ? whatsappNumberQuery : null,
          customerCategoryQuery:
              customerCategoryQuery.isNotEmpty ? customerCategoryQuery : null,
          buildingNoQuery: buildingNoQuery.isNotEmpty ? buildingNoQuery : null,
          locationNameQuery: placeQuery.isNotEmpty ? placeQuery : null,
          mainRoadQuery: mainRoadQuery.isNotEmpty ? mainRoadQuery : null,
        );
        */
      }

      // Results are now managed by the provider, no need for local setState
      // The provider handles pagination and hasMoreResults logic internally

      if (results.isEmpty) {
        provider.setAdvanceSearchLoadMore(false);
        String criteriaMessage = searchCriteria.isNotEmpty
            ? 'No data found '
            : 'No data found for the provided criteria.';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(criteriaMessage),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 5),
          ),
        );
      }
      // Note: hasMoreResults is now handled internally by the provider's searchCustomers method
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error fetching results: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      // provider.setSearchLoaderfalse();
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final formWidth = (width - 80) / 3;
    final carePro = Provider.of<CustomerCareWebMainProvider>(context);

    return KeyboardListener(
      autofocus: true,
      focusNode: formFocusNode,
      onKeyEvent: (KeyEvent event) {
        print(event.logicalKey);

        if (event is KeyDownEvent) {
          print(event.logicalKey);
          print("event.logicalKey");

          if (event.logicalKey == LogicalKeyboardKey.altLeft ||
              event.logicalKey == LogicalKeyboardKey.altRight) {
            isAltPressed = true;
          } else if (event.logicalKey == LogicalKeyboardKey.controlLeft ||
              event.logicalKey == LogicalKeyboardKey.controlRight) {
            isCtrlPressed = true;
          }

          if (isAltPressed) {
            switch (event.logicalKey) {
              case LogicalKeyboardKey.keyC:
                _clearFormFields();
                break;
              case LogicalKeyboardKey.keyX:
                Navigator.pop(context);
                break;
              case LogicalKeyboardKey.keyR:
                _customerFormData.customerNameFocus.requestFocus();
                break;
            }
          } else {
            if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
              _focusNextField();
            } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
              _focusPreviousField();
            }
          }
        } else if (event is KeyUpEvent) {
          if (event.logicalKey == LogicalKeyboardKey.altLeft ||
              event.logicalKey == LogicalKeyboardKey.altRight) {
            isAltPressed = false;
          } else if (event.logicalKey == LogicalKeyboardKey.controlLeft ||
              event.logicalKey == LogicalKeyboardKey.controlRight) {
            isCtrlPressed = false;
          }
        }
      },
      child: Scaffold(
        backgroundColor: whiteF7F7,
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sizedBoxHT25,
                  const ContainerWithBackButton(),
                  sizedBoxHT10,
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 5),
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              spreadRadius: -4,
                              blurRadius: 5,
                              blurStyle: BlurStyle.outer,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Row(
                                //   mainAxisSize: MainAxisSize.min,
                                //   children: [
                                //     if (carePro.selectedSearchType.isEmpty) ...[
                                //       _buildTypeButton(
                                //         label: "Customer",
                                //         color: const Color(0xFF2C3F9D),
                                //         onTap: () {
                                //           carePro.setSearchType("CUSTOMER");
                                //           carePro.clearSearchResults();
                                //         },
                                //         height: height / 18,
                                //       ),
                                //       const SizedBox(width: 8),
                                //       _buildTypeButton(
                                //         label: "Enquiry",
                                //         color: const Color(0xFF2C3F9D),
                                //         onTap: () {
                                //           carePro.setSearchType("ENQUIRY");
                                //           carePro.clearSearchResults();
                                //         },
                                //         height: height / 18,
                                //       ),
                                //     ] else ...[
                                //       _buildSelectedType(
                                //         label: carePro.selectedSearchType == "CUSTOMER"
                                //             ? "Customer"
                                //             : "Enquiry",
                                //         color: const Color(0xFF2C3F9D),
                                //         onClose: () {
                                //           carePro.setSearchType("");
                                //           carePro.clearSearchResults();
                                //         },
                                //         height: height / 18,
                                //       ),
                                //     ],
                                //   ],
                                // ),
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      _isMinimized = !_isMinimized;
                                    });
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: blue3F9D.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          _isMinimized
                                              ? Icons.expand_more
                                              : Icons.expand_less,
                                          color: blue3F9D,
                                          size: 18,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          _isMinimized
                                              ? "Show More"
                                              : "Minimize",
                                          style: GoogleFonts.poppins(
                                            color: blue3F9D,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      _buildFormField(
                                        controller: _customerFormData
                                            .customerNameController,
                                        label: "Customer Name",
                                        hint: "Enter customer name",
                                        focusNode:
                                            _customerFormData.customerNameFocus,
                                        nextFocus: _customerFormData.routeFocus,
                                        isRequired: true,
                                        width: formWidth,
                                      ),

                                      buildBuildingDropdown(
                                        context,
                                        _customerFormData,
                                        width: formWidth,
                                        onSearch: _performSearch,
                                      ),
                                      if (!_isMinimized) ...[
                                        _buildFormField(
                                          controller: _customerFormData
                                              .phoneNumberController,
                                          label: "Phone Number",
                                          hint: "Enter phone number",
                                          focusNode: _customerFormData
                                              .phoneNumberFocus,
                                          nextFocus: _customerFormData
                                              .whatsappNumberFocus,
                                          isRequired: true,
                                          keyboardType: TextInputType.phone,
                                          width: formWidth,
                                        ),
                                        buildDeliveryDayDropdown(
                                            context,
                                            _customerFormData
                                                .serviceDayController),
                                        _buildFormField(
                                          controller: _customerFormData
                                              .mainRoadController,
                                          label: "Main Road",
                                          hint: "Enter main road",
                                          focusNode:
                                              _customerFormData.mainRoadFocus,
                                          nextFocus:
                                              _customerFormData.salesManFocus,
                                          isRequired: true,
                                          width: formWidth,
                                        ),
                                      ],

                                      // SizedBox(height: 10,),
                                    ],
                                  ),
                                ),
                                sizedBoxWT15,
                                Expanded(
                                  child: Column(
                                    children: [
                                      buildRegionDropdown(
                                          context, _customerFormData,
                                          onSearch: _performSearch),
                                      buildBuildingNumberDropdown(
                                        context,
                                        _customerFormData,
                                        width: formWidth,
                                        onSearch: _performSearch,
                                      ),
                                      if (!_isMinimized) ...[
                                        _buildFormField(
                                          controller: _customerFormData
                                              .whatsappNumberController,
                                          label: "Whatsapp Number",
                                          hint: "Enter whatsapp number",
                                          focusNode: _customerFormData
                                              .whatsappNumberFocus,
                                          nextFocus: _customerFormData
                                              .buildingNameFocus,
                                          isRequired: true,
                                          keyboardType: TextInputType.phone,
                                          width: formWidth,
                                        ),
                                        _buildFormField(
                                          controller: _customerFormData
                                              .streetNameController,
                                          label: "Street Name",
                                          hint: "Enter street name",
                                          focusNode:
                                              _customerFormData.streetNameFocus,
                                          nextFocus:
                                              _customerFormData.mainRoadFocus,
                                          isRequired: true,
                                          width: formWidth,
                                        ),
                                        _buildFormField(
                                          controller: _customerFormData
                                              .customerIdController,
                                          label: "Customer ID",
                                          hint: "Enter customer ID",
                                          focusNode:
                                              _customerFormData.customerIdFocus,
                                          nextFocus: _customerFormData
                                              .customerCategoryFocus,
                                          isRequired: true,
                                          width: formWidth,
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                sizedBoxWT15,
                                Expanded(
                                  child: Column(
                                    children: [
                                      buildLocationDropdown(
                                        context,
                                        _customerFormData,
                                        width: formWidth,
                                      ),
                                      Row(
                                        children: [
                                          Expanded(
                                            flex: 1,
                                            child: _buildFormField(
                                              controller: _customerFormData
                                                  .floorNumberController,
                                              label: "Floor Number",
                                              hint: "Floor",
                                              focusNode: _customerFormData
                                                  .floorNumberFocus,
                                              nextFocus: _customerFormData
                                                  .roomNumberFocus,
                                              isRequired: true,
                                              keyboardType:
                                                  TextInputType.number,
                                              width: (formWidth - 10) / 2,
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            flex: 1,
                                            child: _buildFormField(
                                              controller: _customerFormData
                                                  .roomNumberController,
                                              label: "Room Number",
                                              hint: "Room",
                                              focusNode: _customerFormData
                                                  .roomNumberFocus,
                                              nextFocus: _customerFormData
                                                  .locationCodeFocus,
                                              isRequired: true,
                                              keyboardType:
                                                  TextInputType.number,
                                              width: (formWidth - 10) / 2,
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            flex: 1,
                                            child: _buildFormField(
                                              controller: _customerFormData
                                                  .routeController,
                                              label: "Route",
                                              hint: "route",
                                              focusNode:
                                                  _customerFormData.routeFocus,
                                              nextFocus: _customerFormData
                                                  .buildingNameSecondFocus,
                                              isRequired: true,
                                              width: formWidth,
                                            ),
                                          ),
                                        ],
                                      ),
                                      if (!_isMinimized) ...[
                                        _buildFormField(
                                          controller:
                                              _customerFormData.emailController,
                                          label: "Email",
                                          hint: "Enter email",
                                          focusNode:
                                              _customerFormData.emailFocus,
                                          nextFocus:
                                              _customerFormData.joinedDateFocus,
                                          keyboardType:
                                              TextInputType.emailAddress,
                                          isRequired: true,
                                          // width: (formWidth - 10) / 2,
                                          width: formWidth,
                                        ),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: _buildFormField(
                                                controller: _customerFormData
                                                    .landMarkController,
                                                label: "Land Mark",
                                                hint: "Enter landmark",
                                                focusNode: _customerFormData
                                                    .landMarkFocus,
                                                nextFocus: _customerFormData
                                                    .locationNameFocus,
                                                isRequired: true,
                                                width: (formWidth - 10) / 2,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Column(
                                          children: [
                                            const Padding(
                                              padding: EdgeInsets.only(
                                                  left: 4, bottom: 4),
                                              child: Row(
                                                children: [
                                                  Text(
                                                    'Customer Type',
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Color(0xFF545454),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Consumer<
                                                CustomerCareWebMainProvider>(
                                              builder: (context,
                                                  databaseProvider, child) {
                                                return Row(
                                                  children: [
                                                    Expanded(
                                                      flex: 4,
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color: const Color(
                                                              0xFFFF4F4F4),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(12),
                                                          boxShadow: [
                                                            BoxShadow(
                                                              color: Colors
                                                                  .black
                                                                  .withOpacity(
                                                                      0.1),
                                                              offset:
                                                                  const Offset(
                                                                      0, 4),
                                                              blurRadius: 8,
                                                              spreadRadius: -1,
                                                            ),
                                                          ],
                                                        ),
                                                        child:
                                                            CustomDropdownForAddCustomer(
                                                          backgroundColor:
                                                              const Color(
                                                                  0xFFFF4F4F4),
                                                          showShadow: false,
                                                          width:
                                                              double.infinity,
                                                          borderColor: Colors
                                                              .white, // Assuming whiteFFFF is Colors.white
                                                          borderRadius: 12,
                                                          title:
                                                              'Customer Type',
                                                          showTitle: false,
                                                          hintText:
                                                              'Customer Type',
                                                          hintTextWeight:
                                                              FontWeight.w400,
                                                          hintTextSize: 13,
                                                          hintTextColor:
                                                              Colors.grey[400],
                                                          titleStyle:
                                                              const TextStyle(
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            fontFamily:
                                                                'Google Poppins',
                                                          ),
                                                          focusNode:
                                                              _customerFormData
                                                                  .customerTypeFocusNode,
                                                          nextFocusNode:
                                                              _customerFormData
                                                                  .customerNameFocus,
                                                          options: databaseProvider
                                                                  .customerTypeNames
                                                                  .toSet()
                                                                  .toList()
                                                                  .isEmpty
                                                              ? [
                                                                  'No options available'
                                                                ]
                                                              : databaseProvider
                                                                  .customerTypeNames
                                                                  .toSet()
                                                                  .toList(),
                                                          value: databaseProvider
                                                                  .customerTypeNames
                                                                  .toSet()
                                                                  .toList()
                                                                  .contains(
                                                                      databaseProvider
                                                                          .selectedCustomerType)
                                                              ? databaseProvider
                                                                  .selectedCustomerType
                                                              : null,
                                                          // value: databaseProvider
                                                          //         .selectedCustomerType
                                                          //         .isEmpty
                                                          //     ? null
                                                          //     : databaseProvider
                                                          //         .selectedCustomerType,
                                                          // onSelected:
                                                          //     (String? selected) {
                                                          //   databaseProvider
                                                          //       .updateCustomerType(
                                                          //           selected);
                                                          //   _customerFormData
                                                          //       .customerCategoryController
                                                          //       .text = selected ?? '';
                                                          // },
                                                          onSelected: (String?
                                                              selected) {
                                                            databaseProvider
                                                                .updateCustomerType(
                                                                    selected);
                                                            _customerFormData
                                                                    .customerCategoryController
                                                                    .text =
                                                                selected ?? '';
                                                          },
                                                        ),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      flex: 1,
                                                      child: Container(
                                                        height: 48,
                                                        width: 48,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.white,
                                                          shape:
                                                              BoxShape.circle,
                                                          boxShadow: [
                                                            BoxShadow(
                                                              color: Colors
                                                                  .black
                                                                  .withOpacity(
                                                                      0.15),
                                                              offset:
                                                                  const Offset(
                                                                      0, 3),
                                                              blurRadius: 6,
                                                            ),
                                                          ],
                                                        ),
                                                        child: IconButton(
                                                          icon: const Icon(
                                                            Icons.close,
                                                            color: Colors.black,
                                                            size: 20,
                                                          ),
                                                          onPressed: () {
                                                            databaseProvider
                                                                .updateCustomerType(
                                                                    null);
                                                          },
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT25,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Consumer<CustomerCareWebMainProvider>(
                                    builder: (context, careProvider, child) {
                                  return InkWell(
                                    onTap: () {
                                      _customerFormData.clearAll();
                                      careProvider.clearSearchResults();
                                      clearProValuesBigQuery(context);
                                      careProvider.setDeliveryDayName(null,
                                          -1); // Reset to null to show hint
                                      careProvider.toggleRegion(
                                          '', ''); // Reset to empty strings
                                      _customerFormData.emiratesController
                                          .clear(); // Clear the controller
                                      _customerMessageController.clear();
                                    },
                                    child: Container(
                                      width: width / 2.18,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Colors.black12,
                                            blurStyle: BlurStyle.outer,
                                            blurRadius: 5,
                                          ),
                                        ],
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: greyE9E9),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const Icon(
                                            Icons.settings_backup_restore_sharp,
                                            size: 12,
                                          ),
                                          const SizedBox(width: 8),
                                          Text_Widget(
                                            text: "Clear all",
                                            fontSize: font18,
                                            fontweight: wt600,
                                            color: grey5454,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                                sizedBoxWT20,
                                Consumer<CustomerCareWebMainProvider>(
                                  builder: (context, value, child) {
                                    return value.searchLoader
                                        ? const Center(
                                            child: CircularProgressIndicator(
                                                color: Colors.blue))
                                        : InkWell(
                                            onTap: () async {
                                              value
                                                  .startNewSearch(); // Reset pagination for new search
                                              await _performSearch();
                                            },
                                            child: Container(
                                              width: width / 2.18,
                                              height: 50,
                                              decoration: BoxDecoration(
                                                color: blue3F9D,
                                                boxShadow: const [
                                                  BoxShadow(
                                                    color: Colors.black12,
                                                    blurStyle: BlurStyle.outer,
                                                    blurRadius: 5,
                                                  ),
                                                ],
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  const Icon(
                                                    Icons.search,
                                                    size: 15,
                                                    color: Colors.white,
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Text_Widget(
                                                    text: "Search...",
                                                    fontSize: font18,
                                                    fontweight: wt600,
                                                    color: whiteFFFF,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      sizedBoxHT5,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text_Widget(
                          text: "Results",
                          fontSize: font15,
                          fontweight: wt500,
                        ),
                      ),
                      // sizedBoxHT25,
                      Consumer4<
                          CustomerCareWebMainProvider,
                          ActivityLogsProvider,
                          CustomerDetailsProvider,
                          SalesExecutiveProvider>(
                        builder: (context1, carePro, activityLogPro,
                            customerPro, salesExePro, value) {
                          return SizedBox(
                            child: carePro.searchResults.isNotEmpty
                                ? Column(
                                    children: [
                                      MasonryGridView.count(
                                        crossAxisCount: 1,
                                        mainAxisSpacing: 2,
                                        crossAxisSpacing: 10,
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16, vertical: 10),
                                        itemCount: carePro.searchResults.length,
                                        itemBuilder: (context, index) {
                                          final customer =
                                              carePro.searchResults[index];
                                          return GestureDetector(
                                            onTap: () async {
                                              if (carePro
                                                  .isLoadingCustomerData) {
                                                return;
                                              }

                                              if (carePro
                                                      .isLoadingCustomerData ==
                                                  false) {
                                                print("finction called");
                                                carePro
                                                    .tempCustomerMessageController
                                                    .clear();
                                                carePro.messageController
                                                    .clear();
                                                carePro.messageSavedBool =
                                                    false;

                                                carePro.notifyListeners();

                                                showLoadingDialog(context);

                                                var customers = await carePro
                                                    .fetchCustomerDetailsNewStructure(
                                                  carePro.selectedSearchType ==
                                                          "CUSTOMER"
                                                      ? (customer
                                                              .customerPhone ??
                                                          '')
                                                      : customer.id,
                                                  context,
                                                  collectionName:
                                                      carePro.selectedSearchType ==
                                                              "CUSTOMER"
                                                          ? "CUSTOMERS"
                                                          : "ENQUIRIES",
                                                  navigateOnEmpty: false,
                                                );

                                                if (customers != null &&
                                                    customers.isNotEmpty) {
                                                  salesExePro.weeklyAverageConsumption(
                                                      (customers.first[
                                                                  'CUSTOMER_ID'] ??
                                                              customers.first[
                                                                  'ENQUIRY_ID'] ??
                                                              '')
                                                          .toString());

                                                  String? region = customers
                                                          .first['REGION']
                                                          ?.toString() ??
                                                      '-';
                                                  String? cusID = (customers
                                                                      .first[
                                                                  'CUSTOMER_ID'] ??
                                                              customers.first[
                                                                  'ENQUIRY_ID'])
                                                          ?.toString() ??
                                                      '-';
                                                  String? customerStatus = (customers
                                                                      .first[
                                                                  'CUSTOMER_STATUS'] ??
                                                              customers.first[
                                                                  'ENQUIRY_STATUS'])
                                                          ?.toString() ??
                                                      '-';

                                                  String? routeID = (customers
                                                                      .first[
                                                                  'ROUTE_ID'] !=
                                                              null &&
                                                          customers
                                                              .first['ROUTE_ID']
                                                              .toString()
                                                              .isNotEmpty)
                                                      ? customers
                                                          .first['ROUTE_ID']
                                                          .toString()
                                                      : customers.first[
                                                                  'ROUTE_NUMBER']
                                                              ?.toString() ??
                                                          '-';
                                                  String? routNumber = customers
                                                          .first['ROUTE_NUMBER']
                                                          ?.toString() ??
                                                      '-';
                                                  String? customerPrice = customers
                                                          .first[
                                                              'CUSTOMER_PRICE']
                                                          ?.toString() ??
                                                      '-';
                                                  int dstBottles = (customers
                                                              .first[
                                                          'DSR_BOTTLES'] is int)
                                                      ? customers
                                                          .first['DSR_BOTTLES']
                                                      : int.tryParse(customers
                                                                  .first[
                                                                      'DSR_BOTTLES']
                                                                  ?.toString() ??
                                                              '0') ??
                                                          0;

                                                  await carePro.setCustomerID(
                                                    customerStatus,
                                                    cusID,
                                                    context,
                                                    region.isNotEmpty
                                                        ? region
                                                        : '-',
                                                    routeID.isNotEmpty
                                                        ? routeID
                                                        : '-',
                                                    routNumber.isNotEmpty
                                                        ? routNumber
                                                        : '-',
                                                    customerPrice.isNotEmpty
                                                        ? customerPrice
                                                        : '-',
                                                    dstBottles,
                                                  );

                                                  // carePro.fetchConsumptionHistory(activityLogPro.selectedCustomerID);
                                                  await carePro
                                                      .fetchLast3ConsumptionHistory(
                                                          activityLogPro
                                                              .selectedCustomerID);
                                                  await carePro
                                                      .fetchAllConsumptionHistory(
                                                          activityLogPro
                                                              .selectedCustomerID);
                                                  carePro.getGreetingMessage();
                                                  await carePro.getAllProducts(
                                                      region, customerPrice);
                                                  await carePro
                                                      .getCoupenProducts(
                                                          region);

                                                  activityLogPro
                                                      .applyInitalActivityLogs(
                                                          "");
                                                  await activityLogPro
                                                      .fetchLastThreeActivityLogs(
                                                          activityLogPro
                                                              .selectedCustomerID);
                                                  activityLogPro.getUserName();
                                                  // Safely fetch pet bottles & accessories using customer's actual region
                                                  String activeRegion =
                                                      (region != null &&
                                                              region != '-' &&
                                                              region.isNotEmpty)
                                                          ? region
                                                          : (carePro.regionList
                                                                  .isNotEmpty
                                                              ? carePro
                                                                  .regionList
                                                                  .first
                                                                  .regionName
                                                              : 'Dubai');
                                                  await salesExePro
                                                      .fetchPetBottlesAndAccessories(
                                                          activeRegion);
                                                  await customerPro
                                                      .loadInHandProductData(
                                                          activityLogPro
                                                              .selectedCustomerID);

                                                  finish(context);

                                                  callNext(
                                                    ExistingCustomer_Details(
                                                      customer: customer.id,
                                                      region: customer.region!,
                                                      customers: customers,
                                                      from: "Customer Care",
                                                    ),
                                                    context,
                                                  );
                                                } else {
                                                  finish(context);
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    const SnackBar(
                                                      backgroundColor:
                                                          Colors.red,
                                                      content: Text(
                                                          'No customer details found for this phone number.'),
                                                    ),
                                                  );
                                                }
                                              }
                                            },
                                            child: resultContainerWidget(
                                                customer: customer),
                                          );
                                        },
                                      ),
                                      carePro.searchLoader
                                          ? const Center(
                                              child: CircularProgressIndicator(
                                                  color: Colors.blue))
                                          : carePro.hasMoreResults &&
                                                  carePro.searchResults.isNotEmpty
                                              ? InkWell(
                                                  onTap: () {
                                                    carePro.increaseLoadMoreCount();
                                                    _performSearch();
                                                  },
                                                  child: Center(
                                                    child: Container(
                                                      height: 50,
                                                      width: 150,
                                                      decoration: BoxDecoration(
                                                        color: blue3F9D,
                                                        borderRadius:
                                                            BorderRadius.circular(12),
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color: Colors.black
                                                                .withOpacity(0.1),
                                                            blurRadius: 4,
                                                            offset:
                                                                const Offset(0, 2),
                                                          ),
                                                          BoxShadow(
                                                            color: Colors.black
                                                                .withOpacity(0.2),
                                                            blurRadius: 6,
                                                            spreadRadius: -0.25,
                                                            offset:
                                                                const Offset(0, 4),
                                                          ),
                                                        ],
                                                      ),
                                                      child: const Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment.center,
                                                        children: [
                                                          Text_Widget(
                                                            text: "Load More",
                                                            fontSize: 12,
                                                            fontweight:
                                                                FontWeight.w500,
                                                            color: Colors.white,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                )
                                              : (!carePro.hasMoreResults &&
                                                      carePro.totalSearchCount >
                                                          carePro.searchResults.length)
                                                  ? Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(vertical: 16.0),
                                                      child: Center(
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                  horizontal: 16,
                                                                  vertical: 10),
                                                          decoration: BoxDecoration(
                                                            color: const Color(
                                                                0xFFEFF6FF),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                    10),
                                                            border: Border.all(
                                                                color: const Color(
                                                                    0xFFBFDBFE)),
                                                          ),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize.min,
                                                            children: [
                                                              const Icon(
                                                                  Icons
                                                                      .info_outline_rounded,
                                                                  size: 18,
                                                                  color: Color(
                                                                      0xFF2563EB)),
                                                              const SizedBox(width: 8),
                                                              Text(
                                                                'Showing top ${carePro.searchResults.length} of ${carePro.totalSearchCount} results. Enter Building, Phone or Name to narrow down.',
                                                                style: GoogleFonts
                                                                    .poppins(
                                                                  fontSize: 12,
                                                                  fontWeight:
                                                                      FontWeight.w500,
                                                                  color: const Color(
                                                                      0xFF1E40AF),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                  : const SizedBox()
                                    ],
                                  )
                                : Center(
                                    child: Text_Widget(
                                      text: "No data found",
                                      fontSize: font16,
                                      fontweight: wt500,
                                      color: black1111,
                                    ),
                                  ),
                          );
                        },
                      ),
                      sizedBoxHT120,
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Customer Form Data class to manage controllers and focus nodes
class CustomerFormData {
  // Controllers
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController whatsappNumberController =
      TextEditingController();
  final TextEditingController buildingNameController = TextEditingController();
  final TextEditingController floorNumberController = TextEditingController();
  final TextEditingController roomNumberController = TextEditingController();
  final TextEditingController locationCodeController = TextEditingController();
  final TextEditingController serviceDayController = TextEditingController();
  final TextEditingController weeklyConsumptionController =
      TextEditingController();
  final TextEditingController customerIdController = TextEditingController();
  final TextEditingController customerCategoryController =
      TextEditingController();
  final TextEditingController streetNameController = TextEditingController();
  final TextEditingController buildingNoController = TextEditingController();
  final TextEditingController mainRoadController = TextEditingController();
  final TextEditingController salesManController = TextEditingController();
  final TextEditingController salesExecutiveController =
      TextEditingController();
  final TextEditingController emiratesController = TextEditingController();
  final TextEditingController routeController = TextEditingController();
  final TextEditingController buildingNameSecondController =
      TextEditingController();
  final TextEditingController landMarkController = TextEditingController();
  final TextEditingController locationNameController = TextEditingController();
  final TextEditingController customerPrizeController = TextEditingController();
  final TextEditingController nextServiceDateController =
      TextEditingController();
  final TextEditingController customerNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController joinedDateController = TextEditingController();
  final TextEditingController previousSupplierController =
      TextEditingController();
  final TextEditingController previousWeeklyConsumptionController =
      TextEditingController();

  // Focus Nodes
  final FocusNode phoneNumberFocus = FocusNode();
  final FocusNode whatsappNumberFocus = FocusNode();
  final FocusNode buildingNameFocus = FocusNode();
  final FocusNode floorNumberFocus = FocusNode();
  final FocusNode roomNumberFocus = FocusNode();
  final FocusNode locationCodeFocus = FocusNode();
  final FocusNode serviceDayFocus = FocusNode();
  final FocusNode weeklyConsumptionFocus = FocusNode();
  final FocusNode customerIdFocus = FocusNode();
  final FocusNode customerCategoryFocus = FocusNode();
  final FocusNode streetNameFocus = FocusNode();
  final FocusNode mainRoadFocus = FocusNode();
  final FocusNode salesManFocus = FocusNode();
  final FocusNode salesExecutiveFocus = FocusNode();
  final FocusNode emiratesFocus = FocusNode();
  final FocusNode routeFocus = FocusNode();
  final FocusNode buildingNameSecondFocus = FocusNode();
  final FocusNode landMarkFocus = FocusNode();
  final FocusNode locationNameFocus = FocusNode();
  final FocusNode customerPrizeFocus = FocusNode();
  final FocusNode nextServiceDateFocus = FocusNode();
  final FocusNode customerNameFocus = FocusNode();
  final FocusNode emailFocus = FocusNode();
  final FocusNode joinedDateFocus = FocusNode();
  final FocusNode previousSupplierFocus = FocusNode();
  final FocusNode previousWeeklyConsumptionFocus = FocusNode();
  final FocusNode customerTypeFocusNode = FocusNode();
  final FocusNode buildingNoFocusNode = FocusNode();

  // Method to dispose all controllers and focus nodes
  void dispose() {
    // Dispose controllers
    phoneNumberController.dispose();
    whatsappNumberController.dispose();
    buildingNameController.dispose();
    floorNumberController.dispose();
    roomNumberController.dispose();
    locationCodeController.dispose();
    serviceDayController.dispose();
    weeklyConsumptionController.dispose();
    customerIdController.dispose();
    customerCategoryController.dispose();
    streetNameController.dispose();
    mainRoadController.dispose();
    salesManController.dispose();
    salesExecutiveController.dispose();
    emiratesController.dispose();
    routeController.dispose();
    buildingNameSecondController.dispose();
    landMarkController.dispose();
    locationNameController.dispose();
    customerPrizeController.dispose();
    nextServiceDateController.dispose();
    customerNameController.dispose();
    emailController.dispose();
    joinedDateController.dispose();
    previousSupplierController.dispose();
    previousWeeklyConsumptionController.dispose();
    buildingNoController.dispose();

    // Dispose focus nodes
    phoneNumberFocus.dispose();
    buildingNoFocusNode.dispose();
    whatsappNumberFocus.dispose();
    buildingNameFocus.dispose();
    floorNumberFocus.dispose();
    roomNumberFocus.dispose();
    locationCodeFocus.dispose();
    serviceDayFocus.dispose();
    weeklyConsumptionFocus.dispose();
    customerIdFocus.dispose();
    customerCategoryFocus.dispose();
    streetNameFocus.dispose();
    mainRoadFocus.dispose();
    salesManFocus.dispose();
    salesExecutiveFocus.dispose();
    emiratesFocus.dispose();
    routeFocus.dispose();
    buildingNameSecondFocus.dispose();
    landMarkFocus.dispose();
    locationNameFocus.dispose();
    customerPrizeFocus.dispose();
    nextServiceDateFocus.dispose();
    customerNameFocus.dispose();
    emailFocus.dispose();
    joinedDateFocus.dispose();
    previousSupplierFocus.dispose();
    previousWeeklyConsumptionFocus.dispose();
  }

  // Method to clear all fields
  void clearAll() {
    buildingNoController.clear();
    phoneNumberController.clear();
    whatsappNumberController.clear();
    buildingNameController.clear();
    floorNumberController.clear();
    roomNumberController.clear();
    locationCodeController.clear();
    serviceDayController.clear();
    weeklyConsumptionController.clear();
    customerIdController.clear();
    customerCategoryController.clear();
    streetNameController.clear();
    mainRoadController.clear();
    salesManController.clear();
    salesExecutiveController.clear();
    emiratesController.clear();
    routeController.clear();
    buildingNameSecondController.clear();
    landMarkController.clear();
    locationNameController.clear();
    customerPrizeController.clear();
    nextServiceDateController.clear();
    customerNameController.clear();
    emailController.clear();
    joinedDateController.clear();
    previousSupplierController.clear();
    previousWeeklyConsumptionController.clear();
    serviceDayController.clear();
  }
}

void clearProValuesBigQuery(BuildContext context) {
  final provider =
      Provider.of<CustomerCareWebMainProvider>(context, listen: false);

  provider.customerDeliveryDayNameController.clear();
  provider.updateCustomerType(null);

  provider.notifyListeners();
}

Widget buildDeliveryDayDropdown(
    BuildContext context, TextEditingController serviceDayController) {
  List<String> defaultDays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Saturday',
    'Sunday',
  ];

  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 4),
          child: Row(
            children: [
              Text(
                'Select Day',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF545454),
                ),
              ),
            ],
          ),
        ),
        Row(
          children: [
            Expanded(
              flex: 5,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFFF4F4F4),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Consumer<CustomerCareWebMainProvider>(
                  builder: (context, provider, child) {
                    // Ensure selectedDay is valid; if not, reset to null
                    // if (provider.selectedDeliveryDays.isNotEmpty &&
                    //     !defaultDays
                    //         .contains(provider.selectedDeliveryDays.first)) {
                    //   provider.selectedDeliveryDays.clear(); // Reset to empty
                    // }

                    // Only use days that are in the valid list
                    final currentValue = provider
                                .selectedDeliveryDays.isNotEmpty &&
                            defaultDays
                                .contains(provider.selectedDeliveryDays.first)
                        ? provider.selectedDeliveryDays.first
                        : null;

                    return DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: currentValue,
                        isExpanded: true,
                        hint: Text(
                          'Select Delivery Day',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.grey[400],
                          ),
                        ),
                        icon: const Icon(Icons.keyboard_arrow_down),
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: const Color(0xFF545454),
                        ),
                        items: defaultDays.map((String day) {
                          return DropdownMenuItem<String>(
                            value: day,
                            child: Text(
                              day,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          if (newValue != null) {
                            // provider.selectedDeliveryDays.clear();
                            // provider.selectedDeliveryDays.add(newValue);

                            // Use addAllDeliveryDays to replace selection
                            provider.addAllDeliveryDays([newValue]);
                            serviceDayController.text = newValue;
                          }
                        },
                      ),
                    );
                  },
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      offset: const Offset(0, 3),
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.close,
                    color: Colors.black,
                    size: 20,
                  ),
                  onPressed: () {
                    // Access the provider and clear the selected day
                    final provider = Provider.of<CustomerCareWebMainProvider>(
                        context,
                        listen: false);
                    provider
                        .clearAllDeliveryDays(); // Clear and notify listeners
                    serviceDayController.clear(); // Clear the controller text
                  },
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

void showLoadingDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false, // Prevents closing dialog by tapping outside
    builder: (BuildContext context) {
      return AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Image.asset('assets/loading.gif', scale: 4.5,),
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              "Loading...",
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF545454),
              ),
            )
          ],
        ),
      );
    },
  );
}

Widget buildRegionDropdown(
    BuildContext context, CustomerFormData _customerFormData,
    {VoidCallback? onSearch}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 4),
          child: Text(
            'Select Region',
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF545454),
            ),
          ),
        ),
        Row(
          children: [
            Expanded(
              flex: 5,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFFF4F4F4),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Consumer2<CustomerCareWebMainProvider,
                    SalesExecutiveProvider>(
                  builder: (context, rValue, salesProvider, child) {
                    return LayoutBuilder(builder: (context, constraints) {
                      return Autocomplete<String>(
                        initialValue: TextEditingValue(
                          text: rValue.regionName.isEmpty
                              ? ''
                              : rValue.regionName,
                        ),
                        optionsBuilder: (TextEditingValue textEditingValue) {
                          if (textEditingValue.text.isEmpty) {
                            return rValue.regionList.map((e) => e.regionName);
                          }
                          return rValue.regionList
                              .map((e) => e.regionName)
                              .where((String option) {
                            return option
                                .toLowerCase()
                                .contains(textEditingValue.text.toLowerCase());
                          });
                        },
                        onSelected: (String selection) {
                          final region = rValue.regionList.firstWhere(
                            (r) => r.regionName == selection,
                            orElse: () => rValue.regionList.first,
                          );
                          rValue.toggleRegion(
                              region.regionName, region.regionId);
                          _customerFormData.emiratesController.text = selection;
                        },
                        fieldViewBuilder:
                            (context, controller, focusNode, onFieldSubmitted) {
                          if (_customerFormData
                                  .emiratesController.text.isEmpty &&
                              controller.text.isNotEmpty) {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              controller.clear();
                            });
                          }
                          return TextFormField(
                            controller: controller,
                            focusNode: focusNode,
                            decoration: InputDecoration(
                              hintText: 'Select Region',
                              hintStyle: GoogleFonts.poppins(
                                fontSize: 13,
                                color: Colors.grey[400],
                              ),
                              border: InputBorder.none,
                              suffixIcon: const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: Color(0xFFC0C0C0),
                              ),
                            ),
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: const Color(0xFF545454),
                            ),
                            onChanged: (value) {
                              _customerFormData.emiratesController.text = value;
                            },
                          );
                        },
                        optionsViewBuilder: (context, onSelected, options) {
                          return Align(
                            alignment: Alignment.topLeft,
                            child: Material(
                              elevation: 4.0,
                              borderRadius: BorderRadius.circular(12),
                              child: ConstrainedBox(
                                constraints: BoxConstraints(
                                    maxHeight: 200,
                                    maxWidth: constraints.maxWidth),
                                child: ListView.builder(
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                  itemCount: options.length,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    final String option =
                                        options.elementAt(index);
                                    return InkWell(
                                      onTap: () {
                                        onSelected(option);
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.location_on_outlined,
                                              color: Color(0xFF545454),
                                              size: 15,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              option,
                                              style: GoogleFonts.poppins(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    });
                  },
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      offset: const Offset(0, 3),
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.close,
                    color: Colors.black,
                    size: 20,
                  ),
                  onPressed: () {
                    final provider = Provider.of<CustomerCareWebMainProvider>(
                        context,
                        listen: false);
                    provider.toggleRegion('', ''); // Reset to empty strings
                    _customerFormData.emiratesController
                        .clear(); // Clear the controller
                  },
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget buildBuildingDropdown(
    BuildContext context, CustomerFormData _customerFormData,
    {VoidCallback? onSearch, required double width}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: ValueListenableBuilder<TextEditingValue>(
      valueListenable: _customerFormData.routeController,
      builder: (context, routeVal, child) {
        return Consumer<CustomerCareWebMainProvider>(
          builder: (context, rValue, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 4, bottom: 4),
                  child: Text(
                    'Building Name',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF545454),
                    ),
                  ),
                ),
                Container(
                  width: width,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF4F4F4),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: LayoutBuilder(builder: (context, constraints) {
                    return Autocomplete<BuildingNewModel>(
                      initialValue: TextEditingValue(
                        text: _customerFormData.buildingNameController.text,
                      ),
                      displayStringForOption: (option) => option.buildingName,
                      optionsBuilder: (TextEditingValue textEditingValue) {
                        if (textEditingValue.text.trim().isEmpty) {
                          return const Iterable<BuildingNewModel>.empty();
                        }

                        // Trigger async search
                        rValue.searchBuildings(textEditingValue.text,
                            routeNumber: routeVal.text.trim());

                        return rValue.buildingSuggestions;
                      },
                      onSelected: (BuildingNewModel selection) {
                        _customerFormData.buildingNameController.text =
                            selection.buildingName;
                        _customerFormData.buildingNoController.text =
                            selection.buildingNumber;
                      },
                      fieldViewBuilder:
                          (context, controller, focusNode, onFieldSubmitted) {
                        if (controller.text !=
                            _customerFormData.buildingNameController.text) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            controller.text =
                                _customerFormData.buildingNameController.text;
                          });
                        }
                        return TextFormField(
                          controller: controller,
                          focusNode: focusNode,
                          readOnly: false,
                          decoration: InputDecoration(
                            hintText: 'Enter building name',
                            hintStyle: GoogleFonts.poppins(
                              fontSize: 13,
                              color: Colors.grey[400],
                            ),
                            border: InputBorder.none,
                            suffixIcon: const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: Color(0xFFC0C0C0),
                            ),
                          ),
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: const Color(0xFF545454),
                          ),
                          onChanged: (value) {
                            _customerFormData.buildingNameController.text =
                                value;
                          },
                        );
                      },
                      optionsViewBuilder: (context, onSelected, options) {
                        return Align(
                          alignment: Alignment.topLeft,
                          child: Material(
                            elevation: 4.0,
                            borderRadius: BorderRadius.circular(12),
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                  maxHeight: 200,
                                  maxWidth: constraints.maxWidth),
                              child: ListView.builder(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                itemCount: options.length,
                                itemBuilder: (BuildContext context, int index) {
                                  final BuildingNewModel option =
                                      options.elementAt(index);
                                  return InkWell(
                                    onTap: () {
                                      onSelected(option);
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Row(
                                        children: [
                                          const Icon(
                                            Icons.business_outlined,
                                            color: Color(0xFF545454),
                                            size: 15,
                                          ),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(
                                              option.buildingName,
                                              style: GoogleFonts.poppins(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }),
                ),
              ],
            );
          },
        );
      },
    ),
  );
}

Widget buildBuildingNumberDropdown(
    BuildContext context, CustomerFormData _customerFormData,
    {VoidCallback? onSearch, required double width}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: ValueListenableBuilder<TextEditingValue>(
      valueListenable: _customerFormData.routeController,
      builder: (context, routeVal, child) {
        return Consumer<CustomerCareWebMainProvider>(
          builder: (context, rValue, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 4, bottom: 4),
                  child: Text(
                    'Building Number',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF545454),
                    ),
                  ),
                ),
                Container(
                  width: width,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF4F4F4),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: LayoutBuilder(builder: (context, constraints) {
                    return Autocomplete<BuildingNewModel>(
                      initialValue: TextEditingValue(
                        text: _customerFormData.buildingNoController.text,
                      ),
                      displayStringForOption: (option) => option.buildingNumber,
                      optionsBuilder: (TextEditingValue textEditingValue) {
                        if (textEditingValue.text.trim().isEmpty) {
                          return const Iterable<BuildingNewModel>.empty();
                        }

                        // Trigger async search
                        rValue.searchBuildingNumbers(textEditingValue.text,
                            routeNumber: routeVal.text.trim());

                        return rValue.buildingNumberSuggestions;
                      },
                      onSelected: (BuildingNewModel selection) {
                        _customerFormData.buildingNoController.text =
                            selection.buildingNumber;
                        _customerFormData.buildingNameController.text =
                            selection.buildingName;
                      },
                      fieldViewBuilder:
                          (context, controller, focusNode, onFieldSubmitted) {
                        if (controller.text !=
                            _customerFormData.buildingNoController.text) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            controller.text =
                                _customerFormData.buildingNoController.text;
                          });
                        }
                        return TextFormField(
                          controller: controller,
                          focusNode: focusNode,
                          readOnly: false,
                          decoration: InputDecoration(
                            hintText: 'Enter building number',
                            hintStyle: GoogleFonts.poppins(
                              fontSize: 13,
                              color: Colors.grey[400],
                            ),
                            border: InputBorder.none,
                            suffixIcon: const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: Color(0xFFC0C0C0),
                            ),
                          ),
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: const Color(0xFF545454),
                          ),
                          onChanged: (value) {
                            _customerFormData.buildingNoController.text = value;
                          },
                        );
                      },
                      optionsViewBuilder: (context, onSelected, options) {
                        return Align(
                          alignment: Alignment.topLeft,
                          child: Material(
                            elevation: 4.0,
                            borderRadius: BorderRadius.circular(12),
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                  maxHeight: 200,
                                  maxWidth: constraints.maxWidth),
                              child: ListView.builder(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                itemCount: options.length,
                                itemBuilder: (BuildContext context, int index) {
                                  final BuildingNewModel option =
                                      options.elementAt(index);
                                  return InkWell(
                                    onTap: () {
                                      onSelected(option);
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Row(
                                        children: [
                                          const Icon(
                                            Icons.tag,
                                            color: Color(0xFF545454),
                                            size: 15,
                                          ),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(
                                              option.buildingNumber,
                                              style: GoogleFonts.poppins(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }),
                ),
              ],
            );
          },
        );
      },
    ),
  );
}

Widget buildLocationDropdown(
    BuildContext context, CustomerFormData _customerFormData,
    {required double width}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Consumer<CustomerCareWebMainProvider>(
      builder: (context, rValue, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 4),
              child: Text(
                'Location Name',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF545454),
                ),
              ),
            ),
            Container(
              width: width,
              decoration: BoxDecoration(
                color: const Color(0xFFFF4F4F4),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: LayoutBuilder(builder: (context, constraints) {
                return Autocomplete<String>(
                  initialValue: TextEditingValue(
                    text: _customerFormData.locationNameController.text,
                  ),
                  optionsBuilder: (TextEditingValue textEditingValue) {
                    if (textEditingValue.text.trim().isEmpty) {
                      return const Iterable<String>.empty();
                    }

                    // Trigger async search
                    rValue.searchLocations(textEditingValue.text);

                    return rValue.locationSuggestions;
                  },
                  onSelected: (String selection) {
                    _customerFormData.locationNameController.text = selection;
                  },
                  fieldViewBuilder:
                      (context, controller, focusNode, onFieldSubmitted) {
                    if (_customerFormData.locationNameController.text.isEmpty &&
                        controller.text.isNotEmpty) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        controller.clear();
                      });
                    }
                    return TextFormField(
                      controller: controller,
                      focusNode: focusNode,
                      readOnly: false,
                      decoration: InputDecoration(
                        hintText: 'Enter location',
                        hintStyle: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Colors.grey[400],
                        ),
                        border: InputBorder.none,
                        suffixIcon: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: Color(0xFFC0C0C0),
                        ),
                      ),
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: const Color(0xFF545454),
                      ),
                      onChanged: (value) {
                        _customerFormData.locationNameController.text = value;
                      },
                    );
                  },
                  optionsViewBuilder: (context, onSelected, options) {
                    return Align(
                      alignment: Alignment.topLeft,
                      child: Material(
                        elevation: 4.0,
                        borderRadius: BorderRadius.circular(12),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                              maxHeight: 200, maxWidth: constraints.maxWidth),
                          child: ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            itemCount: options.length,
                            itemBuilder: (BuildContext context, int index) {
                              final String option = options.elementAt(index);
                              return InkWell(
                                onTap: () {
                                  onSelected(option);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.location_on_outlined,
                                        color: Color(0xFF545454),
                                        size: 15,
                                      ),
                                      const SizedBox(width: 4),
                                      Expanded(
                                        child: Text(
                                          option,
                                          style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        );
      },
    ),
  );
}

// Loading dialog function
