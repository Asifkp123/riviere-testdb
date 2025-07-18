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
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/activityLogsProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/AddotherProduct_DropDown.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/product_accessory_count_list_widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/modalClass/modals.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/locationTextfield_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../GoogleMapLocation/locationPicker.dart';
import '../../../GoogleMapLocation/locationPickerWeb.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../Sales Executive/models/buildingModel.dart';
import '../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../Store Operator/modals/staffDetails.dart';
import '../Controllers/mapProvider.dart';
import '../Widgets/AssignCheckBoxForCustomer.dart';

class NewConnectionScreen extends StatefulWidget {
  const NewConnectionScreen({super.key});

  @override
  State<NewConnectionScreen> createState() => _AddNewCustomerScreenState();
}

class _AddNewCustomerScreenState extends State<NewConnectionScreen> {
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




    // When same as WhatsApp is checked, sync the numbers
    _customerFormData.mobileNumberController.addListener(() {


      if (_sameAsWhatsapp) {
        _customerFormData.whatsappNumberController.text =
            _customerFormData.mobileNumberController.text;
      }
    });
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
          child: Consumer2<CustomerCareWebMainProvider,SalesExecutiveProvider>(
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
                      final adminProvider = Provider.of<AdminProvider>(context, listen: false);
                      // final salesProvider = Provider.of<SalesExecutiveProvider>(context, listen: false);
                      rValue.toggleRegion(region.regionName, region.regionId);

                      // List<String> regionRoutes = await rValue.getRoutesByRegionCC(context, region.regionName);
                      // print("Selected Region: ${region.regionName}, Available Routes: $regionRoutes");
                      rValue.fetchCoupons();
                      rValue.updateProductPricesForRegion(region.regionName, adminProvider);
                      rValue.addDefaultFiveGallonBottle(region.regionName, adminProvider);
                      salesProvider.fetchPetBottlesAndAccessories(region.regionName);
                      rValue.getRoutesByRegionCCForRoute(context, region.regionName);

                    },
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      width: 200,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        color: isSelected ? const Color(0xFF3F9DD1) : Colors.white,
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
                            color: isSelected ? Colors.white : const Color(0xFF545454),
                            size: 15,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            region.regionName,
                            style: GoogleFonts.poppins(
                              color: isSelected ? Colors.white : const Color(0xFF545454),
                              fontWeight: FontWeight.w400,
                              fontSize:  13,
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
    required TextEditingController controller,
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
    bool isNumeric = false, // NEW: Option to allow only numbers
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
              // boxShadow: [
              //   BoxShadow(
              //     color: Colors.black.withOpacity(0.1),
              //     offset: const Offset(0, 4),
              //     blurRadius: 8,
              //     spreadRadius: -1,
              //   ),
              // ],
            ),
            child: TextFormField(
              onEditingComplete: onEditingComplete,
              controller: controller,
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
    );
  }


  // Widget _buildFormField({
  //   required TextEditingController controller,
  //   required String label,
  //   required String hint,
  //   required FocusNode focusNode,
  //   FocusNode? nextFocus,
  //   bool isRequired = false,
  //   TextInputType keyboardType = TextInputType.text,
  //   Widget? suffix,
  //   bool readOnly = false,
  //   VoidCallback? onTap,
  //   int? maxLength, // New parameter to optionally limit input length
  // }) {
  //   return Padding(
  //     padding: const EdgeInsets.only(bottom: 12),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Padding(
  //           padding: const EdgeInsets.only(left: 4, bottom: 4),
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
  //         Container(
  //           decoration: BoxDecoration(
  //             color: Colors.white,
  //             borderRadius: BorderRadius.circular(12),
  //             boxShadow: [
  //               BoxShadow(
  //                 color: Colors.black.withOpacity(0.1),
  //                 offset: const Offset(0, 4),
  //                 blurRadius: 8,
  //                 spreadRadius: -1,
  //               ),
  //             ],
  //           ),
  //           child: TextFormField(
  //             controller: controller,
  //             focusNode: focusNode,
  //             keyboardType: keyboardType,
  //             readOnly: readOnly,
  //             onTap: onTap,
  //             inputFormatters: maxLength != null
  //                 ? [
  //               LengthLimitingTextInputFormatter(maxLength), // Limits characters
  //               if (keyboardType == TextInputType.phone)
  //                 FilteringTextInputFormatter.digitsOnly, // Only numbers for phone
  //             ]
  //                 : null,
  //             decoration: InputDecoration(
  //               hintText: hint,
  //               hintStyle: TextStyle(
  //                 fontSize: 13,
  //                 color: Colors.grey[400],
  //                 fontFamily: 'Google Popins',
  //               ),
  //               contentPadding:
  //               const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  //               border: InputBorder.none,
  //               suffixIcon: suffix,
  //             ),
  //             validator: isRequired
  //                 ? (value) => (value == null || value.isEmpty)
  //                 ? 'This field is required'
  //                 : null
  //                 : null,
  //             onFieldSubmitted: (_) {
  //               if (nextFocus != null) {
  //                 nextFocus.requestFocus();
  //               }
  //             },
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildFormField({
  //   required TextEditingController controller,
  //   required String label,
  //   required String hint,
  //   required FocusNode focusNode,
  //   FocusNode? nextFocus,
  //   bool isRequired = false,
  //   TextInputType keyboardType = TextInputType.text,
  //   Widget? suffix,
  //   bool readOnly = false,
  //   VoidCallback? onTap,
  // }) {
  //   return Padding(
  //     padding: const EdgeInsets.only(bottom: 12),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Padding(
  //           padding: const EdgeInsets.only(left: 4, bottom: 4),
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
  //         Container(
  //           decoration: BoxDecoration(
  //             color: Colors.white,
  //             borderRadius: BorderRadius.circular(12),
  //             boxShadow: [
  //               BoxShadow(
  //                 color: Colors.black.withOpacity(0.1),
  //                 offset: const Offset(0, 4),
  //                 blurRadius: 8,
  //                 spreadRadius: -1,
  //               ),
  //             ],
  //           ),
  //           child: TextFormField(
  //             controller: controller,
  //             focusNode: focusNode,
  //             keyboardType: keyboardType,
  //             readOnly: readOnly,
  //             onTap: onTap,
  //             decoration: InputDecoration(
  //               hintText: hint,
  //               hintStyle: TextStyle(
  //                 fontSize: 13,
  //                 color: Colors.grey[400],
  //                 fontFamily: 'Google Popins',
  //               ),
  //               contentPadding:
  //                   const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  //               border: InputBorder.none,
  //               suffixIcon: suffix,
  //             ),
  //             validator: isRequired
  //                 ? (value) => (value == null || value.isEmpty)
  //                     ? 'This field is required'
  //                     : null
  //                 : null,
  //             onFieldSubmitted: (_) {
  //               if (nextFocus != null) {
  //                 nextFocus.requestFocus();
  //               }
  //             },
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Dropdown component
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

  // Payment section
  Widget _buildPaymentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            "Payment Method",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF545454),
            ),
          ),
        ),
        Row(
          children: [
            _buildPaymentOption(
              title: "Cash",
              value: "Cash",
            ),
            const SizedBox(width: 12),
            _buildPaymentOption(
              title: "Card",
              value: "Card",
            ),
            const SizedBox(width: 12),
            _buildPaymentOption(
              title: "Bank Transfer",
              value: "Bank Transfer",
            ),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }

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
          color:
          // isSelected ? const Color(0xFF3F9DD1) :
          Colors.white,
          borderRadius: BorderRadius.circular(20),
          // border: Border.all(
          //   color: isSelected ? Colors.transparent : const Color(0xFFEEEEEE),
          // ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.check_circle : Icons.circle_outlined,
              size: 16,
              color:
              // isSelected ?
              const Color(0xFF3F9DD1)
                  // :Colors.black12,
            ),
            const SizedBox(width: 6),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color:
                // isSelected ? Colors.white :
                const Color(0xFF545454),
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
    CustomerCareWebMainProvider log = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    ActivityLogsProvider pro = Provider.of<ActivityLogsProvider>(context, listen: false);

    final isSelected = log.assignedTo == value;

    return InkWell(
      onTap: () async {
        log.toggleAssignedTo(value);
        if(title=="Sales Manager"){
            await log.fetchSalesMangerData('',context,pro.selectedCustomerRouteId);
            print("im seletceddddddd ");
            log.selectedAgents.clear();
            log. selectedAll = false;

            selectStaffList(context,'');

        }


      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color:
          // isSelected ? const Color(0xFF3F9DD1) :
          Colors.white,
          borderRadius: BorderRadius.circular(20),
          // border: Border.all(
          //   color: isSelected ? Colors.transparent : const Color(0xFFEEEEEE),
          // ),
        ),
        child: Row(
          children: [

            Icon(
              isSelected ? Icons.check_circle : Icons.circle_outlined,
              size: 16,
              color: isSelected ? const Color(0xFF3F9DD1): Colors.black12,
            ),
            const SizedBox(width: 6),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color:
                // isSelected ? Colors.white :
                const Color(0xFF545454),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Build assignment section
  // CustomerCareWebMainProvider log=Provider.of<CustomerCareWebMainProvider>(context,listen:false);

  Widget _buildAssignmentSection() {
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
        // Row(
        //   children: [
        //     _buildAssignedOption(
        //       title: "Sales Manager",
        //       value: "Sales Manager",
        //     ),
        //     const SizedBox(width: 12),
        //     _buildAssignedOption(
        //       title: "Call Center Team",
        //       value: "Call Center Team",
        //     ),
        //   ],
        // ),
        const Assigncheckboxforcustomer(),
        Consumer<CustomerCareWebMainProvider>(
            builder: (context1, provider, child) {
              return Align(
                  alignment: Alignment.bottomLeft,
                  child: Text( provider.selectedAgents.map((a) => a.agentName).join(', ')));
            }
        ),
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
    });
  }

  @override
  Widget build(BuildContext context) {
    const formElementWidth = 800.0;
    var height = MediaQuery.of(context).size.height;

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
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     const Expanded(
                    //       child: Center(
                    //         child: Text(
                    //           "New Connection",
                    //           style: TextStyle(
                    //             fontSize: 16,
                    //             fontWeight: FontWeight.w600,
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //     InkWell(
                    //       onTap: () => Navigator.pop(context),
                    //       borderRadius: BorderRadius.circular(12),
                    //       child: Container(
                    //         padding: const EdgeInsets.all(8),
                    //         decoration: BoxDecoration(
                    //           color: Colors.white,
                    //           borderRadius: BorderRadius.circular(12),
                    //           boxShadow: [
                    //             BoxShadow(
                    //               color: Colors.black.withOpacity(0.05),
                    //               blurRadius: 4,
                    //               offset: const Offset(0, 2),
                    //             ),
                    //           ],
                    //         ),
                    //         child: const Icon(Icons.close, size: 16),
                    //       ),
                    //     ),
                    //   ],
                    // ),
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
                            "New connection",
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
                          const Text(
                            "Customer Message",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF3F9DD1),
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: log.customerMsgController,
                            decoration: const InputDecoration(
                              hintText: "Type here....",
                              hintStyle: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF9B9B9B),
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

                    // Region selector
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
                                  controller: log.customerNameController,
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
                                    padding: EdgeInsets.only(
                                        left: 4, bottom: 4),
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
                                          fontFamily: 'Google Poppins'
                                      ),
                                      focusNode: _customerFormData
                                          .customerTypeFocusNode,
                                      nextFocusNode:
                                      _customerFormData.customerNameFocus,
                                      options: databaseProvider.customerTypeNames, // Changed this line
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
                                    return
                                      log.selectedCustomerType == "Watchman"?


                                      _buildFormField(
                                          controller: log.customerfocController,
                                          label: "Enter FOC",
                                          hint: "Enter FOC",
                                          focusNode: _customerFormData.floorFocus,
                                          nextFocus: _customerFormData.numberofDispenserFocus,
                                          isRequired: true,
                                          keyboardType: TextInputType.number):const SizedBox();
                                  }
                              ),


                              sizedBoxHT10,

                              // _buildFormField(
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
                              // _buildFormField(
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
                                  builder: (context, tabProvider, child) {
                                    return
                                      _buildFormField(
                                          controller: log.noOfDispenserController,
                                          // _customerFormData  .numberOfDispenseController,
                                          label: "Required Bottles",
                                          hint: "Enter number of bottles",
                                          focusNode: _customerFormData
                                              .numberofDispenserFocus,
                                          nextFocus:
                                          _customerFormData.remarkFocus,
                                          keyboardType: TextInputType.number,
                                          isNumeric: true,
                                          isRequired: true
                                      );
                                  }),
                              sizedBoxHT15,
                              Row(
                                children: [

                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: _buildFormField(
                                      controller: log.floorController,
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
                                            controller: log.roomController,
                                            // _customerFormData.roomNumberController,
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
                                controller: log.emailController,
                                // controller: _customerFormData.emailController,
                                label: "Email",
                                hint: "Enter email",
                                focusNode: _customerFormData.emailFocus,
                                nextFocus: _customerFormData.routeFocus,
                                keyboardType: TextInputType.emailAddress,
                              ),

                              // Consumer<CustomerCareWebMainProvider>(
                              //     builder: (context, routeValue, child) {
                              //       final selectedRegion = routeValue.regionName;
                              //
                              //       return FutureBuilder<List<String>>(
                              //         key: ValueKey(selectedRegion), // Force rebuild when region changes
                              //         future: routeValue.getRoutesByRegionCC(context, selectedRegion),
                              //         builder: (context, snapshot) {
                              //           List<String> availableRoutes = [];
                              //
                              //           // Show loading state or empty routes while fetching
                              //           if (snapshot.connectionState == ConnectionState.waiting) {
                              //             return Column(
                              //               crossAxisAlignment: CrossAxisAlignment.start,
                              //               children: [
                              //                 const Text(
                              //                   'Route',
                              //                   style: TextStyle(
                              //                     color: grey5454,
                              //                     fontSize: 12,
                              //                   ),
                              //                 ),
                              //                 const SizedBox(height: 5),
                              //                 KeyboardAutocompleteTextFieldNew(
                              //                   hint: 'Loading Routes...',
                              //                   nextFocusNode: _customerFormData.locationFocus,
                              //                   options: [], // Empty options while loading
                              //                   controller: routeValue.routeController,
                              //                   focusNode: _customerFormData.routeFocus,
                              //                   onOptionSelected: (String selection) async {
                              //                     routeValue.setroute(selection,"");
                              //                     routeValue.setRouteSelection(selection);
                              //
                              //                     print("Selected route: $selection");
                              //
                              //                     try {
                              //                       List<String> routesLocation =
                              //                       await routeValue.getLocationByRoutesCC(context, selection);
                              //                       print(
                              //                           "Selected route: $selection, Available Locations: $routesLocation");
                              //                     } catch (e) {
                              //                       print("Error fetching locations: $e");
                              //                     }
                              //                   },
                              //                 ),
                              //               ],
                              //             );
                              //           }
                              //
                              //           // When data is available, use it
                              //           if (snapshot.hasData) {
                              //             availableRoutes = snapshot.data!;
                              //           }
                              //
                              //           // Handle error state
                              //           if (snapshot.hasError) {
                              //             return Column(
                              //               crossAxisAlignment: CrossAxisAlignment.start,
                              //               children: [
                              //                 const Text(
                              //                   'Route',
                              //                   style: TextStyle(
                              //                     color: grey5454,
                              //                     fontSize: 12,
                              //                   ),
                              //                 ),
                              //                 const SizedBox(height: 5),
                              //                 KeyboardAutocompleteTextFieldNew(
                              //                   hint: 'Error loading routes',
                              //                   nextFocusNode: _customerFormData.locationFocus,
                              //                   options: [],
                              //                   controller: routeValue.routeController,
                              //                   focusNode: _customerFormData.routeFocus,
                              //                   onOptionSelected: (String selection) {},
                              //                 ),
                              //               ],
                              //             );
                              //           }
                              //
                              //           return Column(
                              //             crossAxisAlignment: CrossAxisAlignment.start,
                              //             children: [
                              //               const Text(
                              //                 'Route',
                              //                 style: TextStyle(
                              //                   color: grey5454,
                              //                   fontSize: 12,
                              //                 ),
                              //               ),
                              //               const SizedBox(height: 5),
                              //               KeyboardAutocompleteTextFieldNew(
                              //                 hint: 'Select Route',
                              //                 nextFocusNode: _customerFormData.locationFocus,
                              //                 options: availableRoutes,
                              //                 controller: routeValue.routeController,
                              //                 focusNode: _customerFormData.routeFocus,
                              //                 onOptionSelected: (String selection) async {
                              //                   routeValue.setroute(selection,"");
                              //                   routeValue.setRouteSelection(selection);
                              //
                              //                   print("Selected route: $selection");
                              //
                              //                   try {
                              //                     List<String> routesLocation =
                              //                     await routeValue.getLocationByRoutesCC(context, selection);
                              //                     print(
                              //                         "Selected route: $selection, Available Locations: $routesLocation");
                              //                   } catch (e) {
                              //                     print("Error fetching locations: $e");
                              //                   }
                              //                 },
                              //               ),
                              //
                              //             ],
                              //           );
                              //         },
                              //       );
                              //     }                              )

                              // Consumer<CustomerCareWebMainProvider>(
                              //   builder: (context, routeValue, child) {
                              //     final selectedRegion = routeValue.regionName;
                              //
                              //     return FutureBuilder<List<RouteModel>>(
                              //       key: ValueKey(selectedRegion), // Force rebuild when region changes
                              //       future: routeValue.getRoutesByRegionCC(context, selectedRegion),
                              //       builder: (context, snapshot) {
                              //         List<RouteModel> availableRoutes = [];
                              //
                              //         // Show loading state while fetching
                              //         if (snapshot.connectionState == ConnectionState.waiting) {
                              //           return Column(
                              //             crossAxisAlignment: CrossAxisAlignment.start,
                              //             children: [
                              //               const Text(
                              //                 'Route',
                              //                 style: TextStyle(
                              //                   color: grey5454,
                              //                   fontSize: 12,
                              //                 ),
                              //               ),
                              //               const SizedBox(height: 5),
                              //               KeyboardAutocompleteTextFieldNew(
                              //                 hint: 'Loading Routes...',
                              //                 nextFocusNode: _customerFormData.locationFocus,
                              //                 options: [], // Empty options while loading
                              //                 controller: routeValue.routeController,
                              //                 focusNode: _customerFormData.routeFocus,
                              //                 onOptionSelected: (String selection) {},
                              //               ),
                              //             ],
                              //           );
                              //         }
                              //
                              //         // Handle error state
                              //         if (snapshot.hasError) {
                              //           ScaffoldMessenger.of(context).showSnackBar(
                              //             const SnackBar(
                              //               backgroundColor: Colors.red,
                              //               content: Text('Failed to load routes.'),
                              //               duration: Duration(seconds: 2),
                              //             ),
                              //           );
                              //           return Column(
                              //             crossAxisAlignment: CrossAxisAlignment.start,
                              //             children: [
                              //               const Text(
                              //                 'Route',
                              //                 style: TextStyle(
                              //                   color: grey5454,
                              //                   fontSize: 12,
                              //                 ),
                              //               ),
                              //               const SizedBox(height: 5),
                              //               KeyboardAutocompleteTextFieldNew(
                              //                 hint: 'Error loading routes',
                              //                 nextFocusNode: _customerFormData.locationFocus,
                              //                 options: [],
                              //                 controller: routeValue.routeController,
                              //                 focusNode: _customerFormData.routeFocus,
                              //                 onOptionSelected: (String selection) {},
                              //               ),
                              //             ],
                              //           );
                              //         }
                              //
                              //         // When data is available, use it
                              //         if (snapshot.hasData && snapshot.data != null) {
                              //           availableRoutes = snapshot.data!.map((route) => route).toList();
                              //         }
                              //
                              //         return Column(
                              //           crossAxisAlignment: CrossAxisAlignment.start,
                              //           children: [
                              //             const Text(
                              //               'Route',
                              //               style: TextStyle(
                              //                 color: grey5454,
                              //                 fontSize: 12,
                              //               ),
                              //             ),
                              //             const SizedBox(height: 5),
                              //             KeyboardAutocompleteTextFieldNewForRoute(
                              //               hint: 'Select Route',
                              //               nextFocusNode: _customerFormData.locationFocus,
                              //               options: availableRoutes,
                              //               controller: routeValue.routeController,
                              //               focusNode: _customerFormData.routeFocus,
                              //               onOptionSelected: (String selection) async {
                              //                 routeValue.setroute(selection);
                              //                 routeValue.setRouteSelection(selection);
                              //
                              //                 print("Selected route: $selection");
                              //
                              //                 try {
                              //                   List<String> routesLocation =
                              //                   await routeValue.getLocationByRoutesCC(context, selection);
                              //                   print(
                              //                       "Selected route: $selection, Available Locations: $routesLocation");
                              //                 } catch (e) {
                              //                   print("Error fetching locations: $e");
                              //                 }
                              //               },
                              //             ),
                              //           ],
                              //         );
                              //       },
                              //     );
                              //   },
                              // )
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),


                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MobileNumberForm(
                                onNumbersChanged: (List<String> mobileNumbers, Set<int> whatsappIndexes, [List<String> manualWhatsappNumbers = const []]) {
                                  final log = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                                  log.updateMobileNumbers(mobileNumbers, whatsappIndexes, manualWhatsappNumbers);
                                },
                              ),
                              const SizedBox(height: 16),
                              // Consumer<CustomerCareWebMainProvider>(
                              //   builder: (context, locValue, child) {
                              //     final selectedRoute = locValue.routeNo;
                              //     print("selectedRoute11111111111: $selectedRoute");
                              //
                              //     return FutureBuilder<List<String>>(
                              //       key: ValueKey(selectedRoute), // Force rebuild when route changes
                              //       future: locValue.getLocationByRoutesCC(context, selectedRoute),
                              //       builder: (context, snapshot) {
                              //         print(
                              //             "Location dropdown - Data available: ${snapshot.hasData}, Data: ${snapshot.data}");
                              //         List<String> availableLoc = [];
                              //
                              //         // Show loading state while fetching
                              //         if (snapshot.connectionState == ConnectionState.waiting) {
                              //           return Column(
                              //             crossAxisAlignment: CrossAxisAlignment.start,
                              //             children: [
                              //               const Text(
                              //                 'Location',
                              //                 style: TextStyle(
                              //                   color: grey5454,
                              //                   fontSize: 12,
                              //                 ),
                              //               ),
                              //               const SizedBox(height: 5),
                              //               KeyboardAutocompleteTextFieldNew(
                              //                 hint: 'Loading Locations...',
                              //                 nextFocusNode: _customerFormData.buildingLocationFocus,
                              //                 options: [], // Empty options while loading
                              //                 controller: locValue.locationController,
                              //                 focusNode: _customerFormData.locationFocus,
                              //                 onOptionSelected: (String selection) {},
                              //               ),
                              //             ],
                              //           );
                              //         }
                              //
                              //         // When data is available, use it
                              //         if (snapshot.hasData && snapshot.data != null) {
                              //           availableLoc = snapshot.data!;
                              //         }
                              //
                              //         // Handle error state
                              //         if (snapshot.hasError) {
                              //           return Column(
                              //             crossAxisAlignment: CrossAxisAlignment.start,
                              //             children: [
                              //               const Text(
                              //                 'Location',
                              //                 style: TextStyle(
                              //                   color: grey5454,
                              //                   fontSize: 12,
                              //                 ),
                              //               ),
                              //               const SizedBox(height: 5),
                              //               KeyboardAutocompleteTextFieldNew(
                              //                 hint: 'Error loading locations',
                              //                 nextFocusNode: _customerFormData.buildingLocationFocus,
                              //                 options: [],
                              //                 controller: locValue.locationController,
                              //                 focusNode: _customerFormData.locationFocus,
                              //                 onOptionSelected: (String selection) {},
                              //               ),
                              //             ],
                              //           );
                              //         }
                              //
                              //         print("Locations for dropdown: $availableLoc");
                              //
                              //         return Column(
                              //           crossAxisAlignment: CrossAxisAlignment.start,
                              //           children: [
                              //             const Text(
                              //               'Location',
                              //               style: TextStyle(
                              //                 color: grey5454,
                              //                 fontSize: 12,
                              //               ),
                              //             ),
                              //             const SizedBox(height: 5),
                              //             // KeyboardAutocompleteTextFieldNew(
                              //             //   hint: 'Select Location',
                              //             //   nextFocusNode: _customerFormData.buildingLocationFocus,
                              //             //   options: availableLoc,
                              //             //   controller: locValue.locationController,
                              //             //   focusNode: _customerFormData.locationFocus,
                              //             //   onOptionSelected: (String selection) async {
                              //             //     locValue.setBuildingNAme(selection);
                              //             //     locValue.setLocationSelection(selection);
                              //             //     print("Selected location-----: $selection");
                              //             //
                              //             //     try {
                              //             //       List locationBuildingNAme = await locValue
                              //             //           .getBuldingNameByLocationCC(context, selection);
                              //             //       print(
                              //             //           "Selected location--: $selection, Available Buildings: $locationBuildingNAme");
                              //             //     } catch (e) {
                              //             //       print("Error fetching buildings: $e");
                              //             //     }
                              //             //   },
                              //             // ),
                              //             // Consumer<CustomerCareWebMainProvider>(
                              //             //   builder: (context, locValue, child) {
                              //             //     final routeValue = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                              //             //     bool isRouteSelected = routeValue.routeController.text.isNotEmpty;
                              //             //
                              //             //     return KeyboardAutocompleteTextFieldNew(
                              //             //       hint: 'Select Location',
                              //             //       nextFocusNode: _customerFormData.buildingLocationFocus,
                              //             //       options: availableLoc,
                              //             //       controller: locValue.locationController,
                              //             //       focusNode: _customerFormData.locationFocus,
                              //             //       onTap: () {
                              //             //         if (!isRouteSelected) {
                              //             //           // Show SnackBar and prevent interaction if no route is selected
                              //             //           ScaffoldMessenger.of(context).showSnackBar(
                              //             //             const SnackBar(
                              //             //               backgroundColor: Colors.red,
                              //             //               content: Text('Please select a route first.'),
                              //             //               duration: Duration(seconds: 2),
                              //             //             ),
                              //             //           );
                              //             //           // Prevent the field from gaining focus
                              //             //           _customerFormData.locationFocus.unfocus();
                              //             //           return;
                              //             //         }
                              //             //         // Allow interaction if a route is selected
                              //             //         _customerFormData.locationFocus.requestFocus();
                              //             //       },
                              //             //       onOptionSelected: (String selection) async {
                              //             //         if (!isRouteSelected) {
                              //             //           // Prevent selection if no route is selected
                              //             //           ScaffoldMessenger.of(context).showSnackBar(
                              //             //             const SnackBar(
                              //             //               backgroundColor: Colors.red,
                              //             //               content: Text('Please select a route first.'),
                              //             //               duration: Duration(seconds: 2),
                              //             //             ),
                              //             //           );
                              //             //           return;
                              //             //         }
                              //             //
                              //             //         // Proceed with the selection logic if a route is selected
                              //             //         // locValue.setBuildingNAme(selection);
                              //             //         locValue.setLocationSelection(selection);
                              //             //         print("Selected location-----: $selection");
                              //             //
                              //             //         try {
                              //             //           List locationBuildingNAme = await locValue.getBuldingNameByLocationCC(context, selection);
                              //             //           print("Selected location--: $selection, Available Buildings: $locationBuildingNAme");
                              //             //         } catch (e) {
                              //             //           print("Error fetching buildings: $e");
                              //             //         }
                              //             //       },
                              //             //     );
                              //             //   },
                              //             // ),
                              //
                              //
                              //             Consumer<CustomerCareWebMainProvider>(
                              //               builder: (context, locValue, child) {
                              //                 final routeValue = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                              //                 bool isRouteSelected = routeValue.routeController.text.isNotEmpty;
                              //
                              //                 return KeyboardAutocompleteTextFieldNew(
                              //                   hint: 'Select Location',
                              //                   nextFocusNode: _customerFormData.buildingLocationFocus,
                              //                   options: locValue.availableLoc,
                              //                   controller: locValue.locationController,
                              //                   focusNode: _customerFormData.locationFocus,
                              //                   onTap: () {
                              //                     if (!isRouteSelected) {
                              //                       // Show SnackBar and prevent interaction if no route is selected
                              //                       ScaffoldMessenger.of(context).showSnackBar(
                              //                         const SnackBar(
                              //                           backgroundColor: Colors.red,
                              //                           content: Text('Please select a route first.'),
                              //                           duration: Duration(seconds: 2),
                              //                         ),
                              //                       );
                              //                       // Prevent the field from gaining focus
                              //                       _customerFormData.locationFocus.unfocus();
                              //                       return;
                              //                     }
                              //                     // Allow interaction if a route is selected
                              //                     _customerFormData.locationFocus.requestFocus();
                              //                   },
                              //                   onOptionSelected: (String selection) async {
                              //                     if (!isRouteSelected) {
                              //                       // Prevent selection if no route is selected
                              //                       ScaffoldMessenger.of(context).showSnackBar(
                              //                         const SnackBar(
                              //                           backgroundColor: Colors.red,
                              //                           content: Text('Please select a route first.'),
                              //                           duration: Duration(seconds: 2),
                              //                         ),
                              //                       );
                              //                       return;
                              //                     }
                              //
                              //                     // Proceed with the selection logic if a route is selected
                              //                     // locValue.setBuildingNAme(selection.buildingName);
                              //                     locValue.setLocationSelection(selection);
                              //                     print("Selected location-----: $selection");
                              //
                              //                     try {
                              //                       await  locValue. getBuldingNameByLocationCCForNew(
                              //                           _selectedRegion,
                              //                           locValue.routeNo,
                              //                           selection);
                              //                     } catch (e) {
                              //                       print("Error fetching buildings: $e");
                              //                     }
                              //                   },
                              //                 );
                              //               },
                              //             ),
                              //           ],
                              //         );
                              //       },
                              //     );
                              //   },
                              // ),
                              // Consumer<CustomerCareWebMainProvider>(
                              //   builder: (context, locValue, child) {
                              //     final routeValue = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                              //     bool isRouteSelected = routeValue.routeController.text.isNotEmpty;
                              //
                              //     return KeyboardAutocompleteTextFieldNew(
                              //       hint: 'Select Location',
                              //       nextFocusNode: _customerFormData.buildingLocationFocus,
                              //       options: locValue.availableLoc,
                              //       controller: locValue.locationController,
                              //       focusNode: _customerFormData.locationFocus,
                              //       onTap: () {
                              //         if (!isRouteSelected) {
                              //           // Show SnackBar and prevent interaction if no route is selected
                              //           ScaffoldMessenger.of(context).showSnackBar(
                              //             const SnackBar(
                              //               backgroundColor: Colors.red,
                              //               content: Text('Please select a route first.'),
                              //               duration: Duration(seconds: 2),
                              //             ),
                              //           );
                              //           // Prevent the field from gaining focus
                              //           _customerFormData.locationFocus.unfocus();
                              //           return;
                              //         }
                              //         // Allow interaction if a route is selected
                              //         _customerFormData.locationFocus.requestFocus();
                              //       },
                              //       onOptionSelected: (String selection) async {
                              //         if (!isRouteSelected) {
                              //           // Prevent selection if no route is selected
                              //           ScaffoldMessenger.of(context).showSnackBar(
                              //             const SnackBar(
                              //               backgroundColor: Colors.red,
                              //               content: Text('Please select a route first.'),
                              //               duration: Duration(seconds: 2),
                              //             ),
                              //           );
                              //           return;
                              //         }
                              //
                              //         // Proceed with the selection logic if a route is selected
                              //         // locValue.setBuildingNAme(selection.buildingName);
                              //         locValue.setLocationSelection(selection);
                              //         print("Selected location-----: $selection");
                              //
                              //         try {
                              //           await  locValue. getBuldingNameByLocationCCForNew(
                              //               _selectedRegion,
                              //               locValue.routeNo,
                              //               selection);
                              //         } catch (e) {
                              //           print("Error fetching buildings: $e");
                              //         }
                              //       },
                              //     );
                              //   },
                              // ),

                              const Text(
                                "Route",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF545454),
                                ),
                              ),
                              Consumer<CustomerCareWebMainProvider>(
                                  builder: (context,routeValue,child) {
                                    print("2222222222222222222222222222");

                                    print(routeValue.availableRoutes.length.toString()+"routeValue.availableRoutes.length");
                                    return


                                      routeValue. routesLoading? const CircularProgressIndicator():
                                      KeyboardAutocompleteTextFieldNewForRoute(
                                        hint: 'Select Route',
                                        nextFocusNode: _customerFormData.locationFocus,
                                        options: routeValue.availableRoutes, // Use provider's availableRoutes
                                        controller: routeValue.routeController,
                                        focusNode: _customerFormData.routeFocus,
                                        onOptionSelected: (RouteModel selection) async {
                                          routeValue.setroute(selection.routeNo,selection.regionId);
                                          routeValue.setRouteSelection(selection.routeNo);
                                          routeValue.getLocationByRoutesCC(context, selection.routeNo);
                                          print("Selected routeeeeeeeeee: ${selection.routeNo}");

                                          // try {
                                          //
                                          //   // await routeValue.getRoutesByRegionCCForRoute(context, selection.routeName);
                                          //
                                          // } catch (e) {
                                          //   print("Error fetching locations: $e");
                                          // }
                                        },
                                      );
                                  }
                              ),
                              sizedBoxHT15,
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
                              Consumer<CustomerCareWebMainProvider>(
                                builder: (context, nValue, child) {
                                  bool isLocationSelected = nValue.locationController.text.isNotEmpty;

                                  return KeyboardAutocompleteTextFieldNewForBuildingLocation(
                                    hint: 'Select Building Name',
                                    nextFocusNode: _customerFormData.buildingNumberFocus,
                                    options: nValue.buildingsList,
                                    controller: nValue.buildingNameController,
                                    focusNode: _customerFormData.buildingNameFocus,
                                    enabled: isLocationSelected, // Use enabled property to control interaction
                                    onTap: () {
                                      if (!isLocationSelected) {
                                        // Show SnackBar if no location is selected
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            backgroundColor: Colors.red,
                                            content: Text('Please select a location first.'),
                                            duration: Duration(seconds: 2),
                                          ),
                                        );
                                        return; // Prevent further action
                                      }
                                      // No need to manually request focus here; the widget handles it
                                    },
                                    onOptionSelected: (BuildingModel selection) {
                                      if (!isLocationSelected) {
                                        // Prevent selection if no location is selected
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            backgroundColor: Colors.red,
                                            content: Text('Please select a location first.'),
                                            duration: Duration(seconds: 2),
                                          ),
                                        );
                                        return;
                                      }

                                      // Proceed with the selection logic
                                      nValue.setBuildingNAme(selection);
                                      nValue.setBuildingNameSelection(selection.buildingName);
                                      nValue.setSectionNo(selection.section);

                                      String buildingId = nValue.buildingIdMap[selection] ?? "";
                                      nValue.setBuildingId(buildingId);
                                      print("Selected buildingname-----: ${selection.buildingName}");
                                      print("Selected building ID: $buildingId");
                                    },
                                  );
                                },
                              ),
                              const SizedBox(height: 15),
                              Consumer<MapProvider>(
                                  builder: (context12,mapPro, child) {
                                    return _buildFormField(
                                      controller: log.customerBuildingLocation,
                                      // controller: _customerFormData
                                      //     .buildingLocationController,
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
                                            onLocationPicked: (LatLng location, String address) {
                                              print('Picked location: $location, Address: $address 11111111111111111111111111111111111');
                                              // Optionally, you can update your UI or state here with the picked location
                                              log.customerBuildingLocation.text = mapPro.selectedLocation != null
                                                  ? ' ${mapPro.address}'
                                                  : 'No location selected';
                                              FocusScope.of(context).requestFocus(_customerFormData.streetNameFocus);
                                            },
                                          ),
                                          context,
                                        );
                                      },
                                      readOnly: true,

                                    );
                                  }
                              ),
                              const SizedBox(height: 15,),
                              Row(
                                children: [
                                  Expanded(
                                    child: Consumer<CustomerCareWebMainProvider>(
                                      builder: (context, pro, child) {
                                        // Ensure controller is initialized
                                        if (log.weeklyConsumptionController == null) {
                                          print("Warning: weeklyConsumptionController is null");
                                          log.weeklyConsumptionController = TextEditingController();
                                        }
                                        return Padding(
                                          padding: const EdgeInsets.only(bottom: 12),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              const Padding(
                                                padding: EdgeInsets.only(left: 4, bottom: 4),
                                                child: Row(
                                                  children: [
                                                    Text(
                                                      'Weekly Consumption',
                                                      style: TextStyle(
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
                                                  color: Colors.white,
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: TextFormField(
                                                  controller: log.weeklyConsumptionController,
                                                  focusNode: _customerFormData.weeklyConsumptionFocus,
                                                  keyboardType: TextInputType.number,
                                                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                                  enabled: true,
                                                  decoration: InputDecoration(
                                                    hintText: 'Enter amount',
                                                    hintStyle: TextStyle(
                                                      fontSize: 13,
                                                      color: Colors.grey[400],
                                                      fontFamily: 'Google Popins', // Update to 'Poppins' if using GoogleFonts.poppins
                                                    ),
                                                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                                    border: InputBorder.none,
                                                  ),
                                                  onChanged: (String value) {
                                                    print("onChanged triggered with value: $value");
                                                    pro.fetchBottlePriceCalculation(value);
                                                  },
                                                  validator: (value) {
                                                    if (value == null || value.isEmpty) {
                                                      return 'Please enter Bottle Count';
                                                    }
                                                    int? bottleCount = int.tryParse(value);
                                                    if (bottleCount == null || bottleCount <= 0) {
                                                      return 'Please enter a valid number greater than zero';
                                                    }
                                                    return null;
                                                  },
                                                  onFieldSubmitted: (_) {
                                                    print("onFieldSubmitted triggered");
                                                    if (_customerFormData.bottlePrizeFocus != null) {
                                                      FocusScope.of(context).requestFocus(_customerFormData.bottlePrizeFocus);
                                                    }
                                                  },
                                                  onTap: () {
                                                    print("TextFormField tapped");
                                                  },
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
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 20.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Consumer<CustomerCareWebMainProvider>(
                                            builder: (context, pro, child) {
                                              return Text(
                                                "Bottle Price ",
                                                style: GoogleFonts.poppins(
                                                  textStyle: const TextStyle(
                                                    color: Color(0xFF545454), // grey5454
                                                    fontSize: 12, // font13
                                                    fontWeight: FontWeight.w400, // wt400
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                          sizedBoxHT8,
                                          Consumer<CustomerCareWebMainProvider>(
                                            builder: (context, pro, child) {
                                              print("Bottle Price updated: ${pro.bottlePriceController.text}");
                                              return Text(
                                                '${pro.enquiryBottlePrice == 0 ? pro.waterPrice : pro.bottlePriceController.text.toString()} AED',
                                                style: GoogleFonts.poppins(
                                                  textStyle: const TextStyle(
                                                    color: Color(0xFF000000), // black0000
                                                    fontSize: 14.5, // font13
                                                    fontWeight: FontWeight.w400, // wt400
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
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

                              // _buildFormField(
                              //   controller: log.mainRoadController,
                              //   // _customerFormData.mainRoadController,
                              //   label: "Main Road",
                              //   hint: "Enter Main Road",
                              //   focusNode: _customerFormData.mainRoadFocus,
                              //   nextFocus: _customerFormData.landmarkFocus,
                              // ),
                              // _buildFormField(
                              //   controller: log.landMarkController,
                              //   // _customerFormData.landmarkController,
                              //   label: "Landmark",
                              //   hint: "Enter landmark",
                              //   focusNode: _customerFormData.landmarkFocus,
                              //   nextFocus: _customerFormData.buildingNameFocus,
                              // ),


                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Right column
                        Expanded(
                          child: Column(
                            crossAxisAlignment:   CrossAxisAlignment.start,

                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildFormField(
                                        controller: log.whatsAppNumberController,
                                        label: 'WhatsApp Number',
                                        hint: 'Enter WhatsApp number',
                                        focusNode: _customerFormData.whatsappNumberFocus,
                                        isRequired: true
                                      // onAddPressed: _addWhatsappNumber,
                                    ),],),),
                              // Consumer<CustomerCareWebMainProvider>(
                              //     builder: (context, routeValue, child) {
                              //       final selectedRegion = routeValue.regionName;
                              //
                              //       return FutureBuilder<List<String>>(
                              //         key: ValueKey(selectedRegion), // Force rebuild when region changes
                              //         future: routeValue.getRoutesByRegionCC(context, selectedRegion),
                              //         builder: (context, snapshot) {
                              //           List<String> availableRoutes = [];
                              //
                              //           // Show loading state or empty routes while fetching
                              //           if (snapshot.connectionState == ConnectionState.waiting) {
                              //             return Column(
                              //               crossAxisAlignment: CrossAxisAlignment.start,
                              //               children: [
                              //                 const Text(
                              //                   'Route',
                              //                   style: TextStyle(
                              //                     color: grey5454,
                              //                     fontSize: 12,
                              //                   ),
                              //                 ),
                              //
                              //                 const SizedBox(height: 5),
                              //                 KeyboardAutocompleteTextFieldNew(
                              //                   hint: 'Loading Routes...',
                              //                   nextFocusNode: _customerFormData.locationFocus,
                              //                   options: [], // Empty options while loading
                              //                   controller: routeValue.routeController,
                              //                   focusNode: _customerFormData.routeFocus,
                              //                   onOptionSelected: (String selection) async {
                              //                     // routeValue.setroute(selection);
                              //                     routeValue.setRouteSelection(selection);
                              //
                              //                     print("Selected route: $selection");
                              //
                              //                     try {
                              //                       List<String> routesLocation =
                              //                       await routeValue.getLocationByRoutesCC(context, selection);
                              //                       print(
                              //                           "Selected route: $selection, Available Locations: $routesLocation");
                              //                     } catch (e) {
                              //                       print("Error fetching locations: $e");
                              //                     }
                              //                   },
                              //                 ),
                              //               ],
                              //             );
                              //           }
                              //
                              //           // When data is available, use it
                              //           if (snapshot.hasData) {
                              //             availableRoutes = snapshot.data!;
                              //           }
                              //
                              //           // Handle error state
                              //           if (snapshot.hasError) {
                              //             return Column(
                              //               crossAxisAlignment: CrossAxisAlignment.start,
                              //               children: [
                              //                 const Text(
                              //                   'Route',
                              //                   style: TextStyle(
                              //                     color: grey5454,
                              //                     fontSize: 12,
                              //                   ),
                              //                 ),
                              //                 const SizedBox(height: 5),
                              //                 KeyboardAutocompleteTextFieldNew(
                              //                   hint: 'Error loading routes',
                              //                   nextFocusNode: _customerFormData.locationFocus,
                              //                   options: [],
                              //                   controller: routeValue.routeController,
                              //                   focusNode: _customerFormData.routeFocus,
                              //                   onOptionSelected: (String selection) {},
                              //                 ),
                              //               ],
                              //             );
                              //           }
                              //
                              //           return Column(
                              //             crossAxisAlignment: CrossAxisAlignment.start,
                              //             children: [
                              //               const Text(
                              //                 'Route',
                              //                 style: TextStyle(
                              //                   color: grey5454,
                              //                   fontSize: 12,
                              //                 ),
                              //               ),
                              //               const SizedBox(height: 5),
                              //               // KeyboardAutocompleteTextFieldNew(
                              //               //   hint: 'Select Route',
                              //               //   nextFocusNode: _customerFormData.locationFocus,
                              //               //   options: availableRoutes,
                              //               //   controller: routeValue.routeController,
                              //               //   focusNode: _customerFormData.routeFocus,
                              //               //   onOptionSelected: (String selection) async {
                              //               //     // routeValue.setroute(selection);
                              //               //     routeValue.setRouteSelection(selection);
                              //               //
                              //               //     print("Selected route: $selection");
                              //               //
                              //               //     try {
                              //               //       List<String> routesLocation =
                              //               //       await routeValue.getLocationByRoutesCC(context, selection);
                              //               //       print(
                              //               //           "Selected route: $selection, Available Locations: $routesLocation");
                              //               //     } catch (e) {
                              //               //       print("Error fetching locations: $e");
                              //               //     }
                              //               //   },
                              //               // ),
                              //
                              //
                              //
                              //             ],
                              //           );
                              //         },
                              //       );
                              //     }                              ),
                              //
                              //



                              const Text(
                                "Location",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF545454),
                                ),
                              ),
                              Consumer<CustomerCareWebMainProvider>(
                                builder: (context, locValue, child) {
                                  final routeValue = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                                  bool isRouteSelected = routeValue.routeController.text.isNotEmpty;

                                  return KeyboardAutocompleteTextFieldNew(
                                    hint: 'Select Location',
                                    nextFocusNode: _customerFormData.buildingLocationFocus,
                                    options: locValue.availableLoc,
                                    controller: locValue.locationController,
                                    focusNode: _customerFormData.locationFocus,
                                    onTap: () {
                                      if (!isRouteSelected) {
                                        // Show SnackBar and prevent interaction if no route is selected
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            backgroundColor: Colors.red,
                                            content: Text('Please select a route first.'),
                                            duration: Duration(seconds: 2),
                                          ),
                                        );
                                        // Prevent the field from gaining focus
                                        _customerFormData.locationFocus.unfocus();
                                        return;
                                      }
                                      // Allow interaction if a route is selected
                                      _customerFormData.locationFocus.requestFocus();
                                    },
                                    onOptionSelected: (String selection) async {
                                      if (!isRouteSelected) {
                                        // Prevent selection if no route is selected
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            backgroundColor: Colors.red,
                                            content: Text('Please select a route first.'),
                                            duration: Duration(seconds: 2),
                                          ),
                                        );
                                        return;
                                      }

                                      // Proceed with the selection logic if a route is selected
                                      // locValue.setBuildingNAme(selection.buildingName);
                                      locValue.setLocationSelection(selection);
                                      print("Selected location-----: $selection");

                                      try {
                                        await  locValue. getBuldingNameByLocationCCForNew(
                                            _selectedRegion,
                                            locValue.routeNo,
                                            selection);
                                      } catch (e) {
                                        print("Error fetching buildings: $e");
                                      }
                                    },
                                  );
                                },
                              ),
                              // Consumer<CustomerCareWebMainProvider>(
                              //     builder: (context, tabProvider, child) {
                              //   return tabProvider.selectedIndex == 0
                              //       ? Column(
                              //           children: [
                              //             _buildFormField(
                              //               controller:
                              //                   log.currentSupplierController,
                              //               // _customerFormData.currentSupplierController,
                              //               label: "Current Supplier",
                              //               hint: "Enter supplier",
                              //               focusNode: _customerFormData
                              //                   .currentSupplierFocus,
                              //               nextFocus: _customerFormData
                              //                   .currentWeeklyConsumptionFocus,
                              //             ),
                              //             _buildFormField(
                              //                 controller: log
                              //                     .currentWeeklyConsumptionAmountController,
                              //                 // _customerFormData.currentWeeklyConsumptionController,
                              //                 label:
                              //                     "Current Weekly Consumption",
                              //                 hint: "Enter amount",
                              //                 focusNode: _customerFormData
                              //                     .currentWeeklyConsumptionFocus,
                              //                 nextFocus: _customerFormData
                              //                     .weeklyConsumptionFocus,
                              //                 keyboardType:
                              //                     TextInputType.number,
                              //                 isNumeric: true),
                              //           ],
                              //         )
                              //       : const SizedBox.shrink();
                              // }),
                              // Row(
                              //   children: [
                              //     Expanded(
                              //       child: _buildFormField(
                              //         controller:
                              //             log.weeklyConsumptionController,
                              //         // _customerFormData.weeklyConsumptionController,
                              //         label: "Weekly Consumption",
                              //         hint: "Enter amount",
                              //         focusNode: _customerFormData
                              //             .weeklyConsumptionFocus,
                              //         nextFocus:
                              //             _customerFormData.bottlePrizeFocus,
                              //         keyboardType: TextInputType.number,
                              //         isNumeric: true,
                              //       ),
                              //     ),
                              //     sizedBoxWT14,
                              //     Expanded(
                              //       child:
                              //           Consumer<CustomerCareWebMainProvider>(
                              //               builder: (context, pro, child) {
                              //         return _buildFormField(
                              //           controller: log.bottlePriceController,
                              //           // _customerFormData .bottlePrizeController,
                              //           label: "Bottle Price",
                              //           hint: "Enter price",
                              //           focusNode:
                              //               _customerFormData.bottlePrizeFocus,
                              //           nextFocus: pro.selectedIndex == 0
                              //               ? _customerFormData
                              //                   .numberofDispenserFocus
                              //               : _customerFormData
                              //                   .fiveGalloneDepositFocusNode,
                              //           keyboardType: TextInputType.number,
                              //           isNumeric: true,
                              //           suffix: const Text(
                              //             "AED",
                              //             style: TextStyle(
                              //               fontSize: 12,
                              //               color: Color(0xFF9B9B9B),
                              //             ),
                              //           ),
                              //         );
                              //       }),
                              //     ),
                              //   ],
                              // ),
                              //
                              const SizedBox(height: 15,),
                              _buildFormField(
                                controller: log.buildingNumberController,
                                // _customerFormData
                                //     .buildingNumberController,
                                label: "Building Number",
                                hint: "Number",
                                isRequired: true,
                                focusNode:
                                _customerFormData.buildingNumberFocus,
                                nextFocus: _customerFormData.floorFocus,
                              ),

                              const SizedBox(height: 15,),
                              _buildFormField(
                                controller: log.streetNameController,
                                // _customerFormData.streetNameController,
                                label: "Street Name",
                                hint: "Enter street name",
                                focusNode: _customerFormData.streetNameFocus,
                                nextFocus: _customerFormData.mainRoadFocus,
                              ),
                              const SizedBox(height: 15,),
                              Container(
                                height: 50,
                                margin:
                                const EdgeInsets.symmetric(vertical: 16),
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
                                            value: val.isDoNotDisturb=="yes",
                                            onChanged: (value) {
                                              val.toggleDND(value?"yes":"no");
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
                      ],
                    ),
                    // Current supplier section

                    // Weekly consumption and bottle price

                    // Do not disturb toggle
                    Row(
                      children: [
                        Expanded(
                          child: _buildFormField(
                            controller: log
                                .fiveGallonDepositController,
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
                          child: _buildFormField(
                            controller: log
                                .fiveGallonFacilityController,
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
                    // Consumer2<CustomerCareWebMainProvider, SalesExecutiveProvider>(
                    //     builder: (context32, tabProvider, salesPro, child) {
                    //
                    //       return tabProvider.selectedIndex == 1
                    //           ? accessoryProductListWidget(salesPro.existingAccessoriesList, _customerFormData)
                    //       ///hard coded product details
                    //       // Column(
                    //       //         children: [
                    //       //           Row(
                    //       //             children: [
                    //       //               Expanded(
                    //       //                 child: _buildFormField(
                    //       //                   controller: log
                    //       //                       .fiveGallonDepositController,
                    //       //                   // _customerFormData
                    //       //                   //     .buildingNumberController,
                    //       //                   label: "Five Gallon Deposit",
                    //       //                   hint: "Enter Count",
                    //       //                   focusNode: _customerFormData
                    //       //                       .fiveGalloneDepositFocusNode,
                    //       //                   nextFocus: _customerFormData
                    //       //                       .fiveGallonFacilityFocusNode,
                    //       //                 ),
                    //       //               ),
                    //       //               const SizedBox(width: 8),
                    //       //               Expanded(
                    //       //                 child: _buildFormField(
                    //       //                   controller: log
                    //       //                       .fiveGallonFacilityController,
                    //       //                   // _customerFormData.floorController,
                    //       //                   label: "Five Gallon Facility",
                    //       //                   hint: "Enter Count",
                    //       //                   focusNode: _customerFormData
                    //       //                       .fiveGallonFacilityFocusNode,
                    //       //                   nextFocus: _customerFormData
                    //       //                       .miniDispenserSaleFocusNode,
                    //       //                 ),
                    //       //               ),
                    //       //             ],
                    //       //           ),
                    //       //           Row(
                    //       //             children: [
                    //       //               Expanded(
                    //       //                 child: _buildFormField(
                    //       //                   onEditingComplete: () {
                    //       //                     // final adminProvider =
                    //       //                     //     Provider.of<
                    //       //                     //             AdminProvider>(
                    //       //                     //         context,
                    //       //                     //         listen: false);
                    //       //                     // log.addProductForCC(
                    //       //                     //     "Mini Water Dispenser",
                    //       //                     //     "Accessories",
                    //       //                     //     "Sale",
                    //       //                     //     adminProvider);
                    //       //                   },
                    //       //                   controller: log
                    //       //                       .miniDispenserSaleController,
                    //       //                   // _customerFormData
                    //       //                   //     .buildingNumberController,
                    //       //                   label:
                    //       //                       "Mini Water Dispenser Sale",
                    //       //                   hint: "Enter Count",
                    //       //
                    //       //                   focusNode: _customerFormData
                    //       //                       .miniDispenserSaleFocusNode,
                    //       //                   nextFocus: _customerFormData
                    //       //                       .miniDispenserFacilityFocusNode,
                    //       //                 ),
                    //       //               ),
                    //       //               const SizedBox(width: 8),
                    //       //               Expanded(
                    //       //                 child: _buildFormField(
                    //       //                   onEditingComplete: () {
                    //       //                     // final adminProvider =
                    //       //                     //     Provider.of<
                    //       //                     //             AdminProvider>(
                    //       //                     //         context,
                    //       //                     //         listen: false);
                    //       //                     // log.addProductForCC(
                    //       //                     //     "Mini Water Dispenser",
                    //       //                     //     "Accessories",
                    //       //                     //     "Facility",
                    //       //                     //     adminProvider);
                    //       //                   },
                    //       //                   controller: log
                    //       //                       .miniDispenserFacilityController,
                    //       //                   // _customerFormData.floorController,
                    //       //                   label:
                    //       //                       "Mini Water Dispenser Facility",
                    //       //                   hint: "Enter Count",
                    //       //                   focusNode: _customerFormData
                    //       //                       .miniDispenserFacilityFocusNode,
                    //       //                   nextFocus: _customerFormData
                    //       //                       .hotCoolSaleFocusNode,
                    //       //                 ),
                    //       //               ),
                    //       //             ],
                    //       //           ),
                    //       //           Row(
                    //       //             children: [
                    //       //               Expanded(
                    //       //                 child: _buildFormField(
                    //       //                   onEditingComplete: () {
                    //       //                     // final adminProvider =
                    //       //                     //     Provider.of<
                    //       //                     //             AdminProvider>(
                    //       //                     //         context,
                    //       //                     //         listen: false);
                    //       //                     // log.addProductForCC(
                    //       //                     //     "Hot & Cool Dispenser",
                    //       //                     //     "Accessories",
                    //       //                     //     "Sale",
                    //       //                     //     adminProvider);
                    //       //                   },
                    //       //                   controller: log
                    //       //                       .hotCoolDispenserSaleController,
                    //       //                   // _customerFormData
                    //       //                   //     .buildingNumberController,
                    //       //                   label:
                    //       //                       "Hot & Cool Dispenser Sale",
                    //       //                   hint: "Enter Count",
                    //       //
                    //       //                   focusNode: _customerFormData
                    //       //                       .hotCoolSaleFocusNode,
                    //       //                   nextFocus: _customerFormData
                    //       //                       .hotCoolFacilityFocusNode,
                    //       //                 ),
                    //       //               ),
                    //       //               const SizedBox(width: 8),
                    //       //               Expanded(
                    //       //                 child: _buildFormField(
                    //       //                   onEditingComplete: () {
                    //       //                     // final adminProvider =
                    //       //                     //     Provider.of<
                    //       //                     //             AdminProvider>(
                    //       //                     //         context,
                    //       //                     //         listen: false);
                    //       //                     // log.addProductForCC(
                    //       //                     //     "Hot & Cool Dispenser",
                    //       //                     //     "Accessories",
                    //       //                     //     "Facility",
                    //       //                     //     adminProvider);
                    //       //                   },
                    //       //                   controller: log
                    //       //                       .hotCoolDispenserFacilityController,
                    //       //                   // _customerFormData.floorController,
                    //       //                   label:
                    //       //                       "Hot & Cool Dispenser Facility",
                    //       //                   hint: "Enter Count",
                    //       //
                    //       //                   focusNode: _customerFormData
                    //       //                       .hotCoolFacilityFocusNode,
                    //       //                   nextFocus: _customerFormData
                    //       //                       .manualPumpSaleFocusNode,
                    //       //                 ),
                    //       //               ),
                    //       //             ],
                    //       //           ),
                    //       //           Row(
                    //       //             children: [
                    //       //               Expanded(
                    //       //                 child: _buildFormField(
                    //       //                   controller: log
                    //       //                       .manualPumpSaleController,
                    //       //                   // _customerFormData
                    //       //                   //     .buildingNumberController,
                    //       //                   label: "Manual Pump Sale",
                    //       //                   hint: "Enter Count",
                    //       //
                    //       //                   focusNode: _customerFormData
                    //       //                       .manualPumpSaleFocusNode,
                    //       //                   nextFocus: _customerFormData
                    //       //                       .manualPumpFacilityFocusNode,
                    //       //                 ),
                    //       //               ),
                    //       //               const SizedBox(width: 8),
                    //       //               Expanded(
                    //       //                 child: _buildFormField(
                    //       //                   controller: log
                    //       //                       .manualPumpFacilityController,
                    //       //                   // _customerFormData.floorController,
                    //       //                   label: "Manual Pump Facility",
                    //       //                   hint: "Enter Count",
                    //       //
                    //       //                   focusNode: _customerFormData
                    //       //                       .manualPumpFacilityFocusNode,
                    //       //                   nextFocus: _customerFormData
                    //       //                       .bottleRackSaleFocusNode,
                    //       //                 ),
                    //       //               ),
                    //       //             ],
                    //       //           ),
                    //       //           Row(
                    //       //             children: [
                    //       //               Expanded(
                    //       //                 child: _buildFormField(
                    //       //                   controller: log
                    //       //                       .bottleRackSaleController,
                    //       //                   // _customerFormData
                    //       //                   //     .buildingNumberController,
                    //       //                   label: "Bottle Rack Sale",
                    //       //                   hint: "Enter Count",
                    //       //
                    //       //                   focusNode: _customerFormData
                    //       //                       .bottleRackSaleFocusNode,
                    //       //                   nextFocus: _customerFormData
                    //       //                       .bottleRackFacilityFocusNode,
                    //       //                 ),
                    //       //               ),
                    //       //               const SizedBox(width: 8),
                    //       //               Expanded(
                    //       //                 child: _buildFormField(
                    //       //                   controller: log
                    //       //                       .bottleRackFacilityController,
                    //       //                   // _customerFormData.floorController,
                    //       //                   label: "Bottle Rack Facility",
                    //       //                   hint: "Enter Count",
                    //       //
                    //       //                   focusNode: _customerFormData
                    //       //                       .bottleRackFacilityFocusNode,
                    //       //                   nextFocus: _customerFormData
                    //       //                       .remarkFocus,
                    //       //                 ),
                    //       //               ),
                    //       //             ],
                    //       //           ),
                    //       //         ],
                    //       //       )
                    //           : const SizedBox();
                    //     }),
                    // Remarks
                    _buildFormField(
                      controller: log.remarkController,
                      label: "Remarks",
                      hint: "Enter any additional notes",
                      focusNode: _customerFormData.remarkFocus,
                      nextFocus: null,
                    ),

                    // Order section
//                     Container(
//                       margin: const EdgeInsets.symmetric(vertical: 12),
//                       padding: const EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(16),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.04),
//                             blurRadius: 8,
//                             offset: const Offset(0, 2),
//                           ),
//                         ],
//                       ),
//                       child: Consumer<CustomerCareWebMainProvider>(
//                           builder: (context, value, child) {
//                             return Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     const Text(
//                                       "Order Details",
//                                       style: TextStyle(
//                                         fontSize: 14,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                     ),
//                                     IconButton(
//                                       icon: const Icon(Icons.keyboard_arrow_up),
//                                       onPressed: () {},
//                                       padding: EdgeInsets.zero,
//                                       constraints: const BoxConstraints(),
//                                     ),
//                                   ],
//                                 ),
//                                 const Divider(),
//
//                                 // Order date
//                                 // Padding(
//                                 //   padding:
//                                 //       const EdgeInsets.only(top: 8, bottom: 16),
//                                 //   child: Column(
//                                 //     crossAxisAlignment: CrossAxisAlignment.start,
//                                 //     children: [
//                                 //       const Text(
//                                 //         "Delivery Date",
//                                 //         style: TextStyle(
//                                 //           fontSize: 12,
//                                 //           fontWeight: FontWeight.w500,
//                                 //           color: Color(0xFF9B9B9B),
//                                 //         ),
//                                 //       ),
//                                 //       const SizedBox(height: 8),
//                                 //       InkWell(
//                                 //         onTap: () async {
//                                 //           final pickedDate = await showDatePicker(
//                                 //             context: context,
//                                 //             initialDate: _orderDate,
//                                 //             firstDate: DateTime.now()
//                                 //                 .subtract(const Duration(days: 30)),
//                                 //             lastDate: DateTime.now()
//                                 //                 .add(const Duration(days: 365)),
//                                 //           );
//                                 //           if (pickedDate != null) {
//                                 //             setState(() {
//                                 //               _orderDate = pickedDate;
//                                 //             });
//                                 //           }
//                                 //         },
//                                 //         child: Container(
//                                 //           padding: const EdgeInsets.symmetric(
//                                 //               horizontal: 16, vertical: 12),
//                                 //           decoration: BoxDecoration(
//                                 //             color: Colors.white,
//                                 //             borderRadius: BorderRadius.circular(12),
//                                 //             border: Border.all(
//                                 //                 color: const Color(0xFFEEEEEE)),
//                                 //           ),
//                                 //           child: Row(
//                                 //             mainAxisAlignment:
//                                 //                 MainAxisAlignment.spaceBetween,
//                                 //             children: [
//                                 //               Text(
//                                 //                 "${_orderDate.day}-${_orderDate.month}-${_orderDate.year}",
//                                 //                 style: const TextStyle(
//                                 //                   fontSize: 14,
//                                 //                   fontWeight: FontWeight.w400,
//                                 //                 ),
//                                 //               ),
//                                 //               const Icon(
//                                 //                 Icons.calendar_month,
//                                 //                 color: Color(0xFF3F9DD1),
//                                 //                 size: 18,
//                                 //               ),
//                                 //             ],
//                                 //           ),
//                                 //         ),
//                                 //       ),
//                                 //     ],
//                                 //   ),
//                                 // ),
//                                 Padding(
//                                   padding:
//                                   const EdgeInsets.only(top: 8, bottom: 16),
//                                   child: Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       const Text(
//                                         "Delivery Date",
//                                         style: TextStyle(
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w500,
//                                           color: Color(0xFF9B9B9B),
//                                         ),
//                                       ),
//                                       const SizedBox(height: 8),
//                                       InkWell(
//                                         onTap: () async {
//                                           final pickedDate = await showDatePicker(
//                                             context: context,
//                                             initialDate: log
//                                                 .selectedDeliveryDate, // Use provider value
//                                             firstDate: DateTime.now()
//                                                 .subtract(const Duration(days: 30)),
//                                             lastDate: DateTime.now()
//                                                 .add(const Duration(days: 365)),
//                                           );
//                                           if (pickedDate != null) {
//                                             log.setDeliveryDate(
//                                                 pickedDate); // Use provider method
//                                           }
//                                         },
//                                         child: Container(
//                                           padding: const EdgeInsets.symmetric(
//                                               horizontal: 16, vertical: 12),
//                                           decoration: BoxDecoration(
//                                             color: Colors.white,
//                                             borderRadius: BorderRadius.circular(12),
//                                             border: Border.all(
//                                                 color: const Color(0xFFEEEEEE)),
//                                           ),
//                                           child: Row(
//                                             mainAxisAlignment:
//                                             MainAxisAlignment.spaceBetween,
//                                             children: [
//                                               Text(
//                                                 "${log.selectedDeliveryDate.day}-${log.selectedDeliveryDate.month}-${log.selectedDeliveryDate.year}", // Use provider value
//                                                 style: const TextStyle(
//                                                   fontSize: 14,
//                                                   fontWeight: FontWeight.w400,
//                                                 ),
//                                               ),
//                                               const Icon(
//                                                 Icons.calendar_month,
//                                                 color: Color(0xFF3F9DD1),
//                                                 size: 18,
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 // // Bottle counter
//                                 // _buildCounter(
//                                 //   label: "Five Gallon Bottle",
//                                 //   price: "6.5 AED / Bottle",
//                                 //   value: log.bottleCount,
//                                 //   onChanged: (value) {
//                                 //     log.updateBottleCount(value);
//                                 //   },
//                                 // ),
//
//                                 // sizedBoxHT5,
//                                 // value.selectedProductsForCC.isNotEmpty
//                                 //     ? ListView.builder(
//                                 //         shrinkWrap: true,
//                                 //         itemCount:
//                                 //             value.selectedProductsForCC.length,
//                                 //         itemBuilder: (context, index) {
//                                 //           final product =
//                                 //               value.selectedProductsForCC[index];
//                                 //           return Stack(
//                                 //             children: [
//                                 //               Container(
//                                 //                 padding: EdgeInsets.symmetric(
//                                 //                     vertical: 4),
//                                 //                 margin: EdgeInsets.symmetric(
//                                 //                     vertical: 4, horizontal: 2),
//                                 //                 decoration: BoxDecoration(
//                                 //                   color: whiteFFFF,
//                                 //                   boxShadow: [
//                                 //                     BoxShadow(
//                                 //                       color: Colors.black
//                                 //                           .withOpacity(0.04),
//                                 //                       blurRadius: 8,
//                                 //                       offset: const Offset(0, 2),
//                                 //                     ),
//                                 //                   ],
//                                 //                   borderRadius:
//                                 //                       BorderRadius.circular(12),
//                                 //                 ),
//                                 //                 child: Padding(
//                                 //                   padding:
//                                 //                       const EdgeInsets.symmetric(
//                                 //                           horizontal: 10,
//                                 //                           vertical: 12),
//                                 //                   child: Column(
//                                 //                     children: [
//                                 //                       Row(
//                                 //                         mainAxisAlignment:
//                                 //                             MainAxisAlignment
//                                 //                                 .spaceBetween,
//                                 //                         children: [
//                                 //                           Text_Widget(
//                                 //                             text: product
//                                 //                                 .productName!,
//                                 //                             fontSize: font12,
//                                 //                             fontweight: wt400,
//                                 //                             color: blue3F9D,
//                                 //                           ),
//                                 //                           Text_Widget(
//                                 //                             text: product
//                                 //                                 .displayPrice,
//                                 //                             fontSize: font12,
//                                 //                             fontweight: wt400,
//                                 //                             color: blue3F9D,
//                                 //                           ),
//                                 //                         ],
//                                 //                       ),
//                                 //                       sizedBoxHT15,
//                                 //                       Row(
//                                 //                         mainAxisAlignment:
//                                 //                             MainAxisAlignment
//                                 //                                 .spaceBetween,
//                                 //                         children: [
//                                 //                           Row(
//                                 //                             children: [
//                                 //                               Icon(
//                                 //                                   Icons
//                                 //                                       .sell_outlined,
//                                 //                                   size: 17),
//                                 //                               sizedBoxWT10,
//                                 //                               Text_Widget(
//                                 //                                 text: "Sales",
//                                 //                                 fontSize: font12,
//                                 //                                 fontweight: wt600,
//                                 //                                 color: black1111,
//                                 //                               ),
//                                 //                             ],
//                                 //                           ),
//                                 //                           Row(
//                                 //                             children: [
//                                 //                               GestureDetector(
//                                 //                                 onTap: () {
//                                 //                                   value
//                                 //                                       .decreaseProductQuantity(
//                                 //                                           index);
//                                 //                                 },
//                                 //                                 child: CircleAvatar(
//                                 //                                   backgroundColor:
//                                 //                                       blueF3FF,
//                                 //                                   radius: 12,
//                                 //                                   child: Icon(
//                                 //                                     Icons.remove,
//                                 //                                     color: blue3F9D,
//                                 //                                     size: 15,
//                                 //                                   ),
//                                 //                                 ),
//                                 //                               ),
//                                 //                               sizedBoxWT10,
//                                 //                               Text_Widget(
//                                 //                                 text:
//                                 //                                     "${value.getProductQuantity(index)}",
//                                 //                                 fontSize: font14,
//                                 //                                 fontweight: wt500,
//                                 //                                 color: black1111,
//                                 //                               ),
//                                 //                               sizedBoxWT10,
//                                 //                               GestureDetector(
//                                 //                                 onTap: () {
//                                 //                                   value
//                                 //                                       .increaseProductQuantity(
//                                 //                                           index);
//                                 //                                 },
//                                 //                                 child: CircleAvatar(
//                                 //                                   radius: 12,
//                                 //                                   backgroundColor:
//                                 //                                       blueF3FF,
//                                 //                                   child: Icon(
//                                 //                                     Icons.add,
//                                 //                                     color: blue3F9D,
//                                 //                                     size: 15,
//                                 //                                   ),
//                                 //                                 ),
//                                 //                               ),
//                                 //                             ],
//                                 //                           ),
//                                 //                         ],
//                                 //                       ),
//                                 //                     ],
//                                 //                   ),
//                                 //                 ),
//                                 //               ),
//                                 //               Positioned(
//                                 //                 top: -5,
//                                 //                 right: -5,
//                                 //                 child: IconButton(
//                                 //                   icon: Icon(
//                                 //                     Icons.close,
//                                 //                     size: 16,
//                                 //                     color: black0000,
//                                 //                   ),
//                                 //                   onPressed: () {
//                                 //                     value.removeProduct(index);
//                                 //                   },
//                                 //                 ),
//                                 //               )
//                                 //             ],
//                                 //           );
//                                 //         },
//                                 //       )
//                                 //     : Text("No Products"),
//                                 //
//                                 // sizedBoxHT10,
//                                 // // Add other product dropdown
//                                 // Align(
//                                 //   alignment: Alignment.center,
//                                 //   child:  AddOtherProductDropDown(region: "",),
//                                 // ),
//
//                                 // Urgent order checkbox
//
//
//                                 value.selectedProductsForCC.isNotEmpty
//                                     ? ListView.builder(
//                                   shrinkWrap: true,
//                                   itemCount: value.selectedProductsForCC.length,
//                                   itemBuilder: (context, index) {
//                                     final product = value.selectedProductsForCC[index];
//                                     return Container(
//                                       padding: const EdgeInsets.symmetric(vertical: 4),
//                                       margin: const EdgeInsets.symmetric(vertical: 4),
//                                       decoration: BoxDecoration(
//                                         color: whiteFFFF,
//                                         borderRadius: BorderRadius.circular(12),
//                                       ),
//                                       child: Padding(
//                                         padding: const EdgeInsets.symmetric(
//                                             horizontal: 10, vertical: 12),
//                                         child: Column(
//                                           children: [
//                                             Row(
//                                               mainAxisAlignment:
//                                               MainAxisAlignment.spaceBetween,
//                                               children: [
//                                                 Text_Widget(
//                                                   text: product.productName!,
//                                                   fontSize: font14,
//                                                   fontweight: wt500,
//                                                   color: blue3F9D,
//                                                 ),
//                                                 Text_Widget(
//                                                   text: product.displayPrice,
//                                                   fontSize: font14,
//                                                   fontweight: wt500,
//                                                   color: blue3F9D,
//                                                 ),
//                                               ],
//                                             ),
//                                             sizedBoxHT15,
//                                             Row(
//                                               mainAxisAlignment:
//                                               MainAxisAlignment.spaceBetween,
//                                               children: [
//                                                 Row(
//                                                   children: [
//                                                     const Icon(Icons.sell_outlined,
//                                                         size: 17),
//                                                     sizedBoxWT10,
//                                                     Text_Widget(
//                                                       text: "Sales",
//                                                       fontSize: font12,
//                                                       fontweight: wt600,
//                                                       color: black1111,
//                                                     ),
//                                                   ],
//                                                 ),
//                                                 Row(
//                                                   children: [
//                                                     GestureDetector(
//                                                       onTap: () {
//                                                         print(index);
//                                                         print("asdasdasdads");
//                                                         print(value.selectedProductsForCC.length.toString()+"asdvascasd");
//                                                         value.decrement(index);
//                                                         value.selectedProducts[index].proQuantity.text =
//                                                             value.getCount(index).toStringAsFixed(1); // Sync controller
//                                                       },
//                                                       child: const CircleAvatar(
//                                                         backgroundColor: blueF3FF,
//                                                         radius: 12,
//                                                         child: Icon(
//                                                           Icons.remove,
//                                                           color: blue3F9D,
//                                                           size: 15,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     sizedBoxWT10, // Ensure this is SizedBox(width: 10)
//                                                     SizedBox(
//                                                       width: 50,
//
//                                                       child: TextField(
//                                                         controller: value.selectedProducts[index].proQuantity, // Use proQuantity
//                                                         keyboardType: const TextInputType.numberWithOptions(decimal: true),
//                                                         textAlign: TextAlign.center,
//                                                         style:  TextStyle(
//                                                           fontSize: font14,
//                                                           fontWeight: FontWeight.w500,
//                                                           color: black1111,
//                                                         ),
//                                                         decoration: const InputDecoration(
//                                                           border: InputBorder.none,
//                                                           contentPadding: EdgeInsets.zero,
//                                                         ),
//                                                         inputFormatters: [
//                                                           FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')), // Allow up to 2 decimals
//                                                         ],
//                                                         onChanged: (newValue) {
//                                                           final parsedValue = double.tryParse(newValue) ?? 1.0;
//                                                           value.updateQuantity(index, parsedValue);
//                                                         },
//                                                       ),
//                                                     ),
//                                                     sizedBoxWT10, // Ensure this is SizedBox(width: 10)
//                                                     GestureDetector(
//                                                       onTap: () {
//                                                         value.increment(index);
//                                                         value.selectedProducts[index].proQuantity.text =
//                                                             value.getCount(index).toStringAsFixed(1); // Sync controller
//                                                       },
//                                                       child: const CircleAvatar(
//                                                         radius: 12,
//                                                         backgroundColor: blueF3FF,
//                                                         child: Icon(
//                                                           Icons.add,
//                                                           color: blue3F9D,
//                                                           size: 15,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 )
//                                               ],
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     );
//                                   },
//                                 )
//                                     : const Text("No Products"),
//
//                                 sizedBoxHT10,
//                                 AddOtherProductDropDown(region: _selectedRegion, from: '',),
//                                 const SizedBox(
//                                   height: 8,
//                                 ),
//                                 InkWell(
//                                   onTap: () {
//                                     log.toggleUrgency(!log.isUrgent);
//                                   },
//                                   borderRadius: BorderRadius.circular(20),
//                                   child: Container(
//                                     padding: const EdgeInsets.symmetric(
//                                         horizontal: 16, vertical: 8),
//                                     decoration: BoxDecoration(
//                                       color:
//                                       // log.isUrgent ? green00A82A :
//                                       Colors.white,
//                                       borderRadius: BorderRadius.circular(20),
//                                       // border: Border.all(
//                                       //   color: log.isUrgent
//                                       //       ? Colors.transparent
//                                       //       : const Color(0xFFEEEEEE),
//                                       // ),
//                                     ),
//                                     child: Row(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         Icon(
//                                           log.isUrgent
//                                               ? Icons.check_circle
//                                               : Icons.circle_outlined,
//                                           size: 16,
//                                           color: log.isUrgent
//                                               ? green00A82A
//                                               : Colors.black12,
//                                         ),
//                                         const SizedBox(width: 6),
//                                         Text(
//                                           "Very Urgent Order",
//                                           style: TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.w500,
//                                             color: const Color(0xFF545454),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(
//                                   height: 8,
//                                 ),
//                                 // Urgent order checkbox
//
//                                 // Payment section
//                                 _buildPaymentSection(),
//
//                                 // Assignment section
//                                 _buildAssignmentSection(),
//                                 Consumer<CustomerCareWebMainProvider>(
//                                     builder: (context1, provider, child) {
//                                       return Align(
//                                           alignment: Alignment.bottomLeft,
//                                           child: Text( provider.selectedAgents.map((a) => a.agentName).join(', ')));
//                                     }
//                                 ),
// SizedBox(height: 5,),
//                                 // Submit and Cancel buttons
//                                 Align(
//                                   alignment: Alignment.center,
//                                   child: SizedBox(
//                                     width: MediaQuery.of(context).size.width / 2,
//                                     child: Row(
//                                       mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         // Expanded(
//                                         //   child: SecondaryButton_Widget(
//                                         //     text: 'Cancel',
//                                         //     onPressed: () {
//                                         //       Navigator.pop(context);
//                                         //     },
//                                         //   ),
//                                         // ),
//                                         GestureDetector(
//                                           onTap: () {
//                                             Navigator.pop(context);
//                                           },
//                                           child: Container(
//                                             height: 48,
//                                             width: formElementWidth / 2,
//                                             decoration: BoxDecoration(
//                                               boxShadow: [
//                                                 BoxShadow(
//                                                     color: Colors.black12,
//                                                     blurStyle: BlurStyle.outer,
//                                                     blurRadius: 5
//
//                                                 )
//                                               ],
//                                               color: whiteFFFF,
//                                               borderRadius: BorderRadius.circular(25),
//                                               border: Border.all(
//                                                 color: black0000.withAlpha(20),
//                                               ),
//                                             ),
//                                             child: Center(
//                                               child: Text_Widget(
//                                                 text: "Cancel",
//                                                 fontSize: font11,
//                                                 fontweight: wt600,
//                                                 color: blue3F9D,
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                         const SizedBox(
//                                           width: 15,
//                                         ),
//                                         Consumer<ActivityLogsProvider>(
//                                           builder: (context,value100,child) {
//                                             return log.addNewCustomerForCCloader?CircularProgressIndicator(color: Colors.blue,):Expanded(
//                                               child: PrimaryButton_Widget(
//                                                   text: 'Submit',
//                                                   onPressed: () {
//                                                     if (_formKey.currentState!
//                                                         .validate()) {
//
//                                                       log.addNewCustomerForCC(context,value100.selectedCustomerID,"New Connection",[]);
//
//                                                       // Handle form submission
//                                                     }
//                                                     print("Clicked submit");
//                                                   }),
//                                             );
//                                           }
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             );
//                           }),
//                     ),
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
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      "Order Details",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.keyboard_arrow_up),
                                      onPressed: () {},
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                    ),
                                  ],
                                ),
                                const Divider(),

                                // Order date
                                // Padding(
                                //   padding:
                                //       const EdgeInsets.only(top: 8, bottom: 16),
                                //   child: Column(
                                //     crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //       const Text(
                                //         "Delivery Date",
                                //         style: TextStyle(
                                //           fontSize: 12,
                                //           fontWeight: FontWeight.w500,
                                //           color: Color(0xFF9B9B9B),
                                //         ),
                                //       ),
                                //       const SizedBox(height: 8),
                                //       InkWell(
                                //         onTap: () async {
                                //           final pickedDate = await showDatePicker(
                                //             context: context,
                                //             initialDate: _orderDate,
                                //             firstDate: DateTime.now()
                                //                 .subtract(const Duration(days: 30)),
                                //             lastDate: DateTime.now()
                                //                 .add(const Duration(days: 365)),
                                //           );
                                //           if (pickedDate != null) {
                                //             setState(() {
                                //               _orderDate = pickedDate;
                                //             });
                                //           }
                                //         },
                                //         child: Container(
                                //           padding: const EdgeInsets.symmetric(
                                //               horizontal: 16, vertical: 12),
                                //           decoration: BoxDecoration(
                                //             color: Colors.white,
                                //             borderRadius: BorderRadius.circular(12),
                                //             border: Border.all(
                                //                 color: const Color(0xFFEEEEEE)),
                                //           ),
                                //           child: Row(
                                //             mainAxisAlignment:
                                //                 MainAxisAlignment.spaceBetween,
                                //             children: [
                                //               Text(
                                //                 "${_orderDate.day}-${_orderDate.month}-${_orderDate.year}",
                                //                 style: const TextStyle(
                                //                   fontSize: 14,
                                //                   fontWeight: FontWeight.w400,
                                //                 ),
                                //               ),
                                //               const Icon(
                                //                 Icons.calendar_month,
                                //                 color: Color(0xFF3F9DD1),
                                //                 size: 18,
                                //               ),
                                //             ],
                                //           ),
                                //         ),
                                //       ),
                                //     ],
                                //   ),
                                // ),
                                Padding(
                                  padding:
                                  const EdgeInsets.only(top: 8, bottom: 16),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        "Delivery Date",
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFF9B9B9B),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      InkWell(
                                        onTap: () async {
                                          final pickedDate = await showDatePicker(
                                            context: context,
                                            initialDate: log
                                                .selectedDeliveryDate, // Use provider value
                                            firstDate: DateTime.now()
                                                .subtract(const Duration(days: 30)),
                                            lastDate: DateTime.now()
                                                .add(const Duration(days: 365)),
                                          );
                                          if (pickedDate != null) {
                                            log.setDeliveryDate(
                                                pickedDate); // Use provider method
                                          }
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16, vertical: 12),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(12),
                                            border: Border.all(
                                                color: const Color(0xFFEEEEEE)),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                "${log.selectedDeliveryDate.day}-${log.selectedDeliveryDate.month}-${log.selectedDeliveryDate.year}", // Use provider value
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                              const Icon(
                                                Icons.calendar_month,
                                                color: Color(0xFF3F9DD1),
                                                size: 18,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // // Bottle counter
                                // _buildCounter(
                                //   label: "Five Gallon Bottle",
                                //   price: "6.5 AED / Bottle",
                                //   value: log.bottleCount,
                                //   onChanged: (value) {
                                //     log.updateBottleCount(value);
                                //   },
                                // ),

                                // sizedBoxHT5,
                                // value.selectedProductsForCC.isNotEmpty
                                //     ? ListView.builder(
                                //         shrinkWrap: true,
                                //         itemCount:
                                //             value.selectedProductsForCC.length,
                                //         itemBuilder: (context, index) {
                                //           final product =
                                //               value.selectedProductsForCC[index];
                                //           return Stack(
                                //             children: [
                                //               Container(
                                //                 padding: EdgeInsets.symmetric(
                                //                     vertical: 4),
                                //                 margin: EdgeInsets.symmetric(
                                //                     vertical: 4, horizontal: 2),
                                //                 decoration: BoxDecoration(
                                //                   color: whiteFFFF,
                                //                   boxShadow: [
                                //                     BoxShadow(
                                //                       color: Colors.black
                                //                           .withOpacity(0.04),
                                //                       blurRadius: 8,
                                //                       offset: const Offset(0, 2),
                                //                     ),
                                //                   ],
                                //                   borderRadius:
                                //                       BorderRadius.circular(12),
                                //                 ),
                                //                 child: Padding(
                                //                   padding:
                                //                       const EdgeInsets.symmetric(
                                //                           horizontal: 10,
                                //                           vertical: 12),
                                //                   child: Column(
                                //                     children: [
                                //                       Row(
                                //                         mainAxisAlignment:
                                //                             MainAxisAlignment
                                //                                 .spaceBetween,
                                //                         children: [
                                //                           Text_Widget(
                                //                             text: product
                                //                                 .productName!,
                                //                             fontSize: font12,
                                //                             fontweight: wt400,
                                //                             color: blue3F9D,
                                //                           ),
                                //                           Text_Widget(
                                //                             text: product
                                //                                 .displayPrice,
                                //                             fontSize: font12,
                                //                             fontweight: wt400,
                                //                             color: blue3F9D,
                                //                           ),
                                //                         ],
                                //                       ),
                                //                       sizedBoxHT15,
                                //                       Row(
                                //                         mainAxisAlignment:
                                //                             MainAxisAlignment
                                //                                 .spaceBetween,
                                //                         children: [
                                //                           Row(
                                //                             children: [
                                //                               Icon(
                                //                                   Icons
                                //                                       .sell_outlined,
                                //                                   size: 17),
                                //                               sizedBoxWT10,
                                //                               Text_Widget(
                                //                                 text: "Sales",
                                //                                 fontSize: font12,
                                //                                 fontweight: wt600,
                                //                                 color: black1111,
                                //                               ),
                                //                             ],
                                //                           ),
                                //                           Row(
                                //                             children: [
                                //                               GestureDetector(
                                //                                 onTap: () {
                                //                                   value
                                //                                       .decreaseProductQuantity(
                                //                                           index);
                                //                                 },
                                //                                 child: CircleAvatar(
                                //                                   backgroundColor:
                                //                                       blueF3FF,
                                //                                   radius: 12,
                                //                                   child: Icon(
                                //                                     Icons.remove,
                                //                                     color: blue3F9D,
                                //                                     size: 15,
                                //                                   ),
                                //                                 ),
                                //                               ),
                                //                               sizedBoxWT10,
                                //                               Text_Widget(
                                //                                 text:
                                //                                     "${value.getProductQuantity(index)}",
                                //                                 fontSize: font14,
                                //                                 fontweight: wt500,
                                //                                 color: black1111,
                                //                               ),
                                //                               sizedBoxWT10,
                                //                               GestureDetector(
                                //                                 onTap: () {
                                //                                   value
                                //                                       .increaseProductQuantity(
                                //                                           index);
                                //                                 },
                                //                                 child: CircleAvatar(
                                //                                   radius: 12,
                                //                                   backgroundColor:
                                //                                       blueF3FF,
                                //                                   child: Icon(
                                //                                     Icons.add,
                                //                                     color: blue3F9D,
                                //                                     size: 15,
                                //                                   ),
                                //                                 ),
                                //                               ),
                                //                             ],
                                //                           ),
                                //                         ],
                                //                       ),
                                //                     ],
                                //                   ),
                                //                 ),
                                //               ),
                                //               Positioned(
                                //                 top: -5,
                                //                 right: -5,
                                //                 child: IconButton(
                                //                   icon: Icon(
                                //                     Icons.close,
                                //                     size: 16,
                                //                     color: black0000,
                                //                   ),
                                //                   onPressed: () {
                                //                     value.removeProduct(index);
                                //                   },
                                //                 ),
                                //               )
                                //             ],
                                //           );
                                //         },
                                //       )
                                //     : Text("No Products"),
                                //
                                // sizedBoxHT10,
                                // // Add other product dropdown
                                // Align(
                                //   alignment: Alignment.center,
                                //   child:  AddOtherProductDropDown(region: "",),
                                // ),

                                // Urgent order checkbox


                                value.selectedProductsForCC.isNotEmpty
                                    ? ListView.builder(
                                  shrinkWrap: true,
                                  itemCount: value.selectedProductsForCC.length,
                                  itemBuilder: (context, index) {
                                    final product = value.selectedProductsForCC[index];
                                    return Container(
                                      padding: const EdgeInsets.symmetric(vertical: 4),
                                      margin: const EdgeInsets.symmetric(vertical: 4),
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 12),
                                        child: Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text: product.productName!,
                                                  fontSize: font14,
                                                  fontweight: wt500,
                                                  color: blue3F9D,
                                                ),
                                                Text_Widget(
                                                  text: product.displayPrice,
                                                  fontSize: font14,
                                                  fontweight: wt500,
                                                  color: blue3F9D,
                                                ),
                                              ],
                                            ),
                                            sizedBoxHT15,
                                            Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    const Icon(Icons.sell_outlined,
                                                        size: 17),
                                                    sizedBoxWT10,
                                                    Text_Widget(
                                                      text: "Sales",
                                                      fontSize: font12,
                                                      fontweight: wt600,
                                                      color: black1111,
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  children: [
                                                    GestureDetector(
                                                      onTap: () {
                                                        print(index);
                                                        print("asdasdasdads");
                                                        print(value.selectedProductsForCC.length.toString()+"asdvascasd");
                                                        value.decrement(index);
                                                        value.selectedProducts[index].proQuantity.text =
                                                            value.getCount(index).toStringAsFixed(1); // Sync controller
                                                      },
                                                      child: const CircleAvatar(
                                                        backgroundColor: blueF3FF,
                                                        radius: 12,
                                                        child: Icon(
                                                          Icons.remove,
                                                          color: blue3F9D,
                                                          size: 15,
                                                        ),
                                                      ),
                                                    ),
                                                    sizedBoxWT10, // Ensure this is SizedBox(width: 10)
                                                    SizedBox(
                                                      width: 50,

                                                      child: TextField(
                                                        controller: value.selectedProducts[index].proQuantity, // Use proQuantity
                                                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                                        textAlign: TextAlign.center,
                                                        style:  TextStyle(
                                                          fontSize: font14,
                                                          fontWeight: FontWeight.w500,
                                                          color: black1111,
                                                        ),
                                                        decoration: const InputDecoration(
                                                          border: InputBorder.none,
                                                          contentPadding: EdgeInsets.zero,
                                                        ),
                                                        inputFormatters: [
                                                          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')), // Allow up to 2 decimals
                                                        ],
                                                        onChanged: (newValue) {
                                                          final parsedValue = double.tryParse(newValue) ?? 1.0;
                                                          value.updateQuantity(index, parsedValue);
                                                        },
                                                      ),
                                                    ),
                                                    sizedBoxWT10, // Ensure this is SizedBox(width: 10)
                                                    GestureDetector(
                                                      onTap: () {
                                                        value.increment(index);
                                                        value.selectedProducts[index].proQuantity.text =
                                                            value.getCount(index).toStringAsFixed(1); // Sync controller
                                                      },
                                                      child: const CircleAvatar(
                                                        radius: 12,
                                                        backgroundColor: blueF3FF,
                                                        child: Icon(
                                                          Icons.add,
                                                          color: blue3F9D,
                                                          size: 15,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                )
                                    : const Text("No Products"),

                                sizedBoxHT10,
                                AddOtherProductDropDown(region: _selectedRegion, from: '',),
                                const SizedBox(
                                  height: 8,
                                ),
                                InkWell(
                                  onTap: () {
                                    log.toggleUrgency(!log.isUrgent);
                                  },
                                  borderRadius: BorderRadius.circular(20),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    decoration: BoxDecoration(
                                      color:
                                      // log.isUrgent ? green00A82A :
                                      Colors.white,
                                      borderRadius: BorderRadius.circular(20),
                                      // border: Border.all(
                                      //   color: log.isUrgent
                                      //       ? Colors.transparent
                                      //       : const Color(0xFFEEEEEE),
                                      // ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          log.isUrgent
                                              ? Icons.check_circle
                                              : Icons.circle_outlined,
                                          size: 16,
                                          color: log.isUrgent
                                              ? green00A82A
                                              : Colors.black12,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          "Very Urgent Order",
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            color: const Color(0xFF545454),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 8,
                                ),
                                // Urgent order checkbox

                                // Payment section
                                _buildPaymentSection(),

                                // Assignment section
                                _buildAssignmentSection(),
                                Consumer<CustomerCareWebMainProvider>(
                                    builder: (context1, provider, child) {
                                      return Align(
                                          alignment: Alignment.bottomLeft,
                                          child: Text( provider.selectedAgents.map((a) => a.agentName).join(', ')));
                                    }
                                ),
                                SizedBox(height: 5,),
                                // Submit and Cancel buttons
                                Align(
                                  alignment: Alignment.center,
                                  child: SizedBox(
                                    width: MediaQuery.of(context).size.width / 2,
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        // Expanded(
                                        //   child: SecondaryButton_Widget(
                                        //     text: 'Cancel',
                                        //     onPressed: () {
                                        //       Navigator.pop(context);
                                        //     },
                                        //   ),
                                        // ),
                                        GestureDetector(
                                          onTap: () {
                                            Navigator.pop(context);
                                          },
                                          child: Container(
                                            height: 48,
                                            width: formElementWidth / 2,
                                            decoration: BoxDecoration(
                                              boxShadow: [
                                                BoxShadow(
                                                    color: Colors.black12,
                                                    blurStyle: BlurStyle.outer,
                                                    blurRadius: 5

                                                )
                                              ],
                                              color: whiteFFFF,
                                              borderRadius: BorderRadius.circular(25),
                                              border: Border.all(
                                                color: black0000.withAlpha(20),
                                              ),
                                            ),
                                            child: Center(
                                              child: Text_Widget(
                                                text: "Cancel",
                                                fontSize: font11,
                                                fontweight: wt600,
                                                color: blue3F9D,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 15,
                                        ),
                                        Consumer<ActivityLogsProvider>(
                                            builder: (context,value100,child) {
                                              return log.addNewCustomerForCCloader?CircularProgressIndicator(color: Colors.blue,):Expanded(
                                                child: PrimaryButton_Widget(
                                                    text: 'Submit',
                                                    onPressed: () {
                                                      if (_formKey.currentState!
                                                          .validate()) {

                                                        log.addNewCustomerForCC(context,value100.selectedCustomerID,"New Connection",[]);

                                                        // Handle form submission
                                                      }
                                                      print("Clicked submit");
                                                    }),
                                              );
                                            }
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
              color: isSelected ? blue8ED0 : Colors.transparent,
              width: 1.5,
            ),
          ),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            color: isSelected ? blue8ED0 : Colors.black,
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

class CustomerFormData {
  final TextEditingController buildingLocationController =
  TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController mainRoadController = TextEditingController();
  final TextEditingController customerNameController = TextEditingController();
  final TextEditingController mobileNumberController = TextEditingController();
  final TextEditingController whatsappNumberController =
  TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController streetNameController = TextEditingController();
  final TextEditingController landmarkController = TextEditingController();
  final TextEditingController buildingNameController = TextEditingController();
  final TextEditingController buildingNumberController =
  TextEditingController();
  final TextEditingController floorController = TextEditingController();
  final TextEditingController roomNumberController = TextEditingController();
  final TextEditingController currentSupplierController =
  TextEditingController();
  final TextEditingController currentWeeklyConsumptionController =
  TextEditingController();
  final TextEditingController weeklyConsumptionController =
  TextEditingController();
  final TextEditingController bottlePrizeController = TextEditingController();
  final TextEditingController numberOfDispenseController =
  TextEditingController();
  final TextEditingController remarkController = TextEditingController();
  final FocusNode customerTypeFocusNode = FocusNode();
  final FocusNode fiveGalloneDepositFocusNode = FocusNode();
  final FocusNode fiveGallonFacilityFocusNode = FocusNode();
  final FocusNode miniDispenserSaleFocusNode = FocusNode();
  final FocusNode miniDispenserFacilityFocusNode = FocusNode();
  final FocusNode bottleRackSaleFocusNode = FocusNode();
  final FocusNode bottleRackFacilityFocusNode = FocusNode();
  final FocusNode hotCoolSaleFocusNode = FocusNode();
  final FocusNode hotCoolFacilityFocusNode = FocusNode();
  final FocusNode manualPumpSaleFocusNode = FocusNode();
  final FocusNode manualPumpFacilityFocusNode = FocusNode();
  final FocusNode numberofDispenserFocus = FocusNode();
  final FocusNode routeFocus = FocusNode();
  final FocusNode locationFocus = FocusNode();
  final FocusNode buildingLocationFocus = FocusNode();
  final FocusNode customerNameFocus = FocusNode();
  final FocusNode mainRoadFocus = FocusNode();
  final FocusNode mobileNumberFocus = FocusNode();
  final FocusNode whatsappNumberFocus = FocusNode();
  final FocusNode emailFocus = FocusNode();
  final FocusNode streetNameFocus = FocusNode();
  final FocusNode landmarkFocus = FocusNode();
  final FocusNode buildingNameFocus = FocusNode();
  final FocusNode buildingNumberFocus = FocusNode();
  final FocusNode floorFocus = FocusNode();
  final FocusNode roomNumberFocus = FocusNode();
  final FocusNode currentSupplierFocus = FocusNode();
  final FocusNode currentWeeklyConsumptionFocus = FocusNode();
  final FocusNode weeklyConsumptionFocus = FocusNode();
  final FocusNode bottlePrizeFocus = FocusNode();
  final FocusNode remarkFocus = FocusNode();

  void dispose() {
    fiveGalloneDepositFocusNode.dispose();
    fiveGallonFacilityFocusNode.dispose();
    miniDispenserSaleFocusNode.dispose();
    miniDispenserFacilityFocusNode.dispose();
    bottleRackSaleFocusNode.dispose();
    bottleRackFacilityFocusNode.dispose();
    hotCoolSaleFocusNode.dispose();
    hotCoolFacilityFocusNode.dispose();
    manualPumpSaleFocusNode.dispose();
    manualPumpFacilityFocusNode.dispose();
    locationFocus.dispose();
    mainRoadFocus.dispose();
    numberofDispenserFocus.dispose();
    buildingLocationFocus.dispose();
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
    remarkController.dispose();
    routeFocus.dispose();
    customerNameFocus.dispose();
    customerTypeFocusNode.dispose();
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
    remarkFocus.dispose();
  }
}
// Update the callback signature in MobileNumberForm class
class MobileNumberForm extends StatefulWidget {
  // Change this line to match what your parent component expects
  final Function(List<String>, Set<int>) onNumbersChanged;

  const MobileNumberForm({Key? key, required this.onNumbersChanged})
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
  List<String> manualWhatsappNumbers = [];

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

    // Calculate total WhatsApp numbers (selected + manual)
    int totalWhatsappNumbers = selectedWhatsAppIndexes.length + manualWhatsappNumbers.length;

    if (number.isNotEmpty &&
        number.length == 10 &&
        totalWhatsappNumbers < 2 &&
        !manualWhatsappNumbers.contains(number)) {

      // Check if this number is already in mobileNumbers to avoid duplication
      if (mobileNumbers.contains(number)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('This number is already in your mobile numbers. Please use the checkbox to select it as WhatsApp.'),
          ),
        );
        return;
      }

      setState(() {
        manualWhatsappNumbers.add(number);
        _whatsappController.clear();
      });
      _updateParent();
    } else if (totalWhatsappNumbers >= 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You can only have up to 2 WhatsApp numbers in total'),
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

  // void _updateParent() {
  //   // Convert indexes to actual WhatsApp numbers from mobile numbers
  //   List<String> selectedWhatsAppNumbers = [];
  //   for (int index in selectedWhatsAppIndexes) {
  //     if (index < mobileNumbers.length) {
  //       selectedWhatsAppNumbers.add(mobileNumbers[index]);
  //     }
  //   }
  //
  //   // Combine both sources of WhatsApp numbers
  //   List<String> allWhatsAppNumbers = [...selectedWhatsAppNumbers, ...manualWhatsappNumbers];
  //
  //   // Send to parent
  //   widget.onNumbersChanged(mobileNumbers, allWhatsAppNumbers);
  // }
  void _updateParent() {
    // Just pass the original data structures, not converted values
    widget.onNumbersChanged(mobileNumbers, selectedWhatsAppIndexes);
  }
  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required FocusNode focusNode,
    VoidCallback? onAddPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF545454),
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
                    keyboardType: TextInputType.phone,
                    inputFormatters: [LengthLimitingTextInputFormatter(10)],
                    onChanged: (value) {
                      setState(() {});
                    },
                    decoration: InputDecoration(
                      hintText: hint,
                      suffixIcon: controller.text.isNotEmpty
                          ? IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          controller.clear();
                          setState(() {});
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
              const SizedBox(width: 10),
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
    // Calculate total WhatsApp numbers (selected + manual)
    int totalWhatsappNumbers = selectedWhatsAppIndexes.length + manualWhatsappNumbers.length;
    bool canAddMoreWhatsApp = totalWhatsappNumbers < 2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFormField(
          controller: _mobileController,
          label: 'Mobile Number',
          hint: 'Enter mobile number',
          focusNode: _mobileFocus,
          onAddPressed: _addMobileNumber,
        ),

        // WhatsApp entry field
        Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'WhatsApp Number',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF545454),
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (!canAddMoreWhatsApp)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red.shade100,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'Max 2 Reached',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.red,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              if (canAddMoreWhatsApp)
                _buildFormField(
                  controller: _whatsappController,
                  label: '',
                  hint: 'Enter separate WhatsApp number',
                  focusNode: _whatsappFocus,
                  onAddPressed: _addWhatsappNumber,
                ),
              const Text(
                'Note: You can select up to 2 WhatsApp numbers in total',
                style: TextStyle(
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFF888888),
                ),
              ),
            ],
          ),
        ),

        // Display manually entered WhatsApp numbers
        if (manualWhatsappNumbers.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Additional WhatsApp Numbers',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF545454),
                ),
              ),
              const SizedBox(height: 8),
              ...manualWhatsappNumbers.asMap().entries.map((entry) {
                int index = entry.key;
                String number = entry.value;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.green.shade300),
                    ),
                    child: Row(
                      children: [

                        Expanded(child: Text(number)),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.red, size: 20),
                          onPressed: () {
                            setState(() {
                              manualWhatsappNumbers.removeAt(index);
                            });
                            _updateParent();
                          },
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
              const SizedBox(height: 8),
            ],
          ),

        // List of mobile numbers with WhatsApp checkboxes
        Column(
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
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: isWhatsApp ? Colors.green.withOpacity(0.05) : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: isWhatsApp ? Colors.green.shade300 : Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        Expanded(child: Text(number)),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.red, size: 20),
                          onPressed: () {
                            setState(() {
                              mobileNumbers.removeAt(index);
                              selectedWhatsAppIndexes.remove(index);
                              // Update indexes that are greater than the removed one
                              selectedWhatsAppIndexes = selectedWhatsAppIndexes
                                  .map((i) => i > index ? i - 1 : i)
                                  .toSet();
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
                              if (totalWhatsappNumbers < 2) {
                                selectedWhatsAppIndexes.add(index);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("You can only select up to 2 WhatsApp numbers in total."),
                                  ),
                                );
                              }
                            } else {
                              selectedWhatsAppIndexes.remove(index);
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

Widget buildDeliveryDayDropdown() {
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
                'Delivery Day',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF545454),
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
          child: Consumer<CustomerCareWebMainProvider>(
            builder: (context, provider, child) {
              // Ensure selectedDay is valid; if not, reset to null
              if (provider.selectedDeliveryDay != null && !defaultDays.contains(provider.selectedDeliveryDay)) {
                provider.setDeliveryDayName(defaultDays[0], 0); // Fallback to first day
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
                    }
                  },
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}