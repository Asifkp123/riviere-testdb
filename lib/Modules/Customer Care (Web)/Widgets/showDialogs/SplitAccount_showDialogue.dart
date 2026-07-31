import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/widgets/custom_dropdown_for_add_customer.dart';
import 'package:riviere/Modules/Admin(web)/widgets/keyboardAutoCompleteTextField.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/AddotherProduct_DropDown.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/modalClass/modals.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/locationTextfield_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/my_functions.dart';
import '../../../../GoogleMapLocation/locationPicker.dart';
import '../../../../GoogleMapLocation/locationPickerWeb.dart';
import '../../../../Models/newProductModel.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../Store Operator/modals/staffDetails.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../Controllers/mapProvider.dart';
import '../../views/widgets/customerFormData.dart';
import '../AssignCheckBoxForCustomer.dart';
import '../product_accessory_count_list_widget.dart';

class SplitAccountScreen extends StatefulWidget {
  const SplitAccountScreen({super.key});

  @override
  State<SplitAccountScreen> createState() => _SplitAccountScreenState();
}

class _SplitAccountScreenState extends State<SplitAccountScreen> {
  // Form keys and validation
  final _formKey = GlobalKey<FormState>();
  final _customerFormData = CustomerFormData();
  int _paymentType = 1;
  int _assignedType = 1;

  bool _doNotDisturb = false;
  bool _sameAsWhatsapp = false;
  bool _isVeryUrgentOrder = false;
  // int _bottleCount = 11;
  String _selectedRegion = 'Dubai';

  // Order date
  DateTime _orderDate = DateTime.now();

  @override
  void initState() {
    super.initState();
  }

  bool isAltPressed = false;
  bool isCtrlPressed = false;
  @override
  void dispose() {
    _customerFormData.dispose();
    super.dispose();
  }

  Widget _buildRegionSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Select Region",
          style: TextStyle(fontSize: 12, color: Color(0xFF9B9B9B)),
        ),
        const SizedBox(height: 5),
        SizedBox(
          height: 36,
          child: Consumer2<CustomerCareWebMainProvider, SalesExecutiveProvider>(
            builder: (context, rValue, salesProvider, child) {
              return ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: rValue.regionList.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final region = rValue.regionList[index];
                  final isSelected = region.regionName == rValue.regionName;

                  return InkWell(
                    onTap: () async {
                      rValue.toggleRegion(region.regionName, region.regionId);

                      List<String> regionRoutes = await rValue
                          .getRoutesByRegionCC(context, region.regionName);
                      print(
                          "Selected Region: ${region.regionName}, Available Routes: $regionRoutes");
                      rValue.fetchCoupons();
                      rValue.updateProductPricesForRegion(region.regionName);
                      rValue.addDefaultFiveGallonBottle(region.regionName);
                      salesProvider
                          .fetchPetBottlesAndAccessories(region.regionName);
                    },
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      width: 200,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        color:
                            isSelected ? const Color(0xFF3F9DD1) : Colors.white,
                        boxShadow: [
                          if (!isSelected)
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            )
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF545454),
                            size: 15,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            region.regionName,
                            style: GoogleFonts.poppins(
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF545454),
                              fontWeight: FontWeight.w400,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFormField({
    required String label,
    required String hint,
    required FocusNode focusNode,
    FocusNode? nextFocus,
    bool isRequired = false,
    TextInputType keyboardType = TextInputType.text, // Default: Text input
    Widget? suffix,
    bool readOnly = false,
    VoidCallback? onTap,
    VoidCallback? onEditingComplete,
    int? maxLength, // Optional: Limit input length
    bool isNumeric = false,
    Function(String)? onChanged,
    String? Function(String?)? validator,
    InputDecoration? decoration, // NEW: Option to allow only numbers
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 5),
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
                if (isRequired)
                  const Text(
                    ' *',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextFormField(
              onEditingComplete: onEditingComplete,
              focusNode: focusNode,
              keyboardType: keyboardType,
              readOnly: readOnly,
              onTap: onTap,
              inputFormatters: [
                if (maxLength != null)
                  LengthLimitingTextInputFormatter(maxLength), // Limit input
                if (isNumeric)
                  FilteringTextInputFormatter.digitsOnly, // Allow only numbers
              ],
              style: TextStyle(
                fontSize: 15,
                fontFamily: 'Google Poppins',
              ),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[400],
                  fontFamily: 'Google Poppins',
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
    );
  }

  Widget _buildDropdown({
    required String label,
    required List<String> options,
    required String value,
    required Function(String?) onChanged,
    bool isRequired = false,
  }) {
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
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF545454),
                  ),
                ),
                if (isRequired)
                  const Text(
                    ' *',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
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
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: value,
                isExpanded: true,
                icon: const Icon(Icons.keyboard_arrow_down),
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                ),
                items: options.map((String option) {
                  return DropdownMenuItem<String>(
                    value: option,
                    child: Text(option),
                  );
                }).toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Counter component for bottles
  Widget _buildCounter({
    required String label,
    required String price,
    required int value,
    required Function(int) onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF3F9DD1),
                ),
              ),
              Text(
                price,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF3F9DD1),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.sell_outlined, size: 18),
                  SizedBox(width: 8),
                  Text(
                    "Sales",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  _buildCounterButton(
                    icon: Icons.remove,
                    onPressed: () => onChanged(value > 0 ? value - 1 : 0),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      value.toString(),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  _buildCounterButton(
                    icon: Icons.add,
                    onPressed: () => onChanged(value + 1),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCounterButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: const Color(0xFFF3FAFF),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(
          icon,
          size: 16,
          color: const Color(0xFF3F9DD1),
        ),
      ),
    );
  }

  Widget _buildAssignmentSection(CustomerCareWebMainProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            "Assign to",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF545454),
            ),
          ),
        ),
        Assigncheckboxforcustomer(
          from: '',
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  final FocusNode formFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    CustomerCareWebMainProvider log =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    return KeyboardListener(
      autofocus: true,
      focusNode: formFocusNode,
      onKeyEvent: (KeyEvent event) {
        if (event is KeyDownEvent) {
          if (event.logicalKey == LogicalKeyboardKey.altLeft ||
              event.logicalKey == LogicalKeyboardKey.altRight) {
            isAltPressed = true;
          } else if (event.logicalKey == LogicalKeyboardKey.controlLeft ||
              event.logicalKey == LogicalKeyboardKey.controlRight) {
            isCtrlPressed = true;
          }

          // Define keyboard shortcuts
          if (isAltPressed) {
            switch (event.logicalKey) {
              case LogicalKeyboardKey.keyS:
                //_submitForm(context); // Alt + S to submit
                break;
              case LogicalKeyboardKey.keyC:
                break;
              case LogicalKeyboardKey.keyX:
                Navigator.pop(context); // Alt + X to exit
                break;
              case LogicalKeyboardKey.keyR:
                _customerFormData.customerNameFocus
                    .requestFocus(); // Alt + R to focus customer name
                break;

              // Add more shortcuts as needed
              case LogicalKeyboardKey.arrowDown:
                _focusNextField();
                break;
              case LogicalKeyboardKey.arrowUp:
                _focusPreviousField();
                break;
            }
          } else if (isCtrlPressed) {
            switch (event.logicalKey) {
              case LogicalKeyboardKey.keyS:
                //_submitForm(context); // Ctrl + S to submit
                break;
              // Add more Ctrl combinations
            }
          } else {
            // Handle arrow key navigation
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
        backgroundColor: const Color(0xFFF8FAFC),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap: () => Navigator.pop(context), // Go back
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Icon(Icons.arrow_back, size: 20),
                          ),
                        ),
                        sizedBoxWT3,
                        const Expanded(
                          child: Text(
                            "Split Account",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Icon(Icons.close, size: 16),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Customer message card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextFormField(
                            style: const TextStyle(
                                fontSize: 15,
                                color: Color(0xFF9B9B9B),
                                fontFamily: 'Poppins'),
                            decoration: const InputDecoration(
                              hintText: "Customer Message",
                              hintStyle: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Colors.black,
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                            ),
                            maxLines: 2,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),
                    _buildRegionSelector(),

                    const SizedBox(height: 20),
                    // Form fields in two columns

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left column
                        Expanded(
                          child: Column(
                            children: [
                              _buildFormField(
                                  label: "Customer Name",
                                  hint: "Enter customer name",
                                  focusNode:
                                      _customerFormData.customerNameFocus,
                                  nextFocus:
                                      _customerFormData.mobileNumberFocus,
                                  isRequired: true,
                                  keyboardType: TextInputType.number),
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
                                        Text(
                                          ' *',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.red,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Consumer<CustomerCareWebMainProvider>(builder:
                                      (context, databaseProvider, child) {
                                    return CustomDropdownForAddCustomer(
                                      showShadow: false,
                                      width: double.infinity,
                                      borderColor: whiteFFFF, borderRadius: 12,
                                      title: 'Customer Type',
                                      showTitle: false,
                                      hintText: 'Customer Type',
                                      hintTextWeight: FontWeight.w400,
                                      hintTextSize: 13,
                                      hintTextColor: Colors.grey[400],
                                      titleStyle: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w400,
                                          fontFamily: 'Google Poppins'),
                                      focusNode: _customerFormData
                                          .customerTypeFocusNode,
                                      nextFocusNode:
                                          _customerFormData.customerNameFocus,
                                      options: databaseProvider
                                          .customerTypeNames, // Changed this line
                                      onSelected: (String? selected) {
                                        if (selected != null) {
                                          databaseProvider
                                              .updateCustomerType(selected);
                                        }
                                      },
                                    );
                                  }),
                                ],
                              ),
                              Consumer<CustomerCareWebMainProvider>(
                                  builder: (context, log, child) {
                                return log.selectedCustomerType == "Watchman"
                                    ? _buildFormField(
                                        label: "Enter FOC",
                                        hint: "Enter FOC",
                                        focusNode:
                                            _customerFormData.customerfocFocus,
                                        nextFocus: _customerFormData.focFocus,
                                        isRequired: true,
                                        keyboardType: TextInputType.number)
                                    : SizedBox();
                              }),
                              sizedBoxHT10,
                              Consumer<CustomerCareWebMainProvider>(
                                  builder: (context, tabProvider, child) {
                                return _buildFormField(

                                    // _customerFormData  .numberOfDispenseController,
                                    label: "Required Bottles",
                                    hint: "Enter number of bottles",
                                    focusNode: _customerFormData
                                        .numberofDispenserFocus,
                                    nextFocus: _customerFormData.remarkFocus,
                                    keyboardType: TextInputType.number,
                                    isNumeric: true,
                                    isRequired: true);
                              }),
                              sizedBoxHT15,
                              Row(
                                children: [
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: _buildFormField(
                                      // _customerFormData.floorController,
                                      label: "Floor Number",
                                      hint: "Floor",
                                      focusNode: _customerFormData.floorFocus,
                                      nextFocus:
                                          _customerFormData.roomNumberFocus,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child:
                                        Consumer<CustomerCareWebMainProvider>(
                                            builder: (context, pro, child) {
                                      return _buildFormField(
                                        label: "Room Number",
                                        hint: "Room",
                                        focusNode:
                                            _customerFormData.roomNumberFocus,
                                        nextFocus: pro.selectedIndex == 0
                                            ? _customerFormData
                                                .currentSupplierFocus
                                            : _customerFormData
                                                .weeklyConsumptionFocus,
                                      );
                                    }),
                                  ),
                                ],
                              ),
                              sizedBoxHT15,
                              _buildFormField(
                                label: "Email",
                                hint: "Enter email",
                                focusNode: _customerFormData.emailFocus,
                                nextFocus: _customerFormData.routeFocus,
                                keyboardType: TextInputType.emailAddress,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 15),

                        Expanded(
                          child: Column(
                            children: [
                              MobileNumberForm(
                                onNumbersChanged: (List<String> mobileNumbers,
                                    Set<int> whatsappIndexes,
                                    [List<String> manualWhatsappNumbers =
                                        const []]) {
                                  final log =
                                      Provider.of<CustomerCareWebMainProvider>(
                                          context,
                                          listen: false);
                                  log.updateMobileNumbers(mobileNumbers,
                                      whatsappIndexes, manualWhatsappNumbers);
                                },
                              ),
                              Consumer<CustomerCareWebMainProvider>(
                                builder: (context, locValue, child) {
                                  final selectedRoute = locValue.routeNo;
                                  print(
                                      "selectedRoute11111111111: $selectedRoute");

                                  return FutureBuilder<List<String>>(
                                    key: ValueKey(
                                        selectedRoute), // Force rebuild when route changes
                                    future: locValue.getLocationByRoutesCC(
                                        context, selectedRoute),
                                    builder: (context, snapshot) {
                                      print(
                                          "Location dropdown - Data available: ${snapshot.hasData}, Data: ${snapshot.data}");
                                      List<String> availableLoc = [];

                                      // Show loading state while fetching
                                      if (snapshot.connectionState ==
                                          ConnectionState.waiting) {
                                        return Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              'Location',
                                              style: TextStyle(
                                                color: grey5454,
                                                fontSize: 12,
                                              ),
                                            ),
                                            const SizedBox(height: 5),
                                            KeyboardAutocompleteTextFieldNew(
                                              hint: 'Loading Locations...',
                                              nextFocusNode: _customerFormData
                                                  .buildingLocationFocus,
                                              options: [], // Empty options while loading
                                              controller:
                                                  locValue.locationController,
                                              focusNode: _customerFormData
                                                  .locationFocus,
                                              onOptionSelected:
                                                  (String selection) {},
                                            ),
                                          ],
                                        );
                                      }

                                      // When data is available, use it
                                      if (snapshot.hasData &&
                                          snapshot.data != null) {
                                        availableLoc = snapshot.data!;
                                      }

                                      // Handle error state
                                      if (snapshot.hasError) {
                                        return Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              'Location',
                                              style: TextStyle(
                                                color: grey5454,
                                                fontSize: 12,
                                              ),
                                            ),
                                            const SizedBox(height: 5),
                                            KeyboardAutocompleteTextFieldNew(
                                              hint: 'Error loading locations',
                                              nextFocusNode: _customerFormData
                                                  .buildingLocationFocus,
                                              options: [],
                                              controller:
                                                  locValue.locationController,
                                              focusNode: _customerFormData
                                                  .locationFocus,
                                              onOptionSelected:
                                                  (String selection) {},
                                            ),
                                          ],
                                        );
                                      }

                                      print(
                                          "Locations for dropdown: $availableLoc");

                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Location',
                                            style: TextStyle(
                                              color: grey5454,
                                              fontSize: 12,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Consumer<CustomerCareWebMainProvider>(
                                            builder:
                                                (context, locValue, child) {
                                              final routeValue = Provider.of<
                                                      CustomerCareWebMainProvider>(
                                                  context,
                                                  listen: false);
                                              bool isRouteSelected = routeValue
                                                  .routeController
                                                  .text
                                                  .isNotEmpty;

                                              return KeyboardAutocompleteTextFieldNew(
                                                hint: 'Select Location',
                                                nextFocusNode: _customerFormData
                                                    .buildingLocationFocus,
                                                options: availableLoc,
                                                controller:
                                                    locValue.locationController,
                                                focusNode: _customerFormData
                                                    .locationFocus,
                                                onTap: () {
                                                  if (!isRouteSelected) {
                                                    // Show SnackBar and prevent interaction if no route is selected
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      const SnackBar(
                                                        backgroundColor:
                                                            Colors.red,
                                                        content: Text(
                                                            'Please select a route first.'),
                                                        duration: Duration(
                                                            seconds: 2),
                                                      ),
                                                    );

                                                    _customerFormData
                                                        .locationFocus
                                                        .unfocus();
                                                    return;
                                                  }

                                                  _customerFormData
                                                      .locationFocus
                                                      .requestFocus();
                                                },
                                                onOptionSelected:
                                                    (String selection) async {
                                                  if (!isRouteSelected) {
                                                    // Prevent selection if no route is selected
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      const SnackBar(
                                                        backgroundColor:
                                                            Colors.red,
                                                        content: Text(
                                                            'Please select a route first.'),
                                                        duration: Duration(
                                                            seconds: 2),
                                                      ),
                                                    );
                                                    return;
                                                  }

                                                  // locValue.setBuildingNAme(selection);
                                                  locValue.setLocationSelection(
                                                      selection);
                                                  print(
                                                      "Selected location-----: $selection");

                                                  try {
                                                    List locationBuildingNAme =
                                                        await locValue
                                                            .getBuldingNameByLocationCC(
                                                                context,
                                                                selection);
                                                    print(
                                                        "Selected location--: $selection, Available Buildings: $locationBuildingNAme");
                                                  } catch (e) {
                                                    print(
                                                        "Error fetching buildings: $e");
                                                  }
                                                },
                                              );
                                            },
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                              ),
                              sizedBoxHT15,
                              Consumer<CustomerCareWebMainProvider>(
                                  builder: (context, nValue, child) {
                                final selectedBuildingNAme =
                                    nValue.buildingName;
                                return FutureBuilder<List<String>>(
                                    future: nValue.getBuldingNameByLocationCC(
                                        context, selectedBuildingNAme),
                                    builder: (context, snapshot) {
                                      print(
                                          "buildingname dropdown - Data available: ${snapshot.hasData}, Data: ${snapshot.data}");
                                      List<String> availablenames = [];

                                      if (snapshot.hasData &&
                                          snapshot.data != null) {
                                        availablenames = snapshot.data!;
                                      }
                                      print(
                                          "Locations for dropdown: $availablenames");
                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Building Name',
                                            style: TextStyle(
                                              color: grey5454,
                                              fontSize: 12,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Consumer<CustomerCareWebMainProvider>(
                                            builder: (context, nValue, child) {
                                              bool isLocationSelected = nValue
                                                  .locationController
                                                  .text
                                                  .isNotEmpty;

                                              return KeyboardAutocompleteTextFieldNew(
                                                hint: 'Select Building Name',
                                                nextFocusNode: _customerFormData
                                                    .buildingNumberFocus,
                                                options: availablenames,
                                                controller: nValue
                                                    .buildingNameController,
                                                focusNode: _customerFormData
                                                    .buildingNameFocus,
                                                onTap: () {
                                                  if (!isLocationSelected) {
                                                    // Show SnackBar and prevent interaction if no location is selected
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      const SnackBar(
                                                        backgroundColor:
                                                            Colors.red,
                                                        content: Text(
                                                            'Please select a location first.'),
                                                        duration: Duration(
                                                            seconds: 2),
                                                      ),
                                                    );

                                                    _customerFormData
                                                        .buildingNameFocus
                                                        .unfocus();
                                                    return;
                                                  }

                                                  _customerFormData
                                                      .buildingNameFocus
                                                      .requestFocus();
                                                },
                                                onOptionSelected:
                                                    (String selection) {
                                                  if (!isLocationSelected) {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      const SnackBar(
                                                        backgroundColor:
                                                            Colors.red,
                                                        content: Text(
                                                            'Please select a location first.'),
                                                        duration: Duration(
                                                            seconds: 2),
                                                      ),
                                                    );
                                                    return;
                                                  }

                                                  // nValue.setBuildingNAme(selection);
                                                  nValue
                                                      .setBuildingNameSelection(
                                                          selection);
                                                  String buildingId =
                                                      nValue.buildingIdMap[
                                                              selection] ??
                                                          "";
                                                  nValue.setBuildingId(
                                                      buildingId);
                                                  print(
                                                      "Selected buildingname-----: $selection");
                                                  print(
                                                      "Selected building ID: $buildingId");
                                                },
                                              );
                                            },
                                          ),
                                        ],
                                      );
                                    });
                              }),
                              SizedBox(height: 15),
                              Consumer<MapProvider>(
                                  builder: (context12, mapPro, child) {
                                return _buildFormField(
                                  label: "Building Location",
                                  hint: "Enter Building Location",
                                  focusNode:
                                      _customerFormData.buildingLocationFocus,
                                  nextFocus: _customerFormData.streetNameFocus,
                                  isRequired: true,
                                  onTap: () async {
                                    await mapPro.clearMapControllers();
                                    callNext(
                                      DetailedMapWebScreen(
                                        onLocationPicked:
                                            (LatLng location, String address) {
                                          print(
                                              'Picked location: $location, Address: $address 11111111111111111111111111111111111');
                                          // Optionally, you can update your UI or state here with the picked location
                                          log.customerBuildingLocation.text =
                                              mapPro.selectedLocation != null
                                                  ? ' ${mapPro.address}'
                                                  : 'No location selected';
                                          FocusScope.of(context).requestFocus(
                                              _customerFormData
                                                  .streetNameFocus);
                                        },
                                      ),
                                      context,
                                    );
                                  },
                                  readOnly: true,
                                );
                              }),
                              SizedBox(
                                height: 15,
                              ),
                              Container(
                                height: 50,
                                margin:
                                    const EdgeInsets.symmetric(vertical: 16),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Row(
                                      children: [
                                        Icon(
                                          Icons.remove_circle,
                                          color: Color(0xFFFF3030),
                                          size: 18,
                                        ),
                                        SizedBox(width: 8),
                                        Text(
                                          "Do Not Disturb",
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Consumer<CustomerCareWebMainProvider>(
                                        builder: (context, val, child) {
                                      return Switch(
                                        value: val.isDoNotDisturb == "yes",
                                        onChanged: (value) {
                                          val.toggleDND(value ? "yes" : "no");
                                        },
                                        activeColor: const Color(0xFF3F9DD1),
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 15),
                        // Right column
                        Expanded(
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildFormField(
                                        label: 'WhatsApp Number',
                                        hint: 'Enter WhatsApp number',
                                        focusNode: _customerFormData
                                            .whatsappNumberFocus,
                                        isRequired: true
                                        // onAddPressed: _addWhatsappNumber,
                                        ),
                                  ],
                                ),
                              ),
                              Consumer<CustomerCareWebMainProvider>(
                                  builder: (context, routeValue, child) {
                                final selectedRegion = routeValue.regionName;

                                return FutureBuilder<List<String>>(
                                  key: ValueKey(
                                      selectedRegion), // Force rebuild when region changes
                                  future: routeValue.getRoutesByRegionCC(
                                      context, selectedRegion),
                                  builder: (context, snapshot) {
                                    List<String> availableRoutes = [];

                                    // Show loading state or empty routes while fetching
                                    if (snapshot.connectionState ==
                                        ConnectionState.waiting) {
                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Route',
                                            style: TextStyle(
                                              color: grey5454,
                                              fontSize: 12,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          KeyboardAutocompleteTextFieldNew(
                                            hint: 'Loading Routes...',
                                            nextFocusNode:
                                                _customerFormData.locationFocus,
                                            options: [], // Empty options while loading
                                            controller:
                                                routeValue.routeController,
                                            focusNode:
                                                _customerFormData.routeFocus,
                                            onOptionSelected:
                                                (String selection) async {
                                              // routeValue.setroute(selection);
                                              routeValue
                                                  .setRouteSelection(selection);

                                              print(
                                                  "Selected route: $selection");

                                              try {
                                                List<String> routesLocation =
                                                    await routeValue
                                                        .getLocationByRoutesCC(
                                                            context, selection);
                                                print(
                                                    "Selected route: $selection, Available Locations: $routesLocation");
                                              } catch (e) {
                                                print(
                                                    "Error fetching locations: $e");
                                              }
                                            },
                                          ),
                                        ],
                                      );
                                    }

                                    // When data is available, use it
                                    if (snapshot.hasData) {
                                      availableRoutes = snapshot.data!;
                                    }

                                    // Handle error state
                                    if (snapshot.hasError) {
                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Route',
                                            style: TextStyle(
                                              color: grey5454,
                                              fontSize: 12,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          KeyboardAutocompleteTextFieldNew(
                                            hint: 'Error loading routes',
                                            nextFocusNode:
                                                _customerFormData.locationFocus,
                                            options: [],
                                            controller:
                                                routeValue.routeController,
                                            focusNode:
                                                _customerFormData.routeFocus,
                                            onOptionSelected:
                                                (String selection) {},
                                          ),
                                        ],
                                      );
                                    }

                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'Route',
                                          style: TextStyle(
                                            color: grey5454,
                                            fontSize: 12,
                                          ),
                                        ),
                                        const SizedBox(height: 5),
                                        KeyboardAutocompleteTextFieldNew(
                                          hint: 'Select Route',
                                          nextFocusNode:
                                              _customerFormData.locationFocus,
                                          options: availableRoutes,
                                          controller:
                                              routeValue.routeController,
                                          focusNode:
                                              _customerFormData.routeFocus,
                                          onOptionSelected:
                                              (String selection) async {
                                            // routeValue.setroute(selection);
                                            routeValue
                                                .setRouteSelection(selection);

                                            print("Selected route: $selection");

                                            try {
                                              List<String> routesLocation =
                                                  await routeValue
                                                      .getLocationByRoutesCC(
                                                          context, selection);
                                              print(
                                                  "Selected route: $selection, Available Locations: $routesLocation");
                                            } catch (e) {
                                              print(
                                                  "Error fetching locations: $e");
                                            }
                                          },
                                        ),
                                      ],
                                    );
                                  },
                                );
                              }),
                              SizedBox(
                                height: 15,
                              ),
                              _buildFormField(
                                label: "Building Number",
                                hint: "Number",
                                isRequired: true,
                                focusNode:
                                    _customerFormData.buildingNumberFocus,
                                nextFocus: _customerFormData.floorFocus,
                              ),
                              SizedBox(
                                height: 15,
                              ),
                              _buildFormField(
                                label: "Street Name",
                                hint: "Enter street name",
                                focusNode: _customerFormData.streetNameFocus,
                                nextFocus: _customerFormData.mainRoadFocus,
                              ),
                              SizedBox(
                                height: 15,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    // Current supplier section

                    // Weekly consumption and bottle price

                    // Do not disturb toggle

                    // Remarks
                    _buildFormField(
                      label: "Remarks",
                      hint: "Enter any additional notes",
                      focusNode: _customerFormData.remarkFocus,
                      nextFocus: null,
                    ),

                    // Order section
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Consumer<CustomerCareWebMainProvider>(
                          builder: (context, value, child) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Consumer<CustomerCareWebMainProvider>(
                              builder: (context, provider, child) {
                                if (provider.isLoadingJobRoles) {
                                  return const Center(
                                      child: CircularProgressIndicator());
                                }
                                if (provider.hasError) {
                                  return Center(
                                      child: Text(
                                          'Error: ${provider.errorMessage}'));
                                }
                                if (provider.jobRollsList.isEmpty) {
                                  return const Center(
                                      child: Text('No job roles available'));
                                }

                                return _buildAssignmentSection(
                                    provider); // pass provider to use the list
                              },
                            ),

                            // Submit and Cancel buttons
                            Align(
                              alignment: Alignment.center,
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width / 2,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: SecondaryButton_Widget(
                                        text: 'Cancel',
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 15,
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: PrimaryButton_Widget(
                                          text: 'Submit', onPressed: () {}),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _focusNextField() {
    CustomerCareWebMainProvider log =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    if (_customerFormData.customerTypeFocusNode.hasFocus) {
      _customerFormData.customerNameFocus.requestFocus();
    } else if (_customerFormData.customerNameFocus.hasFocus) {
      _customerFormData.mobileNumberFocus.requestFocus();
    } else if (_customerFormData.mobileNumberFocus.hasFocus) {
      _customerFormData.whatsappNumberFocus.requestFocus();
    } else if (_customerFormData.whatsappNumberFocus.hasFocus) {
      _customerFormData.emailFocus.requestFocus();
    } else if (_customerFormData.emailFocus.hasFocus) {
      _customerFormData.routeFocus.requestFocus();
    } else if (_customerFormData.routeFocus.hasFocus) {
      _customerFormData.locationFocus.requestFocus();
    } else if (_customerFormData.locationFocus.hasFocus) {
      _customerFormData.buildingLocationFocus.requestFocus();
    } else if (_customerFormData.buildingLocationFocus.hasFocus) {
      _customerFormData.streetNameFocus.requestFocus();
    } else if (_customerFormData.streetNameFocus.hasFocus) {
      _customerFormData.mainRoadFocus.requestFocus();
    } else if (_customerFormData.mainRoadFocus.hasFocus) {
      _customerFormData.landmarkFocus.requestFocus();
    } else if (_customerFormData.landmarkFocus.hasFocus) {
      _customerFormData.buildingNameFocus.requestFocus();
    } else if (_customerFormData.buildingNameFocus.hasFocus) {
      _customerFormData.buildingNumberFocus.requestFocus();
    } else if (_customerFormData.buildingNumberFocus.hasFocus) {
      _customerFormData.floorFocus.requestFocus();
    } else if (_customerFormData.floorFocus.hasFocus) {
      _customerFormData.roomNumberFocus.requestFocus();
    } else if (_customerFormData.roomNumberFocus.hasFocus) {
      _customerFormData.currentSupplierFocus.requestFocus();
    } else if (_customerFormData.currentSupplierFocus.hasFocus) {
      _customerFormData.currentWeeklyConsumptionFocus.requestFocus();
    } else if (_customerFormData.currentWeeklyConsumptionFocus.hasFocus) {
      _customerFormData.weeklyConsumptionFocus.requestFocus();
    } else if (_customerFormData.weeklyConsumptionFocus.hasFocus) {
      _customerFormData.bottlePrizeFocus.requestFocus();
    } else if (_customerFormData.bottlePrizeFocus.hasFocus) {
      log.selectedIndex == 0
          ? _customerFormData.numberofDispenserFocus.requestFocus()
          : _customerFormData.fiveGalloneDepositFocusNode.requestFocus();
    } else if (_customerFormData.fiveGalloneDepositFocusNode.hasFocus) {
      _customerFormData.fiveGallonFacilityFocusNode.requestFocus();
    } else if (_customerFormData.fiveGallonFacilityFocusNode.hasFocus) {
      _customerFormData.miniDispenserSaleFocusNode.requestFocus();
    } else if (_customerFormData.miniDispenserSaleFocusNode.hasFocus) {
      _customerFormData.miniDispenserFacilityFocusNode.requestFocus();
    } else if (_customerFormData.miniDispenserFacilityFocusNode.hasFocus) {
      _customerFormData.hotCoolSaleFocusNode.requestFocus();
    } else if (_customerFormData.hotCoolSaleFocusNode.hasFocus) {
      _customerFormData.hotCoolFacilityFocusNode.requestFocus();
    } else if (_customerFormData.hotCoolFacilityFocusNode.hasFocus) {
      _customerFormData.manualPumpSaleFocusNode.requestFocus();
    } else if (_customerFormData.manualPumpSaleFocusNode.hasFocus) {
      _customerFormData.manualPumpFacilityFocusNode.requestFocus();
    } else if (_customerFormData.manualPumpFacilityFocusNode.hasFocus) {
      _customerFormData.bottleRackSaleFocusNode.requestFocus();
    } else if (_customerFormData.bottleRackSaleFocusNode.hasFocus) {
      _customerFormData.bottleRackFacilityFocusNode.requestFocus();
    } else if (_customerFormData.bottleRackFacilityFocusNode.hasFocus) {
      _customerFormData.remarkFocus.requestFocus();
    } else if (_customerFormData.numberofDispenserFocus.hasFocus) {
      _customerFormData.remarkFocus.requestFocus();
    }
  }

  void _focusPreviousField() {
    CustomerCareWebMainProvider log =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);

    if (_customerFormData.remarkFocus.hasFocus) {
      if (log.selectedIndex == 0) {
        _customerFormData.numberofDispenserFocus.requestFocus();
      } else {
        _customerFormData.bottleRackFacilityFocusNode.requestFocus();
      }
    } else if (_customerFormData.bottleRackFacilityFocusNode.hasFocus) {
      _customerFormData.bottleRackSaleFocusNode.requestFocus();
    } else if (_customerFormData.bottleRackSaleFocusNode.hasFocus) {
      _customerFormData.manualPumpFacilityFocusNode.requestFocus();
    } else if (_customerFormData.manualPumpFacilityFocusNode.hasFocus) {
      _customerFormData.manualPumpSaleFocusNode.requestFocus();
    } else if (_customerFormData.manualPumpSaleFocusNode.hasFocus) {
      _customerFormData.hotCoolFacilityFocusNode.requestFocus();
    } else if (_customerFormData.hotCoolFacilityFocusNode.hasFocus) {
      _customerFormData.hotCoolSaleFocusNode.requestFocus();
    } else if (_customerFormData.hotCoolSaleFocusNode.hasFocus) {
      _customerFormData.miniDispenserFacilityFocusNode.requestFocus();
    } else if (_customerFormData.miniDispenserFacilityFocusNode.hasFocus) {
      _customerFormData.miniDispenserSaleFocusNode.requestFocus();
    } else if (_customerFormData.miniDispenserSaleFocusNode.hasFocus) {
      _customerFormData.fiveGallonFacilityFocusNode.requestFocus();
    } else if (_customerFormData.fiveGallonFacilityFocusNode.hasFocus) {
      _customerFormData.fiveGalloneDepositFocusNode.requestFocus();
    } else if (_customerFormData.fiveGalloneDepositFocusNode.hasFocus) {
      _customerFormData.bottlePrizeFocus.requestFocus();
    } else if (_customerFormData.numberofDispenserFocus.hasFocus) {
      _customerFormData.bottlePrizeFocus.requestFocus();
    } else if (_customerFormData.bottlePrizeFocus.hasFocus) {
      _customerFormData.weeklyConsumptionFocus.requestFocus();
    } else if (_customerFormData.weeklyConsumptionFocus.hasFocus) {
      _customerFormData.currentWeeklyConsumptionFocus.requestFocus();
    } else if (_customerFormData.currentWeeklyConsumptionFocus.hasFocus) {
      _customerFormData.currentSupplierFocus.requestFocus();
    } else if (_customerFormData.currentSupplierFocus.hasFocus) {
      _customerFormData.roomNumberFocus.requestFocus();
    } else if (_customerFormData.roomNumberFocus.hasFocus) {
      _customerFormData.floorFocus.requestFocus();
    } else if (_customerFormData.floorFocus.hasFocus) {
      _customerFormData.buildingNumberFocus.requestFocus();
    } else if (_customerFormData.buildingNumberFocus.hasFocus) {
      _customerFormData.buildingNameFocus.requestFocus();
    } else if (_customerFormData.buildingNameFocus.hasFocus) {
      _customerFormData.landmarkFocus.requestFocus();
    } else if (_customerFormData.landmarkFocus.hasFocus) {
      _customerFormData.mainRoadFocus.requestFocus();
    } else if (_customerFormData.mainRoadFocus.hasFocus) {
      _customerFormData.streetNameFocus.requestFocus();
    } else if (_customerFormData.streetNameFocus.hasFocus) {
      _customerFormData.buildingLocationFocus.requestFocus();
    } else if (_customerFormData.buildingLocationFocus.hasFocus) {
      _customerFormData.locationFocus.requestFocus();
    } else if (_customerFormData.locationFocus.hasFocus) {
      _customerFormData.routeFocus.requestFocus();
    } else if (_customerFormData.routeFocus.hasFocus) {
      _customerFormData.emailFocus.requestFocus();
    } else if (_customerFormData.emailFocus.hasFocus) {
      _customerFormData.whatsappNumberFocus.requestFocus();
    } else if (_customerFormData.whatsappNumberFocus.hasFocus) {
      _customerFormData.mobileNumberFocus.requestFocus();
    } else if (_customerFormData.mobileNumberFocus.hasFocus) {
      _customerFormData.customerNameFocus.requestFocus();
    } else if (_customerFormData.customerNameFocus.hasFocus) {
      _customerFormData.customerTypeFocusNode.requestFocus();
    }
  }
}

class MobileNumberForm extends StatefulWidget {
  final Function(List<String>, Set<int>, [List<String>]) onNumbersChanged;

  MobileNumberForm({Key? key, required this.onNumbersChanged})
      : super(key: key);

  @override
  State<MobileNumberForm> createState() => _MobileNumberFormState();
}

class _MobileNumberFormState extends State<MobileNumberForm> {
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _whatsappController = TextEditingController();
  final FocusNode _mobileFocus = FocusNode();
  final FocusNode _whatsappFocus = FocusNode();

  List<String> mobileNumbers = [];
  Set<int> selectedWhatsAppIndexes = {};
  String? manualWhatsappNumber; // Changed to single string instead of list
  String?
      lastSelectedWhatsAppNumber; // Track the most recently selected WhatsApp number

  String getMobileHintText(int count) {
    switch (count) {
      case 0:
        return 'Enter mobile number';
      case 1:
        return 'Enter second mobile number';
      case 2:
        return 'Enter third mobile number';
      default:
        return 'Enter fourth mobile number';
    }
  }

  void _addMobileNumber() {
    String number = _mobileController.text.trim();

    if (number.isNotEmpty &&
        number.length == 10 &&
        mobileNumbers.length < 4 &&
        !mobileNumbers.contains(number)) {
      setState(() {
        mobileNumbers.add(number);
        _mobileController.clear();
      });
      _updateParent();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a valid and unique 10-digit number (max 4)'),
        ),
      );
    }
  }

  void _addWhatsappNumber() {
    String number = _whatsappController.text.trim();

    if (number.isNotEmpty &&
        number.length == 10 &&
        manualWhatsappNumber == null) {
      // Check if this number is already in mobileNumbers to avoid duplication
      if (mobileNumbers.contains(number)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
                'This number is already in your mobile numbers. Please use the checkbox to select it as WhatsApp.'),
          ),
        );
        return;
      }

      setState(() {
        manualWhatsappNumber = number;
        _whatsappController.clear();
        lastSelectedWhatsAppNumber =
            null; // Clear last selected number since this is a manual entry
      });
      _updateParent();
    } else if (manualWhatsappNumber != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You can only have 1 WhatsApp number'),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a valid and unique 10-digit WhatsApp number'),
        ),
      );
    }
  }

  void _updateParent() {
    widget.onNumbersChanged(mobileNumbers, selectedWhatsAppIndexes,
        [manualWhatsappNumber ?? '']); // Return as list for compatibility
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required FocusNode focusNode,
    bool isRequired = false,
    VoidCallback? onAddPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 5),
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
                if (isRequired)
                  const Text(
                    ' *',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextFormField(
                    controller: controller,
                    focusNode: focusNode,
                    keyboardType: TextInputType.phone,
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(10),
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    onChanged: (value) {
                      setState(() {
                        if (controller == _whatsappController &&
                            value.isNotEmpty) {
                          lastSelectedWhatsAppNumber =
                              null; // Manual entry takes precedence
                        }
                      });
                    },
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Google Poppins'),
                    decoration: InputDecoration(
                      hoverColor: Colors.white,
                      hintText: hint,
                      hintStyle: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[400],
                        fontFamily: 'Google Poppins',
                      ),
                      suffixIcon: controller.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                controller.clear();
                                setState(() {
                                  lastSelectedWhatsAppNumber = null;
                                });
                              },
                            )
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
              ),
              if (label !=
                  'WhatsApp Number') // Hide add button for WhatsApp field
                const SizedBox(width: 10),
              if (label !=
                  'WhatsApp Number') // Hide add button for WhatsApp field
                Container(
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
                      Icons.add,
                      color: Colors.black,
                      size: 20,
                    ),
                    onPressed: onAddPressed,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _buildFormField(
            isRequired: true,
            controller: _mobileController,
            label: 'Primary Mobile Number',
            hint: getMobileHintText(mobileNumbers.length),
            focusNode: _mobileFocus,
            onAddPressed: _addMobileNumber,
          ),
        ),

        // Display manually entered WhatsApp number
        if (manualWhatsappNumber != null)
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.green.shade300),
              ),
              child: Row(
                children: [
                  Expanded(child: Text(manualWhatsappNumber!)),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.red, size: 20),
                    onPressed: () {
                      setState(() {
                        manualWhatsappNumber = null;
                      });
                      _updateParent();
                    },
                  ),
                ],
              ),
            ),
          ),

        // List of mobile numbers with WhatsApp checkboxes
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: mobileNumbers.asMap().entries.map((entry) {
              int index = entry.key;
              String number = entry.value;
              bool isWhatsApp = selectedWhatsAppIndexes.contains(index);

              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mobile Number ${index + 1}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: isWhatsApp
                            ? Colors.green.withOpacity(0.05)
                            : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: isWhatsApp
                                ? Colors.green.shade300
                                : Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          Expanded(child: Text(number)),
                          IconButton(
                            icon: const Icon(Icons.close,
                                color: Colors.red, size: 20),
                            onPressed: () {
                              setState(() {
                                mobileNumbers.removeAt(index);
                                selectedWhatsAppIndexes.remove(index);
                                selectedWhatsAppIndexes =
                                    selectedWhatsAppIndexes
                                        .map((i) => i > index ? i - 1 : i)
                                        .toSet();
                                if (lastSelectedWhatsAppNumber == number) {
                                  _whatsappController.clear();
                                  lastSelectedWhatsAppNumber = null;
                                }
                              });
                              _updateParent();
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Checkbox(
                          value: isWhatsApp,
                          onChanged: (isChecked) {
                            setState(() {
                              if (isChecked == true) {
                                if (manualWhatsappNumber == null) {
                                  selectedWhatsAppIndexes.add(index);
                                  _whatsappController.text = number;
                                  lastSelectedWhatsAppNumber = number;
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                          "You can only have 1 WhatsApp number."),
                                    ),
                                  );
                                }
                              } else {
                                selectedWhatsAppIndexes.remove(index);
                                if (lastSelectedWhatsAppNumber == number) {
                                  _whatsappController.clear();
                                  lastSelectedWhatsAppNumber = null;
                                }
                              }
                            });
                            _updateParent();
                          },
                          activeColor: Colors.green,
                          visualDensity: VisualDensity.compact,
                        ),
                        const Text("Same as WhatsApp number",
                            style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),

        // WhatsApp entry field
        // Padding(
        //   padding: const EdgeInsets.only(left: 8),
        //   child: Column(
        //     crossAxisAlignment: CrossAxisAlignment.start,
        //     children: [
        //       _buildFormField(
        //         controller: _whatsappController,
        //         label: 'WhatsApp Number',
        //         hint: 'Enter WhatsApp number',
        //         focusNode: _whatsappFocus,
        //         onAddPressed: _addWhatsappNumber,
        //       ),
        //     ],
        //   ),
        // ),
      ],
    );
  }

  @override
  void dispose() {
    _mobileController.dispose();
    _whatsappController.dispose();
    _mobileFocus.dispose();
    _whatsappFocus.dispose();
    super.dispose();
  }
}
// Update the callback signature in MobileNumberForm class
// class MobileNumberForm extends StatefulWidget {
//   // Change this line to match what your parent component expects
//   final Function(List<String>, Set<int>) onNumbersChanged;
//
//   const MobileNumberForm({Key? key, required this.onNumbersChanged})
//       : super(key: key);
//
//   @override
//   State<MobileNumberForm> createState() => _MobileNumberFormState();
// }
//
// class _MobileNumberFormState extends State<MobileNumberForm> {
//   final TextEditingController _mobileController = TextEditingController();
//   final TextEditingController _whatsappController = TextEditingController();
//   final FocusNode _mobileFocus = FocusNode();
//   final FocusNode _whatsappFocus = FocusNode();
//
//   List<String> mobileNumbers = [];
//   Set<int> selectedWhatsAppIndexes = {};
//   List<String> manualWhatsappNumbers = [];
//
//   void _addMobileNumber() {
//     String number = _mobileController.text.trim();
//
//     if (number.isNotEmpty &&
//         number.length == 10 &&
//         mobileNumbers.length < 4 &&
//         !mobileNumbers.contains(number)) {
//       setState(() {
//         mobileNumbers.add(number);
//         _mobileController.clear();
//       });
//       _updateParent();
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Enter a valid and unique 10-digit number (max 4)'),
//         ),
//       );
//     }
//   }
//
//   void _addWhatsappNumber() {
//     String number = _whatsappController.text.trim();
//
//     // Calculate total WhatsApp numbers (selected + manual)
//     int totalWhatsappNumbers = selectedWhatsAppIndexes.length + manualWhatsappNumbers.length;
//
//     if (number.isNotEmpty &&
//         number.length == 10 &&
//         totalWhatsappNumbers < 2 &&
//         !manualWhatsappNumbers.contains(number)) {
//
//       // Check if this number is already in mobileNumbers to avoid duplication
//       if (mobileNumbers.contains(number)) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('This number is already in your mobile numbers. Please use the checkbox to select it as WhatsApp.'),
//           ),
//         );
//         return;
//       }
//
//       setState(() {
//         manualWhatsappNumbers.add(number);
//         _whatsappController.clear();
//       });
//       _updateParent();
//     } else if (totalWhatsappNumbers >= 2) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('You can only have up to 2 WhatsApp numbers in total'),
//         ),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Enter a valid and unique 10-digit WhatsApp number'),
//         ),
//       );
//     }
//   }
//
//   // void _updateParent() {
//   //   // Convert indexes to actual WhatsApp numbers from mobile numbers
//   //   List<String> selectedWhatsAppNumbers = [];
//   //   for (int index in selectedWhatsAppIndexes) {
//   //     if (index < mobileNumbers.length) {
//   //       selectedWhatsAppNumbers.add(mobileNumbers[index]);
//   //     }
//   //   }
//   //
//   //   // Combine both sources of WhatsApp numbers
//   //   List<String> allWhatsAppNumbers = [...selectedWhatsAppNumbers, ...manualWhatsappNumbers];
//   //
//   //   // Send to parent
//   //   widget.onNumbersChanged(mobileNumbers, allWhatsAppNumbers);
//   // }
//   void _updateParent() {
//     // Just pass the original data structures, not converted values
//     widget.onNumbersChanged(mobileNumbers, selectedWhatsAppIndexes);
//   }
//   Widget _buildFormField({
//     required TextEditingController controller,
//     required String label,
//     required String hint,
//     required FocusNode focusNode,
//     VoidCallback? onAddPressed,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             label,
//             style: const TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w500,
//               color: Color(0xFF545454),
//             ),
//           ),
//           const SizedBox(height: 4),
//           Row(
//             children: [
//               Expanded(
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.1),
//                         offset: const Offset(0, 4),
//                         blurRadius: 8,
//                         spreadRadius: -1,
//                       ),
//                     ],
//                   ),
//                   child: TextFormField(
//                     controller: controller,
//                     focusNode: focusNode,
//                     keyboardType: TextInputType.phone,
//                     inputFormatters: [LengthLimitingTextInputFormatter(10)],
//                     onChanged: (value) {
//                       setState(() {});
//                     },
//                     decoration: InputDecoration(
//                       hintText: hint,
//                       suffixIcon: controller.text.isNotEmpty
//                           ? IconButton(
//                         icon: const Icon(Icons.close),
//                         onPressed: () {
//                           controller.clear();
//                           setState(() {});
//                         },
//                       )
//                           : null,
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide.none,
//                       ),
//                       contentPadding: const EdgeInsets.symmetric(
//                           horizontal: 16, vertical: 14),
//                       filled: true,
//                       fillColor: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Container(
//                 height: 48,
//                 width: 48,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   shape: BoxShape.circle,
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.15),
//                       offset: const Offset(0, 3),
//                       blurRadius: 6,
//                     ),
//                   ],
//                 ),
//                 child: IconButton(
//                   icon: const Icon(
//                     Icons.add,
//                     color: Colors.black,
//                     size: 20,
//                   ),
//                   onPressed: onAddPressed,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // Calculate total WhatsApp numbers (selected + manual)
//     int totalWhatsappNumbers = selectedWhatsAppIndexes.length + manualWhatsappNumbers.length;
//     bool canAddMoreWhatsApp = totalWhatsappNumbers < 2;
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildFormField(
//           controller: _mobileController,
//           label: 'Mobile Number',
//           hint: 'Enter mobile number',
//           focusNode: _mobileFocus,
//           onAddPressed: _addMobileNumber,
//         ),
//
//         // WhatsApp entry field
//         Padding(
//           padding: const EdgeInsets.only(top: 8, bottom: 16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   const Text(
//                     'WhatsApp Number',
//                     style: TextStyle(
//                       fontSize: 12,
//                       fontWeight: FontWeight.w500,
//                       color: Color(0xFF545454),
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   if (!canAddMoreWhatsApp)
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//                       decoration: BoxDecoration(
//                         color: Colors.red.shade100,
//                         borderRadius: BorderRadius.circular(4),
//                       ),
//                       child: const Text(
//                         'Max 2 Reached',
//                         style: TextStyle(
//                           fontSize: 10,
//                           color: Colors.red,
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//               const SizedBox(height: 4),
//               if (canAddMoreWhatsApp)
//                 _buildFormField(
//                   controller: _whatsappController,
//                   label: '',
//                   hint: 'Enter separate WhatsApp number',
//                   focusNode: _whatsappFocus,
//                   onAddPressed: _addWhatsappNumber,
//                 ),
//               const Text(
//                 'Note: You can select up to 2 WhatsApp numbers in total',
//                 style: TextStyle(
//                   fontSize: 11,
//                   fontStyle: FontStyle.italic,
//                   color: Color(0xFF888888),
//                 ),
//               ),
//             ],
//           ),
//         ),
//
//         // Display manually entered WhatsApp numbers
//         if (manualWhatsappNumbers.isNotEmpty)
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Additional WhatsApp Numbers',
//                 style: TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600,
//                   color: Color(0xFF545454),
//                 ),
//               ),
//               const SizedBox(height: 8),
//               ...manualWhatsappNumbers.asMap().entries.map((entry) {
//                 int index = entry.key;
//                 String number = entry.value;
//
//                 return Padding(
//                   padding: const EdgeInsets.only(bottom: 8),
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//                     decoration: BoxDecoration(
//                       color: Colors.green.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(10),
//                       border: Border.all(color: Colors.green.shade300),
//                     ),
//                     child: Row(
//                       children: [
//
//                         Expanded(child: Text(number)),
//                         IconButton(
//                           icon: const Icon(Icons.close, color: Colors.red, size: 20),
//                           onPressed: () {
//                             setState(() {
//                               manualWhatsappNumbers.removeAt(index);
//                             });
//                             _updateParent();
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               }).toList(),
//               const SizedBox(height: 8),
//             ],
//           ),
//
//         // List of mobile numbers with WhatsApp checkboxes
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: mobileNumbers.asMap().entries.map((entry) {
//             int index = entry.key;
//             String number = entry.value;
//             bool isWhatsApp = selectedWhatsAppIndexes.contains(index);
//
//             return Padding(
//               padding: const EdgeInsets.only(bottom: 16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Mobile Number ${index + 1}',
//                     style: const TextStyle(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 13,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//                     decoration: BoxDecoration(
//                       color: isWhatsApp ? Colors.green.withOpacity(0.05) : Colors.grey.shade100,
//                       borderRadius: BorderRadius.circular(10),
//                       border: Border.all(color: isWhatsApp ? Colors.green.shade300 : Colors.grey.shade300),
//                     ),
//                     child: Row(
//                       children: [
//                         Expanded(child: Text(number)),
//                         IconButton(
//                           icon: const Icon(Icons.close, color: Colors.red, size: 20),
//                           onPressed: () {
//                             setState(() {
//                               mobileNumbers.removeAt(index);
//                               selectedWhatsAppIndexes.remove(index);
//                               // Update indexes that are greater than the removed one
//                               selectedWhatsAppIndexes = selectedWhatsAppIndexes
//                                   .map((i) => i > index ? i - 1 : i)
//                                   .toSet();
//                             });
//                             _updateParent();
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Row(
//                     children: [
//                       Checkbox(
//                         value: isWhatsApp,
//                         onChanged: (isChecked) {
//                           setState(() {
//                             if (isChecked == true) {
//                               if (totalWhatsappNumbers < 2) {
//                                 selectedWhatsAppIndexes.add(index);
//                               } else {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   const SnackBar(
//                                     content: Text("You can only select up to 2 WhatsApp numbers in total."),
//                                   ),
//                                 );
//                               }
//                             } else {
//                               selectedWhatsAppIndexes.remove(index);
//                             }
//                           });
//                           _updateParent();
//                         },
//                         activeColor: Colors.green,
//                         visualDensity: VisualDensity.compact,
//                       ),
//                       const Text("Same as WhatsApp number",
//                           style: TextStyle(fontSize: 12)),
//                     ],
//                   ),
//                 ],
//               ),
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }
//
//   @override
//   void dispose() {
//     _mobileController.dispose();
//     _whatsappController.dispose();
//     _mobileFocus.dispose();
//     _whatsappFocus.dispose();
//     super.dispose();
//   }
// }

Map<String, dynamic> validateForm({
  required String selectedRegion,
  required String customerType,
  required String customerName,
  required List<String> mobileNumbers,
  required List<String> whatsappNumbers,
  required String route,
  required String location,
  required String buildingName,
  required String buildingNumber,
  required String floor,
  required String room,
}) {
  final Map<String, dynamic> validationResult = {
    'isValid': true,
    'errors': <String, String>{},
  };

  // Validate Region Selection
  if (selectedRegion.isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['region'] = 'Please select a region';
  }

  // Validate Customer Type
  if (customerType.isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['customerType'] =
        'Please select a customer type';
  }

  // Validate Customer Name
  if (customerName.trim().isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['customerName'] = 'Customer name is required';
  } else if (customerName.trim().length < 2) {
    validationResult['isValid'] = false;
    validationResult['errors']['customerName'] =
        'Customer name must be at least 2 characters long';
  }

  // Validate Mobile Numbers
  if (mobileNumbers.isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['mobileNumber'] =
        'At least one mobile number is required';
  } else {
    for (String number in mobileNumbers) {
      if (number.length != 10 || !RegExp(r'^\d{10}$').hasMatch(number)) {
        validationResult['isValid'] = false;
        validationResult['errors']['mobileNumber'] =
            'Mobile number must be a valid 10-digit number';
        break;
      }
    }
  }

  // Validate WhatsApp Numbers
  if (whatsappNumbers.isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['whatsappNumber'] =
        'At least one WhatsApp number is required';
  } else {
    for (String number in whatsappNumbers) {
      if (number.length != 10 || !RegExp(r'^\d{10}$').hasMatch(number)) {
        validationResult['isValid'] = false;
        validationResult['errors']['whatsappNumber'] =
            'WhatsApp number must be a valid 10-digit number';
        break;
      }
    }
    if (whatsappNumbers.length > 2) {
      validationResult['isValid'] = false;
      validationResult['errors']['whatsappNumber'] =
          'Maximum of 2 WhatsApp numbers allowed';
    }
  }

  // Validate Route Selection
  if (route.isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['route'] = 'Please select a route';
  }

  // Validate Location Selection
  if (location.isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['location'] = 'Please select a location';
  }

  // Validate Building Name Selection
  if (buildingName.isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['buildingName'] =
        'Please select a building name';
  }

  // Validate Building Number
  if (buildingNumber.trim().isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['buildingNumber'] =
        'Building number is required';
  }

  // Validate Floor
  if (floor.trim().isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['floor'] = 'Floor is required';
  }

  // Validate Room
  if (room.trim().isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['room'] = 'Room is required';
  }

  return validationResult;
}

// class MobileNumberForm extends StatefulWidget {
//   final Function(List<String>, Set<int>) onNumbersChanged;
//
//   const MobileNumberForm({Key? key, required this.onNumbersChanged})
//       : super(key: key);
//
//   @override
//   State<MobileNumberForm> createState() => _MobileNumberFormState();
// }
//
// class _MobileNumberFormState extends State<MobileNumberForm> {
//   final TextEditingController _mobileController = TextEditingController();
//   final FocusNode _mobileFocus = FocusNode();
//
//   List<String> mobileNumbers = [];
//   Set<int> selectedWhatsAppIndexes = {};
//
//   void _addMobileNumber() {
//     String number = _mobileController.text.trim();
//
//     if (number.isNotEmpty &&
//         number.length == 10 &&
//         mobileNumbers.length < 4 &&
//         !mobileNumbers.contains(number)) {
//       setState(() {
//         mobileNumbers.add(number);
//         _mobileController.clear();
//       });
//       widget.onNumbersChanged(mobileNumbers, selectedWhatsAppIndexes);
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Enter a valid and unique 10-digit number (max 4)'),
//         ),
//       );
//     }
//   }
//
//   Widget _buildFormField({
//     required TextEditingController controller,
//     required String label,
//     required String hint,
//     required FocusNode focusNode,
//     VoidCallback? onEditingComplete,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             label,
//             style: const TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w500,
//               color: Color(0xFF545454),
//             ),
//           ),
//           const SizedBox(height: 4),
//           Row(
//             children: [
//               Expanded(
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.1),
//                         offset: const Offset(0, 4),
//                         blurRadius: 8,
//                         spreadRadius: -1,
//                       ),
//                     ],
//                   ),
//                   child: TextFormField(
//                     controller: controller,
//                     focusNode: focusNode,
//                     keyboardType: TextInputType.phone,
//                     inputFormatters: [LengthLimitingTextInputFormatter(10)],
//                     onChanged: (value) {
//                       setState(() {});
//                     },
//                     decoration: InputDecoration(
//                       hintText: hint,
//                       suffixIcon: controller.text.isNotEmpty
//                           ? IconButton(
//                         icon: const Icon(Icons.close),
//                         onPressed: () {
//                           controller.clear();
//                           setState(() {});
//                         },
//                       )
//                           : null,
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide.none,
//                       ),
//                       contentPadding: const EdgeInsets.symmetric(
//                           horizontal: 16, vertical: 14),
//                       filled: true,
//                       fillColor: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Container(
//                 height: 48,
//                 width: 48,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   shape: BoxShape.circle,
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.15),
//                       offset: const Offset(0, 3),
//                       blurRadius: 6,
//                     ),
//                   ],
//                 ),
//                 child: IconButton(
//                   icon: const Icon(
//                     Icons.add,
//                     color: Colors.black,
//                     size: 20,
//                   ),
//                   onPressed: _addMobileNumber,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildFormField(
//           controller: _mobileController,
//           label: 'Mobile Number',
//           hint: 'Enter mobile number',
//           focusNode: _mobileFocus,
//         ),
//         // Display selected WhatsApp numbers
//         if (selectedWhatsAppIndexes.isNotEmpty)
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 16),
//               const Text(
//                 'Selected WhatsApp Numbers',
//                 style: TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w500,
//                   color: Color(0xFF545454),
//                 ),
//               ),
//               const SizedBox(height: 8),
//               ...selectedWhatsAppIndexes.toList().asMap().entries.map((entry) {
//                 int whatsappIndex = entry.key;
//                 int mobileIndex = entry.value;
//
//                 if (mobileIndex < mobileNumbers.length) {
//                   return Padding(
//                     padding: const EdgeInsets.only(bottom: 16),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'WhatsApp Number ${whatsappIndex + 1}',
//                           style: const TextStyle(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 13,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//                           decoration: BoxDecoration(
//                             color: Colors.grey.shade100,
//                             borderRadius: BorderRadius.circular(10),
//                             border: Border.all(color: Colors.grey.shade300),
//                           ),
//                           child: Row(
//                             children: [
//                               Expanded(child: Text(mobileNumbers[mobileIndex])),
//                               IconButton(
//                                 icon: const Icon(Icons.close,
//                                     color: Colors.red, size: 20),
//                                 onPressed: () {
//                                   setState(() {
//                                     selectedWhatsAppIndexes.remove(mobileIndex);
//                                   });
//                                   widget.onNumbersChanged(mobileNumbers, selectedWhatsAppIndexes);
//                                 },
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 }
//                 return const SizedBox.shrink();
//               }).toList(),
//             ],
//           ),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: mobileNumbers.asMap().entries.map((entry) {
//             int index = entry.key;
//             String number = entry.value;
//
//             return Padding(
//               padding: const EdgeInsets.only(bottom: 16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Mobile Number ${index + 1}',
//                     style: const TextStyle(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 13,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Container(
//                     padding:
//                     const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade100,
//                       borderRadius: BorderRadius.circular(10),
//                       border: Border.all(color: Colors.grey.shade300),
//                     ),
//                     child: Row(
//                       children: [
//                         Expanded(child: Text(number)),
//                         IconButton(
//                           icon: const Icon(Icons.close,
//                               color: Colors.red, size: 20),
//                           onPressed: () {
//                             setState(() {
//                               mobileNumbers.removeAt(index);
//                               selectedWhatsAppIndexes.remove(index);
//                               selectedWhatsAppIndexes = selectedWhatsAppIndexes
//                                   .map((i) => i > index ? i - 1 : i)
//                                   .toSet();
//                             });
//                             widget.onNumbersChanged(mobileNumbers, selectedWhatsAppIndexes);
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Row(
//                     children: [
//                       Checkbox(
//                         value: selectedWhatsAppIndexes.contains(index),
//                         onChanged: (isChecked) {
//                           setState(() {
//                             if (isChecked == true) {
//                               if (selectedWhatsAppIndexes.length < 2) {
//                                 selectedWhatsAppIndexes.add(index);
//                               } else {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   const SnackBar(
//                                     content: Text(
//                                         "You can only select up to 2 WhatsApp numbers."),
//                                   ),
//                                 );
//                               }
//                             } else {
//                               selectedWhatsAppIndexes.remove(index);
//                             }
//                           });
//                           widget.onNumbersChanged(mobileNumbers, selectedWhatsAppIndexes);
//                         },
//                         activeColor: Colors.green,
//                         visualDensity: VisualDensity.compact,
//                       ),
//                       const Text("Same as WhatsApp number",
//                           style: TextStyle(fontSize: 12)),
//                     ],
//                   ),
//                 ],
//               ),
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }
// }

Widget _buildCheckbox(
    BuildContext context, CustomerCareWebMainProvider provider, int index) {
  return Row(
    children: [
      Transform.scale(
        scale: 0.99,
        child: Consumer<ActivityLogsProvider>(builder: (context, value, child) {
          return Checkbox(
            value: provider.jobRollsList[index].isJobRollSelected,
            activeColor: blue8ED0,
            onChanged: (bool? newValue) async {
              if (newValue == true) {
                provider.selectSingleRole(index);
                if (provider.jobRollsList[index].jobRollName ==
                    'Sales Manager') {
                  await provider.fetchSalesMangerData(
                      '', context, value.selectedCustomerRouteId, region: provider.regionName);
                  print("im seletceddddddd ");
                  provider.selectedAgents.clear();
                  provider.selectedAll = false;

                  selectStaffList(context, '');
                }

                print("vmbjdd " +
                    provider.jobRollsList[index].jobRollID
                        .toString()); // Call method to select only this role
              }
            },
          );
        }),
      ),
      Text_Widget(
        text: provider.jobRollsList[index].jobRollName,
        fontSize: font11,
        fontweight: wt500,
        color: black1111,
      ),
    ],
  );
}

Widget _buildCategory(
  String title,
  List<NewProduct> items,
  double width,
  double height,
  BuildContext context,
) {
  return Consumer<CustomerCareWebMainProvider>(
    builder: (context, provider, child) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: title,
            fontSize: font12,
            color: black1111,
            fontweight: wt400,
          ),
          sizedBoxHT3,
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: items.map((item) {
              bool isSelected = provider.isProductSelected(item.productId);

              // Get price based on region
              final priceData = item.productPrices[''] ??
                  ProductPrice(price: 0.0, offerPrice: 0.0, offPrice: 0.0);
              final price = priceData.offerPrice > 0
                  ? priceData.offerPrice
                  : priceData.price;

              return InkWell(
                onTap: () {
                  provider.addProductForCC(
                    item.productId,
                    item.productName,
                    title,
                    '',
                  );

                  provider.toggleDropdown();
                },
                child: Container(
                  height: 50,
                  width: 270,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFFE9F6FF) : Colors.white,
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF0A84FF)
                          : Colors.grey.shade300,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                          height: 36,
                          width: 36,
                          decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.grey,
                                    blurRadius: 2,
                                    blurStyle: BlurStyle.outer)
                              ],
                              color: Colors.white,
                              border: Border.all(color: Colors.black26),
                              borderRadius: BorderRadius.circular(15)),
                          child: Image.network(
                              "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${item.productImage}",
                              width: 30,
                              height: 30)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text_Widget(
                          text: item.productName,
                          fontSize: font12,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ),
                      Text_Widget(
                        text: '${price.toStringAsFixed(0)} AED',
                        fontSize: font12,
                        fontweight: wt500,
                        color: black1111,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      );
    },
  );
}
