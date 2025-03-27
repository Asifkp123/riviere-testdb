import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/locationTextfield_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/my_functions.dart';
import '../../../../GoogleMapLocation/locationPicker.dart';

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

  bool _doNotDisturb = false;
  bool _sameAsWhatsapp = true;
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

  // Region selection row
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
          child: Consumer<CustomerCareWebMainProvider>(
            builder: (context,rValue,child) {
              return ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: rValue.regionList.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final region = rValue.regionList[index];
                  final isSelected = region.regionName == rValue.regionName;

                  return InkWell(
                    onTap: () async {

                        rValue.toggleRegion(region.regionName);

                      List<String> regionRoutes = await rValue.getRoutesByRegionCC(context, region.regionName);
                      print("Selected Region: ${region.regionName}, Available Routes: $regionRoutes");
                      // rValue.fetchCoupons(region.regionName);
                      // rValue.fetchCoupons();
                    },

                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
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
                            Icons.location_on_rounded,
                            color:
                                isSelected ? Colors.white : const Color(0xFF545454),
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            region.regionName,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w400,
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF545454),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }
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
              inputFormatters: [
                if (maxLength != null) LengthLimitingTextInputFormatter(maxLength), // Limit input
                if (isNumeric) FilteringTextInputFormatter.digitsOnly, // Allow only numbers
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
              value:"Cash",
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
    CustomerCareWebMainProvider pro=Provider.of<CustomerCareWebMainProvider>(context,listen:false);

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
    CustomerCareWebMainProvider log=Provider.of<CustomerCareWebMainProvider>(context,listen:false);

    final isSelected = log.assignedTo == value;

    return InkWell(
      onTap: () {
        log.toggleAssignedTo(value);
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
        Row(
          children: [
            _buildAssignedOption(
              title: "Sales Manager",
              value: "Sales Manager",
            ),
            const SizedBox(width: 12),
            _buildAssignedOption(
              title: "Call Center Team",
              value: "Call Center Team",
            ),
          ],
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
    CustomerCareWebMainProvider log=Provider.of<CustomerCareWebMainProvider>(context,listen:false);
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
                        const Expanded(
                          child: Center(
                            child: Text(
                              "New Customer",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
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
                              hintText: "Type here",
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
                              Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 4, bottom: 4),
                                    child: Row(
                                      children: [
                                        Text(
                                          'Customer Type',
                                          style: const TextStyle(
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
                                  ),
                                  Consumer<CustomerCareWebMainProvider>(builder:
                                      (context, databaseProvider, child) {

                                    return CustomDropdownForAddCustomer(
                                      showShadow: true,
                                      width: double.infinity,
                                      borderColor: whiteFFFF, borderRadius: 12,
                                      title: 'Customer Type',
                                      showTitle: false,
                                      hintText: 'Customer Type',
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
                              sizedBoxHT10,
                              _buildFormField(
                                controller:log.customerNameController,

                                label: "Customer Name",
                                hint: "Enter customer name",
                                focusNode: _customerFormData.customerNameFocus,
                                nextFocus: _customerFormData.mobileNumberFocus,
                                isRequired: true,
                                keyboardType: TextInputType.number
                              ),
                              _buildFormField(
                                controller:log.mobileNumberController,
                                    // _customerFormData.mobileNumberController,
                                label: "Mobile Number",
                                hint: "Enter mobile number",
                                focusNode: _customerFormData.mobileNumberFocus,
                                nextFocus:
                                    _customerFormData.whatsappNumberFocus,
                                keyboardType: TextInputType.phone,
                                maxLength: 10,
                                isRequired: true,
                              ),
                              // WhatsApp checkbox
                              Padding(
                                padding:
                                    const EdgeInsets.only(bottom: 25, top: 25),
                                child: Row(
                                  children: [
                                    Checkbox(
                                      value: _sameAsWhatsapp,
                                      onChanged: (value) {
                                        setState(() {
                                          _sameAsWhatsapp = value ?? false;
                                          if (_sameAsWhatsapp) {
                                            log.whatsAppNumberController.text =log.mobileNumberController.text;
                                          }
                                        });
                                      },
                                      activeColor: const Color(0xFF3F9DD1),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                    const Text(
                                      "Same as WhatsApp Number",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF545454),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              _buildFormField(
                                controller:
                                    log.whatsAppNumberController,
                                label: "WhatsApp Number",
                                hint: "Enter WhatsApp number",
                                focusNode:
                                    _customerFormData.whatsappNumberFocus,
                                nextFocus: _customerFormData.emailFocus,
                                keyboardType: TextInputType.phone,
                                maxLength: 10,
                              ),
                              _buildFormField(
                                controller: log.emailController,
                                // controller: _customerFormData.emailController,
                                label: "Email",
                                hint: "Enter email",
                                focusNode: _customerFormData.emailFocus,
                                nextFocus: _customerFormData.routeFocus,
                                keyboardType: TextInputType.emailAddress,
                              ),

                              Consumer<CustomerCareWebMainProvider>(
                                  builder: (context, routeValue, child) {
                                    // final availableRoutes = routeValue.buildings
                                    //     .where((e) => e["route"] != "-" && e["route"].toString().trim().isNotEmpty)
                                    //     .map((e) => e["route"].toString())
                                    //     .toSet()
                                    //     .toList();
                                    final selectedRegion = routeValue.regionName;


                                    return FutureBuilder<List<String>>(
                                      future: routeValue.getRoutesByRegionCC(context, selectedRegion),

                                      builder: (context,snapshot) {
                                        List<String> availableRoutes=[];
                                        // When data is available, use it
                                        if (snapshot.hasData) {
                                          availableRoutes = snapshot.data!;
                                        }
                                        return KeyboardAutocompleteTextField(
                                          width: MediaQuery.of(context).size.width / 3,
                                          options: availableRoutes,
                                          title: 'Route',
                                          hintText: 'Select Routes',
                                          dropdownHeight: 250,
                                          focusNode: _customerFormData.routeFocus,
                                          nextFocusNode: _customerFormData.locationFocus,
                                          autofocus: true, // First field gets autofocus
                                          controller: routeValue.routeController, // Add this required parameter
                                          onOptionSelected: (String selection) async {

                                            routeValue.setroute(selection);
                                            routeValue.setRouteSelection(selection);

                                            // Your debug prints
                                            print("Selected route: $selection");
                                            List<String> routesLocation = await routeValue.getLocationByRoutesCC(context, selection);
                                            print("Selected route: ${selection}, Available Locations: $routesLocation");
                                          },
                                        );
                                      }
                                    );
                                  }
                              )
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            children: [
                              Consumer<CustomerCareWebMainProvider>(
                                builder: (context,locValue,child) {
                                  // final availableLoc=locValue.buildings
                                  //   .where((element) => element["location"]!="-"&&element["location"].toString().trim().isNotEmpty,)
                                  //   .map((e) => e["location"].toString(),)
                                  //   .toSet()
                                  //   .toList();
                                  final selectedRoute = locValue.routeNo;
                                  print("selectedRoute11111111111:$selectedRoute");
                                  return FutureBuilder<List<String>>(
                                    future: locValue.getLocationByRoutesCC(context, selectedRoute),
                                    builder: (context,snapshot) {
                                      print("Location dropdown - Data available: ${snapshot.hasData}, Data: ${snapshot.data}");
                                      List<String> availableLoc=[];
                                      // When data is available, use it
                                      if (snapshot.hasData&&snapshot.data!=null) {
                                        availableLoc = snapshot.data!;
                                      }
                                      print("Locations for dropdown: $availableLoc");
                                      return KeyboardAutocompleteTextField(
                                        width: MediaQuery.of(context).size.width / 3,
                                        options:availableLoc,
                                        title: 'Location',
                                        hintText: 'Select Location',

                                        dropdownHeight: 250,
                                        focusNode: _customerFormData.locationFocus,
                                        nextFocusNode:
                                            _customerFormData.buildingLocationFocus,
                                        autofocus: true,
                                        controller: locValue.locationController,
                                        onOptionSelected: (String selection) async {
                                          locValue.setBuildingNAme(selection);
                                          locValue.setLocationSelection(selection);
                                          print("Selected location-----: $selection");
                                          List<String> locationBuildingNAme = await locValue.getBuldingNameByLocationCC(context, selection);
                                          print("Selected location--: ${selection}, Available Buidings: $locationBuildingNAme");
                                        },
                                      );
                                    }
                                  );
                                }
                              ),
                              sizedBoxHT15,
                              _buildFormField(
                                controller: log.buildingLocationController,
                                // controller: _customerFormData
                                //     .buildingLocationController,
                                label: "Building Location",
                                hint: "Enter Building Location",
                                focusNode:
                                    _customerFormData.buildingLocationFocus,
                                nextFocus: _customerFormData.streetNameFocus,
                                isRequired: true,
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
                              _buildFormField(
                                controller:log.streetNameController,
                                    // _customerFormData.streetNameController,
                                label: "Street Name",
                                hint: "Enter street name",
                                focusNode: _customerFormData.streetNameFocus,
                                nextFocus: _customerFormData.mainRoadFocus,
                              ),
                              // WhatsApp checkbox

                              _buildFormField(
                                controller:log.mainRoadController,
                                    // _customerFormData.mainRoadController,
                                label: "Main Road",
                                hint: "Enter Main Road",
                                focusNode: _customerFormData.mainRoadFocus,
                                nextFocus: _customerFormData.landmarkFocus,
                              ),
                              _buildFormField(
                                controller:log.landMarkController,
                                    // _customerFormData.landmarkController,
                                label: "Landmark",
                                hint: "Enter landmark",
                                focusNode: _customerFormData.landmarkFocus,
                                nextFocus: _customerFormData.buildingNameFocus,
                              ),
                              Consumer<CustomerCareWebMainProvider>(
                                builder: (context,nValue,child) {
                                  final selectedBuildingNAme = nValue.buildingName;
                                  return FutureBuilder<List<String>>(
                                    future: nValue.getBuldingNameByLocationCC(context, selectedBuildingNAme),
                                    builder: (context,snapshot) {
                                      print("buildingname dropdown - Data available: ${snapshot.hasData}, Data: ${snapshot.data}");
                                      List<String> availablenames=[];
                                      // When data is available, use it
                                      if (snapshot.hasData&&snapshot.data!=null) {
                                        availablenames = snapshot.data!;
                                      }
                                      print("Locations for dropdown: $availablenames");
                                      return KeyboardAutocompleteTextField(
                                        width: MediaQuery.of(context).size.width / 3,
                                        options: availablenames,
                                        title: 'Building Name',
                                        hintText: 'Enter Building Name',

                                        dropdownHeight: 250,
                                        focusNode: _customerFormData.buildingNameFocus,
                                        nextFocusNode:
                                            _customerFormData.buildingNumberFocus,
                                        autofocus: true,
                                        controller: nValue.buildingNameController,
                                        onOptionSelected: (String selection) {
                                                  nValue.setBuildingNAme(selection);
                                                  nValue.setBuildingNameSelection(selection);
                                                  print("Selected buildingname-----: $selection");
                                        },
                                      );
                                    }
                                  );
                                }
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Right column
                        Expanded(
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildFormField(
                                      controller: log.buildingNumberController,
                                      // _customerFormData
                                      //     .buildingNumberController,
                                      label: "Building Number",
                                      hint: "Number",
                                      focusNode:
                                          _customerFormData.buildingNumberFocus,
                                      nextFocus: _customerFormData.floorFocus,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: _buildFormField(
                                      controller:log.floorController,
                                          // _customerFormData.floorController,
                                      label: "Floor",
                                      hint: "Floor",
                                      focusNode: _customerFormData.floorFocus,
                                      nextFocus:
                                          _customerFormData.roomNumberFocus,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: _buildFormField(
                                      controller:
                                          log.roomController,
                                      // _customerFormData.roomNumberController,
                                      label: "Room",
                                      hint: "Room",
                                      focusNode:
                                          _customerFormData.roomNumberFocus,
                                      nextFocus: _customerFormData
                                          .currentSupplierFocus,
                                    ),
                                  ),
                                ],
                              ),
                              _buildFormField(
                                controller:log.currentSupplierController,
                                    // _customerFormData.currentSupplierController,
                                label: "Current Supplier",
                                hint: "Enter supplier",
                                focusNode:
                                    _customerFormData.currentSupplierFocus,
                                nextFocus: _customerFormData
                                    .currentWeeklyConsumptionFocus,
                              ),
                              _buildFormField(
                                controller:log.currentWeeklyConsumptionAmountController,
                                // _customerFormData.currentWeeklyConsumptionController,
                                label: "Current Weekly Consumption",
                                hint: "Enter amount",
                                focusNode: _customerFormData
                                    .currentWeeklyConsumptionFocus,
                                nextFocus:
                                    _customerFormData.weeklyConsumptionFocus,
                                keyboardType: TextInputType.number,
                                isNumeric:true
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildFormField(
                                      controller:log.weeklyConsumptionController,
                                      // _customerFormData.weeklyConsumptionController,
                                      label: "Weekly Consumption",
                                      hint: "Enter amount",
                                      focusNode: _customerFormData
                                          .weeklyConsumptionFocus,
                                      nextFocus:
                                          _customerFormData.bottlePrizeFocus,
                                      keyboardType: TextInputType.number,
                                      isNumeric: true,
                                    ),
                                  ),
                                  sizedBoxWT14,
                                  Expanded(
                                    child: _buildFormField(
                                      controller: log.bottlePriceController,
                                      // _customerFormData .bottlePrizeController,
                                      label: "Bottle Price",
                                      hint: "Enter price",
                                      focusNode:
                                          _customerFormData.bottlePrizeFocus,
                                      nextFocus: _customerFormData
                                          .numberofDispenserFocus,
                                      keyboardType: TextInputType.number,
                                      isNumeric: true,
                                      suffix: const Text(
                                        "AED",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF9B9B9B),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              _buildFormField(
                                controller:
                                    log.noOfDispenserController,
                                // _customerFormData  .numberOfDispenseController,
                                label: "Number Of Dispenser",
                                hint: "Enter number of dispenser",
                                focusNode:
                                    _customerFormData.numberofDispenserFocus,
                                nextFocus: _customerFormData.remarkFocus,
                                keyboardType: TextInputType.number,
                                isNumeric: true,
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
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.04),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.remove_circle,
                                          color: const Color(0xFFFF3030),
                                          size: 18,
                                        ),
                                        const SizedBox(width: 8),
                                        const Text(
                                          "Do Not Disturb",
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Consumer<CustomerCareWebMainProvider>(
                                      builder: (context,val,child) {
                                        return Switch(
                                          value: val.isDoNotDistrub,
                                          onChanged: (value){
                                            val.toggleDND(value);
                                          }
                                            ,
                                          activeColor: const Color(0xFF3F9DD1),
                                        );
                                      }
                                    ),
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

                    // Remarks
                    _buildFormField(
                      controller: log.remarkController,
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
                              padding: const EdgeInsets.only(top: 8, bottom: 16),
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
                                        initialDate: log.selectedDeliveryDate, // Use provider value
                                        firstDate: DateTime.now().subtract(const Duration(days: 30)),
                                        lastDate: DateTime.now().add(const Duration(days: 365)),
                                      );
                                      if (pickedDate != null) {
                                        log.setDeliveryDate(pickedDate); // Use provider method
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
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                            // Bottle counter
                            _buildCounter(
                              label: "Five Gallon Bottle",
                              price: "6.5 AED / Bottle",
                              value:log.bottleCount,
                              onChanged: (value){
                                log.updateBottleCount(value);
                              },
                            ),
                            sizedBoxHT5,
                            value.selectedProductsForCC.isNotEmpty
                                ? ListView.builder(
                                    shrinkWrap: true,
                                    itemCount: value.selectedProductsForCC.length,
                                    itemBuilder: (context, index) {
                                      final product =
                                          value.selectedProductsForCC[index];
                                      return Stack(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 4),
                                            margin: EdgeInsets.symmetric(
                                                vertical: 4, horizontal: 2),
                                            decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black
                                                      .withOpacity(0.04),
                                                  blurRadius: 8,
                                                  offset: const Offset(0, 2),
                                                ),
                                              ],
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 12),
                                              child: Column(
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text_Widget(
                                                        text:
                                                            product.productName,
                                                        fontSize: font12,
                                                        fontweight: wt400,
                                                        color: blue3F9D,
                                                      ),
                                                      Text_Widget(
                                                        text: product
                                                            .displayPrice,
                                                        fontSize: font12,
                                                        fontweight: wt400,
                                                        color: blue3F9D,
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
                                                          Icon(
                                                              Icons
                                                                  .sell_outlined,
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
                                                              value.decreaseProductQuantity(
                                                                  index);
                                                            },
                                                            child: CircleAvatar(
                                                              backgroundColor:
                                                                  blueF3FF,
                                                              radius: 12,
                                                              child: Icon(
                                                                Icons.remove,
                                                                color: blue3F9D,
                                                                size: 15,
                                                              ),
                                                            ),
                                                          ),
                                                          sizedBoxWT10,
                                                          Text_Widget(
                                                            text:
                                                                "${value.getProductQuantity(index)}",
                                                            fontSize: font14,
                                                            fontweight: wt500,
                                                            color: black1111,
                                                          ),
                                                          sizedBoxWT10,
                                                          GestureDetector(
                                                            onTap: () {
                                                              value.increaseProductQuantity(
                                                                  index);
                                                            },
                                                            child: CircleAvatar(
                                                              radius: 12,
                                                              backgroundColor:
                                                                  blueF3FF,
                                                              child: Icon(
                                                                Icons.add,
                                                                color: blue3F9D,
                                                                size: 15,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            top: -5,
                                            right: -5,
                                            child: IconButton(
                                              icon: Icon(
                                                Icons.close,
                                                size: 16,
                                                color: black0000,
                                              ),
                                              onPressed: () {
                                                value.removeProduct(index);
                                              },
                                            ),
                                          )
                                        ],
                                      );
                                    },
                                  )

                                : Text("No Products"),

                            sizedBoxHT10,
                            // Add other product dropdown
                            Align(
                              alignment: Alignment.center,
                              child: const AddOtherProductDropDown(),
                            ),

                            // Urgent order checkbox
                            SizedBox(
                              height: 8,
                            ),
                            InkWell(
                              onTap: (){
                                log.toggleUrgency(!log.isUrgent);
                              },
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color:log.isUrgent
                                      ? green00A82A
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: log.isUrgent
                                        ? Colors.transparent
                                        : const Color(0xFFEEEEEE),
                                  ),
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
                                          ? Colors.white
                                          : const Color(0xFF9B9B9B),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      "Very Urgent Order",
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: log.isUrgent
                                            ? Colors.white
                                            : const Color(0xFF545454),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 8,
                            ),
                            // Urgent order checkbox

                            // Payment section
                            _buildPaymentSection(),

                            // Assignment section
                            _buildAssignmentSection(),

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
                                      child: SecondaryButton_Widget(
                                        text: 'Cancel',
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                      ),
                                    ),
                                    SizedBox(
                                      width: 15,
                                    ),
                                    Expanded(
                                      child: PrimaryButton_Widget(
                                          text: 'Submit',
                                          onPressed: () {
                                            if (_formKey.currentState!
                                                .validate()) {
                                              // Handle form submission
                                            }
                                            print("Clicked submit");
                                            log.addNewCustomerForCC(context);
                                          }),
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
      _customerFormData.numberofDispenserFocus.requestFocus();
    } else if (_customerFormData.numberofDispenserFocus.hasFocus) {
      _customerFormData.remarkFocus.requestFocus();
    }
  }

  void _focusPreviousField() {
    if (_customerFormData.remarkFocus.hasFocus) {
      _customerFormData.numberofDispenserFocus.requestFocus();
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
    } else if (_customerFormData.emailFocus.hasFocus) {
      _customerFormData.whatsappNumberFocus.requestFocus();
    } else if (_customerFormData.whatsappNumberFocus.hasFocus) {
      _customerFormData.mobileNumberFocus.requestFocus();
    } else if (_customerFormData.mobileNumberFocus.hasFocus) {
      _customerFormData.customerNameFocus.requestFocus();
    } else if (_customerFormData.customerNameFocus.hasFocus) {
      _customerFormData.customerTypeFocusNode.requestFocus();
    } else if (_customerFormData.routeFocus.hasFocus) {
      _customerFormData.emailFocus.requestFocus();
    } else if (_customerFormData.locationFocus.hasFocus) {
      _customerFormData.routeFocus.requestFocus();
    } else if (_customerFormData.buildingLocationFocus.hasFocus) {
      _customerFormData.locationFocus.requestFocus();
    } else if (_customerFormData.mainRoadFocus.hasFocus) {
      _customerFormData.landmarkFocus.requestFocus();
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
// class AddNewCustomerScreen extends StatefulWidget {
//   const AddNewCustomerScreen({super.key});
//
//   @override
//   State<AddNewCustomerScreen> createState() => _AddNewCustomerScreenState();
// }
//
// class _AddNewCustomerScreenState extends State<AddNewCustomerScreen> {
//   // Form keys and validation
//   final _formKey = GlobalKey<FormState>();
//   final _customerFormData = CustomerFormData();
//   int _paymentType = 1;
//   int _assignedType = 1;
//
//   bool _doNotDisturb = false;
//   bool _sameAsWhatsapp = true;
//   bool _isVeryUrgentOrder = false;
//   int _bottleCount = 11;
//   String _selectedRegion = 'Dubai';
//
//   // Order date
//   DateTime _orderDate = DateTime.now();
//
//   @override
//   void initState() {
//     super.initState();
//     // When same as WhatsApp is checked, sync the numbers
//     _customerFormData.mobileNumberController.addListener(() {
//       if (_sameAsWhatsapp) {
//         _customerFormData.whatsappNumberController.text =
//             _customerFormData.mobileNumberController.text;
//       }
//     });
//   }
//
//   bool isAltPressed = false;
//   bool isCtrlPressed = false;
//   @override
//   void dispose() {
//     _customerFormData.dispose();
//     super.dispose();
//   }
//
//   // Region selection row
//   Widget _buildRegionSelector() {
//
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           "Select Region",
//           style: TextStyle(fontSize: 12, color: Color(0xFF9B9B9B)),
//         ),
//         const SizedBox(height: 5),
//         SizedBox(
//           height: 36,
//           child: Consumer<CustomerCareWebMainProvider>(
//               builder: (context,rValue,child) {
//                 return ListView.separated(
//                   scrollDirection: Axis.horizontal,
//                   itemCount: rValue.regionList.length,
//                   separatorBuilder: (context, index) => const SizedBox(width: 8),
//                   itemBuilder: (context, index) {
//                     final region = rValue.regionList[index];
//                     final isSelected = region.regionName == rValue.regionName;
//
//                     return InkWell(
//                       onTap: () async {
//
//                         rValue.toggleRegion(region.regionName);
//
//                         List<String> regionRoutes = await rValue.getRoutesByRegionCC(context, region.regionName);
//                         print("Selected Region: ${region.regionName}, Available Routes: $regionRoutes");
//                         rValue.fetchCoupons(region.regionName);
//                       },
//
//                       borderRadius: BorderRadius.circular(18),
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 12),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(18),
//                           color: isSelected ? const Color(0xFF3F9DD1) : Colors.white,
//                           boxShadow: [
//                             if (!isSelected)
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.05),
//                                 blurRadius: 2,
//                                 offset: const Offset(0, 1),
//                               )
//                           ],
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Icon(
//                               Icons.location_on_rounded,
//                               color:
//                               isSelected ? Colors.white : const Color(0xFF545454),
//                               size: 14,
//                             ),
//                             const SizedBox(width: 4),
//                             Text(
//                               region.regionName,
//                               style: TextStyle(
//                                 fontSize: 11,
//                                 fontWeight: FontWeight.w400,
//                                 color: isSelected
//                                     ? Colors.white
//                                     : const Color(0xFF545454),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 );
//               }
//           ),
//         ),
//       ],
//     );
//   }
//
//   // Form field with consistent styling
//   Widget _buildFormField({
//     required TextEditingController controller,
//     required String label,
//     required String hint,
//     required FocusNode focusNode,
//     FocusNode? nextFocus,
//     bool isRequired = false,
//     TextInputType keyboardType = TextInputType.text,
//     Widget? suffix,
//     bool readOnly = false,
//     VoidCallback? onTap,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.only(left: 4, bottom: 4),
//             child: Row(
//               children: [
//                 Text(
//                   label,
//                   style: const TextStyle(
//                     fontSize: 12,
//                     fontWeight: FontWeight.w500,
//                     color: Color(0xFF545454),
//                   ),
//                 ),
//                 if (isRequired)
//                   const Text(
//                     ' *',
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: Colors.red,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//               ],
//             ),
//           ),
//           Container(
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.1),
//                   offset: const Offset(0, 4),
//                   blurRadius: 8,
//                   spreadRadius: -1,
//                 ),
//               ],
//             ),
//             child: TextFormField(
//               controller: controller,
//               focusNode: focusNode,
//               keyboardType: keyboardType,
//               readOnly: readOnly,
//               onTap: onTap,
//               decoration: InputDecoration(
//                 hintText: hint,
//                 hintStyle: TextStyle(
//                   fontSize: 13,
//                   color: Colors.grey[400],
//                   fontFamily: 'Google Popins',
//                 ),
//                 contentPadding:
//                 const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//                 border: InputBorder.none,
//                 suffixIcon: suffix,
//               ),
//               validator: isRequired
//                   ? (value) => (value == null || value.isEmpty)
//                   ? 'This field is required'
//                   : null
//                   : null,
//               onFieldSubmitted: (_) {
//                 if (nextFocus != null) {
//                   nextFocus.requestFocus();
//                 }
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Dropdown component
//   Widget _buildDropdown({
//     required String label,
//     required List<String> options,
//     required String value,
//     required Function(String?) onChanged,
//     bool isRequired = false,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.only(left: 4, bottom: 4),
//             child: Row(
//               children: [
//                 Text(
//                   label,
//                   style: const TextStyle(
//                     fontSize: 12,
//                     fontWeight: FontWeight.w500,
//                     color: Color(0xFF545454),
//                   ),
//                 ),
//                 if (isRequired)
//                   const Text(
//                     ' *',
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: Colors.red,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//               ],
//             ),
//           ),
//           Container(
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.04),
//                   blurRadius: 4,
//                   offset: const Offset(0, 2),
//                 ),
//               ],
//             ),
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: DropdownButtonHideUnderline(
//               child: DropdownButton<String>(
//                 value: value,
//                 isExpanded: true,
//                 icon: const Icon(Icons.keyboard_arrow_down),
//                 style: const TextStyle(
//                   fontSize: 14,
//                   color: Colors.black,
//                 ),
//                 items: options.map((String option) {
//                   return DropdownMenuItem<String>(
//                     value: option,
//                     child: Text(option),
//                   );
//                 }).toList(),
//                 onChanged: onChanged,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Counter component for bottles
//   Widget _buildCounter({
//     required String label,
//     required String price,
//     required int value,
//     required Function(int) onChanged,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.04),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 label,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w500,
//                   color: Color(0xFF3F9DD1),
//                 ),
//               ),
//               Text(
//                 price,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w500,
//                   color: Color(0xFF3F9DD1),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Row(
//                 children: [
//                   Icon(Icons.sell_outlined, size: 18),
//                   SizedBox(width: 8),
//                   Text(
//                     "Sales",
//                     style: TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   _buildCounterButton(
//                     icon: Icons.remove,
//                     onPressed: () => onChanged(value > 0 ? value - 1 : 0),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 16),
//                     child: Text(
//                       value.toString(),
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                   _buildCounterButton(
//                     icon: Icons.add,
//                     onPressed: () => onChanged(value + 1),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildCounterButton({
//     required IconData icon,
//     required VoidCallback onPressed,
//   }) {
//     return InkWell(
//       onTap: onPressed,
//       borderRadius: BorderRadius.circular(16),
//       child: Container(
//         width: 32,
//         height: 32,
//         decoration: BoxDecoration(
//           color: const Color(0xFFF3FAFF),
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Icon(
//           icon,
//           size: 16,
//           color: const Color(0xFF3F9DD1),
//         ),
//       ),
//     );
//   }
//
//   // Payment section
//   Widget _buildPaymentSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Padding(
//           padding: EdgeInsets.only(left: 4, bottom: 8),
//           child: Text(
//             "Payment Method",
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w500,
//               color: Color(0xFF545454),
//             ),
//           ),
//         ),
//         Row(
//           children: [
//             _buildPaymentOption(
//               title: "Cash",
//               value:"Cash",
//             ),
//             const SizedBox(width: 12),
//             _buildPaymentOption(
//               title: "Card",
//               value: "Card",
//             ),
//             const SizedBox(width: 12),
//             _buildPaymentOption(
//               title: "Bank Transfer",
//               value: "Bank Transfer",
//             ),
//           ],
//         ),
//         const SizedBox(height: 16),
//       ],
//     );
//   }
//
//   Widget _buildPaymentOption({
//     required String title,
//     required String value,
//   }) {
//     CustomerCareWebMainProvider pro=Provider.of<CustomerCareWebMainProvider>(context,listen:false);
//
//     final isSelected = pro.selectedPaymentMethod == value;
//
//     return InkWell(
//       onTap: () {
//         pro.toggleSetPayment(value);
//       },
//       borderRadius: BorderRadius.circular(20),
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         decoration: BoxDecoration(
//           color: isSelected ? const Color(0xFF3F9DD1) : Colors.white,
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(
//             color: isSelected ? Colors.transparent : const Color(0xFFEEEEEE),
//           ),
//         ),
//         child: Row(
//           children: [
//             Icon(
//               isSelected ? Icons.check_circle : Icons.circle_outlined,
//               size: 16,
//               color: isSelected ? Colors.white : const Color(0xFF9B9B9B),
//             ),
//             const SizedBox(width: 6),
//             Text(
//               title,
//               style: TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w500,
//                 color: isSelected ? Colors.white : const Color(0xFF545454),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildAssignedOption({
//     required String title,
//     required String value,
//   }) {
//     CustomerCareWebMainProvider log=Provider.of<CustomerCareWebMainProvider>(context,listen:false);
//
//     final isSelected = log.assignedTo == value;
//
//     return InkWell(
//       onTap: () {
//         log.toggleAssignedTo(value);
//       },
//
//       borderRadius: BorderRadius.circular(20),
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         decoration: BoxDecoration(
//           color: isSelected ? const Color(0xFF3F9DD1) : Colors.white,
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(
//             color: isSelected ? Colors.transparent : const Color(0xFFEEEEEE),
//           ),
//         ),
//         child: Row(
//           children: [
//             Icon(
//               isSelected ? Icons.check_circle : Icons.circle_outlined,
//               size: 16,
//               color: isSelected ? Colors.white : const Color(0xFF9B9B9B),
//             ),
//             const SizedBox(width: 6),
//             Text(
//               title,
//               style: TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w500,
//                 color: isSelected ? Colors.white : const Color(0xFF545454),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Build assignment section
//   // CustomerCareWebMainProvider log=Provider.of<CustomerCareWebMainProvider>(context,listen:false);
//
//   Widget _buildAssignmentSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Padding(
//           padding: EdgeInsets.only(left: 4, bottom: 8),
//           child: Text(
//             "Assign to",
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w500,
//               color: Color(0xFF545454),
//             ),
//           ),
//         ),
//         Row(
//           children: [
//             _buildAssignedOption(
//               title: "Sales Manager",
//               value: "Sales Manager",
//             ),
//             const SizedBox(width: 12),
//             _buildAssignedOption(
//               title: "Call Center Team",
//               value: "Call Center Team",
//             ),
//           ],
//         ),
//         const SizedBox(height: 16),
//       ],
//     );
//   }
//
//   Widget _buildAssigneeChip(String name) {
//     return FilterChip(
//       label: Text(name),
//       selected: false,
//       backgroundColor: Colors.white,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//         side: const BorderSide(color: Color(0xFFEEEEEE)),
//       ),
//       onSelected: (bool selected) {
//         // Handle assignee selection
//       },
//     );
//   }
//
//   final FocusNode formFocusNode = FocusNode();
//
//   void _clearFormFields() {
//     _customerFormData.customerNameController.clear();
//     _customerFormData.mobileNumberController.clear();
//     _customerFormData.whatsappNumberController.clear();
//     _customerFormData.emailController.clear();
//     _customerFormData.streetNameController.clear();
//     _customerFormData.landmarkController.clear();
//     _customerFormData.buildingNameController.clear();
//     _customerFormData.buildingNumberController.clear();
//     _customerFormData.floorController.clear();
//     _customerFormData.roomNumberController.clear();
//     _customerFormData.currentSupplierController.clear();
//     _customerFormData.currentWeeklyConsumptionController.clear();
//     _customerFormData.weeklyConsumptionController.clear();
//     _customerFormData.bottlePrizeController.clear();
//     _customerFormData.numberOfDispenseController.clear();
//     _customerFormData.remarkController.clear();
//     _customerFormData.buildingLocationController.clear();
//     _customerFormData.locationController.clear();
//     _customerFormData.mainRoadController.clear();
//     setState(() {
//       _sameAsWhatsapp = true;
//       _doNotDisturb = false;
//       _bottleCount = 11;
//       _selectedRegion = 'Dubai';
//       _orderDate = DateTime.now();
//       _paymentType = 1;
//       _assignedType = 1;
//       _isVeryUrgentOrder = false;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     CustomerCareWebMainProvider log=Provider.of<CustomerCareWebMainProvider>(context,listen:false);
//     return KeyboardListener(
//       autofocus: true,
//       focusNode: formFocusNode,
//       onKeyEvent: (KeyEvent event) {
//         if (event is KeyDownEvent) {
//           if (event.logicalKey == LogicalKeyboardKey.altLeft ||
//               event.logicalKey == LogicalKeyboardKey.altRight) {
//             isAltPressed = true;
//           } else if (event.logicalKey == LogicalKeyboardKey.controlLeft ||
//               event.logicalKey == LogicalKeyboardKey.controlRight) {
//             isCtrlPressed = true;
//           }
//
//           // Define keyboard shortcuts
//           if (isAltPressed) {
//             switch (event.logicalKey) {
//               case LogicalKeyboardKey.keyS:
//               //_submitForm(context); // Alt + S to submit
//                 break;
//               case LogicalKeyboardKey.keyC:
//                 _clearFormFields(); // Alt + C to clear
//                 break;
//               case LogicalKeyboardKey.keyX:
//                 Navigator.pop(context); // Alt + X to exit
//                 break;
//               case LogicalKeyboardKey.keyR:
//                 _customerFormData.customerNameFocus
//                     .requestFocus(); // Alt + R to focus customer name
//                 break;
//             // Add more shortcuts as needed
//             }
//           } else if (isCtrlPressed) {
//             switch (event.logicalKey) {
//               case LogicalKeyboardKey.keyS:
//               //_submitForm(context); // Ctrl + S to submit
//                 break;
//             // Add more Ctrl combinations
//             }
//           } else {
//             // Handle arrow key navigation
//             if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
//               _focusNextField();
//             } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
//               _focusPreviousField();
//             }
//           }
//         } else if (event is KeyUpEvent) {
//           if (event.logicalKey == LogicalKeyboardKey.altLeft ||
//               event.logicalKey == LogicalKeyboardKey.altRight) {
//             isAltPressed = false;
//           } else if (event.logicalKey == LogicalKeyboardKey.controlLeft ||
//               event.logicalKey == LogicalKeyboardKey.controlRight) {
//             isCtrlPressed = false;
//           }
//         }
//       },
//       child: Scaffold(
//         backgroundColor: const Color(0xFFF8FAFC),
//         body: SafeArea(
//           child: SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Header
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         const Expanded(
//                           child: Center(
//                             child: Text(
//                               "New Customer",
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                         ),
//                         InkWell(
//                           onTap: () => Navigator.pop(context),
//                           borderRadius: BorderRadius.circular(12),
//                           child: Container(
//                             padding: const EdgeInsets.all(8),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(12),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.black.withOpacity(0.05),
//                                   blurRadius: 4,
//                                   offset: const Offset(0, 2),
//                                 ),
//                               ],
//                             ),
//                             child: const Icon(Icons.close, size: 16),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 16),
//
//                     // Customer message card
//                     Container(
//                       padding: const EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(16),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.05),
//                             blurRadius: 8,
//                             offset: const Offset(0, 2),
//                           ),
//                         ],
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text(
//                             "Customer Message",
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w600,
//                               color: Color(0xFF3F9DD1),
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           TextFormField(
//                             controller: log.customerMsgController,
//                             decoration: const InputDecoration(
//                               hintText: "Type here",
//                               hintStyle: TextStyle(
//                                 fontSize: 12,
//                                 color: Color(0xFF9B9B9B),
//                               ),
//                               border: InputBorder.none,
//                               contentPadding: EdgeInsets.zero,
//                             ),
//                             maxLines: 2,
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//
//                     // Region selector
//                     _buildRegionSelector(),
//                     const SizedBox(height: 20),
//
//                     // Form fields in two columns
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Left column
//                         Expanded(
//                           child: Column(
//                             children: [
//                               Column(
//                                 children: [
//                                   Padding(
//                                     padding: const EdgeInsets.only(
//                                         left: 4, bottom: 4),
//                                     child: Row(
//                                       children: [
//                                         Text(
//                                           'Customer Type',
//                                           style: const TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.w500,
//                                             color: Color(0xFF545454),
//                                           ),
//                                         ),
//                                         const Text(
//                                           ' *',
//                                           style: TextStyle(
//                                             fontSize: 12,
//                                             color: Colors.red,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   Consumer<CustomerCareWebMainProvider>(builder:
//                                       (context, databaseProvider, child) {
//
//                                     return CustomDropdownForAddCustomer(
//                                       showShadow: true,
//                                       width: double.infinity,
//                                       borderColor: whiteFFFF, borderRadius: 12,
//                                       title: 'Customer Type',
//                                       showTitle: false,
//                                       hintText: 'Customer Type',
//                                       focusNode: _customerFormData
//                                           .customerTypeFocusNode,
//                                       nextFocusNode:
//                                       _customerFormData.customerNameFocus,
//                                       options: databaseProvider
//                                           .customerTypeNames, // Changed this line
//                                       onSelected: (String? selected) {
//                                         if (selected != null) {
//                                           databaseProvider
//                                               .updateCustomerType(selected);
//                                         }
//                                       },
//                                     );
//                                   }),
//                                 ],
//                               ),
//                               sizedBoxHT10,
//                               _buildFormField(
//                                 controller:log.customerNameController,
//
//                                 label: "Customer Name",
//                                 hint: "Enter customer name",
//                                 focusNode: _customerFormData.customerNameFocus,
//                                 nextFocus: _customerFormData.mobileNumberFocus,
//                                 isRequired: true,
//                               ),
//                               _buildFormField(
//                                 controller:log.mobileNumberController,
//                                 // _customerFormData.mobileNumberController,
//                                 label: "Mobile Number",
//                                 hint: "Enter mobile number",
//                                 focusNode: _customerFormData.mobileNumberFocus,
//                                 nextFocus:
//                                 _customerFormData.whatsappNumberFocus,
//                                 keyboardType: TextInputType.phone,
//                                 isRequired: true,
//                               ),
//                               // WhatsApp checkbox
//                               Padding(
//                                 padding:
//                                 const EdgeInsets.only(bottom: 25, top: 25),
//                                 child: Row(
//                                   children: [
//                                     Checkbox(
//                                       value: _sameAsWhatsapp,
//                                       onChanged: (value) {
//                                         setState(() {
//                                           _sameAsWhatsapp = value ?? false;
//                                           if (_sameAsWhatsapp) {
//                                             log.whatsAppNumberController.text =log.mobileNumberController.text;
//                                           }
//                                         });
//                                       },
//                                       activeColor: const Color(0xFF3F9DD1),
//                                       visualDensity: VisualDensity.compact,
//                                     ),
//                                     const Text(
//                                       "Same as WhatsApp Number",
//                                       style: TextStyle(
//                                         fontSize: 12,
//                                         color: Color(0xFF545454),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               _buildFormField(
//                                 controller:
//                                 log.whatsAppNumberController,
//                                 label: "WhatsApp Number",
//                                 hint: "Enter WhatsApp number",
//                                 focusNode:
//                                 _customerFormData.whatsappNumberFocus,
//                                 nextFocus: _customerFormData.emailFocus,
//                                 keyboardType: TextInputType.phone,
//                               ),
//                               _buildFormField(
//                                 controller: log.emailController,
//                                 // controller: _customerFormData.emailController,
//                                 label: "Email",
//                                 hint: "Enter email",
//                                 focusNode: _customerFormData.emailFocus,
//                                 nextFocus: _customerFormData.routeFocus,
//                                 keyboardType: TextInputType.emailAddress,
//                               ),
//
//                               Consumer<CustomerCareWebMainProvider>(
//                                   builder: (context, routeValue, child) {
//                                     // final availableRoutes = routeValue.buildings
//                                     //     .where((e) => e["route"] != "-" && e["route"].toString().trim().isNotEmpty)
//                                     //     .map((e) => e["route"].toString())
//                                     //     .toSet()
//                                     //     .toList();
//                                     final selectedRegion = routeValue.regionName;
//
//
//                                     return FutureBuilder<List<String>>(
//                                         future: routeValue.getRoutesByRegionCC(context, selectedRegion),
//
//                                         builder: (context,snapshot) {
//                                           List<String> availableRoutes=[];
//                                           // When data is available, use it
//                                           if (snapshot.hasData) {
//                                             availableRoutes = snapshot.data!;
//                                           }
//                                           return KeyboardAutocompleteTextField(
//                                             width: MediaQuery.of(context).size.width / 3,
//                                             options: availableRoutes,
//                                             title: 'Route',
//                                             hintText: 'Select Routes',
//                                             dropdownHeight: 250,
//                                             focusNode: _customerFormData.routeFocus,
//                                             nextFocusNode: _customerFormData.locationFocus,
//                                             autofocus: true, // First field gets autofocus
//                                             controller: routeValue.routeController, // Add this required parameter
//                                             onOptionSelected: (String selection) async {
//
//                                               routeValue.setroute(selection);
//                                               routeValue.setRouteSelection(selection);
//
//                                               // Your debug prints
//                                               print("Selected route: $selection");
//                                               List<String> routesLocation = await routeValue.getLocationByRoutesCC(context, selection);
//                                               print("Selected route: ${selection}, Available Locations: $routesLocation");
//                                             },
//                                           );
//                                         }
//                                     );
//                                   }
//                               )
//                             ],
//                           ),
//                         ),
//                         const SizedBox(width: 16),
//                         Expanded(
//                           child: Column(
//                             children: [
//                               Consumer<CustomerCareWebMainProvider>(
//                                   builder: (context,locValue,child) {
//                                     // final availableLoc=locValue.buildings
//                                     //   .where((element) => element["location"]!="-"&&element["location"].toString().trim().isNotEmpty,)
//                                     //   .map((e) => e["location"].toString(),)
//                                     //   .toSet()
//                                     //   .toList();
//                                     final selectedRoute = locValue.routeNo;
//                                     print("selectedRoute11111111111:$selectedRoute");
//                                     return FutureBuilder<List<String>>(
//                                         future: locValue.getLocationByRoutesCC(context, selectedRoute),
//                                         builder: (context,snapshot) {
//                                           print("Location dropdown - Data available: ${snapshot.hasData}, Data: ${snapshot.data}");
//                                           List<String> availableLoc=[];
//                                           // When data is available, use it
//                                           if (snapshot.hasData&&snapshot.data!=null) {
//                                             availableLoc = snapshot.data!;
//                                           }
//                                           print("Locations for dropdown: $availableLoc");
//                                           return KeyboardAutocompleteTextField(
//                                             width: MediaQuery.of(context).size.width / 3,
//                                             options:availableLoc,
//                                             title: 'Location',
//                                             hintText: 'Select Location',
//
//                                             dropdownHeight: 250,
//                                             focusNode: _customerFormData.locationFocus,
//                                             nextFocusNode:
//                                             _customerFormData.buildingLocationFocus,
//                                             autofocus: true,
//                                             controller: locValue.locationController,
//                                             onOptionSelected: (String selection) async {
//                                               locValue.setBuildingNAme(selection);
//                                               locValue.setLocationSelection(selection);
//                                               print("Selected location-----: $selection");
//                                               List<String> locationBuildingNAme = await locValue.getBuldingNameByLocationCC(context, selection);
//                                               print("Selected location--: ${selection}, Available Buidings: $locationBuildingNAme");
//                                             },
//                                           );
//                                         }
//                                     );
//                                   }
//                               ),
//                               sizedBoxHT15,
//                               _buildFormField(
//                                 controller: log.buildingLocationController,
//                                 // controller: _customerFormData
//                                 //     .buildingLocationController,
//                                 label: "Building Location",
//                                 hint: "Enter Building Location",
//                                 focusNode:
//                                 _customerFormData.buildingLocationFocus,
//                                 nextFocus: _customerFormData.streetNameFocus,
//                                 isRequired: true,
//                               ),
//                               // Consumer<CustomerCareWebMainProvider>(
//                               //     builder: (context12,provider,child) {
//                               //       return   LocationTextfield_Widget(
//                               //         controller: provider.buildingLocationController,
//                               //         readOnly: true,
//                               //         onPressed:() {
//                               //           callNext(  DetailedMapScreen (
//                               //             onLocationPicked: (LatLng location, String address) {
//                               //               provider.pickLocationLatAndLongForCC(location,address);
//                               //               Navigator.pop(context);
//                               //             },
//                               //           ), context);
//                               //
//                               //         }, validator: (value) {
//                               //         if (value == null || value.isEmpty) {
//                               //           return 'Please select Building Location';
//                               //         }
//                               //         return null;
//                               //       },
//                               //       );
//                               //     }
//                               // ),
//                               _buildFormField(
//                                 controller:log.streetNameController,
//                                 // _customerFormData.streetNameController,
//                                 label: "Street Name",
//                                 hint: "Enter street name",
//                                 focusNode: _customerFormData.streetNameFocus,
//                                 nextFocus: _customerFormData.mainRoadFocus,
//                               ),
//                               // WhatsApp checkbox
//
//                               _buildFormField(
//                                 controller:log.mainRoadController,
//                                 // _customerFormData.mainRoadController,
//                                 label: "Main Road",
//                                 hint: "Enter Main Road",
//                                 focusNode: _customerFormData.mainRoadFocus,
//                                 nextFocus: _customerFormData.landmarkFocus,
//                               ),
//                               _buildFormField(
//                                 controller:log.landMarkController,
//                                 // _customerFormData.landmarkController,
//                                 label: "Landmark",
//                                 hint: "Enter landmark",
//                                 focusNode: _customerFormData.landmarkFocus,
//                                 nextFocus: _customerFormData.buildingNameFocus,
//                               ),
//                               Consumer<CustomerCareWebMainProvider>(
//                                   builder: (context,nValue,child) {
//                                     final selectedBuildingNAme = nValue.buildingName;
//                                     return FutureBuilder<List<String>>(
//                                         future: nValue.getBuldingNameByLocationCC(context, selectedBuildingNAme),
//                                         builder: (context,snapshot) {
//                                           print("buildingname dropdown - Data available: ${snapshot.hasData}, Data: ${snapshot.data}");
//                                           List<String> availablenames=[];
//                                           // When data is available, use it
//                                           if (snapshot.hasData&&snapshot.data!=null) {
//                                             availablenames = snapshot.data!;
//                                           }
//                                           print("Locations for dropdown: $availablenames");
//                                           return KeyboardAutocompleteTextField(
//                                             width: MediaQuery.of(context).size.width / 3,
//                                             options: availablenames,
//                                             title: 'Building Name',
//                                             hintText: 'Enter Building Name',
//
//                                             dropdownHeight: 250,
//                                             focusNode: _customerFormData.buildingNameFocus,
//                                             nextFocusNode:
//                                             _customerFormData.buildingNumberFocus,
//                                             autofocus: true,
//                                             controller: nValue.buildingNameController,
//                                             onOptionSelected: (String selection) {
//                                               nValue.setBuildingNAme(selection);
//                                               nValue.setBuildingNameSelection(selection);
//                                               print("Selected buildingname-----: $selection");
//                                             },
//                                           );
//                                         }
//                                     );
//                                   }
//                               ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(width: 16),
//                         // Right column
//                         Expanded(
//                           child: Column(
//                             children: [
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: _buildFormField(
//                                       controller: log.buildingNumberController,
//                                       // _customerFormData
//                                       //     .buildingNumberController,
//                                       label: "Building Number",
//                                       hint: "Number",
//                                       focusNode:
//                                       _customerFormData.buildingNumberFocus,
//                                       nextFocus: _customerFormData.floorFocus,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 8),
//                                   Expanded(
//                                     child: _buildFormField(
//                                       controller:log.floorController,
//                                       // _customerFormData.floorController,
//                                       label: "Floor",
//                                       hint: "Floor",
//                                       focusNode: _customerFormData.floorFocus,
//                                       nextFocus:
//                                       _customerFormData.roomNumberFocus,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 8),
//                                   Expanded(
//                                     child: _buildFormField(
//                                       controller:
//                                       log.roomController,
//                                       // _customerFormData.roomNumberController,
//                                       label: "Room",
//                                       hint: "Room",
//                                       focusNode:
//                                       _customerFormData.roomNumberFocus,
//                                       nextFocus: _customerFormData
//                                           .currentSupplierFocus,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               _buildFormField(
//                                 controller:log.currentSupplierController,
//                                 // _customerFormData.currentSupplierController,
//                                 label: "Current Supplier",
//                                 hint: "Enter supplier",
//                                 focusNode:
//                                 _customerFormData.currentSupplierFocus,
//                                 nextFocus: _customerFormData
//                                     .currentWeeklyConsumptionFocus,
//                               ),
//                               _buildFormField(
//                                 controller:log.currentWeeklyConsumptionAmountController,
//                                 // _customerFormData.currentWeeklyConsumptionController,
//                                 label: "Current Weekly Consumption",
//                                 hint: "Enter amount",
//                                 focusNode: _customerFormData
//                                     .currentWeeklyConsumptionFocus,
//                                 nextFocus:
//                                 _customerFormData.weeklyConsumptionFocus,
//                                 keyboardType: TextInputType.number,
//                               ),
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: _buildFormField(
//                                       controller:log.weeklyConsumptionController,
//                                       // _customerFormData.weeklyConsumptionController,
//                                       label: "Weekly Consumption",
//                                       hint: "Enter amount",
//                                       focusNode: _customerFormData
//                                           .weeklyConsumptionFocus,
//                                       nextFocus:
//                                       _customerFormData.bottlePrizeFocus,
//                                       keyboardType: TextInputType.number,
//                                     ),
//                                   ),
//                                   sizedBoxWT14,
//                                   Expanded(
//                                     child: _buildFormField(
//                                       controller: log.bottlePriceController,
//                                       // _customerFormData .bottlePrizeController,
//                                       label: "Bottle Price",
//                                       hint: "Enter price",
//                                       focusNode:
//                                       _customerFormData.bottlePrizeFocus,
//                                       nextFocus: _customerFormData
//                                           .numberofDispenserFocus,
//                                       keyboardType: TextInputType.number,
//                                       suffix: const Text(
//                                         "AED",
//                                         style: TextStyle(
//                                           fontSize: 12,
//                                           color: Color(0xFF9B9B9B),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               _buildFormField(
//                                 controller:
//                                 log.noOfDispenserController,
//                                 // _customerFormData  .numberOfDispenseController,
//                                 label: "Number Of Dispenser",
//                                 hint: "Enter number of dispenser",
//                                 focusNode:
//                                 _customerFormData.numberofDispenserFocus,
//                                 nextFocus: _customerFormData.remarkFocus,
//                                 keyboardType: TextInputType.number,
//                               ),
//                               Container(
//                                 height: 50,
//                                 margin:
//                                 const EdgeInsets.symmetric(vertical: 16),
//                                 padding: const EdgeInsets.symmetric(
//                                     horizontal: 16, vertical: 12),
//                                 decoration: BoxDecoration(
//                                   color: Colors.white,
//                                   borderRadius: BorderRadius.circular(12),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: Colors.black.withOpacity(0.04),
//                                       blurRadius: 4,
//                                       offset: const Offset(0, 2),
//                                     ),
//                                   ],
//                                 ),
//                                 child: Row(
//                                   mainAxisAlignment:
//                                   MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Row(
//                                       children: [
//                                         Icon(
//                                           Icons.remove_circle,
//                                           color: const Color(0xFFFF3030),
//                                           size: 18,
//                                         ),
//                                         const SizedBox(width: 8),
//                                         const Text(
//                                           "Do Not Disturb",
//                                           style: TextStyle(
//                                             fontSize: 13,
//                                             fontWeight: FontWeight.w500,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     Consumer<CustomerCareWebMainProvider>(
//                                         builder: (context,val,child) {
//                                           return Switch(
//                                             value: val.isDoNotDistrub,
//                                             onChanged: (value){
//                                               val.toggleDND(value);
//                                             }
//                                             ,
//                                             activeColor: const Color(0xFF3F9DD1),
//                                           );
//                                         }
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//
//                     // Current supplier section
//
//                     // Weekly consumption and bottle price
//
//                     // Do not disturb toggle
//
//                     // Remarks
//                     _buildFormField(
//                       controller: log.remarkController,
//                       label: "Remarks",
//                       hint: "Enter any additional notes",
//                       focusNode: _customerFormData.remarkFocus,
//                       nextFocus: null,
//                     ),
//
//                     // Order section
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
//                                   padding: const EdgeInsets.only(top: 8, bottom: 16),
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
//                                             initialDate: log.selectedDeliveryDate, // Use provider value
//                                             firstDate: DateTime.now().subtract(const Duration(days: 30)),
//                                             lastDate: DateTime.now().add(const Duration(days: 365)),
//                                           );
//                                           if (pickedDate != null) {
//                                             log.setDeliveryDate(pickedDate); // Use provider method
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
//                                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
//                                 // Bottle counter
//                                 _buildCounter(
//                                   label: "Five Gallon Bottle",
//                                   price: "6.5 AED / Bottle",
//                                   value: _bottleCount,
//                                   onChanged: (value) =>
//                                       setState(() => _bottleCount = value),
//                                 ),
//                                 sizedBoxHT5,
//                                 value.selectedProducts.isNotEmpty
//                                     ? ListView.builder(
//                                   shrinkWrap: true,
//                                   itemCount: value.selectedProducts.length,
//                                   itemBuilder: (context, index) {
//                                     final product =
//                                     value.selectedProducts[index];
//                                     return Stack(
//                                       children: [
//                                         Container(
//                                           padding: EdgeInsets.symmetric(
//                                               vertical: 4),
//                                           margin: EdgeInsets.symmetric(
//                                               vertical: 4, horizontal: 2),
//                                           decoration: BoxDecoration(
//                                             color: whiteFFFF,
//                                             boxShadow: [
//                                               BoxShadow(
//                                                 color: Colors.black
//                                                     .withOpacity(0.04),
//                                                 blurRadius: 8,
//                                                 offset: const Offset(0, 2),
//                                               ),
//                                             ],
//                                             borderRadius:
//                                             BorderRadius.circular(12),
//                                           ),
//                                           child: Padding(
//                                             padding:
//                                             const EdgeInsets.symmetric(
//                                                 horizontal: 10,
//                                                 vertical: 12),
//                                             child: Column(
//                                               children: [
//                                                 Row(
//                                                   mainAxisAlignment:
//                                                   MainAxisAlignment
//                                                       .spaceBetween,
//                                                   children: [
//                                                     Text_Widget(
//                                                       text:
//                                                       product.productName,
//                                                       fontSize: font12,
//                                                       fontweight: wt400,
//                                                       color: blue3F9D,
//                                                     ),
//                                                     Text_Widget(
//                                                       text: product
//                                                           .displayPrice,
//                                                       fontSize: font12,
//                                                       fontweight: wt400,
//                                                       color: blue3F9D,
//                                                     ),
//                                                   ],
//                                                 ),
//                                                 sizedBoxHT15,
//                                                 Row(
//                                                   mainAxisAlignment:
//                                                   MainAxisAlignment
//                                                       .spaceBetween,
//                                                   children: [
//                                                     Row(
//                                                       children: [
//                                                         Icon(
//                                                             Icons
//                                                                 .sell_outlined,
//                                                             size: 17),
//                                                         sizedBoxWT10,
//                                                         Text_Widget(
//                                                           text: "Salesaaa",
//                                                           fontSize: font12,
//                                                           fontweight: wt600,
//                                                           color: black1111,
//                                                         ),
//                                                       ],
//                                                     ),
//                                                     Row(
//                                                       children: [
//                                                         GestureDetector(
//                                                           onTap: () {
//                                                             value.decrement(
//                                                                 index);
//                                                           },
//                                                           child: CircleAvatar(
//                                                             backgroundColor:
//                                                             blueF3FF,
//                                                             radius: 12,
//                                                             child: Icon(
//                                                               Icons.remove,
//                                                               color: blue3F9D,
//                                                               size: 15,
//                                                             ),
//                                                           ),
//                                                         ),
//                                                         sizedBoxWT10,
//                                                         Text_Widget(
//                                                           text:
//                                                           "${value.getCount(index)}",
//                                                           fontSize: font14,
//                                                           fontweight: wt500,
//                                                           color: black1111,
//                                                         ),
//                                                         sizedBoxWT10,
//                                                         GestureDetector(
//                                                           onTap: () {
//                                                             value.increment(
//                                                                 index);
//                                                           },
//                                                           child: CircleAvatar(
//                                                             radius: 12,
//                                                             backgroundColor:
//                                                             blueF3FF,
//                                                             child: Icon(
//                                                               Icons.add,
//                                                               color: blue3F9D,
//                                                               size: 15,
//                                                             ),
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ),
//                                         Positioned(
//                                           top: -5,
//                                           right: -5,
//                                           child: IconButton(
//                                             icon: Icon(
//                                               Icons.close,
//                                               size: 16,
//                                               color: black0000,
//                                             ),
//                                             onPressed: () {
//                                               value.removeProduct(index);
//                                             },
//                                           ),
//                                         )
//                                       ],
//                                     );
//                                   },
//                                 )
//
//                                     : Text("No Products"),
//
//                                 sizedBoxHT10,
//                                 // Add other product dropdown
//                                 Align(
//                                   alignment: Alignment.center,
//                                   child: const AddOtherProductDropDown(),
//                                 ),
//
//                                 // Urgent order checkbox
//                                 SizedBox(
//                                   height: 8,
//                                 ),
//                                 InkWell(
//                                   onTap: (){
//                                     log.toggleUrgency(!log.isUrgent);
//                                   },
//                                   borderRadius: BorderRadius.circular(20),
//                                   child: Container(
//                                     padding: const EdgeInsets.symmetric(
//                                         horizontal: 16, vertical: 8),
//                                     decoration: BoxDecoration(
//                                       color:log.isUrgent
//                                           ? green00A82A
//                                           : Colors.white,
//                                       borderRadius: BorderRadius.circular(20),
//                                       border: Border.all(
//                                         color: log.isUrgent
//                                             ? Colors.transparent
//                                             : const Color(0xFFEEEEEE),
//                                       ),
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
//                                               ? Colors.white
//                                               : const Color(0xFF9B9B9B),
//                                         ),
//                                         const SizedBox(width: 6),
//                                         Text(
//                                           "Very Urgent Order",
//                                           style: TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.w500,
//                                             color: log.isUrgent
//                                                 ? Colors.white
//                                                 : const Color(0xFF545454),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                                 SizedBox(
//                                   height: 8,
//                                 ),
//                                 // Urgent order checkbox
//
//                                 // Payment section
//                                 _buildPaymentSection(),
//
//                                 // Assignment section
//                                 _buildAssignmentSection(),
//
//                                 // Submit and Cancel buttons
//                                 Align(
//                                   alignment: Alignment.center,
//                                   child: SizedBox(
//                                     width: MediaQuery.of(context).size.width / 2,
//                                     child: Row(
//                                       mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Expanded(
//                                           child: SecondaryButton_Widget(
//                                             text: 'Cancel',
//                                             onPressed: () {
//                                               Navigator.pop(context);
//                                             },
//                                           ),
//                                         ),
//                                         SizedBox(
//                                           width: 15,
//                                         ),
//                                         Expanded(
//                                           child: PrimaryButton_Widget(
//                                               text: 'Submit',
//                                               onPressed: () {
//                                                 if (_formKey.currentState!
//                                                     .validate()) {
//                                                   // Handle form submission
//                                                 }
//                                                 print("Clicked submit");
//                                                 log.addNewCustomerForCC();
//                                               }),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             );
//                           }),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   void _focusNextField() {
//     if (_customerFormData.customerTypeFocusNode.hasFocus) {
//       _customerFormData.customerNameFocus.requestFocus();
//     } else if (_customerFormData.customerNameFocus.hasFocus) {
//       _customerFormData.mobileNumberFocus.requestFocus();
//     } else if (_customerFormData.mobileNumberFocus.hasFocus) {
//       _customerFormData.whatsappNumberFocus.requestFocus();
//     } else if (_customerFormData.whatsappNumberFocus.hasFocus) {
//       _customerFormData.emailFocus.requestFocus();
//     } else if (_customerFormData.emailFocus.hasFocus) {
//       _customerFormData.routeFocus.requestFocus();
//     } else if (_customerFormData.routeFocus.hasFocus) {
//       _customerFormData.locationFocus.requestFocus();
//     } else if (_customerFormData.locationFocus.hasFocus) {
//       _customerFormData.buildingLocationFocus.requestFocus();
//     } else if (_customerFormData.buildingLocationFocus.hasFocus) {
//       _customerFormData.streetNameFocus.requestFocus();
//     } else if (_customerFormData.streetNameFocus.hasFocus) {
//       _customerFormData.mainRoadFocus.requestFocus();
//     } else if (_customerFormData.mainRoadFocus.hasFocus) {
//       _customerFormData.landmarkFocus.requestFocus();
//     } else if (_customerFormData.landmarkFocus.hasFocus) {
//       _customerFormData.buildingNameFocus.requestFocus();
//     } else if (_customerFormData.buildingNameFocus.hasFocus) {
//       _customerFormData.buildingNumberFocus.requestFocus();
//     } else if (_customerFormData.buildingNumberFocus.hasFocus) {
//       _customerFormData.floorFocus.requestFocus();
//     } else if (_customerFormData.floorFocus.hasFocus) {
//       _customerFormData.roomNumberFocus.requestFocus();
//     } else if (_customerFormData.roomNumberFocus.hasFocus) {
//       _customerFormData.currentSupplierFocus.requestFocus();
//     } else if (_customerFormData.currentSupplierFocus.hasFocus) {
//       _customerFormData.currentWeeklyConsumptionFocus.requestFocus();
//     } else if (_customerFormData.currentWeeklyConsumptionFocus.hasFocus) {
//       _customerFormData.weeklyConsumptionFocus.requestFocus();
//     } else if (_customerFormData.weeklyConsumptionFocus.hasFocus) {
//       _customerFormData.bottlePrizeFocus.requestFocus();
//     } else if (_customerFormData.bottlePrizeFocus.hasFocus) {
//       _customerFormData.numberofDispenserFocus.requestFocus();
//     } else if (_customerFormData.numberofDispenserFocus.hasFocus) {
//       _customerFormData.remarkFocus.requestFocus();
//     }
//   }
//
//   void _focusPreviousField() {
//     if (_customerFormData.remarkFocus.hasFocus) {
//       _customerFormData.numberofDispenserFocus.requestFocus();
//     } else if (_customerFormData.numberofDispenserFocus.hasFocus) {
//       _customerFormData.bottlePrizeFocus.requestFocus();
//     } else if (_customerFormData.bottlePrizeFocus.hasFocus) {
//       _customerFormData.weeklyConsumptionFocus.requestFocus();
//     } else if (_customerFormData.weeklyConsumptionFocus.hasFocus) {
//       _customerFormData.currentWeeklyConsumptionFocus.requestFocus();
//     } else if (_customerFormData.currentWeeklyConsumptionFocus.hasFocus) {
//       _customerFormData.currentSupplierFocus.requestFocus();
//     } else if (_customerFormData.currentSupplierFocus.hasFocus) {
//       _customerFormData.roomNumberFocus.requestFocus();
//     } else if (_customerFormData.roomNumberFocus.hasFocus) {
//       _customerFormData.floorFocus.requestFocus();
//     } else if (_customerFormData.floorFocus.hasFocus) {
//       _customerFormData.buildingNumberFocus.requestFocus();
//     } else if (_customerFormData.buildingNumberFocus.hasFocus) {
//       _customerFormData.buildingNameFocus.requestFocus();
//     } else if (_customerFormData.buildingNameFocus.hasFocus) {
//       _customerFormData.landmarkFocus.requestFocus();
//     } else if (_customerFormData.landmarkFocus.hasFocus) {
//       _customerFormData.mainRoadFocus.requestFocus();
//     } else if (_customerFormData.mainRoadFocus.hasFocus) {
//       _customerFormData.streetNameFocus.requestFocus();
//     } else if (_customerFormData.streetNameFocus.hasFocus) {
//       _customerFormData.buildingLocationFocus.requestFocus();
//     } else if (_customerFormData.emailFocus.hasFocus) {
//       _customerFormData.whatsappNumberFocus.requestFocus();
//     } else if (_customerFormData.whatsappNumberFocus.hasFocus) {
//       _customerFormData.mobileNumberFocus.requestFocus();
//     } else if (_customerFormData.mobileNumberFocus.hasFocus) {
//       _customerFormData.customerNameFocus.requestFocus();
//     } else if (_customerFormData.customerNameFocus.hasFocus) {
//       _customerFormData.customerTypeFocusNode.requestFocus();
//     } else if (_customerFormData.routeFocus.hasFocus) {
//       _customerFormData.emailFocus.requestFocus();
//     } else if (_customerFormData.locationFocus.hasFocus) {
//       _customerFormData.routeFocus.requestFocus();
//     } else if (_customerFormData.buildingLocationFocus.hasFocus) {
//       _customerFormData.locationFocus.requestFocus();
//     } else if (_customerFormData.mainRoadFocus.hasFocus) {
//       _customerFormData.landmarkFocus.requestFocus();
//     }
//   }
// }
//
// class CustomerFormData {
//   final TextEditingController buildingLocationController =
//   TextEditingController();
//   final TextEditingController locationController = TextEditingController();
//   final TextEditingController mainRoadController = TextEditingController();
//   final TextEditingController customerNameController = TextEditingController();
//   final TextEditingController mobileNumberController = TextEditingController();
//   final TextEditingController whatsappNumberController =
//   TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController streetNameController = TextEditingController();
//   final TextEditingController landmarkController = TextEditingController();
//   final TextEditingController buildingNameController = TextEditingController();
//   final TextEditingController buildingNumberController =
//   TextEditingController();
//   final TextEditingController floorController = TextEditingController();
//   final TextEditingController roomNumberController = TextEditingController();
//   final TextEditingController currentSupplierController =
//   TextEditingController();
//   final TextEditingController currentWeeklyConsumptionController =
//   TextEditingController();
//   final TextEditingController weeklyConsumptionController =
//   TextEditingController();
//   final TextEditingController bottlePrizeController = TextEditingController();
//   final TextEditingController numberOfDispenseController =
//   TextEditingController();
//   final TextEditingController remarkController = TextEditingController();
//   final FocusNode customerTypeFocusNode = FocusNode();
//
//   final FocusNode numberofDispenserFocus = FocusNode();
//   final FocusNode routeFocus = FocusNode();
//   final FocusNode locationFocus = FocusNode();
//   final FocusNode buildingLocationFocus = FocusNode();
//   final FocusNode customerNameFocus = FocusNode();
//   final FocusNode mainRoadFocus = FocusNode();
//   final FocusNode mobileNumberFocus = FocusNode();
//   final FocusNode whatsappNumberFocus = FocusNode();
//   final FocusNode emailFocus = FocusNode();
//   final FocusNode streetNameFocus = FocusNode();
//   final FocusNode landmarkFocus = FocusNode();
//   final FocusNode buildingNameFocus = FocusNode();
//   final FocusNode buildingNumberFocus = FocusNode();
//   final FocusNode floorFocus = FocusNode();
//   final FocusNode roomNumberFocus = FocusNode();
//   final FocusNode currentSupplierFocus = FocusNode();
//   final FocusNode currentWeeklyConsumptionFocus = FocusNode();
//   final FocusNode weeklyConsumptionFocus = FocusNode();
//   final FocusNode bottlePrizeFocus = FocusNode();
//   final FocusNode remarkFocus = FocusNode();
//
//   void dispose() {
//     locationFocus.dispose();
//     mainRoadFocus.dispose();
//     numberofDispenserFocus.dispose();
//     buildingLocationFocus.dispose();
//     customerNameController.dispose();
//     mobileNumberController.dispose();
//     whatsappNumberController.dispose();
//     emailController.dispose();
//     streetNameController.dispose();
//     landmarkController.dispose();
//     buildingNameController.dispose();
//     buildingNumberController.dispose();
//     floorController.dispose();
//     roomNumberController.dispose();
//     currentSupplierController.dispose();
//     currentWeeklyConsumptionController.dispose();
//     weeklyConsumptionController.dispose();
//     bottlePrizeController.dispose();
//     remarkController.dispose();
//     routeFocus.dispose();
//     customerNameFocus.dispose();
//     customerTypeFocusNode.dispose();
//     mobileNumberFocus.dispose();
//     whatsappNumberFocus.dispose();
//     emailFocus.dispose();
//     streetNameFocus.dispose();
//     landmarkFocus.dispose();
//     buildingNameFocus.dispose();
//     buildingNumberFocus.dispose();
//     floorFocus.dispose();
//     roomNumberFocus.dispose();
//     currentSupplierFocus.dispose();
//     currentWeeklyConsumptionFocus.dispose();
//     weeklyConsumptionFocus.dispose();
//     bottlePrizeFocus.dispose();
//     remarkFocus.dispose();
//   }
// }