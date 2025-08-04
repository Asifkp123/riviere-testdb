import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ContainerWithBackButton.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/Results_advancedsearch_Transparent.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/resultContainer.dart';
import 'package:provider/provider.dart';
import '../../Admin(web)/controllers/admin_controllers.dart';
import '../../Admin(web)/widgets/custom_dropdown_for_add_customer.dart';
import '../../Salesman/controllers/customerDetailScreenController.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';
import '../Controllers/activityLogsProvider.dart';
import '../Controllers/customer.dart';
import 'ExistingCustomer_Details.dart';

class AdvancedSearch extends StatefulWidget {
  const AdvancedSearch({super.key});

  @override
  State<AdvancedSearch> createState() => _AdvancedSearchState();
}

class _AdvancedSearchState extends State<AdvancedSearch> {
  bool isAltPressed = false;
  bool isCtrlPressed = false;
  final _customerFormData = CustomerFormData();
  final _customerMessageController = TextEditingController();
  final _customerMessageFocus = FocusNode();
  final formFocusNode = FocusNode();
  List<Customer> searchResults = [];
  int displayedResultsCount = 10; // Track number of displayed results

  // @override
  // void initState() {
  //   super.initState();
  //   final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
  //
  //   provider.getRegionsForAddNewCustomer();
  //     // Handle message input changes if needed
  //   }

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
    print("asdasdasdaewd");
    clearProValues(context);
    setState(() {
      searchResults.clear();
      displayedResultsCount = 10; // Reset pagination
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
        _customerFormData.customerCategoryController.text.trim();
    final buildingNoQuery = _customerFormData.buildingNoController.text.trim();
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

    try {
      provider.setSearchLoader();
      final results = await provider.searchCustomers(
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
        mainRoadQuery:
            _customerFormData.mainRoadController.text.trim().isNotEmpty
                ? _customerFormData.mainRoadController.text.trim()
                : null,
      );

      setState(() {
        searchResults = results;
        displayedResultsCount = 10; // Reset pagination on new search
      });

      if (results.isEmpty) {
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

    return KeyboardListener(
      autofocus: true,
      focusNode: formFocusNode,
      onKeyEvent: (KeyEvent event) {
        print(event.logicalKey);

        if (event is KeyDownEvent) {
          print(event.logicalKey);
          print("event.logicalKey");
          if (event.logicalKey == LogicalKeyboardKey.enter) {
            print("enter entered");
            _performSearch();
          }

          if (event.logicalKey == LogicalKeyboardKey.altLeft ||
              event.logicalKey == LogicalKeyboardKey.altRight) {
            isAltPressed = true;
          } else if (event.logicalKey == LogicalKeyboardKey.controlLeft ||
              event.logicalKey == LogicalKeyboardKey.controlRight) {
            isCtrlPressed = true;
          }

          if (isAltPressed) {
            switch (event.logicalKey) {
              case LogicalKeyboardKey.keyS:
                _performSearch();
                break;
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
          } else if (isCtrlPressed) {
            switch (event.logicalKey) {
              case LogicalKeyboardKey.keyS:
                _performSearch();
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
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sizedBoxHT25,
                const ContainerWithBackButton(),
                sizedBoxHT10,
                // Container(
                //   margin: const EdgeInsets.only(top: 5),
                //   padding: const EdgeInsets.all(15),
                //   decoration: BoxDecoration(
                //     color: whiteFFFF,
                //     borderRadius: BorderRadius.circular(14),
                //     boxShadow: [
                //       BoxShadow(
                //         color: Colors.grey.withOpacity(0.5),
                //         spreadRadius: -4,
                //         blurRadius: 5,
                //         offset: const Offset(0, 5),
                //       ),
                //     ],
                //   ),
                //   child: Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     children: [
                //       Text_Widget(
                //         text: "Customer Message",
                //         fontSize: font13,
                //         fontweight: wt600,
                //         color: blue3F9D,
                //       ),
                //       TextField(
                //         keyboardType: TextInputType.text,
                //         controller: _customerMessageController,
                //         focusNode: _customerMessageFocus,
                //         decoration: InputDecoration(
                //           border: const OutlineInputBorder(
                //             borderSide: BorderSide.none,
                //           ),
                //           hintText: "Type here...",
                //           contentPadding: EdgeInsets.zero,
                //           hintStyle: TextStyle(
                //             color: grey9B9B,
                //             fontSize: font12,
                //             fontWeight: wt500,
                //           ),
                //         ),
                //         onSubmitted: (_) {
                //           _customerFormData.phoneNumberFocus.requestFocus();
                //         },
                //       ),
                //     ],
                //   ),
                // ),
                // sizedBoxHT15,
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                _buildFormField(
                                  controller:
                                      _customerFormData.customerNameController,
                                  label: "Customer Name",
                                  hint: "Enter customer name",
                                  focusNode:
                                      _customerFormData.customerNameFocus,
                                  nextFocus: _customerFormData.routeFocus,
                                  isRequired: true,
                                  width: formWidth,
                                ),

                                _buildFormField(
                                  controller:
                                      _customerFormData.buildingNameController,
                                  label: "Building Name",
                                  hint: "Enter building name",
                                  focusNode:
                                      _customerFormData.buildingNameFocus,
                                  nextFocus: _customerFormData.floorNumberFocus,
                                  isRequired: true,
                                  width: formWidth,
                                ),
                                // _buildFormField(
                                //   controller: _customerFormData.weeklyConsumptionController,
                                //   label: "Weekly Consumption",
                                //   hint: "Enter consumption",
                                //   focusNode: _customerFormData.weeklyConsumptionFocus,
                                //   nextFocus: _customerFormData.customerIdFocus,
                                //   isRequired: true,
                                //   keyboardType: TextInputType.number,
                                //   width: formWidth,
                                // ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildFormField(
                                        controller: _customerFormData
                                            .locationNameController,
                                        label: "Location Name",
                                        hint: "Enter location",
                                        focusNode:
                                            _customerFormData.locationNameFocus,
                                        nextFocus: _customerFormData
                                            .customerPrizeFocus,
                                        isRequired: true,
                                        width: (formWidth - 10) / 2,
                                      ),
                                    ),
                                  ],
                                ),
                                // _buildFormField(
                                //   controller: _customerFormData.customerCategoryController,
                                //   label: "Customer Category",
                                //   hint: "Select category",
                                //   focusNode: _customerFormData.customerCategoryFocus,
                                //   nextFocus: _customerFormData.streetNameFocus,
                                //   isRequired: true,
                                //   width: formWidth,
                                // ),

                                _buildFormField(
                                  controller:
                                      _customerFormData.mainRoadController,
                                  label: "Main Road",
                                  hint: "Enter main road",
                                  focusNode: _customerFormData.mainRoadFocus,
                                  nextFocus: _customerFormData.salesManFocus,
                                  isRequired: true,
                                  width: formWidth,
                                ),

                                // SizedBox(height: 10,),

                                _buildFormField(
                                  controller:
                                      _customerFormData.buildingNoController,
                                  label: "Building Number",
                                  hint: "Enter building number",
                                  focusNode:
                                      _customerFormData.buildingNoFocusNode,
                                  nextFocus: _customerFormData.mainRoadFocus,
                                  isRequired: true,
                                  width: formWidth,
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWT15,
                          Expanded(
                            child: Column(
                              children: [
                                _buildFormField(
                                  controller:
                                      _customerFormData.phoneNumberController,
                                  label: "Phone Number",
                                  hint: "Enter phone number",
                                  focusNode: _customerFormData.phoneNumberFocus,
                                  nextFocus:
                                      _customerFormData.whatsappNumberFocus,
                                  isRequired: true,
                                  keyboardType: TextInputType.phone,
                                  width: formWidth,
                                ),
                                _buildFormField(
                                  controller: _customerFormData
                                      .whatsappNumberController,
                                  label: "Whatsapp Number",
                                  hint: "Enter whatsapp number",
                                  focusNode:
                                      _customerFormData.whatsappNumberFocus,
                                  nextFocus:
                                      _customerFormData.buildingNameFocus,
                                  isRequired: true,
                                  keyboardType: TextInputType.phone,
                                  width: formWidth,
                                ),
                                // _buildFormField(
                                //   controller: _customerFormData.serviceDayController,
                                //   label: "Service Day",
                                //   hint: "Select day",
                                //   focusNode: _customerFormData.serviceDayFocus,
                                //   nextFocus: _customerFormData.weeklyConsumptionFocus,
                                //   isRequired: true,
                                //   width: formWidth,
                                // ),

                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildFormField(
                                        controller: _customerFormData
                                            .landMarkController,
                                        label: "Land Mark",
                                        hint: "Enter landmark",
                                        focusNode:
                                            _customerFormData.landMarkFocus,
                                        nextFocus:
                                            _customerFormData.locationNameFocus,
                                        isRequired: true,
                                        width: (formWidth - 10) / 2,
                                      ),
                                    ),
                                  ],
                                ),

                                _buildFormField(
                                  controller: _customerFormData.emailController,
                                  label: "Email",
                                  hint: "Enter email",
                                  focusNode: _customerFormData.emailFocus,
                                  nextFocus: _customerFormData.joinedDateFocus,
                                  keyboardType: TextInputType.emailAddress,
                                  isRequired: true,
                                  // width: (formWidth - 10) / 2,
                                  width: formWidth,
                                ),
                                Column(
                                  children: [
                                    const Padding(
                                      padding:
                                          EdgeInsets.only(left: 4, bottom: 4),
                                      child: Row(
                                        children: [
                                          Text(
                                            'Customer Type',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                              color: Color(0xFF545454),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Consumer<CustomerCareWebMainProvider>(
                                      builder:
                                          (context, databaseProvider, child) {
                                        return Row(
                                          children: [
                                            Expanded(
                                              flex: 4,
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color:
                                                      const Color(0xFFFF4F4F4),
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.black
                                                          .withOpacity(0.1),
                                                      offset:
                                                          const Offset(0, 4),
                                                      blurRadius: 8,
                                                      spreadRadius: -1,
                                                    ),
                                                  ],
                                                ),
                                                child:
                                                    CustomDropdownForAddCustomer(
                                                  backgroundColor:
                                                      const Color(0xFFFF4F4F4),
                                                  showShadow: false,
                                                  width: double.infinity,
                                                  borderColor: Colors
                                                      .white, // Assuming whiteFFFF is Colors.white
                                                  borderRadius: 12,
                                                  title: 'Customer Type',
                                                  showTitle: false,
                                                  hintText: 'Customer Type',
                                                  hintTextWeight:
                                                      FontWeight.w400,
                                                  hintTextSize: 13,
                                                  hintTextColor:
                                                      Colors.grey[400],
                                                  titleStyle: const TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w400,
                                                    fontFamily:
                                                        'Google Poppins',
                                                  ),
                                                  focusNode: _customerFormData
                                                      .customerTypeFocusNode,
                                                  nextFocusNode:
                                                      _customerFormData
                                                          .customerNameFocus,
                                                  options: databaseProvider
                                                          .customerTypeNames
                                                          .isEmpty
                                                      ? ['No options available']
                                                      : databaseProvider
                                                          .customerTypeNames,
                                                  value: databaseProvider
                                                          .selectedCustomerType
                                                          .isEmpty
                                                      ? null
                                                      : databaseProvider
                                                          .selectedCustomerType,
                                                  onSelected:
                                                      (String? selected) {
                                                    databaseProvider
                                                        .updateCustomerType(
                                                            selected);
                                                    _customerFormData
                                                        .customerCategoryController
                                                        .text = selected ?? '';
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
                                                      color: Colors.black
                                                          .withOpacity(0.15),
                                                      offset:
                                                          const Offset(0, 3),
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
                            ),
                          ),
                          sizedBoxWT15,
                          Expanded(
                            child: Column(
                              children: [
                                // Row(
                                //   children: [
                                //     Expanded(
                                //       child:

                                /*  _buildFormField(
                                        controller: _customerFormData.emiratesController,
                                        label: "Region",
                                        hint: "Select Region",
                                        focusNode: _customerFormData.emiratesFocus,
                                        nextFocus: _customerFormData.routeFocus,
                                        isRequired: true,
                                        width: formWidth,
                                      ),*/
                                buildRegionDropdown(context, _customerFormData),
                                // ),
                                //     const SizedBox(width: 10),
                                //     Expanded(
                                //       child: _buildFormField(
                                //         controller: _customerFormData.routeController,
                                //         label: "Route",
                                //         hint: "Select route",
                                //         focusNode: _customerFormData.routeFocus,
                                //         nextFocus: _customerFormData.buildingNameSecondFocus,
                                //         isRequired: true,
                                //         width: (formWidth - 10) / 2,
                                //       ),
                                //     ),
                                //   ],
                                // ),
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: _buildFormField(
                                        controller: _customerFormData
                                            .floorNumberController,
                                        label: "Floor Number",
                                        hint: "Floor",
                                        focusNode:
                                            _customerFormData.floorNumberFocus,
                                        nextFocus:
                                            _customerFormData.roomNumberFocus,
                                        isRequired: true,
                                        keyboardType: TextInputType.number,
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
                                        focusNode:
                                            _customerFormData.roomNumberFocus,
                                        nextFocus:
                                            _customerFormData.locationCodeFocus,
                                        isRequired: true,
                                        keyboardType: TextInputType.number,
                                        width: (formWidth - 10) / 2,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      flex: 1,
                                      child: _buildFormField(
                                        controller:
                                            _customerFormData.routeController,
                                        label: "Route",
                                        hint: "route",
                                        focusNode: _customerFormData.routeFocus,
                                        nextFocus: _customerFormData
                                            .buildingNameSecondFocus,
                                        isRequired: true,
                                        width: formWidth,
                                      ),
                                    ),
                                  ],
                                ),
                                buildDeliveryDayDropdown(context,
                                    _customerFormData.serviceDayController),

                                _buildFormField(
                                  controller:
                                      _customerFormData.customerIdController,
                                  label: "Customer ID",
                                  hint: "Enter customer ID",
                                  focusNode: _customerFormData.customerIdFocus,
                                  nextFocus:
                                      _customerFormData.customerCategoryFocus,
                                  isRequired: true,
                                  width: formWidth,
                                ),
                                _buildFormField(
                                  controller:
                                      _customerFormData.streetNameController,
                                  label: "Street Name",
                                  hint: "Enter street name",
                                  focusNode: _customerFormData.streetNameFocus,
                                  nextFocus: _customerFormData.mainRoadFocus,
                                  isRequired: true,
                                  width: formWidth,
                                ),

                                // _buildFormField(
                                //   controller: _customerFormData.nextServiceDateController,
                                //   label: "Next Service Date",
                                //   hint: "Select date",
                                //   focusNode: _customerFormData.nextServiceDateFocus,
                                //   nextFocus: _customerFormData.customerNameFocus,
                                //   isRequired: true,
                                //   readOnly: true,
                                //   onTap: () {
                                //     showDatePicker(
                                //       context: context,
                                //       initialDate: DateTime.now(),
                                //       firstDate: DateTime.now(),
                                //       lastDate: DateTime.now().add(const Duration(days: 365)),
                                //     ).then((selectedDate) {
                                //       if (selectedDate != null) {
                                //         _customerFormData.nextServiceDateController.text =
                                //         "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}";
                                //       }
                                //     });
                                //   },
                                //   suffix: const Icon(Icons.calendar_today, size: 18),
                                //   width: formWidth,
                                // ),

                                // Row(
                                //   children: [
                                //     Expanded(
                                //       child: _buildFormField(
                                //         controller: _customerFormData.emailController,
                                //         label: "Email",
                                //         hint: "Enter email",
                                //         focusNode: _customerFormData.emailFocus,
                                //         nextFocus: _customerFormData.joinedDateFocus,
                                //         keyboardType: TextInputType.emailAddress,
                                //         isRequired: true,
                                //         width: (formWidth - 10) / 2,
                                //       ),
                                //     ),
                                //     const SizedBox(width: 10),
                                //     Expanded(
                                //       child: _buildFormField(
                                //         controller: _customerFormData.joinedDateController,
                                //         label: "Joined Date",
                                //         hint: "Select date",
                                //         focusNode: _customerFormData.joinedDateFocus,
                                //         nextFocus: _customerFormData.previousSupplierFocus,
                                //         isRequired: true,
                                //         readOnly: true,
                                //         onTap: () {
                                //           showDatePicker(
                                //             context: context,
                                //             initialDate: DateTime.now(),
                                //             firstDate: DateTime(2000),
                                //             lastDate: DateTime.now(),
                                //           ).then((selectedDate) {
                                //             if (selectedDate != null) {
                                //               _customerFormData.joinedDateController.text =
                                //               "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}";
                                //             }
                                //           });
                                //         },
                                //         suffix: const Icon(Icons.calendar_today, size: 18),
                                //         width: (formWidth - 10) / 2,
                                //       ),
                                //     ),
                                //   ],
                                // ),
                                // Row(
                                //   children: [
                                //     Expanded(
                                //       child: _buildFormField(
                                //         controller: _customerFormData.previousSupplierController,
                                //         label: "Previous Supplier",
                                //         hint: "Enter supplier",
                                //         focusNode: _customerFormData.previousSupplierFocus,
                                //         nextFocus: _customerFormData.previousWeeklyConsumptionFocus,
                                //         isRequired: true,
                                //         width: (formWidth - 10) / 2,
                                //       ),
                                //     ),
                                //     const SizedBox(width: 10),
                                //     Expanded(
                                //       child: _buildFormField(
                                //         controller: _customerFormData.previousWeeklyConsumptionController,
                                //         label: "Previous Weekly Consumption",
                                //         hint: "Enter amount",
                                //         focusNode: _customerFormData.previousWeeklyConsumptionFocus,
                                //         keyboardType: TextInputType.number,
                                //         isRequired: true,
                                //         width: (formWidth - 10) / 2,
                                //       ),
                                //     ),
                                //   ],
                                // ),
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
                                clearProValues(context);
                                careProvider.setDeliveryDayName(
                                    null, -1); // Reset to null to show hint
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
                                  boxShadow: [
                                    const BoxShadow(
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
                                  mainAxisAlignment: MainAxisAlignment.center,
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
                                        await _performSearch();
                                      },
                                      child: Container(
                                        width: width / 2.18,
                                        height: 50,
                                        decoration: BoxDecoration(
                                          color: blue3F9D,
                                          boxShadow: [
                                            const BoxShadow(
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
                                              text: "Search",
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
                Consumer4<CustomerCareWebMainProvider, ActivityLogsProvider,
                    CustomerDetailsProvider, SalesExecutiveProvider>(
                  builder: (context1, carePro, activityLogPro, customerPro,
                      salesExePro, value) {
                    return SizedBox(
                      child: carePro.searchResults.isNotEmpty
                          ? Column(
                              children: [
                                MasonryGridView.count(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 10,
                                  crossAxisSpacing: 10,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 10),
                                  itemCount: carePro.searchResults.length >
                                          carePro.loadMoreCount
                                      ? carePro.loadMoreCount
                                      : carePro.searchResults.length,
                                  itemBuilder: (context, index) {
                                    final customer =
                                        carePro.searchResults[index];
                                    return GestureDetector(
                                      onTap: () async {
                                        carePro.tempCustomerMessageController
                                            .clear();
                                        carePro.messageController.clear();
                                        carePro.notifyListeners();

                                        var customers = await carePro
                                            .fetchCustomerDetailsNewStructure(
                                          customer.customerPhone!,
                                          context,
                                        );

                                        if (customers != null) {
                                          String? region = customers
                                                  .first['REGION']
                                                  ?.toString() ??
                                              '-';
                                          String? cusID = customers
                                                  .first['CUSTOMER_ID']
                                                  ?.toString() ??
                                              '-';
                                          String? routID = customers
                                                  .first['ROUTE_ID']
                                                  ?.toString() ??
                                              '-';
                                          String? routNumber = customers
                                                  .first['ROUTE_NUMBER']
                                                  ?.toString() ??
                                              '-';
                                          String? customerPrice = customers
                                                  .first['CUSTOMER_PRICE']
                                                  ?.toString() ??
                                              '-';
                                          int? dstBottles =
                                              customers.first['DSR_BOTTLES'] ??
                                                  '0';

                                          showLoadingDialog(context);

                                          await carePro.setCustomerID(
                                            cusID,
                                            context,
                                            region.isNotEmpty ? region : '-',
                                            routID.isNotEmpty ? routID : '-',
                                            routNumber.isNotEmpty
                                                ? routNumber
                                                : '-',
                                            customerPrice.isNotEmpty
                                                ? customerPrice
                                                : '-',
                                            dstBottles != null ? dstBottles : 0,
                                          );

                                          print(
                                              "Customer ID set: ${activityLogPro.selectedCustomerID}");
                                          carePro.fetchConsumptionHistory(
                                              activityLogPro
                                                  .selectedCustomerID);
                                          carePro.getGreetingMessage();
                                          carePro.getAllProducts(
                                              region, customerPrice);
                                          activityLogPro
                                              .applyInitalActivityLogs("");
                                          activityLogPro
                                              .fetchLastThreeActivityLogs(
                                                  activityLogPro
                                                      .selectedCustomerID);
                                          activityLogPro.getUserName();
                                          salesExePro
                                              .fetchPetBottlesAndAccessories(
                                                  carePro.regionList[0]
                                                      .regionName);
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
                                            ),
                                            context,
                                          );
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
                                    : InkWell(
                                        onTap: () {
                                          carePro.increaseLoadMoreCount();
                                          _performSearch();
                                        },
                                        child: Center(
                                          child: carePro.searchResults.length >=
                                                  carePro.loadMoreCount
                                              ? Container(
                                                  height: 50,
                                                  width: 150,
                                                  decoration: BoxDecoration(
                                                    color: blue3F9D,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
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
                                                        MainAxisAlignment
                                                            .center,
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
                                                )
                                              : const SizedBox(),
                                        ),
                                      )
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

void clearProValues(BuildContext context) {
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
                    if (provider.selectedDeliveryDay != null &&
                        !defaultDays.contains(provider.selectedDeliveryDay)) {
                      provider.setDeliveryDayName(
                          null, -1); // Reset to null to show hint
                    }

                    return DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: provider.selectedDeliveryDay,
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
                            int index = defaultDays.indexOf(newValue);
                            provider.setDeliveryDayName(newValue, index);
                            serviceDayController.text =
                                newValue; // Update the controller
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
                    provider.setDeliveryDayName(
                        null, -1); // Reset to null to show hint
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
      return const AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text("Loading..."),
          ],
        ),
      );
    },
  );
}

Widget buildRegionDropdown(
    BuildContext context, CustomerFormData _customerFormData) {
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
                    // Ensure selected region is valid; if not, reset to null
                    // if (rValue.regionName != null &&
                    //     !rValue.regionList.any((region) => region.regionName == rValue.regionName)) {
                    //   rValue.toggleRegion('', ''); // Reset to empty strings
                    // }

                    return DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: rValue.regionName.isEmpty
                            ? null
                            : rValue.regionName,
                        isExpanded: true,
                        hint: Text(
                          'Select Region',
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
                        items: rValue.regionList.map((region) {
                          return DropdownMenuItem<String>(
                            value: region.regionName,
                            child: Row(
                              children: [
                                Icon(
                                  Icons.location_on_outlined,
                                  color: const Color(0xFF545454),
                                  size: 15,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  region.regionName,
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: (String? newValue) async {
                          if (newValue != null) {
                            final region = rValue.regionList.firstWhere(
                              (r) => r.regionName == newValue,
                            );
                            final adminProvider = Provider.of<AdminProvider>(
                                context,
                                listen: false);
                            rValue.toggleRegion(
                                region.regionName, region.regionId);

                            // Update the controller
                            _customerFormData.emiratesController.text =
                                newValue;

                            // Show loading dialog
                            // showLoadingDialog(context);

                            // Perform async operations
                            //   List<String> regionRoutes = await rValue.getRoutesByRegionCC(context, region.regionName);
                            //   print("Selected Region: ${region.regionName}, Available Routes: $regionRoutes");
                            //   rValue.fetchCoupons();
                            //   rValue.updateProductPricesForRegion(region.regionName, adminProvider);
                            //   rValue.addDefaultFiveGallonBottle(region.regionName, adminProvider);
                            //   salesProvider.fetchPetBottlesAndAccessories(region.regionName);
                            //   rValue.getRoutesByRegionCCForRoute(context, region.regionName);
                            //
                            //   // Close loading dialog
                            //   Navigator.of(context).pop();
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

// Loading dialog function
