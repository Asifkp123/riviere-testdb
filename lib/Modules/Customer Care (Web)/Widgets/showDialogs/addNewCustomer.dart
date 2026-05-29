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
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/add_customer.dart';

import '../../../../Constants/my_functions.dart';
import '../../../../GoogleMapLocation/locationPickerWeb.dart';
import '../../../../Models/newProductModel.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../Sales Executive/models/buildingModel.dart';
import '../../../Store Operator/modals/staffDetails.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../Controllers/mapProvider.dart';
import '../../modalClass/jobRoles.dart';
import '../../views/widgets/customerFormData.dart';
import '../AssignCheckBoxForCustomer.dart';
import '../appbarWidget/navigation_row_widget.dart';
import '../product_accessory_count_list_widget.dart';

class AddNewCustomerScreen extends StatefulWidget {
  const AddNewCustomerScreen({super.key});

  @override
  State<AddNewCustomerScreen> createState() => _AddNewCustomerScreenState();
}

class _AddNewCustomerScreenState extends State<AddNewCustomerScreen> {
  // Form keys and validation
  final _formKey = GlobalKey<FormState>();
  final _customerFormData = CustomerFormData();
  int _paymentType = 1;
  int _assignedType = 1;
  List<String> mobiles = [];
  bool _doNotDisturb = false;
  bool _sameAsWhatsapp = false;
  bool _isVeryUrgentOrder = false;
  bool _isBachelor = false;
  bool _isExistingCustomer = false;
  bool _isPetBottleCustomer = false;
  bool _isSameAsMobile = false;
  String? _customerVatType;
  DateTime? _followUpDate;
  // int _bottleCount = 11;
  String _selectedRegion = 'Dubai';

  // bool mobilenumer1 = false;
  // bool mobilenumer2 = false;
  // bool mobilenumer3 = false;
  // bool mobilenumer4 = false;
  // void _updateMobileVisibilityFlags() {
  //   setState(() {
  //     mobilenumer1 = mobiles.length >= 1;
  //     mobilenumer2 = mobiles.length >= 2;
  //     mobilenumer3 = mobiles.length >= 3;
  //     mobilenumer4 = mobiles.length >= 4;
  //   });
  // }

  // Order date
  DateTime _orderDate = DateTime.now();
  @override
  void initState() {
    super.initState();
    loadInitialData();
    // CustomerCareWebMainProvider pro = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    // pro.fetchRoutes(context,_selectedRegion);
    // pro. fetchFiveGallonBottlePrice(_selectedRegion);
    // pro. fetchBottlePriceCalculation("0");

    // When same as WhatsApp is checked, sync the numbers

    _customerFormData.mobileNumberController.addListener(() {
      if (_sameAsWhatsapp) {
        _customerFormData.whatsappNumberController.text =
            _customerFormData.mobileNumberController.text;
      }
    });

    //   // Add listener to building name controller to handle manual typing
    //   WidgetsBinding.instance.addPostFrameCallback((_) {
    //     final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    //     provider.buildingNameController.addListener(_handleBuildingNameChange);
    //   });
    // }

    // void _handleBuildingNameChange() {
    //   final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    //   final typedValue = provider.buildingNameController.text.trim();
    //   if (typedValue.isNotEmpty) {
    //     // Check if the typed value matches any building in the list
    //     final matchingBuilding = provider.buildingsList.firstWhere(
    //       (building) => building.buildingName.toLowerCase() == typedValue.toLowerCase(),
    //       orElse: () => BuildingModel(
    //         '', '', '', '', '', '', '', '', 0.0, 0.0, '',
    //       ),
    //     );
    //
    //     // If no match found, it's a custom typed building name
    //     if (matchingBuilding.buildingName.isEmpty) {
    //       // Only update if the current selected building name is different
    //       // This prevents unnecessary updates when a building is selected from dropdown
    //       if (provider.selectedBuildingName != typedValue) {
    //         // Update the selected building name with the typed value
    //         provider.setBuildingNameSelection(typedValue);
    //         // Clear building ID since it's a custom building (not in the list)
    //         if (provider.buildingId.isNotEmpty) {
    //           provider.setBuildingId("");
    //         }
    //       }
    //     }
    //   } else {
    //     // If field is cleared, also clear the selected building name
    //     if (provider.selectedBuildingName != null && provider.selectedBuildingName!.isNotEmpty) {
    //       provider.setBuildingNameSelection("");
    //       provider.setBuildingId("");
    //     }
    //   }
  }

  Future<void> loadInitialData() async {
    print('🚀 [loadInitialData] START - Initial data loading begun');

    final carePro = context.read<CustomerCareWebMainProvider>();
    final mobPro = context.read<MobileNumberProvider>();
    final salesPro = context.read<SalesExecutiveProvider>();

    print('📍 [Step 1] Fetching regions...');
    await carePro.getRegionsForAddNewCustomer();

    if (carePro.regionList.isEmpty) {
      print('❌ [Step 1] Region list is EMPTY - Returning early!');
      return;
    }

    final firstRegion = carePro.regionList.first.regionName;
    print(
        '✅ [Step 1] Regions loaded: ${carePro.regionList.length} regions | First region: "$firstRegion"');

    print('📍 [Step 2] Fetching routes by region (non-awaited)...');
    Future(() => carePro.getRoutesByRegionCCForRoute(context, firstRegion));

    print('📍 [Step 3] Fetching products & coupons in parallel...');
    await Future.wait([
      salesPro.fetchPetBottlesAndAccessories(firstRegion),
      carePro.getCoupenProducts(firstRegion),
      carePro.fetchSuppliers(firstRegion),
    ]);
    print('✅ [Step 3] Products & Coupons loaded');

    print(
        '📍 [Step 4] Fetching building names & bottle price (non-awaited)...');
    Future(() => carePro.getBuldingNameByLocationCCForNew(firstRegion, '', '',
        filterByRoute: false));
    Future(() => carePro.fetchFiveGallonBottlePrice(firstRegion));

    mobPro.clearAll();
    print('🧹 [Step 4] MobileNumberProvider cleared');

    print(
        '📍 [Step 5] Fetching bottle price calculation, job roles & suppliers in parallel...');
    await Future.wait([
      carePro.fetchBottlePriceCalculation("0"),
      carePro.fetchJobRolesForNewConnection(),
      carePro.getSuppliers(),
    ]);
    print('✅ [Step 5] Bottle price, job roles & suppliers loaded');

    carePro.changeTab(0);
    carePro.cleardata();
    carePro.jobrollSelectionFalse();
    mobPro.setIsPrimaryWhatsapp(false);

    print('🎉 [loadInitialData] COMPLETE - All data loaded successfully');
  }

  bool isAltPressed = false;
  bool isCtrlPressed = false;
  @override
  void dispose() {
    // Remove building name listener
    // final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    // provider.buildingNameController.removeListener(_handleBuildingNameChange);
    _customerFormData.dispose();
    super.dispose();
  }

  Widget _buildRegionSelector() {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Select Region",
            style: TextStyle(fontSize: 12, color: Color(0xFF9B9B9B)),
          ),
          const SizedBox(height: 5),
          SizedBox(
            height: 36,
            child:
                Consumer2<CustomerCareWebMainProvider, SalesExecutiveProvider>(
              builder: (context, rValue, salesProvider, child) {
                return ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: rValue.regionList.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final region = rValue.regionList[index];
                    final isSelected = region.regionName == rValue.regionName;

                    return InkWell(
                      onTap: () async {
                        rValue.toggleRegion(region.regionName, region.regionId);
                        setState(() {
                          _selectedRegion = region.regionName; // ✅ ADD THIS
                        });
                        await rValue.getBuldingNameByLocationCCForNew(
                            region.regionName, //_selectedRegion,
                            '',
                            '',
                            filterByRoute: false);
                        List<String> regionRoutes = await rValue
                            .getRoutesByRegionCC(context, region.regionName);
                        rValue.fetchCoupons();
                        rValue.updateProductPricesForRegion(region.regionName);
                        rValue.addDefaultFiveGallonBottle(
                          region.regionName,
                        );
                        rValue.fetchSuppliers(region.regionName);
                        salesProvider
                            .fetchPetBottlesAndAccessories(region.regionName);
                        rValue.getRoutesByRegionCCForRoute(
                            context, region.regionName);
                      },
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        width: 200,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          color: isSelected
                              ? const Color(0xFF3F9DD1)
                              : Colors.white,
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
      ),
    );
  }

  Widget buildFormField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required FocusNode focusNode,
    FocusNode? nextFocus,
    bool? isRequired,
    TextInputType keyboardType = TextInputType.text,
    Widget? suffix,
    Widget? prefixIcon, // ADD THIS
    bool readOnly = false,
    VoidCallback? onTap,
    VoidCallback? onEditingComplete,
    int? maxLength,
    bool isNumeric = false,
    Function(String)? onChanged,
    String? Function(String?)? validator,
    InputDecoration? decoration,
  }) {
    final requiredFlag = isRequired ?? true;

    return Column(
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
              if (requiredFlag)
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
            controller: controller,
            focusNode: focusNode,
            keyboardType: keyboardType,
            readOnly: readOnly,
            onTap: onTap,
            onChanged: onChanged,

            inputFormatters: [
              if (maxLength != null)
                LengthLimitingTextInputFormatter(maxLength),

              if (isNumeric)
                FilteringTextInputFormatter.digitsOnly,
            ],

            style: const TextStyle(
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

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),

              border: InputBorder.none,

              prefixIcon: prefixIcon, // ADD THIS
              suffixIcon: suffix,
            ),

            validator: validator ??
                (requiredFlag
                    ? (value) => (value == null || value.isEmpty)
                    ? 'This field is required'
                    : null
                    : null),

            onFieldSubmitted: (_) {
              if (nextFocus != null) {
                nextFocus.requestFocus();
              }
            },
          ),
        ),
      ],
    );
  }

  Widget buildDropdown({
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

  // Payment section
  // Widget _buildPaymentSection() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       const Padding(
  //         padding: EdgeInsets.only(left: 4, bottom: 8),
  //         child: Text(
  //           "Payment Method",
  //           style: TextStyle(
  //             fontSize: 12,
  //             fontWeight: FontWeight.w500,
  //             color: Color(0xFF545454),
  //           ),
  //         ),
  //       ),
  //       Row(
  //         children: [
  //           _buildPaymentOption(
  //             title: "Cash",
  //             value: "Cash",
  //           ),
  //           const SizedBox(width: 12),
  //           _buildPaymentOption(
  //             title: "Card",
  //             value: "Card",
  //           ),
  //           const SizedBox(width: 12),
  //           _buildPaymentOption(
  //             title: "Bank Transfer",
  //             value: "Bank Transfer",
  //           ),
  //         ],
  //       ),
  //       const SizedBox(height: 16),
  //     ],
  //   );
  // }

  Widget _buildPaymentOption({
    required String title,
    required String value,
  }) {
    CustomerCareWebMainProvider pro =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);

    final isSelected = pro.selectedPaymentMethod == value;

    return InkWell(
      onTap: () {
        pro.toggleSetPayment(value);
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF3F9DD1) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.transparent : const Color(0xFFEEEEEE),
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.check_circle : Icons.circle_outlined,
              size: 16,
              color: isSelected ? Colors.white : const Color(0xFF9B9B9B),
            ),
            const SizedBox(width: 6),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : const Color(0xFF545454),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAssignedOption({
    required String title,
    required String value,
  }) {
    CustomerCareWebMainProvider log =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);

    // final isSelected = log.assignedTo == value;
    final isSelected = log.assignedTo == title;

    return InkWell(
      onTap: () {
        // log.toggleAssignedTo(value);
        log.toggleAssignedTo(title);
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        margin: const EdgeInsets.only(right: 15),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF3F9DD1) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.transparent : const Color(0xFFEEEEEE),
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.check_circle : Icons.circle_outlined,
              size: 16,
              color: isSelected ? Colors.white : const Color(0xFF9B9B9B),
            ),
            const SizedBox(width: 6),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : const Color(0xFF545454),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Build assignment section
  // CustomerCareWebMainProvider log=Provider.of<CustomerCareWebMainProvider>(context,listen:false);

  Widget _buildAssignmentSection(CustomerCareWebMainProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            "Assign to",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xFF545454),
            ),
          ),
        ),
        Assigncheckboxforcustomer(
          from: "newcustomer",
        ),
        // Row(
        //
        //   children: List.generate(
        //     provider.jobRollsList.length,
        //         (index) {
        //       final role = provider.jobRollsList[index];
        //       return _buildAssignedOption(
        //         title: role.jobRollName,
        //         value: role.jobRollID,
        //       );
        //     },
        //   ),
        // ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildAssigneeChip(String name) {
    return FilterChip(
      label: Text(name),
      selected: false,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFEEEEEE)),
      ),
      onSelected: (bool selected) {
        // Handle assignee selection
      },
    );
  }

  final FocusNode formFocusNode = FocusNode();

  void _clearFormFields() {
    _customerFormData.customerNameController.clear();
    _customerFormData.mobileNumberController.clear();
    _customerFormData.whatsappNumberController.clear();
    _customerFormData.emailController.clear();
    _customerFormData.streetNameController.clear();
    _customerFormData.landmarkController.clear();
    _customerFormData.buildingNameController.clear();
    _customerFormData.buildingNumberController.clear();
    _customerFormData.floorController.clear();
    _customerFormData.roomNumberController.clear();
    _customerFormData.currentSupplierController.clear();
    _customerFormData.currentWeeklyConsumptionController.clear();
    _customerFormData.weeklyConsumptionController.clear();
    _customerFormData.bottlePrizeController.clear();
    _customerFormData.numberOfDispenseController.clear();
    _customerFormData.remarkController.clear();
    _customerFormData.buildingLocationController.clear();
    _customerFormData.locationController.clear();
    _customerFormData.mainRoadController.clear();
    setState(() {
      _sameAsWhatsapp = true;
      _doNotDisturb = false;
      // _bottleCount = 11;
      _selectedRegion = 'Dubai';
      _orderDate = DateTime.now();
      _paymentType = 1;
      _assignedType = 1;
      _isVeryUrgentOrder = false;
      _isBachelor = false;
      _isExistingCustomer = false;
      _isPetBottleCustomer = false;
      _isSameAsMobile = false;
      _customerVatType = null;
      _followUpDate = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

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
                _clearFormFields(); // Alt + C to clear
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
        backgroundColor: const Color(0xFFF4F4F4),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Consumer<CustomerCareWebMainProvider>(
                    builder: (context, log, child) {
                  final bool isCorporate =
                      log.selectedCustomerType == "Corporate Customer" ||
                          log.selectedCustomerType == "Corporate" ||
                          log.selectedCustomerType == "CORPORATE";
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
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
                          Text(
                            "Add Customer",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          // InkWell(
                          //   onTap: () => Navigator.pop(context),
                          //   borderRadius: BorderRadius.circular(12),
                          //   child: Container(
                          //     padding: const EdgeInsets.all(8),
                          //     decoration: BoxDecoration(
                          //       color: Colors.white,
                          //       borderRadius: BorderRadius.circular(12),
                          //       boxShadow: [
                          //         BoxShadow(
                          //           color: Colors.black.withOpacity(0.05),
                          //           blurRadius: 4,
                          //           offset: const Offset(0, 2),
                          //         ),
                          //       ],
                          //     ),
                          //     child: const Icon(Icons.close, size: 16),
                          //   ),
                          // ),
                          Spacer(),
                          SizedBox(
                            width: width * 0.8,
                            height: 60,
                            child: const NavigationRowWidget(
                              backgroundColor: Colors.transparent,
                              selectedItemColor: Colors.white,
                              unselectedItemColor: Colors.white70,
                              textColor: Colors.white,
                              brandName: "Rivière",
                              selectedPage: "Add Customer",
                              padding: EdgeInsets.symmetric(
                                  horizontal: 30, vertical: 15),
                              brandSpacing: 50,
                              from: "Table",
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
                                  color: Colors.black,
                                  fontFamily: 'Poppins'),
                              controller: log.customerMsgController,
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
                      const SizedBox(height: 16),
                      Consumer<CustomerCareWebMainProvider>(
                        builder: (context, tabProvider, child) {
                          return Container(
                            padding: const EdgeInsets.all(8),
                            child: Row(
                              children: [
                                _buildTabItem(
                                  // context,
                                  text: 'New Customer',
                                  index: 0,
                                  isSelected: tabProvider.selectedIndex == 0,
                                  onTap: () => tabProvider.changeTab(0),
                                ),
                                const SizedBox(width: 16),
                                _buildTabItem(
                                  //  context,
                                  text: 'Existing Customer',
                                  index: 1,
                                  isSelected: tabProvider.selectedIndex == 1,
                                  onTap: () => tabProvider.changeTab(1),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      // Region selector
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
                                buildFormField(
                                    controller: log.customerNameController,
                                    label: log.selectedCustomerType ==
                                            "Corporate Customer"
                                        ? "Company Name"
                                        : "Customer Name",
                                    hint: log.selectedCustomerType ==
                                            "Corporate Customer"
                                        ? "Enter company name"
                                        : "Enter customer name",
                                    focusNode: log.selectedCustomerType ==
                                            "Corporate Customer"
                                        ? _customerFormData.companyNameFocus
                                        : _customerFormData.customerNameFocus,
                                    nextFocus: log.selectedCustomerType ==
                                            "Corporate Customer"
                                        ? _customerFormData.authorityNameFocus
                                        : _customerFormData.mobileNumberFocus,
                                    isRequired: true,
                                    keyboardType: TextInputType.number),
                                Consumer<MobileNumberProvider>(
                                  builder: (context, value, child) {
                                    if (!value.mobilenumer1 &&
                                        value.mobileNumbers.isEmpty) {
                                      return const SizedBox(
                                        height: 35,
                                      );
                                    } else if (!value.mobilenumer1 &&
                                        value.mobileNumbers.isNotEmpty) {
                                      return const SizedBox(
                                        height: 35,
                                      );
                                    } else {
                                      return value.mobilenumer1 &&
                                              !value.mobilenumer2
                                          ? Column(
                                              children: [
                                                const SizedBox(
                                                  height: 33,
                                                ),
                                                buildFormField(
                                                    isNumeric: true,
                                                    maxLength: 13,
                                                    controller: log
                                                        .whatsAppNumberController,
                                                    label: 'WhatsApp Number',
                                                    hint:
                                                        'Enter WhatsApp number',
                                                    focusNode: _customerFormData
                                                        .whatsappNumberFocus,
                                                    isRequired: true,
                                                    onChanged: (number) =>
                                                        value.setManualWhatsApp(
                                                            number)
                                                    // onAddPressed: _addWhatsappNumber,
                                                    ),
                                                const SizedBox(
                                                  height: 14,
                                                ),
                                              ],
                                            )
                                          : Column(
                                              children: [
                                                sizedBoxHT35,
                                                mobileNumber(
                                                  // number: "1234567891",
                                                  number:
                                                      value.mobileNumbers[1],
                                                  lable: "Mobile Number 2",
                                                  index: '1',
                                                ),
                                              ],
                                            );
                                    }
                                  },
                                ),
                                // Consumer<MobileNumberProvider>(
                                //   builder: (context, provider, _) {
                                //     return provider.mobilenumer1
                                //         ? const mobileNumber(
                                //             number: "1234567891",
                                //             lable: "Mobile Number 1",
                                //           )
                                //         : const SizedBox();
                                //   },
                                // ),

                                Column(
                                  children: [
                                    SizedBox(
                                      height: 10,
                                    ),
                                    const Padding(
                                      padding:
                                          EdgeInsets.only(left: 4, bottom: 3),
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
                                    Consumer<CustomerCareWebMainProvider>(
                                        builder:
                                            (context, databaseProvider, child) {
                                      return CustomDropdownForAddCustomer(
                                        showShadow: false,
                                        width: double.infinity,
                                        borderColor: whiteFFFF,
                                        borderRadius: 12,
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
                                        // nextFocusNode:
                                        //     _customerFormData.customerNameFocus,
                                        options: databaseProvider
                                            .customerTypeNames, // Changed this line
                                        onSelected: (String? selected) {
                                          if (selected != null) {
                                            if (selected !=
                                                "Corporate Customer") {
                                              log.toggleCreditCustomer(false);
                                            }
                                            databaseProvider
                                                .updateCustomerType(selected);
                                          }
                                        },
                                      );
                                    }),
                                    Consumer<CustomerCareWebMainProvider>(
                                        builder: (context, pro, child) {
                                      print(pro.selectedCustomerType);
                                      print("pro.selectedCustomerType");

                                      return isCorporate
                                          ? Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                const SizedBox(height: 30),
                                                Container(
                                                  height: 50,
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 16),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      const Text(
                                                        "Credit Customer",
                                                        style: TextStyle(
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      ),
                                                      Switch(
                                                        value: pro
                                                            .isCreditCustomer,
                                                        onChanged: (v) => pro
                                                            .toggleCreditCustomer(
                                                                v),
                                                        activeColor:
                                                            Color(0xFF3F9DD1),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                const SizedBox(height: 14),
                                                buildFormField(
                                                  controller:
                                                      pro.designationController,
                                                  label: "Designation",
                                                  hint: "Enter designation",
                                                  focusNode: _customerFormData
                                                      .designationFocus,
                                                  nextFocus: pro
                                                          .isCreditCustomer
                                                      ? _customerFormData
                                                          .creditLimitFocus
                                                      : _customerFormData
                                                          .numberofDispenserFocus,
                                                  isRequired: true,
                                                ),
                                                const SizedBox(height: 14),
                                                buildFormField(
                                                  controller:
                                                      pro.trnNumberController,
                                                  label: "TRN Number",
                                                  hint: "Enter TRN number",
                                                  focusNode: FocusNode(),
                                                  isRequired: false,
                                                  keyboardType:
                                                      TextInputType.text,
                                                ),
                                                if (pro.isCreditCustomer) ...[
                                                  const SizedBox(height: 14),
                                                  buildFormField(
                                                    controller: pro
                                                        .creditLimitController,
                                                    label: "Credit Limit",
                                                    hint: "Enter credit limit",
                                                    focusNode: _customerFormData
                                                        .creditLimitFocus,
                                                    isRequired: true,
                                                    keyboardType:
                                                        TextInputType.number,
                                                    isNumeric: true,
                                                  ),
                                                  const SizedBox(height: 14),
                                                  buildDropdown(
                                                    label: 'Payment Mode',
                                                    options:
                                                        pro.paymentModeOptions,
                                                    value: pro
                                                            .selectedPaymentMode ??
                                                        pro.paymentModeOptions
                                                            .first,
                                                    onChanged: (v) {
                                                      if (v != null)
                                                        pro.setPaymentMode(v);
                                                    },
                                                    isRequired: true,
                                                  ),
                                                  buildDropdown(
                                                    label: 'Payment Term',
                                                    options:
                                                        pro.paymentTermOptions,
                                                    value: pro
                                                            .selectedPaymentTerm ??
                                                        pro.paymentTermOptions
                                                            .first,
                                                    onChanged: (v) {
                                                      if (v != null)
                                                        pro.setPaymentTerm(v);
                                                    },
                                                    isRequired: true,
                                                  ),
                                                ],
                                              ],
                                            )
                                          : const SizedBox();
                                    })
                                  ],
                                ),
                                SizedBox(
                                  height: log.selectedCustomerType == "Watchman"
                                      ? 12
                                      : 0,
                                ),
                                Consumer<CustomerCareWebMainProvider>(
                                    builder: (context, log, child) {
                                  return log.selectedCustomerType == "Watchman"
                                      ? buildFormField(
                                          controller: log.customerfocController,
                                          label: "Enter FOC",
                                          hint: "Enter FOC",
                                          focusNode: _customerFormData
                                              .customerfocFocus,
                                          nextFocus: _customerFormData.focFocus,
                                          isRequired: true,
                                          keyboardType: TextInputType.number)
                                      : const SizedBox();
                                }),
                                const SizedBox(height: 16),
                                // Bachelor and Pet Bottle Customer - Single Row with Checkboxes
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    // Bachelor
                                    Expanded(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Checkbox(
                                            value: _isBachelor,
                                            onChanged: (value) {
                                              setState(() {
                                                _isBachelor = value ?? false;
                                                context
                                                    .read<
                                                        CustomerCareWebMainProvider>()
                                                    .toggleBachelor(
                                                        value ?? false);
                                              });
                                            },
                                            activeColor:
                                                const Color(0xFF3F9DD1),
                                          ),
                                          const SizedBox(width: 4),
                                          const Text(
                                            "Bachelor",
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Pet Bottle Customer
                                    Expanded(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Checkbox(
                                            value: _isPetBottleCustomer,
                                            onChanged: (value) {
                                              setState(() {
                                                _isPetBottleCustomer =
                                                    value ?? false;
                                                context
                                                    .read<
                                                        CustomerCareWebMainProvider>()
                                                    .togglePetBottleCustomer(
                                                        value ?? false);
                                              });
                                            },
                                            activeColor:
                                                const Color(0xFF3F9DD1),
                                          ),
                                          const SizedBox(width: 4),
                                          const Text(
                                            "Pet Bottle",
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),

                                // Including/Excluding Customer (VAT Type)
                                // Consumer<CustomerCareWebMainProvider>(
                                //   builder: (context, carePro, child) {
                                //     return Row(
                                //       mainAxisAlignment:
                                //           MainAxisAlignment.center,
                                //       children: [
                                //         Expanded(
                                //           child: InkWell(
                                //             onTap: () {
                                //               carePro!.setCustomerVatType(
                                //                   'INCLUDING');
                                //             },
                                //             child: Container(
                                //               padding:
                                //                   const EdgeInsets.symmetric(
                                //                       horizontal: 8,
                                //                       vertical: 8),
                                //               decoration: BoxDecoration(
                                //                 borderRadius:
                                //                     BorderRadius.circular(17),
                                //                 color: Colors.white,
                                //                 border: Border.all(
                                //                   color: carePro!
                                //                               .customerVatType ==
                                //                           'INCLUDING'
                                //                       ? const Color(0xFF3F9DD1)
                                //                       : Colors.grey
                                //                           .withOpacity(0.3),
                                //                   width:
                                //                       carePro!.customerVatType ==
                                //                               'INCLUDING'
                                //                           ? 2
                                //                           : 1,
                                //                 ),
                                //               ),
                                //               child: Row(
                                //                 mainAxisAlignment:
                                //                     MainAxisAlignment.center,
                                //                 children: [
                                //                   Radio<String>(
                                //                     value: 'INCLUDING',
                                //                     groupValue: carePro!
                                //                         .customerVatType,
                                //                     onChanged: (String? value) {
                                //                       if (value != null) {
                                //                         carePro!
                                //                             .setCustomerVatType(
                                //                                 value);
                                //                       }
                                //                     },
                                //                     activeColor:
                                //                         const Color(0xFF3F9DD1),
                                //                     materialTapTargetSize:
                                //                         MaterialTapTargetSize
                                //                             .shrinkWrap,
                                //                     visualDensity:
                                //                         VisualDensity.compact,
                                //                   ),
                                //                   const Text(
                                //                     'Including',
                                //                     style: TextStyle(
                                //                       fontSize: 12,
                                //                       fontWeight:
                                //                           FontWeight.w500,
                                //                     ),
                                //                   ),
                                //                 ],
                                //               ),
                                //             ),
                                //           ),
                                //         ),
                                //         const SizedBox(width: 12),
                                //         Expanded(
                                //           child: InkWell(
                                //             onTap: () {
                                //               carePro!.setCustomerVatType(
                                //                   'EXCLUDING');
                                //             },
                                //             child: Container(
                                //               padding:
                                //                   const EdgeInsets.symmetric(
                                //                       horizontal: 8,
                                //                       vertical: 8),
                                //               decoration: BoxDecoration(
                                //                 borderRadius:
                                //                     BorderRadius.circular(17),
                                //                 color: Colors.white,
                                //                 border: Border.all(
                                //                   color: carePro!
                                //                               .customerVatType ==
                                //                           'EXCLUDING'
                                //                       ? const Color(0xFF3F9DD1)
                                //                       : Colors.grey
                                //                           .withOpacity(0.3),
                                //                   width:
                                //                       carePro!.customerVatType ==
                                //                               'EXCLUDING'
                                //                           ? 2
                                //                           : 1,
                                //                 ),
                                //               ),
                                //               child: Row(
                                //                 mainAxisAlignment:
                                //                     MainAxisAlignment.center,
                                //                 children: [
                                //                   Radio<String>(
                                //                     value: 'EXCLUDING',
                                //                     groupValue: carePro!
                                //                         .customerVatType,
                                //                     onChanged: (String? value) {
                                //                       if (value != null) {
                                //                         carePro!
                                //                             .setCustomerVatType(
                                //                                 value);
                                //                       }
                                //                     },
                                //                     activeColor:
                                //                         const Color(0xFF3F9DD1),
                                //                     materialTapTargetSize:
                                //                         MaterialTapTargetSize
                                //                             .shrinkWrap,
                                //                     visualDensity:
                                //                         VisualDensity.compact,
                                //                   ),
                                //                   const Text(
                                //                     'Excluding',
                                //                     style: TextStyle(
                                //                       fontSize: 12,
                                //                       fontWeight:
                                //                           FontWeight.w500,
                                //                     ),
                                //                   ),
                                //                 ],
                                //               ),
                                //             ),
                                //           ),
                                //         ),
                                //       ],
                                //     );
                                //   },
                                // ),

                                // Pet Bottle Product Selection - Only show when Pet Bottle Customer is enabled
                                Consumer<CustomerCareWebMainProvider>(
                                  builder: (context, pro, child) {
                                    if (!pro.isPetBottleCustomer) {
                                      return const SizedBox.shrink();
                                    }

                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          "Select Products",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black,
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        // Add Product Button
                                        InkWell(
                                          onTap: () {
                                            showDialog(
                                              context: context,
                                              barrierDismissible: false,
                                              builder: (BuildContext context) {
                                                return Dialog(
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20.0),
                                                  ),
                                                  child: Container(
                                                    width: width * 0.6,
                                                    constraints: BoxConstraints(
                                                      maxHeight: height * 0.7,
                                                    ),
                                                    child:
                                                        _buildPetBottleProductSelectionDialog(
                                                            pro),
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                              vertical: 10,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF3F9DD1),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                const Icon(
                                                  Icons.add,
                                                  color: Colors.white,
                                                  size: 20,
                                                ),
                                                const SizedBox(width: 8),
                                                const Text(
                                                  "Add Product",
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        // Selected Products Display
                                        Consumer<SalesExecutiveProvider>(
                                          builder:
                                              (context, salesProvider, child) {
                                            final selectedProducts =
                                                salesProvider.petBottleList
                                                    .where((e) =>
                                                        e.isSelected &&
                                                        e.salesCount > 0)
                                                    .toList();

                                            if (selectedProducts.isEmpty) {
                                              return Container(
                                                padding:
                                                    const EdgeInsets.all(16),
                                                decoration: BoxDecoration(
                                                  color: Colors.grey[100],
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: const Center(
                                                  child: Text(
                                                    "No products selected yet",
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            return ListView.builder(
                                              shrinkWrap: true,
                                              physics:
                                                  const NeverScrollableScrollPhysics(),
                                              itemCount:
                                                  selectedProducts.length,
                                              itemBuilder: (context, index) {
                                                final product =
                                                    selectedProducts[index];
                                                return Container(
                                                  margin: const EdgeInsets.only(
                                                      bottom: 12),
                                                  padding:
                                                      const EdgeInsets.all(12),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                    border: Border.all(
                                                      color: const Color(
                                                          0xFF3F9DD1),
                                                      width: 1,
                                                    ),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Colors.grey
                                                            .withOpacity(0.1),
                                                        spreadRadius: 1,
                                                        blurRadius: 3,
                                                        offset:
                                                            const Offset(0, 1),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      // Product Name and Price
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Expanded(
                                                            child: Text(
                                                              product
                                                                  .productName,
                                                              style:
                                                                  const TextStyle(
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                color: Colors
                                                                    .black,
                                                              ),
                                                            ),
                                                          ),
                                                          Text(
                                                            "${product.price.toStringAsFixed(2)} AED",
                                                            style:
                                                                const TextStyle(
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              color: Color(
                                                                  0xFF3F9DD1),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(
                                                          height: 12),
                                                      // Quantity and FOC
                                                      Row(
                                                        children: [
                                                          // Quantity
                                                          Expanded(
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                const Text(
                                                                  "Quantity",
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        12,
                                                                    color: Colors
                                                                        .grey,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                    height: 4),
                                                                TextFormField(
                                                                  controller:
                                                                      product
                                                                          .salesCountController,
                                                                  keyboardType:
                                                                      TextInputType
                                                                          .number,
                                                                  inputFormatters: [
                                                                    FilteringTextInputFormatter
                                                                        .digitsOnly,
                                                                  ],
                                                                  decoration:
                                                                      InputDecoration(
                                                                    hintText:
                                                                        "Enter quantity",
                                                                    contentPadding:
                                                                        const EdgeInsets
                                                                            .symmetric(
                                                                      horizontal:
                                                                          12,
                                                                      vertical:
                                                                          8,
                                                                    ),
                                                                    border:
                                                                        OutlineInputBorder(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8),
                                                                      borderSide:
                                                                          const BorderSide(
                                                                        color: Color(
                                                                            0xFF3F9DD1),
                                                                      ),
                                                                    ),
                                                                    focusedBorder:
                                                                        OutlineInputBorder(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8),
                                                                      borderSide:
                                                                          const BorderSide(
                                                                        color: Color(
                                                                            0xFF3F9DD1),
                                                                        width:
                                                                            2,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  onChanged:
                                                                      (value) {
                                                                    final qty =
                                                                        int.tryParse(value) ??
                                                                            0;
                                                                    product.salesCount =
                                                                        qty;
                                                                    salesProvider
                                                                        .notifyListeners();
                                                                  },
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                              width: 12),
                                                          // FOC Count
                                                          Expanded(
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                const Text(
                                                                  "FOC Count",
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        12,
                                                                    color: Colors
                                                                        .grey,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                    height: 4),
                                                                TextFormField(
                                                                  controller:
                                                                      product
                                                                          .focController,
                                                                  keyboardType:
                                                                      TextInputType
                                                                          .number,
                                                                  inputFormatters: [
                                                                    FilteringTextInputFormatter
                                                                        .digitsOnly,
                                                                  ],
                                                                  decoration:
                                                                      InputDecoration(
                                                                    hintText:
                                                                        "Enter FOC",
                                                                    contentPadding:
                                                                        const EdgeInsets
                                                                            .symmetric(
                                                                      horizontal:
                                                                          12,
                                                                      vertical:
                                                                          8,
                                                                    ),
                                                                    border:
                                                                        OutlineInputBorder(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8),
                                                                      borderSide:
                                                                          const BorderSide(
                                                                        color: Color(
                                                                            0xFF3F9DD1),
                                                                      ),
                                                                    ),
                                                                    focusedBorder:
                                                                        OutlineInputBorder(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8),
                                                                      borderSide:
                                                                          const BorderSide(
                                                                        color: Color(
                                                                            0xFF3F9DD1),
                                                                        width:
                                                                            2,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  onChanged:
                                                                      (value) {
                                                                    final foc =
                                                                        int.tryParse(value) ??
                                                                            0;
                                                                    product.focCount =
                                                                        foc;
                                                                    salesProvider
                                                                        .notifyListeners();
                                                                  },
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                              width: 12),
                                                          // Remove Button
                                                          IconButton(
                                                            icon: const Icon(
                                                              Icons
                                                                  .delete_outline,
                                                              color: Colors.red,
                                                            ),
                                                            onPressed: () {
                                                              salesProvider
                                                                  .unselectPetBottles(
                                                                      product
                                                                          .productName);
                                                              salesProvider
                                                                  .notifyListeners();
                                                            },
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                        ),
                                      ],
                                    );
                                  },
                                ),

                                Consumer<CustomerCareWebMainProvider>(
                                  builder: (context, log, child) {
                                    return buildFormField(
                                      controller:
                                          log.enquiryCustomerFOCBottleCt,
                                      label: "FOC Bottles",
                                      hint: "Enter FOC bottles count",
                                      focusNode: FocusNode(),
                                      isRequired: false,
                                      keyboardType: TextInputType.number,
                                      isNumeric: true,
                                    );
                                  },
                                ),
                                const SizedBox(height: 16),
                                // Staff Phone for Corporate/Shop
                                Consumer<CustomerCareWebMainProvider>(
                                  builder: (context, log, child) {
                                    return buildFormField(
                                      controller:
                                          log.enquiryCustomerStaffPhoneCt,
                                      label: "Staff Phone",
                                      hint: "Enter staff phone number",
                                      focusNode: FocusNode(),
                                      isRequired: false,
                                      keyboardType: TextInputType.phone,
                                      isNumeric: true,
                                    );
                                  },
                                ),
                                const SizedBox(height: 16),
                                // Current Supplier
                                Consumer<CustomerCareWebMainProvider>(
                                  builder: (context, log, child) {
                                    return buildFormField(
                                      controller: log.currentSupplierController,
                                      label: "Current Supplier",
                                      hint: "Select Current Supplier",
                                      focusNode: FocusNode(),
                                      isRequired: false,
                                      readOnly: true,
                                      onTap: () {
                                        showCurrentSupplierBottomSheetForCC(context, log);
                                      },
                                    );
                                  },
                                ),

                                sizedBoxHT10,

                                // buildFormField(
                                //   controller: log.mobileNumberController,
                                //   // _customerFormData.mobileNumberController,
                                //   label: "Mobile Number",
                                //   hint: "Enter mobile number",
                                //   focusNode: _customerFormData.mobileNumberFocus,
                                //   nextFocus:
                                //       _customerFormData.whatsappNumberFocus,
                                //   keyboardType: TextInputType.phone,
                                //   maxLength: 10,
                                //   isRequired: true,
                                // ),
                                //  MobileNumberForm(onNumbersChanged: (number) {
                                // log.updateMobileNumbers(number);
                                //  },),
                                ///

                                // MobileNumberForm(
                                //   onNumbersChanged: (numbers, whatsappIndexes) {
                                //     log.updateMobileNumbers(numbers, whatsappIndexes);
                                //   },
                                // ),
                                // if (log.whatsappNumbers.isNotEmpty)
                                //   Column(
                                //     crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //       const SizedBox(height: 12),
                                //       Text(
                                //         'Selected WhatsApp Numbers',
                                //         style: TextStyle(
                                //           fontSize: 12,
                                //           fontWeight: FontWeight.w500,
                                //           color: Color(0xFF545454),
                                //         ),
                                //       ),
                                //       const SizedBox(height: 4),
                                //       ListView.builder(
                                //         shrinkWrap: true,
                                //         physics: NeverScrollableScrollPhysics(),
                                //         itemCount: log.whatsappNumbers.length,
                                //         itemBuilder: (context, index) {
                                //           return Container(
                                //             margin: EdgeInsets.only(bottom: 8),
                                //             padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                //             decoration: BoxDecoration(
                                //               color: Colors.green.withOpacity(0.1),
                                //               borderRadius: BorderRadius.circular(10),
                                //               border: Border.all(color: Colors.green.shade300),
                                //             ),
                                //             child: Row(
                                //               children: [
                                //                 Icon(Icons.call, color: Colors.green),
                                //                 SizedBox(width: 8),
                                //                 Expanded(child: Text(log.whatsappNumbers[index])),
                                //               ],
                                //             ),
                                //           );
                                //         },
                                //       ),
                                //     ],
                                //   ),

                                // MobileNumberForm(
                                //   onNumbersChanged: (mobileNumbers, whatsappNumbers) {
                                //     log.updateMobileNumbers(mobileNumbers, whatsappNumbers);
                                //   },
                                // ),

// Display the WhatsApp numbers from the view model
//                               if (log.whatsappNumbers.isNotEmpty)
//                                 Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     const SizedBox(height: 12),
//                                     const Text(
//                                       'Selected WhatsApp Numbers',
//                                       style: TextStyle(
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.w500,
//                                         color: Color(0xFF545454),
//                                       ),
//                                     ),
//                                     const SizedBox(height: 4),
//                                     ListView.builder(
//                                       shrinkWrap: true,
//                                       physics: const NeverScrollableScrollPhysics(),
//                                       itemCount: log.whatsappNumbers.length,
//                                       itemBuilder: (context, index) {
//                                         return Container(
//                                           margin: const EdgeInsets.only(bottom: 8),
//                                           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//                                           decoration: BoxDecoration(
//                                             color: Colors.green.withOpacity(0.1),
//                                             borderRadius: BorderRadius.circular(10),
//                                             border: Border.all(color: Colors.green.shade300),
//                                           ),
//                                           child: Text(log.whatsappNumbers[index]),
//                                         );
//                                       },
//                                     ),
//                                   ],
//                                 ),

                                // Secondary WhatsApp input field (for manual entry if needed)
                                ///dont delete
                                // buildFormField(
                                //   controller: log.whatsAppNumberController,
                                //   label: "WhatsApp Number",
                                //   hint: "Enter WhatsApp number",
                                //   focusNode:
                                //       _customerFormData.whatsappNumberFocus,
                                //   nextFocus: _customerFormData.emailFocus,
                                //   keyboardType: TextInputType.phone,
                                //   maxLength: 10,
                                // ),
                                Consumer<CustomerCareWebMainProvider>(
                                    builder: (context345, tabProvider, child) {
                                  return log.isCreditCustomer
                                      ? SizedBox.shrink()
                                      : buildFormField(
                                          controller:
                                              log.noOfDispenserController,
                                          // _customerFormData  .numberOfDispenseController,
                                          label: "DSR Bottle",
                                          hint: "Enter number of bottles",
                                          focusNode: _customerFormData
                                              .numberofDispenserFocus,
                                          nextFocus:
                                              _customerFormData.remarkFocus,
                                          keyboardType: TextInputType.number,
                                          isNumeric: true,
                                          isRequired: true);
                                }),
                                log.isCreditCustomer
                                    ? SizedBox.shrink()
                                    : sizedBoxHT15,
                                log.isCreditCustomer
                                    ? SizedBox.shrink()
                                    : Row(
                                        children: [
                                          Expanded(
                                            child: buildFormField(
                                              isRequired: true,
                                              controller: log.floorController,
                                              // _customerFormData.floorController,
                                              label: "Floor Number",
                                              hint: "Floor",
                                              // isRequired: true,
                                              focusNode:
                                                  _customerFormData.floorFocus,
                                              nextFocus: _customerFormData
                                                  .roomNumberFocus,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Consumer<
                                                    CustomerCareWebMainProvider>(
                                                builder: (context, pro, child) {
                                              return buildFormField(
                                                isRequired: true,
                                                controller: log.roomController,
                                                // _customerFormData.roomNumberController,
                                                label: "Room Number",
                                                hint: "Room",
                                                // isRequired: true,
                                                focusNode: _customerFormData
                                                    .roomNumberFocus,
                                                nextFocus: pro.selectedIndex ==
                                                        0
                                                    ? _customerFormData
                                                        .currentSupplierFocus
                                                    : _customerFormData
                                                        .weeklyConsumptionFocus,
                                              );
                                            }),
                                          ),
                                        ],
                                      ),
                                buildFormField(
                                    controller: log.emailController,
                                    // controller: _customerFormData.emailController,
                                    label: "Email",
                                    hint: "Enter email",
                                    focusNode: _customerFormData.emailFocus,
                                    nextFocus: _customerFormData.routeFocus,
                                    keyboardType: TextInputType.emailAddress,
                                    isRequired: false),
                                const SizedBox(height: 16),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          //middle column
                          Expanded(
                            child: Consumer<CustomerCareWebMainProvider>(
                                builder: (context, pro, child) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  MobileNumberForm(
                                    onNumbersChanged: (List<String>
                                            mobileNumbers,
                                        Set<int> whatsappIndexes,
                                        [List<String> manualWhatsappNumbers =
                                            const []]) {
                                      print(
                                          "kkkkkkkkkkkkkkkkkk mobileNumbers=$mobileNumbers  whatsappIndexes=$whatsappIndexes");
                                      final log = Provider.of<
                                              CustomerCareWebMainProvider>(
                                          context,
                                          listen: false);
                                      log.updateMobileNumbers(
                                          mobileNumbers,
                                          whatsappIndexes,
                                          manualWhatsappNumbers);
                                    },
                                  ),
                                  Consumer<MobileNumberProvider>(
                                    builder: (context, value, child) {
                                      // If all mobile flags are false and list is not empty, return empty space
                                      if (!value.mobilenumer1 &&
                                          !value.mobilenumer2 &&
                                          !value.mobilenumer3 &&
                                          value.mobileNumbers.isNotEmpty) {
                                        return const SizedBox();
                                      }
                                      if (value.mobilenumer1 &&
                                          !value.mobilenumer2) {
                                        return const SizedBox(
                                          height: 30,
                                        );
                                      }

                                      // Show WhatsApp field if 1 and 2 are true and 3 is false
                                      if (value.mobilenumer1 &&
                                          value.mobilenumer2 &&
                                          !value.mobilenumer3) {
                                        return Column(
                                          children: [
                                            sizedBoxHT30,
                                            buildFormField(
                                                maxLength: 13,
                                                isNumeric: true,
                                                controller: log
                                                    .whatsAppNumberController,
                                                label: 'WhatsApp Number',
                                                hint: 'Enter WhatsApp number',
                                                focusNode: _customerFormData
                                                    .whatsappNumberFocus,
                                                isRequired: true,
                                                onChanged: (number) => value
                                                    .setManualWhatsApp(number)),
                                            sizedBoxHT35,
                                          ],
                                        );
                                      }

                                      // Show mobile number 3 if mobilenumer3 is true
                                      if (value.mobilenumer3) {
                                        return Column(
                                          children: [
                                            sizedBoxHT32,
                                            mobileNumber(
                                              // number: "1234567891",
                                              number: value.mobileNumbers[2],
                                              lable: "Mobile Number 3",
                                              index: '2',
                                            ),
                                          ],
                                        );
                                      }

                                      return const SizedBox(); // Fallback
                                    },
                                  ),

                                  // Consumer<MobileNumberProvider>(
                                  //   builder: (context, provider, _) {
                                  //     return provider.mobilenumer2
                                  //         ? const mobileNumber(
                                  //             number: "1234567891",
                                  //             lable: "Mobile Number 2",
                                  //           )
                                  //         : const SizedBox();
                                  //   },
                                  // ),
                                  // Consumer<MobileNumberProvider>(
                                  //   builder: (context, value, child) {
                                  //     if (value.mobilenumer1 &&
                                  //         value.mobilenumer2 &&
                                  //         !value.mobilenumer3) {
                                  //       return buildFormField(
                                  //         controller: log.whatsAppNumberController,
                                  //         label: 'WhatsApp Number',
                                  //         hint: 'Enter WhatsApp number',
                                  //         focusNode:
                                  //             _customerFormData.whatsappNumberFocus,
                                  //         isRequired: true,
                                  //       );
                                  //     } else {
                                  //       return sizedBoxHT10; // Just a placeholder when condition is not met
                                  //     }
                                  //   },
                                  // ),

                                  const Row(
                                    children: [
                                      Text(
                                        "Route ",
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFF545454),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  Consumer<CustomerCareWebMainProvider>(
                                      builder: (context, routeValue, child) {
                                    return routeValue.routesLoading
                                        ? const CircularProgressIndicator()
                                        : KeyboardAutocompleteTextFieldNewForRoute(
                                            hint: 'Select Route',
                                            enabled: true,
                                            nextFocusNode:
                                                _customerFormData.locationFocus,
                                            options: routeValue
                                                .availableRoutes, // Use provider's availableRoutes
                                            controller:
                                                routeValue.routeController,
                                            focusNode:
                                                _customerFormData.routeFocus,
                                            onOptionSelected:
                                                (RouteModel selection) async {
                                              routeValue.setRoute(
                                                  selection.routeNo,
                                                  selection.routeId);
                                              routeValue.setRouteSelection(
                                                  selection.routeNo);
                                              await routeValue
                                                  .getLocationByRoutesCC(
                                                      context,
                                                      selection.routeNo);

                                              // try {
                                              //
                                              //   // await routeValue.getRoutesByRegionCCForRoute(context, selection.routeName);
                                              //
                                              // } catch (e) {
                                              //   print("Error fetching locations: $e");
                                              // }
                                            },
                                          );
                                  }),

                                  const SizedBox(
                                    height: 14,
                                  ),
                                  // Consumer<CustomerCareWebMainProvider>(
                                  //     builder: (context, nValue, child) {
                                  //       final selectedBuildingNAme =
                                  //           nValue.buildingName;
                                  //       return FutureBuilder<List<BuildingModel>>(
                                  //           future: nValue.getBuldingNameByLocationCCForNew(_selectedRegion,
                                  //           nValue.routeNo,
                                  //                selectedBuildingNAme),
                                  //           builder: (context, snapshot) {
                                  //             print(
                                  //                 "buildingname dropdown - Data available: ${snapshot.hasData}, Data: ${snapshot.data}");
                                  //             List<BuildingModel> availablenames = [];
                                  //             // When data is available, use it
                                  //             if (snapshot.hasData &&
                                  //                 snapshot.data != null) {
                                  //               availablenames = snapshot.data!;
                                  //             }
                                  //             print(
                                  //                 "Locations for dropdown: $availablenames");
                                  //             return Column(
                                  //               crossAxisAlignment:
                                  //               CrossAxisAlignment.start,
                                  //               children: [
                                  //                 const Text(
                                  //                   'Building Name',
                                  //                   style: TextStyle(
                                  //                     color: grey5454,
                                  //                     fontSize: 12,
                                  //                   ),
                                  //                 ),
                                  //                 const SizedBox(height: 5),
                                  //                 Consumer<CustomerCareWebMainProvider>(
                                  //                   builder: (context, nValue, child) {
                                  //                     bool isLocationSelected = nValue.locationController.text.isNotEmpty;
                                  //
                                  //                     return KeyboardAutocompleteTextFieldNewForBuildingLocation(
                                  //                       hint: 'Select Building Name',
                                  //                       nextFocusNode: _customerFormData.buildingNumberFocus,
                                  //                       options: availablenames,
                                  //                       controller: nValue.buildingNameController,
                                  //                       focusNode: _customerFormData.buildingNameFocus,
                                  //                       onTap: () {
                                  //                         if (!isLocationSelected) {
                                  //                           // Show SnackBar and prevent interaction if no location is selected
                                  //                           ScaffoldMessenger.of(context).showSnackBar(
                                  //                             const SnackBar(
                                  //                               backgroundColor: Colors.red,
                                  //                               content: Text('Please select a location first.'),
                                  //                               duration: Duration(seconds: 2),
                                  //                             ),
                                  //                           );
                                  //                           // Prevent the field from gaining focus
                                  //                           _customerFormData.buildingNameFocus.unfocus();
                                  //                           return;
                                  //                         }
                                  //                         // Allow interaction if a location is selected
                                  //                         _customerFormData.buildingNameFocus.requestFocus();
                                  //                       },
                                  //                       onOptionSelected: ( selection) {
                                  //                         if (!isLocationSelected) {
                                  //                           // Prevent selection if no location is selected
                                  //                           ScaffoldMessenger.of(context).showSnackBar(
                                  //                             const SnackBar(
                                  //                               backgroundColor: Colors.red,
                                  //                               content: Text('Please select a location first.'),
                                  //                               duration: Duration(seconds: 2),
                                  //                             ),
                                  //                           );
                                  //                           return;
                                  //                         }
                                  //
                                  //                         // Proceed with the selection logic if a location is selected
                                  //                         nValue.setBuildingNAme(selection);
                                  //                         nValue.setBuildingNameSelection(selection.buildingName);
                                  //                         // Set the building ID when a name is selected
                                  //                         String buildingId = nValue.buildingIdMap[selection] ?? "";
                                  //                         nValue.setBuildingId(buildingId);
                                  //                         print("Selected buildingname-----: $selection");
                                  //                         print("Selected building ID: $buildingId");
                                  //                       },
                                  //                     );
                                  //                   },
                                  //                 ),
                                  //               ],
                                  //             );
                                  //           });
                                  //     }),
                                  const Row(
                                    children: [
                                      Text(
                                        "Building Name",
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFF545454),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  Consumer<CustomerCareWebMainProvider>(
                                    builder: (context, nValue, child) {
                                      bool isLocationSelected = nValue
                                          .locationController.text.isNotEmpty;

                                      // Debug: Print state to help diagnose the issue
                                      print('🔍 Building Name Field State:');
                                      print(
                                          '   - Location selected: $isLocationSelected');
                                      print(
                                          '   - Buildings list length: ${nValue.buildingsList.length}');
                                      print(
                                          '   - Field enabled: $isLocationSelected');

                                      return KeyboardAutocompleteTextFieldNewForBuildingLocation(
                                        hint: nValue.buildingsList.isEmpty &&
                                                isLocationSelected
                                            ? 'Type Building Name (no buildings found)'
                                            : 'Select or type Building Name',
                                        nextFocusNode: _customerFormData
                                            .buildingNumberFocus,
                                        options: nValue.buildingsList,
                                        controller:
                                            nValue.buildingNameController,
                                        focusNode:
                                            _customerFormData.buildingNameFocus,
                                        enabled:
                                            true, // Enable when location is selected, even if no buildings listed
                                        onTap: () {
                                          // if (!isLocationSelected) {
                                          //   // Show SnackBar if no location is selected
                                          //   ScaffoldMessenger.of(context)
                                          //       .showSnackBar(
                                          //     const SnackBar(
                                          //       backgroundColor: Colors.red,
                                          //       content: Text(
                                          //           'Please select a location first.'),
                                          //       duration: Duration(seconds: 2),
                                          //     ),
                                          //   );
                                          //   return; // Prevent further action
                                          // }
                                          // // Allow typing even if no buildings are listed
                                          // The widget will handle the dropdown display
                                          print(
                                              '✅ Building name field tapped - should allow typing');
                                        },
                                        onOptionSelected:
                                            (BuildingModel selection) async {
                                          // if (!isLocationSelected) {
                                          //   // Prevent selection if no location is selected
                                          //   ScaffoldMessenger.of(context)
                                          //       .showSnackBar(
                                          //     const SnackBar(
                                          //       backgroundColor: Colors.red,
                                          //       content: Text(
                                          //           'Please select a location first.'),
                                          //       duration: Duration(seconds: 2),
                                          //     ),
                                          //   );
                                          //   return;
                                          // }

                                          // Proceed with the selection logic
                                          nValue.setBuildingNAme(selection);
                                          nValue.setBuildingNameSelection(
                                              selection.buildingName);
                                          nValue
                                              .setSectionNo(selection.section);
                                          nValue.setBuildingRoute(
                                              selection.buildingRoute);
                                          nValue.setRouteByRouteNumber(
                                              selection.buildingRoute,
                                              selection.regionId);
                                          await nValue.getLocationByRoutesCC(
                                              context, selection.buildingRoute);
                                          // Use buildingId directly from BuildingModel, fallback to map lookup by name
                                          String buildingId = selection
                                                  .buildingId.isNotEmpty
                                              ? selection.buildingId
                                              : (nValue.buildingIdMap[
                                                      selection.buildingName] ??
                                                  "");
                                          nValue.setBuildingId(buildingId);
                                        },
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 14),
                                  // Consumer<MapProvider>(
                                  //     builder: (context12, mapPro, child) {
                                  //   return buildFormField(
                                  //     controller: log.customerBuildingLocation,
                                  //     // controller: _customerFormData
                                  //     //     .buildingLocationController,
                                  //     label: "Building Location",
                                  //     hint: "Enter Building Location",
                                  //     focusNode: _customerFormData
                                  //         .buildingLocationFocus,
                                  //     nextFocus:
                                  //         _customerFormData.streetNameFocus,
                                  //     isRequired: false,
                                  //     onTap: () async {
                                  //       await mapPro.clearMapControllers();
                                  //       callNext(
                                  //         DetailedMapWebScreen(
                                  //           onLocationPicked: (LatLng location,
                                  //               String address) {
                                  //             // Optionally, you can update your UI or state here with the picked location
                                  //             log.customerBuildingLocation
                                  //                     .text =
                                  //                 mapPro.selectedLocation !=
                                  //                         null
                                  //                     ? ' ${mapPro.address}'
                                  //                     : 'No location selected';
                                  //             FocusScope.of(context)
                                  //                 .requestFocus(
                                  //                     _customerFormData
                                  //                         .streetNameFocus);
                                  //           },
                                  //         ),
                                  //         context,
                                  //       );
                                  //     },
                                  //     readOnly: true,
                                  //   );
                                  // }),
                                  Consumer<MapProvider>(
                                    builder: (context12, mapPro, child) {
                                      return buildFormField(
                                        controller: log.customerBuildingLocation,
                                        label: "Building Location",
                                        hint: "Enter Building Location",
                                        focusNode: _customerFormData.buildingLocationFocus,
                                        nextFocus: _customerFormData.streetNameFocus,
                                        readOnly: false,

                                        prefixIcon: IconButton(
                                          icon: const Icon(
                                            Icons.location_on,
                                            color: Colors.red,
                                          ),

                                          onPressed: () async {
                                            await mapPro.clearMapControllers();

                                            callNext(
                                              DetailedMapWebScreen(
                                                onLocationPicked: (LatLng location, String address) {
                                                  log.customerBuildingLocation.text = address;
                                                },
                                              ),
                                              context,
                                            );
                                          },
                                        ),
                                      );
                                    },
                                  ),
                                  const SizedBox(
                                    height: 17,
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Consumer<
                                            CustomerCareWebMainProvider>(
                                          builder: (context, pro, child) {
                                            // Ensure controller is initialized
                                            if (log.weeklyConsumptionController ==
                                                null) {
                                              log.weeklyConsumptionController =
                                                  TextEditingController();
                                            }
                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                  bottom: 12),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  const Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 4, bottom: 4),
                                                    child: Row(
                                                      children: [
                                                        Text(
                                                          'Previous Weekly Consumption',
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            color: Color(
                                                                0xFF545454),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                    ),
                                                    child: TextFormField(
                                                      controller: log
                                                          .weeklyConsumptionController,
                                                      focusNode: _customerFormData
                                                          .weeklyConsumptionFocus,
                                                      keyboardType:
                                                          TextInputType.number,
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter
                                                            .digitsOnly
                                                      ],
                                                      enabled: true,
                                                      decoration:
                                                          InputDecoration(
                                                        hintText:
                                                            'Enter amount',
                                                        hintStyle: TextStyle(
                                                          fontSize: 13,
                                                          color:
                                                              Colors.grey[400],
                                                          fontFamily:
                                                              'Google Popins', // Update to 'Poppins' if using GoogleFonts.poppins
                                                        ),
                                                        contentPadding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 16,
                                                                vertical: 14),
                                                        border:
                                                            InputBorder.none,
                                                      ),
                                                      onChanged:
                                                          (String value) {
                                                        pro.fetchBottlePriceCalculation(
                                                            value);
                                                      },
                                                      validator: (value) {
                                                        // Previous Weekly Consumption is now optional
                                                        if (value == null ||
                                                            value.isEmpty) {
                                                          return null; // Allow empty value
                                                        }
                                                        int? bottleCount =
                                                            int.tryParse(value);
                                                        if (bottleCount !=
                                                                null &&
                                                            bottleCount <= 0) {
                                                          return 'Please enter a valid number greater than zero';
                                                        }
                                                        return null;
                                                      },
                                                      onFieldSubmitted: (_) {
                                                        if (_customerFormData
                                                                .bottlePrizeFocus !=
                                                            null) {
                                                          FocusScope.of(context)
                                                              .requestFocus(
                                                                  _customerFormData
                                                                      .bottlePrizeFocus);
                                                        }
                                                      },
                                                      onTap: () {},
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      sizedBoxWT14,
                                      Expanded(
                                        child: Consumer<
                                            CustomerCareWebMainProvider>(
                                          builder: (context, pro, child) {
                                            // Ensure controller is initialized
                                            if (log.previousAmountController ==
                                                null) {
                                              log.previousAmountController =
                                                  TextEditingController();
                                            }
                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                  bottom: 12),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  const Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 4, bottom: 4),
                                                    child: Row(
                                                      children: [
                                                        Text(
                                                          'Current Price',
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            color: Color(
                                                                0xFF545454),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                    ),
                                                    child: TextFormField(
                                                      controller: log
                                                          .previousAmountController,
                                                      focusNode: _customerFormData
                                                          .previousPrizeFocus,
                                                      keyboardType:
                                                          TextInputType.number,
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter
                                                            .digitsOnly
                                                      ],
                                                      enabled: true,
                                                      decoration:
                                                          InputDecoration(
                                                        hintText:
                                                            'Enter amount',
                                                        hintStyle: TextStyle(
                                                          fontSize: 13,
                                                          color:
                                                              Colors.grey[400],
                                                          fontFamily:
                                                              'Google Popins', // Update to 'Poppins' if using GoogleFonts.poppins
                                                        ),
                                                        contentPadding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 16,
                                                                vertical: 14),
                                                        border:
                                                            InputBorder.none,
                                                      ),
                                                      onChanged:
                                                          (String value) {
                                                        // pro.fetchBottlePriceCalculation(
                                                        //     value);
                                                      },
                                                      validator: (value) {
                                                        // Current Price is now optional
                                                        if (value == null ||
                                                            value.isEmpty) {
                                                          return null; // Allow empty value
                                                        }
                                                        int? bottleCount =
                                                            int.tryParse(value);
                                                        if (bottleCount !=
                                                                null &&
                                                            bottleCount <= 0) {
                                                          return 'Please enter a valid number greater than zero';
                                                        }
                                                        return null;
                                                      },
                                                      onFieldSubmitted: (_) {
                                                        if (_customerFormData
                                                                .bottlePrizeFocus !=
                                                            null) {
                                                          FocusScope.of(context)
                                                              .requestFocus(
                                                                  _customerFormData
                                                                      .bottlePrizeFocus);
                                                        }
                                                      },
                                                      onTap: () {},
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      // Expanded(
                                      //   child: Padding(
                                      //     padding:
                                      //         const EdgeInsets.only(left: 20.0),
                                      //     child: Column(
                                      //       crossAxisAlignment:
                                      //           CrossAxisAlignment.start,
                                      //       children: [
                                      //         const SizedBox(height: 1),
                                      //         Consumer<CustomerCareWebMainProvider>(
                                      //           builder: (context, pro, child) {
                                      //             return Text(
                                      //               "Bottle Price ",
                                      //               style: GoogleFonts.poppins(
                                      //                 textStyle: const TextStyle(
                                      //                   color: Color(
                                      //                       0xFF545454), // grey5454
                                      //                   fontSize: 12, // font13
                                      //                   fontWeight: FontWeight
                                      //                       .w400, // wt400
                                      //                 ),
                                      //               ),
                                      //             );
                                      //           },
                                      //         ),
                                      //         sizedBoxHT8,
                                      //         Consumer<CustomerCareWebMainProvider>(
                                      //           builder: (context, pro, child) {
                                      //             return Text(
                                      //               '${pro.enquiryBottlePrice == 0 ? pro.waterPrice : pro.bottlePriceController.text.toString()} AEDfhfbhfs',
                                      //               style: GoogleFonts.poppins(
                                      //                 textStyle: const TextStyle(
                                      //                   color: Color(
                                      //                       0xFF000000), // black0000
                                      //                   fontSize: 14.5, // font13
                                      //                   fontWeight: FontWeight
                                      //                       .w400, // wt400
                                      //                 ),
                                      //               ),
                                      //             );
                                      //           },
                                      //         ),
                                      //       ],
                                      //     ),
                                      //   ),
                                      // ),
                                    ],
                                  ),
                                  isCorporate
                                      ? buildFormField(
                                          controller:
                                              pro.authorityNameController,
                                          label: "Authority Name",
                                          hint: "Enter authority name",
                                          focusNode: _customerFormData
                                              .authorityNameFocus,
                                          nextFocus: _customerFormData
                                              .authorityNumberFocus,
                                          isRequired: true,
                                        )
                                      : SizedBox.shrink(),
                                  const SizedBox(height: 14),
                                  Consumer<CustomerCareWebMainProvider>(builder:
                                      (context345, tabProvider, child) {
                                    return !log.isCreditCustomer
                                        ? SizedBox.shrink()
                                        : buildFormField(
                                            controller:
                                                log.noOfDispenserController,
                                            // _customerFormData  .numberOfDispenseController,
                                            label: "DSR Bottle",
                                            hint: "Enter number of bottles",
                                            focusNode: _customerFormData
                                                .numberofDispenserFocus,
                                            nextFocus:
                                                _customerFormData.remarkFocus,
                                            keyboardType: TextInputType.number,
                                            isNumeric: true,
                                            isRequired: true);
                                  }),
                                  const SizedBox(height: 20),
                                  buildDeliveryDayDropdown(
                                    context,
                                    _customerFormData.serviceDayController,
                                  ),
                                  // Consumer<CustomerCareWebMainProvider>(
                                  //     builder: (context12,provider,child) {
                                  //       return   LocationTextfield_Widget(
                                  //         controller: provider.buildingLocationController,
                                  //         readOnly: true,
                                  //         onPressed:() {
                                  //           callNext(  DetailedMapScreen (
                                  //             onLocationPicked: (LatLng location, String address) {
                                  //               provider.pickLocationLatAndLongForCC(location,address);
                                  //               Navigator.pop(context);
                                  //             },
                                  //           ), context);
                                  //
                                  //         }, validator: (value) {
                                  //         if (value == null || value.isEmpty) {
                                  //           return 'Please select Building Location';
                                  //         }
                                  //         return null;
                                  //       },
                                  //       );
                                  //     }
                                  // ),

                                  // WhatsApp checkbox

                                  // buildFormField(
                                  //   controller: log.mainRoadController,
                                  //   // _customerFormData.mainRoadController,
                                  //   label: "Main Road",
                                  //   hint: "Enter Main Road",
                                  //   focusNode: _customerFormData.mainRoadFocus,
                                  //   nextFocus: _customerFormData.landmarkFocus,
                                  // ),
                                  // buildFormField(
                                  //   controller: log.landMarkController,
                                  //   // _customerFormData.landmarkController,
                                  //   label: "Landmark",
                                  //   hint: "Enter landmark",
                                  //   focusNode: _customerFormData.landmarkFocus,
                                  //   nextFocus: _customerFormData.buildingNameFocus,
                                  // ),
                                ],
                              );
                            }),
                          ),
                          const SizedBox(width: 16),
                          // Right column
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 4),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Consumer<MobileNumberProvider>(
                                        builder: (context, value, child) {
                                          return !value.mobilenumer1

                                              ///value.mobileNumbers.isEmpty
                                              ? Column(
                                                  children: [
                                                    buildFormField(
                                                        maxLength: 13,
                                                        isNumeric: true,
                                                        controller: log
                                                            .whatsAppNumberController,
                                                        label:
                                                            'WhatsApp Number',
                                                        hint:
                                                            'Enter WhatsApp number',
                                                        focusNode: _customerFormData
                                                            .whatsappNumberFocus,
                                                        isRequired: true,
                                                        onChanged: (number) =>
                                                            value
                                                                .setManualWhatsApp(
                                                                    number)
                                                        // onAddPressed: _addWhatsappNumber,
                                                        ),
                                                    const SizedBox(
                                                      height: 35,
                                                    )
                                                  ],
                                                )
                                              : mobileNumber(
                                                  // number: "1234567891",
                                                  number:
                                                      value.mobileNumbers[0],
                                                  lable: "Mobile Number 1",
                                                  index: '0',
                                                );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                                Consumer<MobileNumberProvider>(
                                  builder: (context, value, child) {
                                    bool showWhatsApp = value.mobilenumer1 &&
                                        value.mobilenumer2 &&
                                        value.mobilenumer3;

                                    return showWhatsApp
                                        ? Column(
                                            children: [
                                              SizedBox(
                                                height: 5,
                                              ),
                                              buildFormField(
                                                  isNumeric: true,
                                                  maxLength: 13,
                                                  controller: log
                                                      .whatsAppNumberController,
                                                  label: 'WhatsApp Number',
                                                  hint: 'Enter WhatsApp number',
                                                  focusNode: _customerFormData
                                                      .whatsappNumberFocus,
                                                  isRequired: true,
                                                  onChanged: (number) =>
                                                      value.setManualWhatsApp(
                                                          number)),
                                              const SizedBox(
                                                height: 33,
                                              )
                                            ],
                                          )
                                        : const SizedBox(
                                            height: 4,
                                          ); // Or your placeholder
                                  },
                                ),
                                const SizedBox(
                                  height: 6,
                                ),
                                Row(
                                  children: [
                                    const Text(
                                      "Location",
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF545454),
                                      ),
                                    ),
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
                                const SizedBox(
                                  height: 2,
                                ),
                                Consumer<CustomerCareWebMainProvider>(
                                  builder: (context, locValue, child) {
                                    return KeyboardAutocompleteTextFieldNew(
                                      hint: 'Select Location',
                                      nextFocusNode: _customerFormData
                                          .buildingLocationFocus,
                                      options: locValue.availableLoc,
                                      controller: locValue.locationController,
                                      focusNode:
                                          _customerFormData.locationFocus,
                                      onTap: () {
                                        // Allow interaction - route selection is not required
                                        _customerFormData.locationFocus
                                            .requestFocus();
                                      },
                                      onOptionSelected:
                                          (String selection) async {
                                        // Proceed with the selection logic
                                        locValue
                                            .setLocationSelection(selection);

                                        // Try to fetch buildings if route is selected, otherwise skip
                                        final routeValue = Provider.of<
                                                CustomerCareWebMainProvider>(
                                            context,
                                            listen: false);
                                        bool isRouteSelected = routeValue
                                            .routeController.text.isNotEmpty;

                                        if (isRouteSelected) {
                                          try {
                                            await locValue
                                                .getBuldingNameByLocationCCForNew(
                                                    locValue.regionName,
                                                    locValue.routeNo,
                                                    selection);
                                          } catch (e) {
                                            // Silently handle error if building fetch fails
                                          }
                                        }

                                        // Navigate focus to DSR Bottles field after location selection
                                        // Only if not a credit customer (DSR Bottles is hidden for credit customers)
                                        if (!locValue.isCreditCustomer) {
                                          Future.delayed(
                                              const Duration(milliseconds: 100),
                                              () {
                                            if (mounted) {
                                              _customerFormData
                                                  .numberofDispenserFocus
                                                  .requestFocus();
                                            }
                                          });
                                        }
                                      },
                                    );
                                  },
                                ),

                                Consumer<MobileNumberProvider>(
                                    builder: (context, value, child) {
                                  if (value.mobilenumer1 &&
                                      value.mobilenumer2 &&
                                      !value.mobilenumer3) {
                                    return const SizedBox(
                                      height: 35,
                                    );
                                  }
                                  return const SizedBox(
                                    height: 12,
                                  );
                                }),
                                const Row(
                                  children: [
                                    Text(
                                      "Building Number",
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF545454),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 3,
                                ),

                                Consumer<CustomerCareWebMainProvider>(
                                  builder: (context, nValue, child) {
                                    return KeyboardAutocompleteTextFieldNewForBuildingNumber(
                                      hint: 'Building Number',
                                      nextFocusNode:
                                          _customerFormData.floorFocus,
                                      options: nValue.buildingsList,
                                      controller:
                                          nValue.buildingNumberController,
                                      focusNode:
                                          _customerFormData.buildingNumberFocus,
                                      enabled:
                                          true, // Use enabled property to control interaction
                                      // onTap: () {
                                      //   if (!isLocationSelected) {
                                      //     // Show SnackBar if no location is selected
                                      //     ScaffoldMessenger.of(context)
                                      //         .showSnackBar(
                                      //       const SnackBar(
                                      //         backgroundColor: Colors.red,
                                      //         content: Text(
                                      //             'Please select a location first.'),
                                      //         duration: Duration(seconds: 2),
                                      //       ),
                                      //     );
                                      //     return; // Prevent further action
                                      //   }
                                      //   // No need to manually request focus here; the widget handles it
                                      // },
                                      onOptionSelected:
                                          (BuildingModel selection) async {
                                        // if (!isLocationSelected) {
                                        //   // Prevent selection if no location is selected
                                        //   ScaffoldMessenger.of(context)
                                        //       .showSnackBar(
                                        //     const SnackBar(
                                        //       backgroundColor: Colors.red,
                                        //       content: Text(
                                        //           'Please select a location first.'),
                                        //       duration: Duration(seconds: 2),
                                        //     ),
                                        //   );
                                        //   return;
                                        // }

                                        // Proceed with the selection logic
                                        nValue.setBuildingNAme(selection);
                                        nValue.setBuildingNumberSelection(
                                            selection.buildingNumber);
                                        nValue.setSectionNo(selection.section);
                                        nValue.setBuildingRoute(
                                            selection.buildingRoute);

                                        nValue.setRouteByRouteNumber(
                                            selection.buildingRoute,
                                            selection.regionId);
                                        await nValue.getLocationByRoutesCC(
                                            context, selection.buildingRoute);

                                        // Use buildingId directly from BuildingModel, fallback to map lookup by name
                                        String buildingId = selection
                                                .buildingId.isNotEmpty
                                            ? selection.buildingId
                                            : (nValue.buildingIdMap[
                                                    selection.buildingNumber] ??
                                                "");
                                        nValue.setBuildingId(buildingId);
                                        print(
                                            "Selected buildingname-----: ${selection.buildingName}");
                                        print(
                                            "Selected building ID: $buildingId");
                                      },
                                    );
                                  },
                                ),
                                // buildFormField(
                                //   controller: log.buildingNumberController,
                                //   // _customerFormData
                                //   //     .buildingNumberController,
                                //   label: "Building Number",
                                //   hint: "Number",
                                //   isRequired: false,
                                //   focusNode:
                                //       _customerFormData.buildingNumberFocus,
                                //   nextFocus: _customerFormData.floorFocus,
                                // ),
                                const SizedBox(
                                  height: 14,
                                ),
                                buildFormField(
                                  controller: log.streetNameController,
                                  // _customerFormData.streetNameController,
                                  label: "Street Name",
                                  hint: "Enter street name",
                                  focusNode: _customerFormData.streetNameFocus,
                                  nextFocus: _customerFormData.mainRoadFocus,
                                  isRequired: false,
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                Column(
                                  children: [
                                    Container(
                                      height: 50,
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 16),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 12),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        // boxShadow: [
                                        //   BoxShadow(
                                        //     color: Colors.black.withOpacity(0.04),
                                        //     blurRadius: 4,
                                        //     offset: const Offset(0, 2),
                                        //   ),
                                        // ],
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
                                              value:
                                                  val.isDoNotDisturb == "yes",
                                              onChanged: (value) {
                                                val.toggleDND(
                                                    value ? "yes" : "no");
                                              },
                                              activeColor:
                                                  const Color(0xFF3F9DD1),
                                            );
                                          }),
                                        ],
                                      ),
                                    ),
                                    isCorporate
                                        ? buildFormField(
                                            controller:
                                                log.authorityNumberController,
                                            label: "Authority Number",
                                            hint: "Enter authority number",
                                            focusNode: _customerFormData
                                                .authorityNumberFocus,
                                            nextFocus: _customerFormData
                                                .designationFocus,
                                            isRequired: true,
                                            keyboardType: TextInputType.number,
                                            isNumeric: true,
                                          )
                                        : SizedBox.shrink(),
                                    const SizedBox(height: 16),
                                    !log.isCreditCustomer
                                        ? SizedBox.shrink()
                                        : Row(
                                            children: [
                                              Expanded(
                                                child: buildFormField(
                                                  isRequired: true,
                                                  controller:
                                                      log.floorController,
                                                  // _customerFormData.floorController,
                                                  label: "Floor Number",
                                                  hint: "Floor",
                                                  // isRequired: true,
                                                  focusNode: _customerFormData
                                                      .floorFocus,
                                                  nextFocus: _customerFormData
                                                      .roomNumberFocus,
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Expanded(
                                                child: Consumer<
                                                        CustomerCareWebMainProvider>(
                                                    builder:
                                                        (context, pro, child) {
                                                  return buildFormField(
                                                    isRequired: true,
                                                    controller:
                                                        log.roomController,
                                                    // _customerFormData.roomNumberController,
                                                    label: "Room Number",
                                                    hint: "Room",
                                                    // isRequired: true,
                                                    focusNode: _customerFormData
                                                        .roomNumberFocus,
                                                    nextFocus: pro
                                                                .selectedIndex ==
                                                            0
                                                        ? _customerFormData
                                                            .currentSupplierFocus
                                                        : _customerFormData
                                                            .weeklyConsumptionFocus,
                                                  );
                                                }),
                                              ),
                                            ],
                                          ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      Consumer<CustomerCareWebMainProvider>(
                          builder: (context123, pro, child) {
                        return pro.selectedIndex == 1
                            ? Column(
                                children: [
                                  pro.selectedIndex == 1
                                      ? Text_Widget(
                                          text: ' In Hand Products',
                                          fontSize: font18,
                                          fontweight: wt500,
                                          color: black0000,
                                        )
                                      : const SizedBox(),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: buildFormField(
                                          isRequired: false,
                                          controller:
                                              log.fiveGallonDepositController,
                                          // _customerFormData
                                          //     .buildingNumberController,
                                          label: "Five Gallon Deposit",
                                          hint: "Enter Count",
                                          focusNode: _customerFormData
                                              .fiveGalloneDepositFocusNode,
                                          nextFocus: _customerFormData
                                              .fiveGallonFacilityFocusNode,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: buildFormField(
                                          isRequired: false,
                                          controller:
                                              log.fiveGallonFacilityController,
                                          // _customerFormData.floorController,
                                          label: "Five Gallon Facility",
                                          hint: "Enter Count",
                                          focusNode: _customerFormData
                                              .fiveGallonFacilityFocusNode,
                                          nextFocus: _customerFormData
                                              .miniDispenserSaleFocusNode,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                ],
                              )
                            : const SizedBox();
                      }),
                      // Text_Widget(
                      //   text: ' Accessories',
                      //   fontSize: font14,
                      //   fontweight: wt400,
                      //   color: black0000,
                      // ),
                      Consumer2<CustomerCareWebMainProvider,
                              SalesExecutiveProvider>(
                          builder: (context32, tabProvider, salesPro, child) {
                        return tabProvider.selectedIndex == 1
                            ? accessoryProductListWidget(
                                salesPro.existingAccessoriesList,
                                _customerFormData)
                            : const SizedBox();
                      }),
                      // Text_Widget(
                      //   text: ' Coupon',
                      //   fontSize: font14,
                      //   fontweight: wt300,
                      //   color: black0000,
                      // ),
                      ///*///////////////////////////////////////
                      // Consumer2<CustomerCareWebMainProvider,
                      //     SalesExecutiveProvider>(
                      //     builder: (context32, tabProvider, salesPro, child) {
                      //       return tabProvider.selectedIndex == 1
                      //           ? couponProductListWidget(
                      //           tabProvider.couponSelections,
                      //           _customerFormData)
                      //           : const SizedBox();
                      //     }),

                      ///hard coded product details
                      // Current supplier section

                      // Weekly consumption and bottle price

                      // Do not disturb toggle

                      // Remarks
                      buildFormField(
                          controller: log.remarkController,
                          label: "Remarks",
                          hint: "Enter any additional notes",
                          focusNode: _customerFormData.remarkFocus,
                          nextFocus: null,
                          isRequired: false),
                      // const SizedBox(height: 10),
                      ///commented on 27/10/2025(from qa )
                      //                  Text_Widget(
                      //                       text: "Current Supplier",
                      //                       fontSize: font11,
                      //                       color: grey5454,
                      //                       fontweight: wt400,
                      //                     ),
                      // sizedBoxHT5,
                      // Consumer<AdminProvider>(
                      //   builder: (context, databaseProvider, child) {
                      //     final suppliers = databaseProvider.getSupplierNames();
                      //
                      //     print("Suppliers in UI: $suppliers");
                      //
                      //     return KeyboardAutocompleteTextFieldNew(
                      //       controller: log.currentSupplierController,
                      //       options: suppliers.isEmpty ? [] : suppliers,
                      //       hint: "Select Supplier",
                      //
                      //       focusNode: _customerFormData.currentSupplierFocus,
                      //       nextFocusNode: _customerFormData.currentSupplierFocus,
                      //       onOptionSelected: (String selection) {
                      //         log.currentSupplierController.text = selection;
                      //         FocusScope.of(context).requestFocus(
                      //           _customerFormData.currentSupplierFocus,
                      //         );
                      //       },
                      //     );
                      //   },
                      // ),
                      const SizedBox(height: 10),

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
                            builder: (context65, value, child) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "Order ",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  IconButton(
                                    icon: value.isOrderDetailsVisible
                                        ? const Icon(Icons.keyboard_arrow_up)
                                        : const Icon(Icons.keyboard_arrow_down),
                                    onPressed: () {
                                      value.toggleOrderDetailsVisible();
                                    },
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                  ),
                                ],
                              ),
                              Visibility(
                                  visible: value.isOrderDetailsVisible,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Divider(),

                                      value.selectedProductsForCC.isNotEmpty
                                          ? Wrap(
                                              spacing: 8,
                                              runSpacing: 8,
                                              children: List.generate(
                                                  value.selectedProductsForCC
                                                      .length, (index) {
                                                final product =
                                                    value.selectedProductsForCC[
                                                        index];

                                                if (product.productName ==
                                                    "Empty Five Gallon Bottle")
                                                  return const SizedBox();

                                                return Container(
                                                  width: 500,
                                                  height:
                                                      120, // set fixed width for small containers
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      vertical: 4,
                                                      horizontal: 4),
                                                  decoration: BoxDecoration(
                                                    color: whiteFFFF,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                    border: Border.all(
                                                        color: Colors.black,
                                                        width: 0.5),
                                                  ),
                                                  child: Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 10,
                                                        vertical: 12),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Text_Widget(
                                                              text: product
                                                                  .productName!,
                                                              fontSize: font12,
                                                              fontweight: wt600,
                                                              color: blue51C2,
                                                            ),
                                                            Text_Widget(
                                                              text:
                                                                  product.price,
                                                              fontSize: font12,
                                                              fontweight: wt600,
                                                              color: blue51C2,
                                                            ),
                                                          ],
                                                        ),
                                                        sizedBoxHT15,
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Row(
                                                              children: [
                                                                const Icon(
                                                                    Icons
                                                                        .sell_outlined,
                                                                    size: 17),
                                                                sizedBoxWT10,
                                                                Text_Widget(
                                                                  text: "Qty",
                                                                  fontSize:
                                                                      font12,
                                                                  fontweight:
                                                                      wt600,
                                                                  color:
                                                                      black1111,
                                                                ),
                                                              ],
                                                            ),
                                                            Row(
                                                              children: [
                                                                SizedBox(
                                                                  width: 400,
                                                                  height: 50,
                                                                  child:
                                                                      TextFormField(
                                                                    controller: value
                                                                        .selectedProducts[
                                                                            index]
                                                                        .proQuantity,
                                                                    keyboardType: const TextInputType
                                                                        .numberWithOptions(
                                                                        decimal:
                                                                            true),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style:
                                                                        TextStyle(
                                                                      fontSize:
                                                                          font14,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      color:
                                                                          black1111,
                                                                    ),
                                                                    decoration:
                                                                        InputDecoration(
                                                                      hintText:
                                                                          "Enter quantity",
                                                                      hintStyle: TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade400,
                                                                          fontSize:
                                                                              font12),
                                                                      isDense:
                                                                          true,
                                                                      contentPadding: const EdgeInsets
                                                                          .symmetric(
                                                                          vertical:
                                                                              8,
                                                                          horizontal:
                                                                              10),
                                                                      filled:
                                                                          true,
                                                                      fillColor:
                                                                          greyF4F4,
                                                                      border:
                                                                          OutlineInputBorder(
                                                                        borderRadius:
                                                                            BorderRadius.circular(8),
                                                                        borderSide:
                                                                            const BorderSide(color: Colors.black12),
                                                                      ),
                                                                      enabledBorder:
                                                                          OutlineInputBorder(
                                                                        borderRadius:
                                                                            BorderRadius.circular(8),
                                                                        borderSide:
                                                                            const BorderSide(color: Colors.black26),
                                                                      ),
                                                                      focusedBorder:
                                                                          OutlineInputBorder(
                                                                        borderRadius:
                                                                            BorderRadius.circular(8),
                                                                        borderSide:
                                                                            const BorderSide(color: blue3F9D),
                                                                      ),
                                                                    ),
                                                                    inputFormatters: [
                                                                      FilteringTextInputFormatter
                                                                          .allow(
                                                                              RegExp(r'^\d*\.?\d{0,2}')),
                                                                    ],
                                                                    onChanged:
                                                                        (newValue) {
                                                                      final parsedValue =
                                                                          double.tryParse(newValue) ??
                                                                              1.0;
                                                                      value.updateQuantity(
                                                                          index,
                                                                          parsedValue);
                                                                    },
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                );
                                              }),
                                            )
                                          : const Text("No Products"),

                                      sizedBoxHT10,
                                      Container(
                                        width: width,
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.black.withOpacity(0.1),
                                              blurRadius: 4,
                                              offset: const Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                              left: 18, bottom: 18),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              sizedBoxHT16,
                                              _buildCategory(
                                                  log.regionName,
                                                  "Accessories",
                                                  log.accessoriesListNew,
                                                  width * 0.1,
                                                  height,
                                                  context),
                                              // _buildCategory("Accessories", admin.accessoriesNames, width, height, context),
                                              const SizedBox(
                                                height: 24,
                                              ),
                                              _buildCategory(
                                                  log.regionName,
                                                  "Pet Bottles",
                                                  log.petBottlesListNew,
                                                  width * 2,
                                                  height,
                                                  context),
                                              const SizedBox(
                                                height: 24,
                                              ),
                                              _buildCategoryForCoupon(
                                                  "Coupons",
                                                  log.couponsListNewForPhoneOrder,
                                                  width,
                                                  height,
                                                  context),
                                            ],
                                          ),
                                        ),
                                      ),
                                      // AddOtherProductDropDown(region: _selectedRegion, from: '',),
                                      const SizedBox(
                                        height: 32,
                                      ),
                                    ],
                                  )),

                              ///
                              // InkWell(
                              //   onTap: () {
                              //     log.toggleUrgency(!log.isUrgent);
                              //   },
                              //   borderRadius: BorderRadius.circular(20),
                              //   child: Container(
                              //     padding: const EdgeInsets.symmetric(
                              //         horizontal: 16, vertical: 8),
                              //     decoration: BoxDecoration(
                              //       color:
                              //           log.isUrgent ? green00A82A : Colors.white,
                              //       borderRadius: BorderRadius.circular(20),
                              //       border: Border.all(
                              //         color: log.isUrgent
                              //             ? Colors.transparent
                              //             : const Color(0xFFEEEEEE),
                              //       ),
                              //     ),
                              //     child: Row(
                              //       mainAxisSize: MainAxisSize.min,
                              //       children: [
                              //         Icon(
                              //           log.isUrgent
                              //               ? Icons.check_circle
                              //               : Icons.circle_outlined,
                              //           size: 16,
                              //           color: log.isUrgent
                              //               ? Colors.white
                              //               : const Color(0xFF9B9B9B),
                              //         ),
                              //         const SizedBox(width: 6),
                              //         Text(
                              //           "Very Urgent Order",
                              //           style: TextStyle(
                              //             fontSize: 12,
                              //             fontWeight: FontWeight.w500,
                              //             color: log.isUrgent
                              //                 ? Colors.white
                              //                 : const Color(0xFF545454),
                              //           ),
                              //         ),
                              //       ],
                              //     ),
                              //   ),
                              // ),
                              // const SizedBox(
                              //   height: 8,
                              // ),
                              // Urgent order checkbox

                              // Payment section
                              // _buildPaymentSection(),

                              // Assignment section
                            ],
                          );
                        }),
                      ),

                      Consumer<CustomerCareWebMainProvider>(
                        builder: (context, provider, child) {
                          if (provider.isLoadingJobRoles) {
                            return const Center(
                                child: CircularProgressIndicator());
                          }
                          if (provider.hasError) {
                            return Center(
                                child: Text('Error: ${provider.errorMessage}'));
                          }
                          if (provider.jobRollsList.isEmpty) {
                            return const Center(
                                child: Text('No job roles available'));
                          }

                          return log.selectedIndex == 0
                              ? _buildAssignmentSection(provider)
                              : const SizedBox(); // pass provider to use the list
                        },
                      ),

                      // Submit and Cancel buttons
//                       Align(
//                         alignment: Alignment.center,
//                         child: SizedBox(
//                           width: MediaQuery.of(context).size.width / 2,
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Expanded(
//                                 flex: 2,
//                                 child: SecondaryButton_Widget(
//                                   text: 'Cancel',
//                                   onPressed: () {
//                                     Navigator.pop(context);
//                                   },
//                                 ),
//                               ),
//                               const SizedBox(
//                                 width: 15,
//                               ),
//                               Expanded(
//                                 flex: 2,
//                                 child: PrimaryButton_Widget(
//                                   text: log.selectedCustomerType == "Watchman"
//                                       ? "Request and Submit"
//                                       : 'Submit',
// //                                   onPressed: () async {
// //                                     final log = Provider.of<
// //                                             CustomerCareWebMainProvider>(
// //                                         context,
// //                                         listen: false);
// //                                     final salesPro =
// //                                         Provider.of<SalesExecutiveProvider>(
// //                                             context,
// //                                             listen: false);
// //                                     final mobPro =
// //                                         Provider.of<MobileNumberProvider>(
// //                                             context,
// //                                             listen: false);

// //                                     // ✅ ADD THIS: capture typed-but-not-confirmed number
// //                                     final typedNumber =
// //                                         mobPro.mobileController.text.trim();

// //                                     if (typedNumber.isNotEmpty &&
// //                                         !mobPro.mobileNumbers
// //                                             .contains(typedNumber)) {
// //                                       mobPro.addMobileNumber(typedNumber);

// //                                       // ✅ handle whatsapp BEFORE clearing
// //                                       if (mobPro.isPrimaryWhatsapp) {
// //                                         mobPro.setSingleWhatsappNo(typedNumber);
// //                                         log.whatsAppNumberController.text =
// //                                             typedNumber;
// //                                       }

// //                                       //   mobPro.mobileController
// //                                       //       .clear(); // clear only once, after everything
// //                                       // }

// // // Now update all numbers
// //                                       await log.updateMobileNumbers(
// //                                           mobPro.mobileNumbers,
// //                                           mobPro.selectedWhatsAppIndexes,
// //                                           [mobPro.manualWhatsappNumber ?? '']);

// //                                       print(
// //                                           "After update: ${log.customerMobileNumbers}");
// //                                       // mobileNumbers, whatsappIndexes, manualWhatsappNumbers);

// //                                       final validationResult = validateForm(
// //                                           selectedRegion: _selectedRegion,
// //                                           customerType:
// //                                               log.selectedCustomerType,
// //                                           customerName:
// //                                               log.customerNameController.text,
// //                                           mobileNumbers:
// //                                               log.customerMobileNumbers,
// //                                           whatsappNumbers: log.whatsappNumbers,
// //                                           route: log.routeController.text,
// //                                           location: log.locationController.text,
// //                                           buildingName:
// //                                               log.buildingNameController.text,
// //                                           buildingNumber:
// //                                               log.buildingNumberController.text,
// //                                           floor: log.floorController.text,
// //                                           previousWeeklyConception: log
// //                                               .weeklyConsumptionController.text,
// //                                           previousAmount:
// //                                               log.previousAmountController.text,
// //                                           room: log.roomController.text,
// //                                           assignTo: log.jobRollsList,
// //                                           serviceDays: log.selectedDeliveryDays,
// //                                           log: log);

// //                                       if (validationResult['isValid']) {
// //                                         if (_formKey.currentState!.validate()) {
// //                                           log.selectedIndex == 1
// //                                               ? log.addNewCustomerForCC(
// //                                                   context,
// //                                                   "",
// //                                                   "",
// //                                                   salesPro
// //                                                       .existingAccessoriesList)
// //                                               : log.addNewCustomerForCC(
// //                                                   context, "", "", []);
// //                                         }
// //                                       } else {
// //                                         validationResult['errors']
// //                                             .forEach((field, error) {
// //                                           ScaffoldMessenger.of(context)
// //                                               .showSnackBar(
// //                                             SnackBar(content: Text(error)),
// //                                           );
// //                                         });
// //                                       }
// //                                     }
// //                                   },
//                                   onPressed: () async {
//                                     final log = Provider.of<
//                                             CustomerCareWebMainProvider>(
//                                         context,
//                                         listen: false);
//                                     final salesPro =
//                                         Provider.of<SalesExecutiveProvider>(
//                                             context,
//                                             listen: false);
//                                     final mobPro =
//                                         Provider.of<MobileNumberProvider>(
//                                             context,
//                                             listen: false);

//                                     final typedNumber =
//                                         mobPro.mobileController.text.trim();
//                                     if (typedNumber.isNotEmpty &&
//                                         !mobPro.mobileNumbers
//                                             .contains(typedNumber)) {
//                                       mobPro.addMobileNumber(typedNumber);
//                                       if (mobPro.isPrimaryWhatsapp) {
//                                         mobPro.setSingleWhatsappNo(typedNumber);
//                                         log.whatsAppNumberController.text =
//                                             typedNumber;
//                                       }
//                                     }

//                                     await log.updateMobileNumbers(
//                                       mobPro.mobileNumbers,
//                                       mobPro.selectedWhatsAppIndexes,
//                                       [mobPro.manualWhatsappNumber ?? ''],
//                                     );

//                                     final validationResult = validateForm(
//                                       selectedRegion: _selectedRegion,
//                                       customerType: log.selectedCustomerType,
//                                       customerName:
//                                           log.customerNameController.text,
//                                       mobileNumbers: log.customerMobileNumbers,
//                                       whatsappNumbers: log.whatsappNumbers,
//                                       route: log.routeController.text,
//                                       location: log.locationController.text,
//                                       buildingName:
//                                           log.buildingNameController.text,
//                                       buildingNumber:
//                                           log.buildingNumberController.text,
//                                       floor: log.floorController.text,
//                                       previousWeeklyConception:
//                                           log.weeklyConsumptionController.text,
//                                       previousAmount:
//                                           log.previousAmountController.text,
//                                       room: log.roomController.text,
//                                       assignTo: log.jobRollsList,
//                                       serviceDays: log.selectedDeliveryDays,
//                                       log: log,
//                                     );

//                                     if (validationResult['isValid']) {
//                                       log.selectedIndex == 1
//                                           ? log.addNewCustomerForCC(
//                                               context,
//                                               "",
//                                               "",
//                                               salesPro.existingAccessoriesList)
//                                           : log.addNewCustomerForCC(
//                                               context, "", "", []);
//                                     } else {
//                                       validationResult['errors']
//                                           .forEach((field, error) {
//                                         ScaffoldMessenger.of(context)
//                                             .showSnackBar(
//                                           SnackBar(content: Text(error)),
//                                         );
//                                       });
//                                     }
//                                   },
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
                      Align(
                        alignment: Alignment.center,
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width / 2,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                              const SizedBox(width: 15),
                              Expanded(
                                flex: 2,
                                child: PrimaryButton_Widget(
                                  text: log.selectedCustomerType == "Watchman"
                                      ? "Request and Submit"
                                      : 'Submit',
                                  onPressed: () async {
                                    print(
                                        "==========================================");
                                    print("🟡 SUBMIT BUTTON CLICKED");
                                    print(
                                        "==========================================");

                                    // ─────────────────────────────────────────
                                    // STEP 1: Load Providers
                                    // ─────────────────────────────────────────
                                    final log = Provider.of<
                                        CustomerCareWebMainProvider>(
                                      context,
                                      listen: false,
                                    );
                                    final salesPro =
                                        Provider.of<SalesExecutiveProvider>(
                                      context,
                                      listen: false,
                                    );
                                    final mobPro =
                                        Provider.of<MobileNumberProvider>(
                                      context,
                                      listen: false,
                                    );
                                    print(
                                        "✅ STEP 1: Providers loaded successfully");

                                    // ─────────────────────────────────────────
                                    // STEP 2: Typed Mobile Number Check
                                    // ─────────────────────────────────────────
                                    final String typedNumber =
                                        mobPro.mobileController.text.trim();
                                    print(
                                        "📱 STEP 2: typedNumber = '$typedNumber'");
                                    print(
                                        "📋 Existing mobileNumbers = ${mobPro.mobileNumbers}");

                                    if (typedNumber.isNotEmpty &&
                                        !mobPro.mobileNumbers
                                            .contains(typedNumber)) {
                                      print(
                                          "➕ New number detected, adding: '$typedNumber'");
                                      mobPro.addMobileNumber(typedNumber);
                                      print(
                                          "📋 After addMobileNumber: ${mobPro.mobileNumbers}");

                                      if (mobPro.isPrimaryWhatsapp) {
                                        print(
                                            "📲 isPrimaryWhatsapp = true → Setting WhatsApp: '$typedNumber'");
                                        mobPro.setSingleWhatsappNo(typedNumber);
                                        log.whatsAppNumberController.text =
                                            typedNumber;
                                        print(
                                            "📲 whatsAppNumberController set to: '${log.whatsAppNumberController.text}'");
                                      } else {
                                        print(
                                            "📲 isPrimaryWhatsapp = false → Skipping WhatsApp set");
                                      }
                                    } else {
                                      print(
                                          "⚠️ typedNumber is empty OR already exists → Skipping add");
                                    }

                                    // ─────────────────────────────────────────
                                    // STEP 3: Update Mobile Numbers in log
                                    // ─────────────────────────────────────────
                                    print(
                                        "------------------------------------------");
                                    print(
                                        "🔄 STEP 3: Calling updateMobileNumbers...");
                                    print(
                                        "   mobileNumbers        = ${mobPro.mobileNumbers}");
                                    print(
                                        "   selectedWhatsAppIndexes = ${mobPro.selectedWhatsAppIndexes}");
                                    print(
                                        "   manualWhatsappNumber  = '${mobPro.manualWhatsappNumber}'");

                                    await log.updateMobileNumbers(
                                      mobPro.mobileNumbers,
                                      mobPro.selectedWhatsAppIndexes,
                                      [mobPro.manualWhatsappNumber ?? ''],
                                    );

                                    print("✅ STEP 3: updateMobileNumbers done");
                                    print(
                                        "   log.customerMobileNumbers = ${log.customerMobileNumbers}");
                                    print(
                                        "   log.whatsappNumbers       = ${log.whatsappNumbers}");

                                    // ─────────────────────────────────────────
                                    // STEP 4: Print all form field values
                                    // ─────────────────────────────────────────
                                    print(
                                        "------------------------------------------");
                                    print(
                                        "📝 STEP 4: Form field values before validation:");
                                    print(
                                        "   selectedRegion           = '$_selectedRegion'");
                                    print(
                                        "   selectedCustomerType     = '${log.selectedCustomerType}'");
                                    print(
                                        "   customerName             = '${log.customerNameController.text}'");
                                    print(
                                        "   customerMobileNumbers    = ${log.customerMobileNumbers}");
                                    print(
                                        "   whatsappNumbers          = ${log.whatsappNumbers}");
                                    print(
                                        "   route                    = '${log.routeController.text}'");
                                    print(
                                        "   location                 = '${log.locationController.text}'");
                                    print(
                                        "   buildingName             = '${log.buildingNameController.text}'");
                                    print(
                                        "   buildingNumber           = '${log.buildingNumberController.text}'");
                                    print(
                                        "   floor                    = '${log.floorController.text}'");
                                    print(
                                        "   weeklyConsumption        = '${log.weeklyConsumptionController.text}'");
                                    print(
                                        "   previousAmount           = '${log.previousAmountController.text}'");
                                    print(
                                        "   room                     = '${log.roomController.text}'");
                                    print(
                                        "   jobRollsList (assignTo)  = ${log.jobRollsList}");
                                    print(
                                        "   selectedDeliveryDays     = ${log.selectedDeliveryDays}");
                                    print(
                                        "   selectedIndex            = ${log.selectedIndex}");

                                    // ─────────────────────────────────────────
                                    // STEP 5: Run Validation
                                    // ─────────────────────────────────────────
                                    print(
                                        "------------------------------------------");
                                    print("🔍 STEP 5: Running validateForm...");

                                    final Map<String, dynamic>
                                        validationResult = validateForm(
                                      selectedRegion: _selectedRegion,
                                      customerType: log.selectedCustomerType,
                                      customerName:
                                          log.customerNameController.text,
                                      mobileNumbers: log.customerMobileNumbers,
                                      whatsappNumbers: log.whatsappNumbers,
                                      route: log.routeController.text,
                                      location: log.locationController.text,
                                      buildingName:
                                          log.buildingNameController.text,
                                      buildingNumber:
                                          log.buildingNumberController.text,
                                      floor: log.floorController.text,
                                      previousWeeklyConception:
                                          log.weeklyConsumptionController.text,
                                      previousAmount:
                                          log.previousAmountController.text,
                                      room: log.roomController.text,
                                      assignTo: log.jobRollsList,
                                      serviceDays: log.selectedDeliveryDays,
                                      log: log,
                                    );

                                    print("✅ STEP 5: validateForm complete");
                                    print(
                                        "   isValid = ${validationResult['isValid']}");
                                    print(
                                        "   errors  = ${validationResult['errors']}");

                                    // ─────────────────────────────────────────
                                    // STEP 6: Submit or Show Errors
                                    // ─────────────────────────────────────────
                                    print(
                                        "------------------------------------------");
                                    if (validationResult['isValid'] == true) {
                                      print(
                                          "🟢 STEP 6: Validation PASSED → Calling addNewCustomerForCC...");
                                      print(
                                          "   selectedIndex = ${log.selectedIndex}");

                                      if (log.selectedIndex == 1) {
                                        print(
                                            "   existingAccessoriesList = ${salesPro.existingAccessoriesList}");
                                        print(
                                            "   → Calling WITH accessories list");
                                        await log.addNewCustomerForCC(
                                          context,
                                          "",
                                          "",
                                          salesPro.existingAccessoriesList,
                                        );
                                      } else {
                                        print(
                                            "   → Calling WITHOUT accessories list");
                                        await log.addNewCustomerForCC(
                                          context,
                                          "",
                                          "",
                                          [],
                                        );
                                      }
                                      print(
                                          "✅ STEP 6: addNewCustomerForCC completed");
                                    } else {
                                      print(
                                          "🔴 STEP 6: Validation FAILED → Showing SnackBar errors");
                                      final Map<String, dynamic> errors =
                                          validationResult['errors'];
                                      errors.forEach(
                                          (String field, dynamic error) {
                                        print(
                                            "   ❌ Field: '$field' → Error: '$error'");
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(error.toString()),
                                            backgroundColor:
                                                Colors.red.shade600,
                                            duration:
                                                const Duration(seconds: 3),
                                            behavior: SnackBarBehavior.floating,
                                            margin: const EdgeInsets.all(16),
                                          ),
                                        );
                                      });
                                    }

                                    print(
                                        "==========================================");
                                    print("🏁 SUBMIT FLOW COMPLETE");
                                    print(
                                        "==========================================");
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabItem({
    required String text,
    required int index,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.only(bottom: 5),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? blue51C2 : Colors.transparent,
              width: 1.5,
            ),
          ),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            color: isSelected ? blue51C2 : Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: isSelected ? 16 : 14,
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

class mobileNumber extends StatelessWidget {
  const mobileNumber({
    super.key,
    required this.index,
    required this.lable,
    required this.number,
  });

  final String lable;
  final String number;
  final String index;

  @override
  Widget build(BuildContext context) {
    // bool selectedValue = false;
    final log =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final int currentIndex = int.tryParse(index) ?? -1;
    // bool? selectedValue;
    return Consumer<MobileNumberProvider>(builder: (context, provider, _) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            lable,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF545454),
            ),
          ),
          const SizedBox(
            height: 3,
          ),
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            // child: Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.start,
            //     children: [Text(number)],
            //   ),
            // ),
            child: TextFormField(
              controller: index == '0'
                  ? provider.mobile1Controller
                  : index == '1'
                      ? provider.mobile2Controller
                      : provider.mobile3Controller,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                LengthLimitingTextInputFormatter(10),
                FilteringTextInputFormatter.digitsOnly,
              ],
              onChanged: (num) {
                provider.changeMobileNumber(index, num);
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'This field is required';
                }
              },
              style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Google Poppins'),
              decoration: InputDecoration(
                hoverColor: Colors.white,
                hintText: number,
                hintStyle: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[400],
                  fontFamily: 'Google Poppins',
                ),
                // suffixIcon: controller.text.isNotEmpty
                //     ? IconButton(
                //   icon: const Icon(Icons.close),
                //   onPressed: () {
                //     controller.clear();
                //   },
                // )
                //     : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),
          Row(
            children: [
              // Radio<bool>(
              //   value: false,
              //   groupValue: selectedValue,
              //   onChanged: (bool? val) {
              //
              //     setState(() {
              //       selectedValue = !val!;
              //       print("llllllllllll value=$val   selectedValue=$selectedValue");
              //       if(selectedValue==true){
              //         print("uuuuuuuuuuuuuuuuuu");
              //         provider.selectWhatsAppIndex(int.tryParse(widget.index)!);
              //       }
              //       else{
              //         provider.unselectWhatsAppIndex(int.tryParse(widget.index)!);
              //       }
              //     });
              //
              //
              //   },
              // ),
              ///
              // Radio<int?>(
              //   value: currentIndex,
              //   groupValue: provider.selectedIndex,
              //   onChanged: (int? val) {
              //     if (provider.selectedIndex == val) {
              //       provider.unselectWhatsAppIndex(currentIndex);
              //     } else {
              //       log.whatsAppNumberController.text = number;
              //       provider.selectWhatsAppIndex(currentIndex);
              //
              //     }
              //   },
              // ),
              // const Text("Same as Whatsapp Number")
              Radio<int?>(
                value: currentIndex,
                groupValue: provider.isPrimaryWhatsapp && currentIndex == 0
                    ? currentIndex // ✅ force selected if primary = whatsapp
                    : provider.selectedIndex,
                onChanged: (int? val) {
                  if (val == null) return;

                  if (provider.isPrimaryWhatsapp && currentIndex == 0) {
                    // if primary is already set as WhatsApp, clicking again should unset
                    provider.unselectPrimaryAsWhatsapp();
                  } else if (provider.selectedIndex == val) {
                    provider.unselectWhatsAppIndex(currentIndex);
                  } else {
                    log.whatsAppNumberController.text = number;
                    provider.selectWhatsAppIndex(currentIndex);
                  }
                },
              ),
              const Text("Same as Whatsapp Number"),
            ],
          )
        ],
      );
    });
  }
}

class MobileNumberForm extends StatelessWidget {
  final Function(List<String>, Set<int>, [List<String>]) onNumbersChanged;

  MobileNumberForm({super.key, required this.onNumbersChanged});

  // final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _whatsappController = TextEditingController();
  final FocusNode _mobileFocus = FocusNode();
  final FocusNode _whatsappFocus = FocusNode();

  String getMobileHintText(int count, isCorp) {
    switch (count) {
      case 0:
        return isCorp ? 'Enter company primary number' : 'Enter mobile number';
      case 1:
        return 'Enter second mobile number';
      case 2:
        return 'Enter third mobile number';
      default:
        return 'Enter fourth mobile number';
    }
  }

  String getMobileLabelText(int count, isCorp) {
    print("voimvimdivnini $count");
    switch (count) {
      case 0:
        return isCorp ? "Company Primary Number" : 'Primary Mobile Number';
      case 1:
        return 'Second mobile number';
      case 2:
        return 'Third mobile number';
      default:
        return 'Fourth mobile number';
    }
  }

  void _updateCallback(BuildContext context) {
    final provider = context.read<MobileNumberProvider>();

    onNumbersChanged(
      provider.mobileNumbers,
      provider.selectedWhatsAppIndexes,
      [provider.manualWhatsappNumber ?? ''],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MobileNumberProvider>(
      builder: (context, provider, _) {
        print("shhhhhhhhhhhhhhhh ${provider.mobileNumbers}");
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildFormField(context,
                controller: provider.mobileController,
                // dynamic label/hint based on corporate selection
                label: (() {
                  final isCorporate = context
                              .read<CustomerCareWebMainProvider>()
                              .selectedCustomerType ==
                          "Corporate Customer" ||
                      context
                              .read<CustomerCareWebMainProvider>()
                              .selectedCustomerType ==
                          "Corporate" ||
                      context
                              .read<CustomerCareWebMainProvider>()
                              .selectedCustomerType ==
                          "CORPORATE";

                  return !provider.mobilenumer1 &&
                          provider.mobileNumbers.isNotEmpty
                      ? (isCorporate
                          ? 'Company Primary Number'
                          : 'Primary Mobile Number')
                      : getMobileLabelText(
                          provider.mobileNumbers.length, isCorporate);
                })(),
                hint: (() {
                  final isCorporate = context
                              .read<CustomerCareWebMainProvider>()
                              .selectedCustomerType ==
                          "Corporate Customer" ||
                      context
                              .read<CustomerCareWebMainProvider>()
                              .selectedCustomerType ==
                          "Corporate" ||
                      context
                              .read<CustomerCareWebMainProvider>()
                              .selectedCustomerType ==
                          "CORPORATE";

                  return !provider.mobilenumer1 &&
                          provider.mobileNumbers.isNotEmpty
                      ? (isCorporate
                          ? 'Enter company primary number'
                          : 'Enter mobile number')
                      : getMobileHintText(
                          provider.mobileNumbers.length, isCorporate);
                })(),
                focusNode: _mobileFocus,
                isRequired: true,
                onAddPressed: () {
                  String number = provider.mobileController.text.trim();
                  provider.addMobileNumber(number);
                  provider.mobileController.clear();

                  _updateCallback(context);
                },
                onChanged: (value) {
                  print(
                      "iuiiuyytr $value   controller.text=${provider.mobileController.text}");
                  // if (controller.text.isNotEmpty) {
                  //   context.read<MobileNumberProvider>().unselectWhatsAppIndex(0); // force clear if needed
                  // }
                  if (provider.mobileController.text.isNotEmpty &&
                      provider.mobileController.text.length <= 13) {
                    context
                        .read<CustomerCareWebMainProvider>()
                        .mobileNumberController
                        .text = provider.mobileController.text;

                    // provider
                    //     .addMobileNumberOnlyOne(provider.mobileController.text);
                  }
                }),
            const SizedBox(height: 5),
          ],
        );
      },
    );
  }

  Widget buildFormField(
    BuildContext context, {
    required TextEditingController controller,
    required String label,
    required String hint,
    required FocusNode focusNode,
    bool isRequired = false,
    VoidCallback? onAddPressed,
    Function(String)? onChanged,
  }) {
    print("fgwerhhhhherger   $label");
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 3),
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
        const SizedBox(height: 2),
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
                    LengthLimitingTextInputFormatter(13),
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  onChanged: onChanged,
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
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 13),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),
            ),
            if (label != 'WhatsApp Number') const SizedBox(width: 10),
            if (label != 'WhatsApp Number' && label != "Fourth mobile number")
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
                  icon: const Icon(Icons.add, color: Colors.black, size: 20),
                  onPressed: onAddPressed,
                ),
              ),
          ],
        ),

        // 👇 show only when primary
        if (label == "Primary Mobile Number" ||
            label == "Company Primary Number")

          ///working
          // Consumer<MobileNumberProvider>(
          //   builder: (context, provider, _) {
          //     final log =
          //     Provider.of<CustomerCareWebMainProvider>(context, listen: false);
          //
          //     return Row(
          //       children: [
          //         Radio<int?>(
          //           value: 0, // primary index
          //           groupValue: provider.selectedIndex,
          //           onChanged: (int? val) {
          //             if (provider.selectedIndex == val) {
          //               provider.unselectWhatsAppIndex(0);
          //             } else {
          //               log.whatsAppNumberController.text =
          //                   controller.text; // primary mobile
          //               provider.selectWhatsAppIndex(0);
          //             }
          //           },
          //         ),
          //         const Text("Same as Whatsapp Number"),
          //       ],
          //     );
          //   },
          // ),
          Consumer<MobileNumberProvider>(
            builder: (context, provider, _) {
              final log = Provider.of<CustomerCareWebMainProvider>(context,
                  listen: false);

              return Row(
                children: [
                  Checkbox(
                    value: provider.isPrimaryWhatsapp, // ✅ controlled by bool
                    onChanged: (bool? checked) {
                      if (checked == true) {
                        log.whatsAppNumberController.text = controller.text;
                        provider.selectPrimaryAsWhatsapp(controller.text);
                        provider.setSingleWhatsappNo(controller.text);
                      } else {
                        provider.unselectPrimaryAsWhatsapp();
                      }
                    },
                  ),
                  const Text("Same as Whatsapp Number"),
                ],
              );
            },
          ),
      ],
    );
  }

// Widget buildFormField(
//     BuildContext context, {
//     required TextEditingController controller,
//     required String label,
//     required String hint,
//     required FocusNode focusNode,
//     bool isRequired = false,
//     VoidCallback? onAddPressed,
//         Function(String)? onChanged,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.only(left: 4, bottom: 3),
//           child: Row(
//             children: [
//               Text(
//                 label,
//                 style: const TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w500,
//                   color: Color(0xFF545454),
//                 ),
//               ),
//               if (isRequired)
//                 const Text(
//                   ' *',
//                   style: TextStyle(
//                     fontSize: 12,
//                     color: Colors.red,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 2),
//         Row(
//           children: [
//             Expanded(
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: TextFormField(
//                   controller: controller,
//                   focusNode: focusNode,
//                   keyboardType: TextInputType.phone,
//
//                   inputFormatters: [
//                     LengthLimitingTextInputFormatter(10),
//                     FilteringTextInputFormatter.digitsOnly,
//                   ],
//                   onChanged: onChanged,
//                   style: const TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w400,
//                       fontFamily: 'Google Poppins'),
//                   decoration: InputDecoration(
//                     hoverColor: Colors.white,
//                     hintText: hint,
//                     hintStyle: TextStyle(
//                       fontSize: 13,
//                       color: Colors.grey[400],
//                       fontFamily: 'Google Poppins',
//                     ),
//                     suffixIcon: controller.text.isNotEmpty
//                         ? IconButton(
//                             icon: const Icon(Icons.close),
//                             onPressed: () {
//                               controller.clear();
//                             },
//                           )
//                         : null,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: BorderSide.none,
//                     ),
//                     contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16, vertical: 13),
//                     filled: true,
//                     fillColor: Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//             if (label != 'WhatsApp Number') const SizedBox(width: 10),
//             if (label != 'WhatsApp Number' && label != "Fourth mobile number")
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
//                   icon: const Icon(Icons.add, color: Colors.black, size: 20),
//                   onPressed: onAddPressed,
//                 ),
//               ),
//           ],
//         ),
//       ],
//     );
//   }
}

Map<String, dynamic> validateForm(
    {required String selectedRegion,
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
    required String previousWeeklyConception,
    required String previousAmount,
    required List<JobRolls> assignTo,
    required List<String> serviceDays,
    required CustomerCareWebMainProvider log}) {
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
  final RegExp digitOnly = RegExp(r'^\d+$');

// Validate Mobile Numbers
  if (mobileNumbers.isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['mobileNumber'] =
        'At least one mobile number is required';
  } else {
    for (String number in mobileNumbers) {
      if (!digitOnly.hasMatch(number)) {
        validationResult['isValid'] = false;
        validationResult['errors']['mobileNumber'] =
            'Mobile number should contain only digits';
        break;
      }
    }
  }

  // Validate WhatsApp Numbers
  // Validate WhatsApp Numbers
  // if (whatsappNumbers.isEmpty) {
  //   validationResult['isValid'] = false;
  //   validationResult['errors']['whatsappNumber'] =
  //   'At least one WhatsApp number is required';
  // } else {
  //
  //   final String number = whatsappNumbers.first.trim();
  //
  //   if (!digitOnly.hasMatch(number)) {
  //     validationResult['isValid'] = false;
  //     validationResult['errors']['whatsappNumber'] =
  //     'WhatsApp number should contain only digits';
  //   } else if (number.length > 13) {
  //     validationResult['isValid'] = false;
  //     validationResult['errors']['whatsappNumber'] =
  //     'WhatsApp number cannot exceed 13 digits';
  //   }
  // }
  // // Validate Mobile Numbers
  // if (mobileNumbers.isEmpty) {
  //   validationResult['isValid'] = false;
  //   validationResult['errors']['mobileNumber'] =
  //       'At least one mobile number is required';
  // } else {
  //   for (String number in mobileNumbers) {
  //     if (number.length != 10 || !RegExp(r'^\d{10}$').hasMatch(number)) {
  //       validationResult['isValid'] = false;
  //       validationResult['errors']['mobileNumber'] =
  //           'Mobile number must be a valid 10-digit number';
  //       break;
  //     }
  //   }
  // }
  //
  // // Validate WhatsApp Numbers
  if (whatsappNumbers.isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['whatsappNumber'] =
        'Exactly one WhatsApp number is required';
  } else {
    String number = whatsappNumbers[0];

    if (number.length > 13) {
      // validationResult['isValid'] = false;
      // validationResult['errors']['whatsappNumber'] =
      //     'WhatsApp number must be a valid 10-digit number';
      validationResult['isValid'] = false;
      validationResult['errors']['whatsappNumber'] =
          'WhatsApp number cannot exceed 13 digits';
    }
  }

  // Validate Route Selection - REMOVED: Not mandatory
  // if (route.isEmpty) {
  //   validationResult['isValid'] = false;
  //   validationResult['errors']['route'] = 'Please select a route';
  // }

  // Validate Location Selection
  if (location.isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['location'] = 'Please select a location';
  }

  // Validate Building Name Selection - REMOVED: Not mandatory
  // if (buildingName.isEmpty) {
  //   validationResult['isValid'] = false;
  //   validationResult['errors']['buildingName'] =
  //       'Please select a building name';
  // }

  // Validate Building Number - REMOVED: Not mandatory
  // if (buildingNumber.trim().isEmpty) {
  //   validationResult['isValid'] = false;
  //   validationResult['errors']['buildingNumber'] =
  //       'Building number is required';
  // }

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

  // Validate Service Days
  if (serviceDays.isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['serviceDays'] =
        'At least one service day is required';
  }

  // if (log.streetNameController.text.trim().isEmpty) {
  //   validationResult['isValid'] = false;
  //   validationResult['errors']['streetName'] = 'Street name is required';
  // }

  // Validate Previous Weekly Consumption - REMOVED: Not mandatory
  // if (previousWeeklyConception.isEmpty) {
  //   validationResult['isValid'] = false;
  //   validationResult['errors']['previousWeeklyConception'] =
  //   'previousWeeklyConception is required';
  // }
  // Validate Current Price - REMOVED: Not mandatory
  // if (previousAmount.isEmpty) {
  //   validationResult['isValid'] = false;
  //   validationResult['errors']['currentPrice'] =
  //   'Current Price is required';
  // }
  if (log.selectedIndex == 0) {
    if (!assignTo.any((e) => e.isJobRollSelected)) {
      validationResult['isValid'] = false;
      validationResult['errors']['Assigned'] = 'Assigned to is required';
    }
  }

  // Enforce corporate-only fields
// Enforce corporate-only fields
  final bool isCorporate = customerType == "Corporate Customer" ||
      customerType == "Corporate" ||
      customerType == "CORPORATE";
  if (isCorporate) {
    if (log.authorityNameController.text.trim().isEmpty) {
      validationResult['isValid'] = false;
      validationResult['errors']['authorityName'] =
          'Authority name is required';
    }
    if (log.authorityNumberController.text.trim().isEmpty) {
      validationResult['isValid'] = false;
      validationResult['errors']['authorityNumber'] =
          'Authority number is required';
    }
    if (log.designationController.text.trim().isEmpty) {
      validationResult['isValid'] = false;
      validationResult['errors']['designation'] = 'Designation is required';
    }

    // if (log.streetNameController.text.trim().isEmpty) {
    //   validationResult['isValid'] = false;
    //   validationResult['errors']['streetName'] = 'Street name is required';
    // }

    if (log.isCreditCustomer) {
      if (log.creditLimitController.text.trim().isEmpty) {
        validationResult['isValid'] = false;
        validationResult['errors']['creditLimit'] = 'Credit limit is required';
      }
      if ((log.selectedPaymentMode ?? '').isEmpty) {
        validationResult['isValid'] = false;
        validationResult['errors']['paymentMode'] = 'Payment mode is required';
      }
      if ((log.selectedPaymentTerm ?? '').isEmpty) {
        validationResult['isValid'] = false;
        validationResult['errors']['paymentTerm'] = 'Payment term is required';
      }
    }
  }

  return validationResult;
}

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
                      '', context, value.selectedCustomerRouteId);
                  provider.selectedAgents.clear();
                  provider.selectedAll = false;

                  selectStaffList(context, '');
                }

                // Call method to select only this role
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
  String region,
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
            fontSize: font16,
            color: grey5454,
            fontweight: wt500,
          ),
          sizedBoxHT16,
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: items.map((item) {
              bool isSelected = provider.isProductSelected(item.productId);

              // Get price based on region - prioritize region-specific price
              ProductPrice priceData;

              // Debug: Print all available regions and their prices
              print('🔍 Product: ${item.productName}');
              print('🔍 Looking for region: "$region"');
              print(
                  '🔍 Available regions in productPrices: ${item.productPrices.keys.toList()}');
              item.productPrices.forEach((key, value) {
                print(
                    '   - Region "$key": PRICE=${value.price}, OFFER_PRICE=${value.offerPrice}, OFF_PRICE=${value.offPrice}');
              });

              // Try exact match first
              if (item.productPrices.containsKey(region)) {
                priceData = item.productPrices[region]!;
                print(
                    '✅ Found exact region match: "$region" -> PRICE: ${priceData.price}, OFFER_PRICE: ${priceData.offerPrice}');
              } else {
                // Try case-insensitive match
                final regionKey = item.productPrices.keys.firstWhere(
                  (key) =>
                      key.toLowerCase().trim() == region.toLowerCase().trim(),
                  orElse: () => '',
                );

                if (regionKey.isNotEmpty) {
                  priceData = item.productPrices[regionKey]!;
                  print(
                      '✅ Found case-insensitive region match: "$regionKey" -> PRICE: ${priceData.price}, OFFER_PRICE: ${priceData.offerPrice}');
                } else {
                  // Use default/top-level PRICE as fallback
                  if (item.productPrices.containsKey('_default')) {
                    priceData = item.productPrices['_default']!;
                    print(
                        '⚠️ Region "$region" not found in productPrices. Using default price: PRICE=${priceData.price}, OFFER_PRICE=${priceData.offerPrice}');
                  } else {
                    priceData = ProductPrice(
                        price: 0.0, offerPrice: 0.0, offPrice: 0.0);
                    print(
                        '❌ No price found for region "$region". Available regions: ${item.productPrices.keys.toList()}');
                  }
                }
              }

              // Use PRICE (region-specific price), not OFFER_PRICE
              // OFFER_PRICE should only be used when it's a valid discount (less than PRICE)
              final price = priceData.price;

              print(
                  '💰 Final price for ${item.productName}: $price AED (PRICE=${priceData.price}, OFFER_PRICE=${priceData.offerPrice})');

              return InkWell(
                onTap: () {
                  provider.addProductForCC(
                    item.productId,
                    item.productName,
                    title,
                    region,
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
                          : const Color(0xffEBEBEB),
                      width: 0.91,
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
                                const BoxShadow(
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
                          fontSize: font14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ),
                      Text_Widget(
                        text: '${price.toStringAsFixed(0)} AED',
                        fontSize: font14,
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

Widget _buildCategoryForCoupon(
  String title,
  List<CouponModelNew> items,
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
              bool isSelected = provider.isCoupenProductSelected(item.couponId);

              // // Get price based on region
              // final priceData = item.productPrices[region] ?? ProductPrice(price: 0.0, offerPrice: 0.0, offPrice: 0.0);
              // final price =  priceData.price;

              return InkWell(
                onTap: () {
                  print("hksjkd");
                  provider.addCoupenProductForCC(
                    item.couponId,
                    item.name,
                    "coupons",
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
                              "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${item.couponImage}",
                              width: 30,
                              height: 30)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text_Widget(
                          text: item.name,
                          fontSize: font12,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ),
                      Text_Widget(
                        text: '${item.couponPrice.toStringAsFixed(0)} AED',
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

  final Map<String, String> dayShortCodes = {
    'Monday': 'MON',
    'Tuesday': 'TUE',
    'Wednesday': 'WED',
    'Thursday': 'THU',
    'Friday': 'FRI',
    'Saturday': 'SAT',
    'Sunday': 'SUN',
  };

  return Consumer<CustomerCareWebMainProvider>(
    builder: (context, provider, child) {
      return SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Label
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 4),
                child: Row(
                  children: [
                    Text(
                      'Select Service Day(s)', // ✅ Changed to plural
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF545454),
                      ),
                    ),
                  ],
                ),
              ),

              // ✅ Selected Days Display (Chips)
              if (provider.selectedDeliveryDays.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: provider.selectedDeliveryDays.map((day) {
                      return Chip(
                        label: Text(
                          dayShortCodes[day] ?? day,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                        backgroundColor: Colors.blue[600],
                        deleteIcon: const Icon(Icons.close,
                            size: 16, color: Colors.white),
                        onDeleted: () {
                          provider.removeDeliveryDay(day);
                          serviceDayController.text =
                              provider.selectedDeliveryDays.join(', ');
                        },
                      );
                    }).toList(),
                  ),
                ),

              // Dropdown Row
              Row(
                children: [
                  Expanded(
                    child: Container(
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
                          value:
                              null, // ✅ Always null to allow repeated selection
                          isExpanded: true,
                          hint: Text(
                            provider.selectedDeliveryDays.isEmpty
                                ? 'Select Service Days'
                                : 'Add more days',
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
                            // ✅ Show checkmark for already selected days
                            bool isSelected =
                                provider.selectedDeliveryDays.contains(day);
                            return DropdownMenuItem<String>(
                              value: day,
                              child: Row(
                                children: [
                                  if (isSelected)
                                    const Icon(Icons.check,
                                        size: 16, color: Colors.green),
                                  if (isSelected) const SizedBox(width: 8),
                                  Text(
                                    day,
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: isSelected
                                          ? FontWeight.w600
                                          : FontWeight.w400,
                                      color: isSelected
                                          ? Colors.green
                                          : Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              int index = defaultDays.indexOf(newValue);
                              provider.setDeliveryDayName(newValue, index);
                              // Update controller with all selected days
                              serviceDayController.text =
                                  provider.selectedDeliveryDays.join(', ');
                            }
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Select All and Clear All Buttons
                  Row(
                    children: [
                      // Select All Button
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
                            Icons.check_circle,
                            color: Colors.green,
                            size: 20,
                          ),
                          onPressed: () {
                            provider.selectedDeliveryDays.clear();
                            provider.selectedDeliveryDays.addAll(defaultDays);
                            serviceDayController.text =
                                provider.selectedDeliveryDays.join(', ');
                            provider.notifyListeners();
                          },
                        ),
                      ),
                      const SizedBox(width: 8),

                      // Clear All Button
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
                            Icons.close,
                            color: Colors.black,
                            size: 20,
                          ),
                          onPressed: () {
                            provider.clearAllDeliveryDays();
                            serviceDayController.clear();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

// Pet Bottle Product Selection Dialog Widget
Widget _buildPetBottleProductSelectionDialog(
  CustomerCareWebMainProvider pro,
) {
  return Consumer<SalesExecutiveProvider>(
    builder: (context, salesProvider, child) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Stack(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F7F7),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Pet Bottle Products',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF545454),
                            ),
                          ),
                        ),
                      ),
                      salesProvider.petBottleList.isEmpty
                          ? const Padding(
                              padding: EdgeInsets.all(32),
                              child: Center(
                                child: CircularProgressIndicator(),
                              ),
                            )
                          : ListView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: salesProvider.petBottleList.length,
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context, int index) {
                                final item = salesProvider.petBottleList[index];
                                return InkWell(
                                  onTap: () {
                                    if (item.isSelected) {
                                      salesProvider
                                          .unselectPetBottles(item.productName);
                                    } else {
                                      salesProvider
                                          .selectPetBottles(item.productName);
                                    }
                                    setState(() {});
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 10,
                                      horizontal: 10,
                                    ),
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: item.isSelected
                                          ? const Color(0xFFF3FFFF)
                                          : Colors.white,
                                      border: item.isSelected
                                          ? Border.all(
                                              color: const Color(0xFF3F9DD1),
                                              width: 1)
                                          : null,
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          height: 50,
                                          width: 50,
                                          margin:
                                              const EdgeInsets.only(right: 10),
                                          padding: const EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            boxShadow: const [
                                              BoxShadow(
                                                color: Color(0xFF0D0D0D),
                                                blurRadius: 1,
                                                spreadRadius: 1,
                                              ),
                                            ],
                                            color: Colors.white,
                                          ),
                                          child: Image.network(
                                            item.productImage,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                              return Image.asset(
                                                'assets/petBottles/petBottle.png',
                                              );
                                            },
                                          ),
                                        ),
                                        Expanded(
                                          child: Text(
                                            item.productName,
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          '${item.price.toStringAsFixed(2)} AED',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF3F9DD1),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        if (item.isSelected)
                                          const Icon(
                                            Icons.check_circle,
                                            color: Color(0xFF3F9DD1),
                                            size: 20,
                                          ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                      const SizedBox(height: 15),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        child: InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF3F9DD1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Center(
                              child: Text(
                                "Done",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.close),
                ),
              ),
            ],
          );
        },
      );
    },
  );
}

void showCurrentSupplierBottomSheetForCC(BuildContext context, CustomerCareWebMainProvider provider) {
  TextEditingController searchController = TextEditingController();
  searchController.text = provider.currentSupplierController.text;
  int? selectedIndex;

  // Set initial filtered list to all suppliers
  provider.filteredCurrentSupplierList = List.from(provider.currentSupplierList);

  showDialog(
    context: context,
    builder: (context88) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: StatefulBuilder(builder: (context56, setState) {
          return Container(
            width: 450,
            height: 600,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                top: 15,
              ),
              child: Column(
                children: [
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 8.0),
                        child: Text(
                          "Select or Add Current Supplier",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: searchController,
                    style: const TextStyle(color: Colors.black),
                    onChanged: (value) {
                      setState(() {
                        provider.filteredCurrentSupplierList = provider
                            .currentSupplierList
                            .where((supplier) => supplier.SupplierName
                                .toLowerCase()
                                .contains(value.toLowerCase()))
                            .toList();
                      });
                    },
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(vertical: 5),
                      hintText: "Select Current Supplier",
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: searchController.text.isNotEmpty
                          ? IconButton(
                              icon: Container(
                                padding: const EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.grey),
                                ),
                                child: const Icon(Icons.close, size: 17),
                              ),
                              onPressed: () {
                                setState(() {
                                  searchController.clear();
                                  provider.setCurrentSupplier('', '');
                                  provider.filteredCurrentSupplierList =
                                      List.from(provider.currentSupplierList);
                                });
                              },
                            )
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 10,
                    ),
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(context88);
                        showAddNewSupplierBottomSheetForCC(context, provider);
                      },
                      child: const Row(
                        children: [
                          Icon(
                            Icons.add,
                            size: 20,
                            color: Color(0xFF3F9DD1),
                          ),
                          Text(
                            " Add New Current Supplier",
                            style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF3F9DD1)),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: provider.filteredCurrentSupplierList.isNotEmpty
                        ? ListView.separated(
                            itemCount: provider.filteredCurrentSupplierList
                                .where((supplier) =>
                                    supplier.SupplierName.trim().isNotEmpty)
                                .toList()
                                .length,
                            padding: const EdgeInsets.only(bottom: 15),
                            separatorBuilder: (_, index) =>
                                const Divider(height: 1),
                            itemBuilder: (_, index) {
                              var item = provider.filteredCurrentSupplierList
                                  .where((supplier) =>
                                      supplier.SupplierName.trim().isNotEmpty)
                                  .toList()[index];
                              bool isSelected = selectedIndex == index ||
                                  provider.enquiryCustomerCurrentSupplierIdCt.text == item.supplierId;
                              return InkWell(
                                onTap: () {
                                  setState(() {
                                    selectedIndex = index;
                                    provider.setCurrentSupplier(
                                        item.SupplierName, item.supplierId);
                                  });
                                  Navigator.pop(context88);
                                },
                                child: Container(
                                  color: isSelected
                                      ? const Color(0xFFDBF3FF)
                                      : Colors.transparent,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 10,
                                      horizontal: 10,
                                    ),
                                    child: Text(
                                      item.SupplierName,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          )
                        : const Padding(
                            padding: EdgeInsets.only(top: 80),
                            child: Text(
                              "No Data found !!!",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          );
        }),
      );
    },
  );
}

void showAddNewSupplierBottomSheetForCC(BuildContext context, CustomerCareWebMainProvider provider) {
  TextEditingController nameController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  showDialog(
    context: context,
    builder: (context88) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: StatefulBuilder(builder: (context56, setState) {
          return Container(
            width: 400,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                top: 15,
              ),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 8.0),
                          child: Text(
                            "Add New Current Supplier",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 10.0),
                            child: Row(
                              children: [
                                Text(
                                  'Current Supplier',
                                  style: GoogleFonts.plusJakartaSans(
                                      textStyle: const TextStyle(
                                          color: Color(0xFF333333),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400)),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 2,
                          ),
                          TextFormField(
                            controller: nameController,
                            style: GoogleFonts.poppins(
                                textStyle: const TextStyle(
                                    color: Color(0xFF333333),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500)),
                            maxLines: 1,
                            keyboardType: TextInputType.name,
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 1, horizontal: 10),
                              hintText: "Current Supplier",
                              border: const OutlineInputBorder(
                                borderSide: BorderSide(color: Color(0xFFB4B4B4)),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              enabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide(color: Color(0xFFB4B4B4)),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              disabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide(color: Color(0xFFB4B4B4)),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10.0)),
                              ),
                              hintStyle: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.grey),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please add current supplier';
                              } else {
                                bool containsSupplierName =
                                    provider.currentSupplierList.any(
                                  (location) =>
                                      location.SupplierName.toLowerCase() ==
                                      value.toLowerCase(),
                                );
                                if (containsSupplierName) {
                                  return 'Current supplier already exists';
                                }
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () => Navigator.pop(context88),
                            child: Container(
                              height: 45,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  border: Border.all(color: Colors.black54),
                                  borderRadius: BorderRadius.circular(30)),
                              child: const Text(
                                "Close",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              if (formKey.currentState!.validate()) {
                                provider.setCurrentSupplier(
                                    nameController.text, '');
                                Navigator.pop(context88);
                              }
                            },
                            child: Container(
                              height: 45,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  color: const Color(0xFF3F9DD1),
                                  borderRadius: BorderRadius.circular(30)),
                              child: const Text(
                                "Add",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                  ],
                ),
              ),
            ),
          );
        }),
      );
    },
  );
}
