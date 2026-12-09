import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fl_country_code_picker/fl_country_code_picker.dart';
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
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/widgets/customerFormData.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/locationTextfield_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/utils/form_clipboard_helper.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../GoogleMapLocation/locationPicker.dart';
import '../../../GoogleMapLocation/locationPickerWeb.dart';
import 'package:riviere/GoogleMapLocation/map_utils.dart';
import '../../../Widgets/new_addcustomer.dart';
import '../../../add_customer.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/models/buildingModel.dart';
import '../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../Store Operator/modals/staffDetails.dart';
import '../Controllers/mapProvider.dart';
import '../Widgets/AssignCheckBoxForCustomer.dart';
import '../Widgets/save_draft_button.dart';
import '../Widgets/clear_draft_button.dart';
import '../Widgets/showDialogs/SplitAccount_showDialogue.dart';
import 'PendingTasksForCustomerCare/editPendingTasks.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/modalClass/jobRoles.dart';

class NewConnectionScreen extends StatefulWidget {
  const NewConnectionScreen({super.key});

  @override
  State<NewConnectionScreen> createState() => _NewConnectionScreenState();
}

class _NewConnectionScreenState extends State<NewConnectionScreen> {
  static const String _clipboardPayloadType = 'riviere_new_connection_form';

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
  bool _hasUserEdited = false;

  // Order date
  DateTime _orderDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        loadInitialData();
      }
    });

    // When same as WhatsApp is checked, sync the numbers
    _customerFormData.mobileNumberController.addListener(() {
      if (_sameAsWhatsapp) {
        _customerFormData.whatsappNumberController.text =
            _customerFormData.mobileNumberController.text;
      }
    });
  }

  Future<void> loadInitialData() async {
    final carePro = context.read<CustomerCareWebMainProvider>();
    final mobPro = context.read<MobileNumberProvider>();
    final salesPro = context.read<SalesExecutiveProvider>();

    // Clear previous form and provider state first so late completions don't wipe active user interaction
    mobPro.clearAll();
    carePro.changeTab(0);
    carePro.cleardata();
    carePro.jobrollSelectionFalse();
    mobPro.setIsPrimaryWhatsapp(false);

    // Fetch master data
    await carePro.getRegionsForAddNewCustomer();

    if (carePro.regionList.isEmpty) return;

    await Future.wait([
      carePro.fetchBottlePriceCalculation("0"),
      carePro.fetchJobRolesForNewConnection(),
      carePro.getSuppliers(),
    ]);
    await _loadDraftIfExists();
  }

  Future<void> _loadDraftIfExists() async {
    final carePro =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final cusId = Provider.of<ActivityLogsProvider>(context, listen: false)
        .selectedCustomerID
        .trim();
    final data = await carePro.loadAddCustomerDraft(
      context,
      shouldAbort: () => !mounted || _hasUserEdited,
      page: 'NEW_CONNECTION',
      cusId: cusId,
    );
    if (data == null || !mounted || _hasUserEdited) return;

    final restoredRegion =
        (data['regionName']?.toString().trim() ?? '').isNotEmpty
            ? data['regionName'].toString().trim()
            : carePro.regionName;

    if (restoredRegion.isNotEmpty) {
      setState(() {
        _selectedRegion = restoredRegion;
      });
    }
  }

  Future<void> _saveDraft() async {
    _hasUserEdited = true;
    final carePro =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    if (carePro.isSavingAddCustomerDraft) return;

    try {
      final cusId = Provider.of<ActivityLogsProvider>(context, listen: false)
          .selectedCustomerID
          .trim();
      final error = await carePro.saveAddCustomerDraft(
        context,
        selectedRegion: _selectedRegion,
        effectiveDateText: '',
        customerMessage: carePro.messageController.text,
        page: 'NEW_CONNECTION',
        cusId: cusId,
      );
      if (!mounted) return;
      if (error == null) {
        final screenWidth = MediaQuery.of(context).size.width;
        final leftMargin = (screenWidth - 320).clamp(16.0, double.infinity);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Draft saved successfully'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.only(left: leftMargin, right: 20, bottom: 20),
            duration: const Duration(seconds: 2),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to save draft: $e'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  Future<void> _clearDraft() async {
    final confirmed = await showClearDraftConfirmationDialog(context);
    if (!confirmed || !mounted) return;
    final carePro =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final cusId = Provider.of<ActivityLogsProvider>(context, listen: false)
        .selectedCustomerID
        .trim();
    final result = await carePro.clearCustomerCareDraft(
      page: 'NEW_CONNECTION',
      cusId: cusId,
    );
    if (!mounted) return;
    switch (result) {
      case ClearDraftResult.deleted:
        carePro.cleardata();
        carePro.clearStaffAssignment();
        carePro.clearCustomerSearchData();
        carePro.jobrollSelectionFalse();
        carePro.clearAllDeliveryDays();
        _clearFormFields();
        Provider.of<SalesExecutiveProvider>(context, listen: false)
            .clearAllSelections();
        final mobPro =
            Provider.of<MobileNumberProvider>(context, listen: false);
        mobPro.clearAll();
        mobPro.setIsPrimaryWhatsapp(false);
        setState(() {
          _hasUserEdited = false;
        });
        showDraftFeedbackSnackBar(
          context,
          message: 'Draft cleared successfully',
          backgroundColor: Colors.green,
        );
        break;
      case ClearDraftResult.noDraftFound:
        showDraftFeedbackSnackBar(
          context,
          message: 'No saved draft found',
          backgroundColor: Colors.orange,
        );
        break;
      case ClearDraftResult.error:
        showDraftFeedbackSnackBar(
          context,
          message: 'Failed to clear draft',
          backgroundColor: Colors.red,
          durationSeconds: 3,
        );
        break;
    }
  }

  void _clearAndClose() {
    try {
      Provider.of<CustomerCareWebMainProvider>(context, listen: false)
          .cleardata();
      Provider.of<MobileNumberProvider>(context, listen: false).clearAll();
    } catch (e) {
      debugPrint('Error clearing new connection state: $e');
    }
    Navigator.pop(context);
  }

  bool isAltPressed = false;
  bool isCtrlPressed = false;
  @override
  void dispose() {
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
                if (_selectedRegion.isNotEmpty &&
                    (rValue.currentStockRegion == null ||
                        rValue.currentStockRegion!.toLowerCase() !=
                            _selectedRegion.toLowerCase())) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    rValue.listenToStoreInventoryStock(
                      region: _selectedRegion,
                      regionId: rValue.regionId,
                    );
                  });
                }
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
                        rValue.setSectionNo("");
                        rValue.toggleRegion(region.regionName, region.regionId);
                        rValue.listenToStoreInventoryStock(
                          region: region.regionName,
                          regionId: region.regionId,
                        );

                        final routesFuture = rValue.getRoutesByRegionCCForRoute(
                            context, region.regionName);

                        await rValue.getAllProducts(region.regionName, "");
                        setState(() {
                          _selectedRegion = region.regionName;
                        });
                        await rValue.getLocationByRegionCC(
                            context, region.regionName);
                        await rValue.getBuldingNameByLocationCCForNew(
                            region.regionName,
                            '',
                            '',
                            filterByRoute: false);
                        rValue.fetchCoupons();
                        rValue.updateProductPricesForRegion(region.regionName);
                        rValue.addDefaultFiveGallonBottle(region.regionName);
                        rValue.fetchSuppliers(region.regionName);
                        salesProvider
                            .fetchPetBottlesAndAccessories(region.regionName);

                        await routesFuture;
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

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required FocusNode focusNode,
    FocusNode? nextFocus,
    bool isRequired = false,
    TextInputType keyboardType = TextInputType.text, // Default: Text input
    Widget? suffix,
    Widget? prefixIcon,
    bool readOnly = false,
    VoidCallback? onTap,
    VoidCallback? onEditingComplete,
    Function(String)? onChanged,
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
              onChanged: onChanged,
              inputFormatters: [
                if (isNumeric || keyboardType == TextInputType.phone || keyboardType == TextInputType.number) ...[
                  FilteringTextInputFormatter.digitsOnly,
                  if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
                  TextInputFormatter.withFunction(
                    (oldValue, newValue) {
                      // Allow clearing the field
                      if (newValue.text.isEmpty) {
                        return newValue;
                      }

                      // Don't allow 0 as the first digit
                      if (newValue.text.startsWith('0')) {
                        return oldValue;
                      }

                      return newValue;
                    },
                  ),
                ] else if (maxLength != null) ...[
                  LengthLimitingTextInputFormatter(maxLength),
                ]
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
                prefixIcon: prefixIcon,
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
            Icon(isSelected ? Icons.check_circle : Icons.circle_outlined,
                size: 16,
                color:
                    // isSelected ?
                    const Color(0xFF3F9DD1)
                // :Colors.black12,
                ),
            const SizedBox(width: 6),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color:
                    // isSelected ? Colors.white :
                    Color(0xFF545454),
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
        Assigncheckboxforcustomer(
          from: 'newcustomer',
        ),
        Consumer<CustomerCareWebMainProvider>(
          builder: (context, provider, child) {
            final selectedRole = provider.jobRollsList.firstWhere(
              (role) => role.isJobRollSelected == true,
              orElse: () => JobRolls(
                isJobRollSelected: false,
                jobRollID: '',
                jobRollName: 'No Role',
              ),
            );

            if (!selectedRole.isJobRollSelected) {
              return const SizedBox.shrink();
            }

            String displayText = '';
            if (selectedRole.jobRollName == 'Route') {
              displayText = provider.selectedPhoneOrderRouteId != null &&
                      provider.selectedPhoneOrderRouteId!.isNotEmpty
                  ? 'Route: ${provider.selectedPhoneOrderRouteId}'
                  : 'Route: Not selected';
            } else if (selectedRole.jobRollName == 'Sales Manager') {
              if (provider.selectedAgents.isNotEmpty) {
                final names =
                    provider.selectedAgents.map((a) => a.agentName).join(', ');
                displayText = 'Sales Manager: $names';
              } else {
                displayText = 'Sales Manager: Not selected';
              }
            } else if (selectedRole.jobRollName == 'Sales Executive') {
              if (provider.selectedExecutive.isNotEmpty) {
                final names = provider.selectedExecutive
                    .map((a) => a.agentName)
                    .join(', ');
                displayText = 'Sales Executive: $names';
              } else {
                displayText = 'Sales Executive: Not selected';
              }
            }

            if (displayText.isEmpty) {
              return const SizedBox.shrink();
            }

            return Container(
              margin: const EdgeInsets.only(top: 10),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF3F9DD1).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border:
                    Border.all(color: const Color(0xFF3F9DD1).withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.check_circle,
                      color: Color(0xFF3F9DD1), size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      displayText,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF3F9DD1),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 16),
      ],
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
    _customerFormData.currentSupplierNewController.clear();
    _customerFormData.currentWeeklyConsumptionController.clear();
    _customerFormData.weeklyConsumptionController.clear();
    _customerFormData.bottlePrizeController.clear();
    _customerFormData.previousAmountController.clear();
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

  Future<void> _copyFormFields(CustomerCareWebMainProvider log) {
    final mobPro = Provider.of<MobileNumberProvider>(context, listen: false);
    final regionName =
        _selectedRegion.isNotEmpty ? _selectedRegion : log.regionName;
    final primaryMobile = mobPro.mobileNumbers.isNotEmpty
        ? mobPro.mobileNumbers.first
        : (mobPro.mobileController.text.trim().isNotEmpty
            ? mobPro.mobileController.text.trim()
            : log.mobileNumberController.text.trim());
    final whatsappText = log.whatsAppNumberController.text.trim();

    return FormClipboardHelper.copyFields(
      context: context,
      formType: _clipboardPayloadType,
      readFields: () => {
        'regionId': log.regionId,
        'regionName': regionName,
        'customerType': log.selectedCustomerType,
        'customerMessage': log.messageController.text,
        'customerName': log.customerNameController.text,
        'whatsAppNumber': whatsappText,
        'mobileNumberText': primaryMobile,
        'contactDetails': jsonEncode({
          'mobileNumbers': mobPro.mobileNumbers,
          'mobileNumberText': primaryMobile,
          'whatsAppIndexes': mobPro.selectedWhatsAppIndexes.toList(),
          'whatsAppNumberText': whatsappText,
          'isPrimaryWhatsapp': mobPro.isPrimaryWhatsapp,
          'isSameAsMobile': log.isSameAsMobile,
          'isLandline': log.isLandline,
          'inputCountryCode': {
            'name': mobPro.inputCountryCode.name,
            'code': mobPro.inputCountryCode.code,
            'dialCode': mobPro.inputCountryCode.dialCode,
          },
          'whatsappCountryCode': {
            'name': mobPro.whatsappCountryCode.name,
            'code': mobPro.whatsappCountryCode.code,
            'dialCode': mobPro.whatsappCountryCode.dialCode,
          },
        }),
        'routeId': log.routeID,
        'route': log.routeController.text,
        'location': log.locationController.text,
        'buildingName': log.buildingNameController.text,
        'buildingNumber': log.buildingNumberController.text,
        'sectionNo': log.sectionNo ?? '',
        'buildingLocation': log.customerBuildingLocation.text,
        'latitude': log.enquiryBuildingLocationLatitude ?? '',
        'longitude': log.enquiryBuildingLocationLongitude ?? '',
        'floorNumber': log.floorController.text,
        'roomNumber': log.roomController.text,
        'email': log.emailController.text,
        'streetName': log.streetNameController.text,
        'mainRoad': log.mainRoadController.text,
        'landmark': log.landMarkController.text,
        'noOfDispenser': log.noOfDispenserController.text,
        'weeklyConsumption': log.weeklyConsumptionController.text,
        'previousAmount': log.previousAmountController.text,
        'currentSupplier': log.currentSupplierController.text,
        'currentSupplierNew': log.currentSupplierNewController.text,
        'currentSupplierId': log.enquiryCustomerCurrentSupplierIdCt.text,
        'authorityName': log.authorityNameController.text,
        'authorityNumber': log.authorityNumberController.text,
        'designation': log.designationController.text,
        'staffPhone': log.enquiryCustomerStaffPhoneCt.text,
        'focBottles': log.enquiryCustomerFOCBottleCt.text,
        'bottlePrice': log.bottlePriceController.text,
        'fiveGallonDeposit': log.fiveGallonDepositController.text,
        'fiveGallonFacility': log.fiveGallonFacilityController.text,
        'trnNumber': log.trnNumberController.text,
        'creditLimit': log.creditLimitController.text,
        'remarks': log.remarkController.text,
        'deliveryDays': jsonEncode(log.selectedDeliveryDays),
        'serviceDayText': log.customerDeliveryDayNameController.text,
        'isDoNotDisturb': log.isDoNotDisturb,
        'isUrgent': log.isUrgent.toString(),
        'isBachelor': log.isBachelor.toString(),
        'isExistingCustomer': log.isExistingCustomer.toString(),
        'isPetBottleCustomer': log.isPetBottleCustomer.toString(),
        'isCreditCustomer': log.isCreditCustomer.toString(),
        'customerVatType': log.customerVatType ?? '',
        'selectedPaymentMethod': log.selectedPaymentMethod,
        'selectedPaymentMode': log.selectedPaymentMode ?? '',
        'selectedPaymentTerm': log.selectedPaymentTerm ?? '',
        'selectedDeliveryDate':
            log.selectedDeliveryDate.toIso8601String(),
        'enquiryFollowUpDate': log.enquiryFollowUpDate?.toIso8601String() ?? '',
        'deliveryDate': log.selectedDate?.toIso8601String() ?? '',
      },
    );
  }

  Future<void> _pasteFormFields(CustomerCareWebMainProvider log) {
    final mobPro = Provider.of<MobileNumberProvider>(context, listen: false);
    final salesPro =
        Provider.of<SalesExecutiveProvider>(context, listen: false);
    String pastedRegionId = '';
    String pastedRouteId = '';

    return FormClipboardHelper.pasteFields(
      context: context,
      formType: _clipboardPayloadType,
      fieldSetters: {
        'regionId': (v) => pastedRegionId = v.trim(),
        'regionName': (v) {
          final regionVal = v.trim();
          if (regionVal.isEmpty) return;
          String resolvedId = pastedRegionId;
          if (resolvedId.isEmpty) {
            for (final region in log.regionList) {
              if (region.regionName.toLowerCase() == regionVal.toLowerCase()) {
                resolvedId = region.regionId;
                break;
              }
            }
          }
          log.toggleRegion(regionVal, resolvedId);
          if (mounted) {
            setState(() {
              _selectedRegion = regionVal;
            });
          }
          log.getRoutesByRegionCCForRoute(context, regionVal);
          log.getRoutesByRegionCC(context, regionVal);
          log.getLocationByRegionCC(context, regionVal);
          log.updateProductPricesForRegion(regionVal);
          log.addDefaultFiveGallonBottle(regionVal);
          log.fetchSuppliers(regionVal);
          salesPro.fetchPetBottlesAndAccessories(regionVal);
        },
        'customerType': (v) {
          if (log.customerTypeNames.isEmpty) {
            log.getCustomerTypes().then((_) => log.updateCustomerType(v));
          } else {
            log.updateCustomerType(v);
          }
        },
        'customerMessage': (v) {
          log.messageController.text = v;
          log.customerMsgController.text = v;
        },
        'customerName': (v) => log.customerNameController.text = v,
        'whatsAppNumber': (v) => log.whatsAppNumberController.text = v,
        'contactDetails': (v) {
          try {
            final decoded = jsonDecode(v);
            if (decoded is! Map) return;
            final rawInputCode = decoded['inputCountryCode'];
            if (rawInputCode is Map) {
              final cName = rawInputCode['name']?.toString() ?? '';
              final cCode = rawInputCode['code']?.toString() ?? '';
              final cDial = rawInputCode['dialCode']?.toString() ?? '';
              if (cName.isNotEmpty && cCode.isNotEmpty && cDial.isNotEmpty) {
                mobPro.setInputCountryCode(
                  CountryCode(name: cName, code: cCode, dialCode: cDial),
                );
              }
            }
            final rawWaCode = decoded['whatsappCountryCode'];
            if (rawWaCode is Map) {
              final cName = rawWaCode['name']?.toString() ?? '';
              final cCode = rawWaCode['code']?.toString() ?? '';
              final cDial = rawWaCode['dialCode']?.toString() ?? '';
              if (cName.isNotEmpty && cCode.isNotEmpty && cDial.isNotEmpty) {
                mobPro.setWhatsappCountryCode(
                  CountryCode(name: cName, code: cCode, dialCode: cDial),
                );
              }
            }
            if (decoded['isLandline'] is bool) {
              log.toggleLandline(decoded['isLandline'] as bool);
            }
            if (decoded['isSameAsMobile'] is bool) {
              log.isSameAsMobile = decoded['isSameAsMobile'] as bool;
            }
            final rawMobiles = decoded['mobileNumbers'];
            final mobiles = rawMobiles is List
                ? rawMobiles
                    .map((e) => e.toString().trim())
                    .where((e) => e.isNotEmpty)
                    .toList()
                : <String>[];
            final waIndexes = <int>{};
            final rawWaIndexes = decoded['whatsAppIndexes'];
            if (rawWaIndexes is List) {
              waIndexes.addAll(rawWaIndexes.whereType<num>().map((e) => e.toInt()));
            }
            final manualWa =
                (decoded['whatsAppNumberText']?.toString() ?? '').trim();
            final isPrimaryWa = decoded['isPrimaryWhatsapp'] is bool
                ? decoded['isPrimaryWhatsapp'] as bool
                : false;
            final mobileText =
                (decoded['mobileNumberText']?.toString() ?? '').trim();

            if (mobiles.isNotEmpty) {
              mobPro.restoreNumbersFromDraft(
                mobiles,
                whatsAppIndexes: waIndexes,
                manualWhatsapp: manualWa,
                isPrimaryWhatsapp: isPrimaryWa,
              );
              log.updateMobileNumbers(
                mobPro.mobileNumbers,
                mobPro.selectedWhatsAppIndexes,
                manualWa.isNotEmpty ? [manualWa] : const [],
              );
            } else {
              if (mobileText.isNotEmpty) {
                mobPro.mobileController.text = mobileText;
                log.mobileNumberController.text = mobileText;
              }
              if (isPrimaryWa) {
                mobPro.setIsPrimaryWhatsapp(true);
              }
            }
            if (manualWa.isNotEmpty) {
              log.whatsAppNumberController.text = manualWa;
              mobPro.setManualWhatsApp(manualWa);
            }
          } catch (_) {}
        },
        'routeId': (v) => pastedRouteId = v.trim(),
        'route': (v) {
          log.routeController.text = v;
          log.setRoute(v, pastedRouteId.isNotEmpty ? pastedRouteId : log.routeID);
        },
        'location': (v) {
          log.locationController.text = v;
          final regionVal =
              _selectedRegion.isNotEmpty ? _selectedRegion : log.regionName;
          if (regionVal.isNotEmpty) {
            log.getBuildingsByRegion(regionVal, v);
          }
        },
        'buildingName': (v) => log.buildingNameController.text = v,
        'buildingNumber': (v) => log.buildingNumberController.text = v,
        'sectionNo': (v) => log.setSectionNo(v),
        'buildingLocation': (v) => log.customerBuildingLocation.text = v,
        'latitude': (v) => log.enquiryBuildingLocationLatitude = v,
        'longitude': (v) => log.enquiryBuildingLocationLongitude = v,
        'floorNumber': (v) => log.floorController.text = v,
        'roomNumber': (v) => log.roomController.text = v,
        'email': (v) => log.emailController.text = v,
        'streetName': (v) => log.streetNameController.text = v,
        'mainRoad': (v) => log.mainRoadController.text = v,
        'landmark': (v) => log.landMarkController.text = v,
        'noOfDispenser': (v) => log.noOfDispenserController.text = v,
        'weeklyConsumption': (v) => log.weeklyConsumptionController.text = v,
        'previousAmount': (v) => log.previousAmountController.text = v,
        'currentSupplier': (v) => log.currentSupplierController.text = v,
        'currentSupplierNew': (v) => log.currentSupplierNewController.text = v,
        'currentSupplierId': (v) =>
            log.enquiryCustomerCurrentSupplierIdCt.text = v,
        'authorityName': (v) => log.authorityNameController.text = v,
        'authorityNumber': (v) => log.authorityNumberController.text = v,
        'designation': (v) => log.designationController.text = v,
        'staffPhone': (v) => log.enquiryCustomerStaffPhoneCt.text = v,
        'focBottles': (v) => log.enquiryCustomerFOCBottleCt.text = v,
        'bottlePrice': (v) => log.bottlePriceController.text = v,
        'fiveGallonDeposit': (v) => log.fiveGallonDepositController.text = v,
        'fiveGallonFacility': (v) => log.fiveGallonFacilityController.text = v,
        'trnNumber': (v) => log.trnNumberController.text = v,
        'creditLimit': (v) => log.creditLimitController.text = v,
        'remarks': (v) => log.remarkController.text = v,
        'deliveryDays': (v) {
          try {
            final decoded = jsonDecode(v);
            if (decoded is List) {
              final days = decoded
                  .map((e) => e.toString().trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
              if (days.isNotEmpty) {
                log.addAllDeliveryDays(days);
              }
            }
          } catch (_) {}
        },
        'serviceDayText': (v) {
          if (log.selectedDeliveryDays.isEmpty && v.trim().isNotEmpty) {
            log.customerDeliveryDayNameController.text = v.trim();
          }
        },
        'isDoNotDisturb': (v) => log.toggleDND(v),
        'isUrgent': (v) => log.toggleUrgency(v == 'true'),
        'isBachelor': (v) => log.toggleBachelor(v == 'true'),
        'isExistingCustomer': (v) => log.toggleExistingCustomer(v == 'true'),
        'isPetBottleCustomer': (v) => log.togglePetBottleCustomer(v == 'true'),
        'isCreditCustomer': (v) => log.toggleCreditCustomer(v == 'true'),
        'customerVatType': (v) => log.setCustomerVatType(v),
        'selectedPaymentMethod': (v) => log.toggleSetPayment(v),
        'selectedPaymentMode': (v) => log.setPaymentMode(v),
        'selectedPaymentTerm': (v) => log.setPaymentTerm(v),
        'selectedDeliveryDate': (v) {
          final parsed = DateTime.tryParse(v);
          if (parsed != null) log.setDeliveryDate(parsed);
        },
        'enquiryFollowUpDate': (v) {
          final parsed = DateTime.tryParse(v);
          if (parsed != null) log.enquiryFollowUpDate = parsed;
        },
        'deliveryDate': (v) {
          final parsed = DateTime.tryParse(v);
          if (parsed != null) log.updateDate(parsed);
        },
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const formElementWidth = 800.0;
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
                _clearFormFields(); // Alt + C to clear
                break;
              case LogicalKeyboardKey.keyX:
                _clearAndClose(); // Alt + X to exit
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
      child: CallbackShortcuts(
        bindings: <ShortcutActivator, VoidCallback>{
          const SingleActivator(
            LogicalKeyboardKey.keyV,
            control: true,
            shift: true,
          ): () {
            _pasteFormFields(log);
          },
          const SingleActivator(
            LogicalKeyboardKey.keyV,
            meta: true,
            shift: true,
          ): () {
            _pasteFormFields(log);
          },
        },
        child: Scaffold(
        // backgroundColor: const Color(0xFFF8FAFC),
        backgroundColor: const Color(0xFFF4F4F4),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                onChanged: () {
                  _hasUserEdited = true;
                },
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
                            onTap: _clearAndClose, // Go back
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
                          ClearDraftButton(
                            onTap: _clearDraft,
                            isLoading: log.isClearingCustomerCareDraft,
                            height: 28,
                            width: 96,
                          ),
                          const SizedBox(width: 8),
                          SaveDraftButton(
                            onTap: _saveDraft,
                            isLoading: log.isSavingAddCustomerDraft,
                            height: 28,
                            width: 82,
                          ),
                          const SizedBox(width: 10),
                          CopyButton(
                            onTap: () => _copyFormFields(log),
                            color: blue3F9D,
                            backgroundColor: whiteFFFF,
                            fontSize: font10,
                          ),
                          const SizedBox(width: 12),
                          InkWell(
                            onTap: _clearAndClose,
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
                              controller: log.messageController,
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

                      // Form fields in grid layout

                      // Row 1: Customer Details (Customer Name, Phone input, WhatsApp number)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _buildFormField(
                                controller: log.customerNameController,
                                label: "Customer Name",
                                hint: "Enter customer name",
                                focusNode: _customerFormData.customerNameFocus,
                                nextFocus: _customerFormData.mobileNumberFocus,
                                isRequired: true,
                                keyboardType: TextInputType.text),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Consumer<MobileNumberProvider>(
                              builder: (context, value, child) {
                                if (value.mobileNumbers.isEmpty) {
                                  return MobileNumberForm(
                                    focusNode:
                                        _customerFormData.mobileNumberFocus,
                                    onNumbersChanged: (List<String>
                                            mobileNumbers,
                                        Set<int> whatsappIndexes,
                                        [List<String> manualWhatsappNumbers =
                                            const []]) {
                                      final mainLog = Provider.of<
                                              CustomerCareWebMainProvider>(
                                          context,
                                          listen: false);
                                      mainLog.updateMobileNumbers(
                                          mobileNumbers,
                                          whatsappIndexes,
                                          manualWhatsappNumbers);
                                    },
                                  );
                                } else {
                                  return mobileNumber(
                                    number: value.mobileNumbers[0],
                                    lable: log.isLandline
                                        ? 'Landline Number'
                                        : 'Primary Mobile Number',
                                    index: '0',
                                  );
                                }
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Consumer<MobileNumberProvider>(
                              builder: (context, value, child) {
                                return _buildFormField(
                                    maxLength: value.getMaxLength(value.whatsappCountryCode),
                                    isNumeric: true,
                                    controller: log.whatsAppNumberController,
                                    label: 'WhatsApp Number',
                                    hint: 'Enter WhatsApp number',
                                    focusNode:
                                        _customerFormData.whatsappNumberFocus,
                                    isRequired: true,
                                    prefixIcon: InkWell(
                                      onTap: () async {
                                        final code =
                                            await const FlCountryCodePicker()
                                                .showPicker(context: context);
                                        if (code != null) {
                                          value.setWhatsappCountryCode(code);
                                          int maxLen = value.getMaxLength(code);
                                          if (log.whatsAppNumberController.text.length > maxLen) {
                                            log.whatsAppNumberController.text = log.whatsAppNumberController.text.substring(0, maxLen);
                                          }
                                          if (log.whatsAppNumberController.text
                                              .isNotEmpty) {
                                            value.setManualWhatsApp(log
                                                .whatsAppNumberController.text
                                                .trim());
                                          }
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8),
                                        margin: const EdgeInsets.only(right: 8),
                                        decoration: BoxDecoration(
                                          border: Border(
                                            right: BorderSide(
                                                color: Colors.grey.shade300),
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            value.whatsappCountryCode.flagImage,
                                            const SizedBox(width: 6),
                                            Text(
                                              value
                                                  .whatsappCountryCode.dialCode,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 14,
                                                color: Colors.black,
                                              ),
                                            ),
                                            const Icon(Icons.arrow_drop_down,
                                                color: Colors.grey, size: 20),
                                          ],
                                        ),
                                      ),
                                    ),
                                    onChanged: (number) =>
                                        value.setManualWhatsApp(number));
                              },
                            ),
                          ),
                        ],
                      ),

                      // Row 1.5: Dynamic Mobile Numbers
                      Consumer<MobileNumberProvider>(
                        builder: (context, value, child) {
                          final int visibleCount =
                              (value.mobileNumbers.length - 1) +
                                  (value.showSecondaryInput ? 1 : 0);
                          if (visibleCount == 0) {
                            return const SizedBox.shrink();
                          }

                          List<Widget> rowChildren = [];

                          if (value.mobileNumbers.length > 1) {
                            rowChildren.add(
                              Expanded(
                                child: mobileNumber(
                                  number: value.mobileNumbers[1],
                                  lable: "Second mobile number",
                                  index: '1',
                                ),
                              ),
                            );
                          }
                          if (value.mobileNumbers.length > 2) {
                            rowChildren.add(
                              Expanded(
                                child: mobileNumber(
                                  number: value.mobileNumbers[2],
                                  lable: "Third mobile number",
                                  index: '2',
                                ),
                              ),
                            );
                          }

                          if (value.mobileNumbers.length < 4 &&
                              value.showSecondaryInput) {
                            rowChildren.add(
                              Expanded(
                                child: MobileNumberForm(
                                  focusNode:
                                      _customerFormData.mobileNumberFocus,
                                  onNumbersChanged: (List<String> mobileNumbers,
                                      Set<int> whatsappIndexes,
                                      [List<String> manualWhatsappNumbers =
                                          const []]) {
                                    final mainLog = Provider.of<
                                            CustomerCareWebMainProvider>(
                                        context,
                                        listen: false);
                                    mainLog.updateMobileNumbers(mobileNumbers,
                                        whatsappIndexes, manualWhatsappNumbers);
                                  },
                                ),
                              ),
                            );
                          }

                          while (rowChildren.length < 3) {
                            rowChildren.add(const Expanded(child: SizedBox()));
                          }

                          List<Widget> spacedChildren = [];
                          for (int i = 0; i < rowChildren.length; i++) {
                            spacedChildren.add(rowChildren[i]);
                            if (i < rowChildren.length - 1) {
                              spacedChildren.add(const SizedBox(width: 16));
                            }
                          }

                          return Column(
                            children: [
                              const SizedBox(height: 16),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: spacedChildren,
                              ),
                            ],
                          );
                        },
                      ),

                      const SizedBox(height: 16),

                      // Row-wise structured form fields grid (matching AddNewCustomerScreen layout)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Row 2: Customer Type, Route, Location
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.only(left: 4, bottom: 3),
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
                                      builder: (context, databaseProvider, child) {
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
                                            fontFamily: 'Google Poppins',
                                          ),
                                          focusNode: _customerFormData.customerTypeFocusNode,
                                          options: databaseProvider.customerTypeNames,
                                          value: databaseProvider.customerTypeNames
                                                  .contains(databaseProvider
                                                      .selectedCustomerType)
                                              ? databaseProvider
                                                  .selectedCustomerType
                                              : null,
                                          onSelected: (String? selected) {
                                            if (selected != null) {
                                              if (selected != "Corporate Customer") {
                                                log.toggleCreditCustomer(false);
                                              }
                                              databaseProvider.updateCustomerType(selected);
                                            }
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Row(
                                      children: [
                                        Text(
                                          "Route",
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xFF545454),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 3),
                                    Consumer<CustomerCareWebMainProvider>(
                                      builder: (context, routeValue, child) {
                                        return routeValue.routesLoading
                                            ? const CircularProgressIndicator()
                                            : KeyboardAutocompleteTextFieldNewForRoute(
                                                hint: 'Select Route',
                                                enabled: true,
                                                nextFocusNode: _customerFormData.locationFocus,
                                                options: routeValue.availableRoutes,
                                                controller: routeValue.routeController,
                                                focusNode: _customerFormData.routeFocus,
                                                onOptionSelected: (RouteModel selection) async {
                                                  routeValue.setRoute(
                                                      selection.routeNo, selection.routeId);
                                                  routeValue.setRouteSelection(selection.routeNo);
                                                  await routeValue.getLocationByRoutesCC(
                                                      context, selection.routeNo);
                                                  await routeValue.getBuldingNameByLocationCCForNew(
                                                    routeValue.regionName,
                                                    selection.routeNo,
                                                    "",
                                                    filterByRoute: true,
                                                  );
                                                  if (routeValue.buildingsList.isNotEmpty) {
                                                    final b = routeValue.buildingsList.firstWhere(
                                                      (element) => element.section.isNotEmpty,
                                                      orElse: () => routeValue.buildingsList.first,
                                                    );
                                                    if (b.section.isNotEmpty) {
                                                      routeValue.setSectionNo(b.section);
                                                      await routeValue.fetchStaffByRouteAndSection(
                                                        selection.routeNo,
                                                        b.section,
                                                        region: routeValue.regionName,
                                                      );
                                                    }
                                                  }
                                                },
                                              );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Row(
                                      children: [
                                        Text(
                                          "Location",
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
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
                                    const SizedBox(height: 2),
                                    Consumer<CustomerCareWebMainProvider>(
                                      builder: (context, locValue, child) {
                                        return KeyboardAutocompleteTextFieldNew(
                                          hint: 'Select Location',
                                          nextFocusNode: _customerFormData.buildingLocationFocus,
                                          options: locValue.availableLoc,
                                          controller: locValue.locationController,
                                          focusNode: _customerFormData.locationFocus,
                                          onTap: () {
                                            _customerFormData.locationFocus.requestFocus();
                                          },
                                          onOptionSelected: (String selection) async {
                                            locValue.setLocationSelection(selection);
                                            bool isRouteSelected =
                                                locValue.routeController.text.isNotEmpty;
                                            if (isRouteSelected) {
                                              try {
                                                await locValue.getBuldingNameByLocationCCForNew(
                                                  locValue.regionName,
                                                  locValue.routeNo,
                                                  selection,
                                                );
                                              } catch (e) {}
                                            }
                                            if (!locValue.isCreditCustomer) {
                                              Future.delayed(const Duration(milliseconds: 100), () {
                                                if (mounted) {
                                                  _customerFormData.numberofDispenserFocus
                                                      .requestFocus();
                                                }
                                              });
                                            }
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          // Row 3: Building Name, Building Number, Building Location
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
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
                                    const SizedBox(height: 5),
                                    Consumer<CustomerCareWebMainProvider>(
                                      builder: (context, nValue, child) {
                                        bool isLocationSelected =
                                            nValue.locationController.text.isNotEmpty;
                                        return KeyboardAutocompleteTextFieldNewForBuildingLocation(
                                          hint: nValue.buildingsList.isEmpty && isLocationSelected
                                              ? 'Type Building Name (no buildings found)'
                                              : 'Select or type Building Name',
                                          nextFocusNode: _customerFormData.buildingNumberFocus,
                                          options: nValue.buildingsList,
                                          controller: nValue.buildingNameController,
                                          focusNode: _customerFormData.buildingNameFocus,
                                          enabled: true,
                                          onOptionSelected: (BuildingModel selection) async {
                                            nValue.setBuildingNAme(selection);
                                            nValue.setBuildingNameSelection(selection.buildingName);
                                            nValue.setSectionNo(selection.section);
                                            if (selection.buildingLocation.isNotEmpty) {
                                              nValue.customerBuildingLocation.text = selection.buildingLocation;
                                            }
                                            if (selection.latitude != 0 && selection.longitude != 0) {
                                              nValue.enquiryBuildingLocationLatitude = selection.latitude.toString();
                                              nValue.enquiryBuildingLocationLongitude = selection.longitude.toString();
                                            } else if (selection.buildingLocation.isNotEmpty) {
                                              final parsed = parseLatLngFromUrlOrText(selection.buildingLocation);
                                              if (parsed != null) {
                                                nValue.enquiryBuildingLocationLatitude = parsed.latitude.toString();
                                                nValue.enquiryBuildingLocationLongitude = parsed.longitude.toString();
                                              }
                                            }
                                            await nValue.fetchStaffByRouteAndSection(
                                              selection.buildingRoute.isNotEmpty
                                                  ? selection.buildingRoute
                                                  : nValue.routeNo,
                                              selection.section,
                                            );
                                            String buildingId = selection.buildingId.isNotEmpty
                                                ? selection.buildingId
                                                : (nValue.buildingIdMap[selection.buildingName] ?? "");
                                            nValue.setBuildingId(buildingId);
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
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
                                    const SizedBox(height: 5),
                                    Consumer<CustomerCareWebMainProvider>(
                                      builder: (context, nValue, child) {
                                        return KeyboardAutocompleteTextFieldNewForBuildingNumber(
                                          hint: 'Building Number',
                                          nextFocusNode: _customerFormData.floorFocus,
                                          options: nValue.buildingsList,
                                          controller: nValue.buildingNumberController,
                                          focusNode: _customerFormData.buildingNumberFocus,
                                          enabled: true,
                                          onOptionSelected: (BuildingModel selection) async {
                                            nValue.setBuildingNAme(selection);
                                            nValue.setBuildingNumberSelection(
                                                selection.buildingNumber);
                                            nValue.setSectionNo(selection.section);
                                            if (selection.buildingLocation.isNotEmpty) {
                                              nValue.customerBuildingLocation.text = selection.buildingLocation;
                                            }
                                            if (selection.latitude != 0 && selection.longitude != 0) {
                                              nValue.enquiryBuildingLocationLatitude = selection.latitude.toString();
                                              nValue.enquiryBuildingLocationLongitude = selection.longitude.toString();
                                            } else if (selection.buildingLocation.isNotEmpty) {
                                              final parsed = parseLatLngFromUrlOrText(selection.buildingLocation);
                                              if (parsed != null) {
                                                nValue.enquiryBuildingLocationLatitude = parsed.latitude.toString();
                                                nValue.enquiryBuildingLocationLongitude = parsed.longitude.toString();
                                              }
                                            }
                                            await nValue.fetchStaffByRouteAndSection(
                                              selection.buildingRoute.isNotEmpty
                                                  ? selection.buildingRoute
                                                  : nValue.routeNo,
                                              selection.section,
                                            );
                                            String buildingId = selection.buildingId.isNotEmpty
                                                ? selection.buildingId
                                                : (nValue.buildingIdMap[selection.buildingNumber] ??
                                                    "");
                                            nValue.setBuildingId(buildingId);
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Consumer<MapProvider>(
                                  builder: (context12, mapPro, child) {
                                    // ============================================================================
                                    // ORIGINAL UNTOUCHED IMPLEMENTATION (COMMENTED OUT FOR EASY REVERT)
                                    // ============================================================================
                                   
                                    final buildingLocText = log.customerBuildingLocation.text.trim();
                                    final isMapLink = isGoogleMapsUrl(buildingLocText);

                                    return _buildFormField(
                                      controller: log.customerBuildingLocation,
                                      label: "Building Location",
                                      hint: "Enter Building Location",
                                      focusNode: _customerFormData.buildingLocationFocus,
                                      nextFocus: _customerFormData.floorFocus,
                                      readOnly: false,
                                      isRequired: false,
                                      onChanged: (val) {
                                        final parsed = parseLatLngFromUrlOrText(val);
                                        if (parsed != null) {
                                          log.enquiryBuildingLocationLatitude = parsed.latitude.toString();
                                          log.enquiryBuildingLocationLongitude = parsed.longitude.toString();
                                          mapPro.setLocationAndAddress(parsed, val);
                                        } else if (isGoogleMapsUrl(val)) {
                                          mapPro.setSkipAutoLocation(true);
                                          mapPro.setSelectedAddress(val);
                                        }
                                        log.notifyListeners();
                                      },
                                      prefixIcon: IconButton(
                                        icon: const Icon(
                                          Icons.location_on,
                                          color: Colors.red,
                                        ),
                                        tooltip: "Pick location on map",
                                        onPressed: () {
                                          final parsed = parseLatLngFromUrlOrText(log.customerBuildingLocation.text);
                                          if (parsed != null) {
                                            mapPro.setLocationAndAddress(parsed, log.customerBuildingLocation.text);
                                          } else if (isGoogleMapsUrl(log.customerBuildingLocation.text)) {
                                            mapPro.setSkipAutoLocation(true);
                                            mapPro.setSelectedAddress(log.customerBuildingLocation.text);
                                          }

                                          callNext(
                                            DetailedMapWebScreen(
                                              onLocationPicked:
                                                  (LatLng location, String address) {
                                                mapPro.setLocationAndAddress(location, address);
                                                log.customerBuildingLocation.text = address;
                                                log.enquiryBuildingLocationLatitude = location.latitude.toString();
                                                log.enquiryBuildingLocationLongitude = location.longitude.toString();
                                              },
                                            ),
                                            context,
                                          );
                                        },
                                      ),
                                      suffix: isMapLink
                                          ? IconButton(
                                              icon: const Icon(
                                                Icons.open_in_new,
                                                color: Color(0xFF3F9DD1),
                                                size: 18,
                                              ),
                                              tooltip: "Open link in Google Maps",
                                              onPressed: () {
                                                openGoogleMapsLocation(buildingLocText);
                                              },
                                            )
                                          : null,
                                    );
                                    

                                    // ============================================================================
                                    // NEW 2GIS & GOOGLE MAPS IMPLEMENTATION
                                    // Default selection: 2GIS.
                                    // ============================================================================
                                    /*
                                    final savedLat = double.tryParse(log.enquiryBuildingLocationLatitude ?? '');
                                    final savedLng = double.tryParse(log.enquiryBuildingLocationLongitude ?? '');

                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 12),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Padding(
                                            padding: EdgeInsets.only(left: 4, bottom: 5),
                                            child: Row(
                                              children: [
                                                Text(
                                                  "Building Location",
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                    color: Color(0xFF545454),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          LocationTextfield_Widget(
                                            controller: log.customerBuildingLocation,
                                            focusNode: _customerFormData.buildingLocationFocus,
                                            hint: "Enter Building Location",
                                            showLinkIcon: true,
                                            latitude: savedLat,
                                            longitude: savedLng,
                                            validator: (val) => null,
                                            onLocationPicked: (location, address, street) {
                                              log.enquiryBuildingLocationLatitude = location.latitude.toString();
                                              log.enquiryBuildingLocationLongitude = location.longitude.toString();
                                              log.customerBuildingLocation.text = address;
                                              mapPro.setLocationAndAddress(location, address);
                                            },
                                          ),
                                        ],
                                      ),
                                    );*/
                                  },
                                ),
                              ),
                            ],
                          ),

                          Consumer<CustomerCareWebMainProvider>(
                            builder: (context, p, _) {
                              final sec = p.sectionNo ?? '';
                              final route = p.routeNo.isNotEmpty ? p.routeNo : p.routeController.text.trim();
                              final staff = p.getStaffForRouteAndSection(route, sec).isNotEmpty
                                  ? p.getStaffForRouteAndSection(route, sec)
                                  : (p.salesmanName.isNotEmpty && p.salesmanName != '-'
                                      ? p.salesmanName
                                      : '');
                              if (sec.isEmpty && staff.isEmpty) {
                                return const SizedBox.shrink();
                              }
                              return Container(
                                margin: const EdgeInsets.only(top: 10),
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF8ED0FF).withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                      color: const Color(0xFF3F9DFF).withOpacity(0.3)),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.person, size: 16, color: Color(0xFF3F9DFF)),
                                    const SizedBox(width: 8),
                                    Text(
                                      [
                                        if (sec.isNotEmpty) "Section: $sec",
                                        if (staff.isNotEmpty) "Staff Name: $staff",
                                      ].join("  |  "),
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),

                          const SizedBox(height: 16),

                          if (!isCorporate) ...[
                            // Row 4: Floor/Room, Email, Street Name
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: _buildFormField(
                                          isRequired: true,
                                          controller: log.floorController,
                                          label: "Floor Number",
                                          hint: "Floor",
                                          focusNode: _customerFormData.floorFocus,
                                          nextFocus: _customerFormData.roomNumberFocus,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Consumer<CustomerCareWebMainProvider>(
                                          builder: (context, pro, child) {
                                            return _buildFormField(
                                              isRequired: true,
                                              controller: log.roomController,
                                              label: "Room Number",
                                              hint: "Room",
                                              focusNode: _customerFormData.roomNumberFocus,
                                              nextFocus: _customerFormData.emailFocus,
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _buildFormField(
                                    controller: log.emailController,
                                    label: "Email",
                                    hint: "Enter email",
                                    focusNode: _customerFormData.emailFocus,
                                    nextFocus: _customerFormData.streetNameFocus,
                                    keyboardType: TextInputType.emailAddress,
                                    isRequired: true,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _buildFormField(
                                    controller: log.streetNameController,
                                    label: "Street Name",
                                    hint: "Enter street name",
                                    focusNode: _customerFormData.streetNameFocus,
                                    nextFocus: _customerFormData.landmarkFocus,
                                    isRequired: false,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            // Row 5: Landmark, Service Day, Required Bottle
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: _buildFormField(
                                    controller: log.landMarkController,
                                    label: "Landmark",
                                    hint: "Enter landmark",
                                    isRequired: false,
                                    focusNode: _customerFormData.landmarkFocus,
                                    nextFocus: _customerFormData.numberofDispenserFocus,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: buildDeliveryDayDropdown(
                                    context,
                                    log.customerDeliveryDayNameController,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _buildFormField(
                                    controller: log.noOfDispenserController,
                                    label: "Required Bottles",
                                    hint: "Enter number of bottles",
                                    focusNode: _customerFormData.numberofDispenserFocus,
                                    nextFocus: _customerFormData.weeklyConsumptionFocus,
                                    keyboardType: TextInputType.number,
                                    isNumeric: true,
                                    isRequired: true,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            // Row 6: DND, Consumption/Price, Current Supplier
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 50,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 12),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Consumer<CustomerCareWebMainProvider>(
                                          builder: (context, pro, child) {
                                            if (log.weeklyConsumptionController == null) {
                                              log.weeklyConsumptionController =
                                                  TextEditingController();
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
                                                          'Previous Weekly Consumption',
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
                                                      focusNode: _customerFormData
                                                          .weeklyConsumptionFocus,
                                                      keyboardType: TextInputType.number,
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter.digitsOnly
                                                      ],
                                                      enabled: true,
                                                      decoration: InputDecoration(
                                                        hintText: 'Enter amount',
                                                        hintStyle: TextStyle(
                                                          fontSize: 13,
                                                          color: Colors.grey[400],
                                                          fontFamily: 'Google Poppins',
                                                        ),
                                                        contentPadding: const EdgeInsets.symmetric(
                                                            horizontal: 16, vertical: 14),
                                                        border: InputBorder.none,
                                                      ),
                                                      onChanged: (String value) {
                                                        pro.fetchBottlePriceCalculation(value);
                                                      },
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Consumer<CustomerCareWebMainProvider>(
                                          builder: (context, pro, child) {
                                            if (log.previousAmountController == null) {
                                              log.previousAmountController =
                                                  TextEditingController();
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
                                                          'Current Price',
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
                                                      controller: log.previousAmountController,
                                                      focusNode: _customerFormData.previousPrizeFocus,
                                                      keyboardType: TextInputType.number,
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter.digitsOnly
                                                      ],
                                                      enabled: true,
                                                      decoration: InputDecoration(
                                                        hintText: 'Enter amount',
                                                        hintStyle: TextStyle(
                                                          fontSize: 13,
                                                          color: Colors.grey[400],
                                                          fontFamily: 'Google Poppins',
                                                        ),
                                                        contentPadding: const EdgeInsets.symmetric(
                                                            horizontal: 16, vertical: 14),
                                                        border: InputBorder.none,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Consumer<CustomerCareWebMainProvider>(
                                    builder: (context, value, child) {
                                      final suppliers = value.getSupplierNames();
                                      return Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Padding(
                                            padding: EdgeInsets.only(left: 4, bottom: 4),
                                            child: Text(
                                              "Current Supplier",
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                                color: Color(0xFF545454),
                                              ),
                                            ),
                                          ),
                                          KeyboardAutocompleteTextFieldNew(
                                            controller: log.currentSupplierController,
                                            options: suppliers.isEmpty ? [] : suppliers,
                                            hint: "Select Supplier",
                                            focusNode: _customerFormData.currentSupplierFocus,
                                            nextFocusNode: _customerFormData.currentSupplierFocus,
                                            onOptionSelected: (String selection) {
                                              log.currentSupplierController.text = selection;
                                            },
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ] else ...[
                            // Corporate Customer layout
                            // Row 4: Floor/Room, Email, Authority Name
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: _buildFormField(
                                          isRequired: true,
                                          controller: log.floorController,
                                          label: "Floor Number",
                                          hint: "Floor",
                                          focusNode: _customerFormData.floorFocus,
                                          nextFocus: _customerFormData.roomNumberFocus,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Consumer<CustomerCareWebMainProvider>(
                                          builder: (context, pro, child) {
                                            return _buildFormField(
                                              isRequired: true,
                                              controller: log.roomController,
                                              label: "Room Number",
                                              hint: "Room",
                                              focusNode: _customerFormData.roomNumberFocus,
                                              nextFocus: _customerFormData.emailFocus,
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _buildFormField(
                                    controller: log.emailController,
                                    label: "Email",
                                    hint: "Enter email",
                                    focusNode: _customerFormData.emailFocus,
                                    nextFocus: _customerFormData.authorityNameFocus,
                                    keyboardType: TextInputType.emailAddress,
                                    isRequired: true,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _buildFormField(
                                    controller: log.authorityNameController,
                                    label: "Authority Name",
                                    hint: "Enter authority name",
                                    focusNode: _customerFormData.authorityNameFocus,
                                    nextFocus: _customerFormData.authorityNumberFocus,
                                    isRequired: true,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            // Row 5: Authority Number, Designation, TRN
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: _buildFormField(
                                    controller: log.authorityNumberController,
                                    label: "Authority Number",
                                    hint: "Enter authority number",
                                    focusNode: _customerFormData.authorityNumberFocus,
                                    nextFocus: _customerFormData.designationFocus,
                                    isRequired: true,
                                    keyboardType: TextInputType.number,
                                    isNumeric: true,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _buildFormField(
                                    controller: log.designationController,
                                    label: "Designation",
                                    hint: "Enter designation",
                                    focusNode: _customerFormData.designationFocus,
                                    nextFocus: log.isCreditCustomer
                                        ? _customerFormData.creditLimitFocus
                                        : _customerFormData.streetNameFocus,
                                    isRequired: true,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _buildFormField(
                                    controller: log.trnNumberController,
                                    label: "TRN Number",
                                    hint: "Enter TRN number",
                                    focusNode: FocusNode(),
                                    isRequired: false,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            // Row 6: Credit Customer Switch, Credit Limit, Payment Mode
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 50,
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          "Credit Customer",
                                          style: TextStyle(
                                              fontSize: 13, fontWeight: FontWeight.w500),
                                        ),
                                        Switch(
                                          value: log.isCreditCustomer,
                                          onChanged: (v) => log.toggleCreditCustomer(v),
                                          activeColor: const Color(0xFF3F9DD1),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: log.isCreditCustomer
                                      ? _buildFormField(
                                          controller: log.creditLimitController,
                                          label: "Credit Limit",
                                          hint: "Enter credit limit",
                                          focusNode: _customerFormData.creditLimitFocus,
                                          nextFocus: _customerFormData.streetNameFocus,
                                          isRequired: true,
                                          keyboardType: TextInputType.number,
                                          isNumeric: true,
                                        )
                                      : const SizedBox(),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: log.isCreditCustomer
                                      ? buildDropdown(
                                          label: 'Payment Mode',
                                          options: log.paymentModeOptions,
                                          value: log.selectedPaymentMode ??
                                              log.paymentModeOptions.first,
                                          onChanged: (v) {
                                            if (v != null) log.setPaymentMode(v);
                                          },
                                          isRequired: true,
                                        )
                                      : const SizedBox(),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            if (log.isCreditCustomer) ...[
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: buildDropdown(
                                      label: 'Payment Term',
                                      options: log.paymentTermOptions,
                                      value: log.selectedPaymentTerm ??
                                          log.paymentTermOptions.first,
                                      onChanged: (v) {
                                        if (v != null) log.setPaymentTerm(v);
                                      },
                                      isRequired: true,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  const Expanded(child: SizedBox()),
                                  const SizedBox(width: 16),
                                  const Expanded(child: SizedBox()),
                                ],
                              ),
                              const SizedBox(height: 16),
                            ],
                            // Row 8: Street Name, Landmark, Service Day
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: _buildFormField(
                                    controller: log.streetNameController,
                                    label: "Street Name",
                                    hint: "Enter street name",
                                    focusNode: _customerFormData.streetNameFocus,
                                    nextFocus: _customerFormData.landmarkFocus,
                                    isRequired: false,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _buildFormField(
                                    controller: log.landMarkController,
                                    label: "Landmark",
                                    hint: "Enter landmark",
                                    isRequired: false,
                                    focusNode: _customerFormData.landmarkFocus,
                                    nextFocus: _customerFormData.numberofDispenserFocus,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: buildDeliveryDayDropdown(
                                    context,
                                    log.customerDeliveryDayNameController,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            // Row 9: Required Bottles, DND, Current Supplier
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: _buildFormField(
                                    controller: log.noOfDispenserController,
                                    label: "Required Bottles",
                                    hint: "Enter number of bottles",
                                    focusNode: _customerFormData.numberofDispenserFocus,
                                    nextFocus: _customerFormData.weeklyConsumptionFocus,
                                    keyboardType: TextInputType.number,
                                    isNumeric: true,
                                    isRequired: true,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Container(
                                    height: 50,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 12),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Consumer<CustomerCareWebMainProvider>(
                                    builder: (context, value, child) {
                                      final suppliers = value.getSupplierNames();
                                      return Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Padding(
                                            padding: EdgeInsets.only(left: 4, bottom: 4),
                                            child: Text(
                                              "Current Supplier",
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                                color: Color(0xFF545454),
                                              ),
                                            ),
                                          ),
                                          KeyboardAutocompleteTextFieldNew(
                                            controller: log.currentSupplierController,
                                            options: suppliers.isEmpty ? [] : suppliers,
                                            hint: "Select Supplier",
                                            focusNode: _customerFormData.currentSupplierFocus,
                                            nextFocusNode: _customerFormData.currentSupplierFocus,
                                            onOptionSelected: (String selection) {
                                              log.currentSupplierController.text = selection;
                                            },
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: "Upload Photo",
                            fontSize: font11,
                            color: grey5454,
                            fontweight: wt400,
                          ),
                          sizedBoxHT5,
                          Consumer<CustomerCareWebMainProvider>(
                            builder: (context, value12, child) {
                              return value12.selectedNewConnectionImage != null
                                  ? Stack(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            value12.pickTicketImage(context,
                                                "new_connection", "", 0);
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 10),
                                            height: height / 4,
                                            width: width / 4,
                                            // width: formElementWidth,
                                            decoration: BoxDecoration(
                                              color: whiteF4F4,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Image.memory(
                                              value12
                                                  .selectedNewConnectionImage!,
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          top: 4,
                                          right: 4,
                                          child: InkWell(
                                            onTap: () {
                                              value12
                                                  .clearSelectedImage(); // <-- you need to implement this in your provider
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.black54,
                                                shape: BoxShape.circle,
                                              ),
                                              padding: const EdgeInsets.all(4),
                                              child: const Icon(
                                                Icons.close,
                                                size: 18,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                  : InkWell(
                                      onTap: () {
                                        value12.pickTicketImage(
                                            context, "new_connection", "", 0);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 7),
                                        height: height / 15.5,
                                        width: width / 4,
                                        // width: formElementWidth,
                                        decoration: BoxDecoration(
                                          color: blueDBF3,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text_Widget(
                                                text: "Upload Photo",
                                                fontSize: font11,
                                                fontweight: wt400,
                                                color: black1111,
                                              ),
                                            ),
                                            const Icon(
                                              Icons
                                                  .add_photo_alternate_outlined,
                                              color: violet3F9D,
                                            )
                                          ],
                                        ),
                                      ),
                                    );
                            },
                          ),
                        ],
                      ),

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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
                                    Text_Widget(
                                      text: "Delivery Date",
                                      fontSize: font14,
                                      fontweight: wt400,
                                      color: const Color(0xfff545454),
                                    ),
                                    const SizedBox(height: 8),
                                    InkWell(
                                      onTap: () async {
                                        DateTime? pickedDate =
                                            await showDatePicker(
                                          context: context,
                                          initialDate: DateTime.now(),
                                          firstDate: DateTime.now(),
                                          lastDate: DateTime(2101),
                                        );
                                        if (pickedDate != null) {
                                          log.updateDate(pickedDate);
                                        }
                                      },
                                      child: Container(
                                        width: width / 3.5,
                                        height: 45,
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 13),
                                        decoration: BoxDecoration(
                                          color: const Color(0xffF4F4F4),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                log.selectedDate != null
                                                    ? "${log.selectedDate!.day}/${log.selectedDate!.month}/${log.selectedDate!.year}"
                                                    : "Select",
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              GestureDetector(
                                                onTap: () async {
                                                  DateTime? pickedDate =
                                                      await showDatePicker(
                                                    context: context,
                                                    initialDate: DateTime.now(),
                                                    firstDate: DateTime.now(),
                                                    lastDate: DateTime(2101),
                                                  );
                                                  if (pickedDate != null) {
                                                    log.updateDate(pickedDate);
                                                  }
                                                },
                                                child: const Icon(
                                                  Icons.calendar_month,
                                                  color: Colors.black,
                                                  size: 18,
                                                ),
                                              ),
                                            ],
                                          ),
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
                                      itemCount:
                                          value.selectedProductsForCC.length,
                                      itemBuilder: (context, index) {
                                        final product =
                                            value.selectedProductsForCC[index];
                                        return Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 4),
                                          margin: const EdgeInsets.symmetric(
                                              vertical: 4),
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 12),
                                            child: Column(
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Flexible(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          Text_Widget(
                                                            text: product
                                                                .productName!,
                                                            fontSize: font14,
                                                            fontweight: wt500,
                                                            color: blue3F9D,
                                                          ),
                                                          if (value
                                                              .isProductOutOfStock(
                                                                  product
                                                                      .productID,
                                                                  product
                                                                      .productName)) ...[
                                                            const SizedBox(
                                                                height: 2),
                                                            Text_Widget(
                                                              text:
                                                                  "Out of Stock",
                                                              fontSize: 10,
                                                              fontweight:
                                                                  wt600,
                                                              color:
                                                                  Colors.red,
                                                            ),
                                                          ],
                                                        ],
                                                      ),
                                                    ),
                                                    Text_Widget(
                                                      text:
                                                          product.displayPrice,
                                                      fontSize: font14,
                                                      fontweight: wt500,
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
                                                        const Icon(
                                                            Icons.sell_outlined,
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
                                                            print(
                                                                "asdasdasdads");
                                                            print(value
                                                                    .selectedProductsForCC
                                                                    .length
                                                                    .toString() +
                                                                "asdvascasd");
                                                            value.decrement(
                                                                index);
                                                            value
                                                                    .selectedProducts[
                                                                        index]
                                                                    .proQuantity
                                                                    .text =
                                                                value
                                                                    .getCount(
                                                                        index)
                                                                    .toStringAsFixed(
                                                                        1); // Sync controller
                                                          },
                                                          child:
                                                              const CircleAvatar(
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
                                                        sizedBoxWT10, // Ensure this is SizedBox(width: 10)
                                                        SizedBox(
                                                          width: 50,
                                                          child: TextField(
                                                            controller: value
                                                                .selectedProducts[
                                                                    index]
                                                                .proQuantity, // Use proQuantity
                                                            keyboardType:
                                                                const TextInputType
                                                                    .numberWithOptions(
                                                                    decimal:
                                                                        true),
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                              fontSize: font14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color: black1111,
                                                            ),
                                                            decoration:
                                                                const InputDecoration(
                                                              border:
                                                                  InputBorder
                                                                      .none,
                                                              contentPadding:
                                                                  EdgeInsets
                                                                      .zero,
                                                            ),
                                                            inputFormatters: [
                                                              FilteringTextInputFormatter
                                                                  .allow(RegExp(
                                                                      r'^\d*\.?\d{0,2}')), // Allow up to 2 decimals
                                                            ],
                                                            onChanged:
                                                                (newValue) {
                                                              final parsedValue =
                                                                  double.tryParse(
                                                                          newValue) ??
                                                                      1.0;
                                                              value.updateQuantity(
                                                                  index,
                                                                  parsedValue);
                                                            },
                                                          ),
                                                        ),
                                                        sizedBoxWT10, // Ensure this is SizedBox(width: 10)
                                                        GestureDetector(
                                                          onTap: () {
                                                            value.increment(
                                                                index);
                                                            value
                                                                    .selectedProducts[
                                                                        index]
                                                                    .proQuantity
                                                                    .text =
                                                                value
                                                                    .getCount(
                                                                        index)
                                                                    .toStringAsFixed(
                                                                        1); // Sync controller
                                                          },
                                                          child:
                                                              const CircleAvatar(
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
                              AddOtherProductDropDown(
                                region: _selectedRegion,
                                from: 'new connection',
                              ),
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

                              Container(
                                margin:
                                    const EdgeInsets.symmetric(vertical: 12),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ///
                                      // Row(
                                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      //   children: [
                                      //     const Text(
                                      //       "Order Details",
                                      //       style: TextStyle(
                                      //         fontSize: 14,
                                      //         fontWeight: FontWeight.w600,
                                      //       ),
                                      //     ),
                                      //     IconButton(
                                      //       icon: const Icon(Icons.keyboard_arrow_up),
                                      //       onPressed: () {},
                                      //       padding: EdgeInsets.zero,
                                      //       constraints: const BoxConstraints(),
                                      //     ),
                                      //   ],
                                      // ),
                                      // const Divider(),
                                      //
                                      // // Order date
                                      // // Padding(
                                      // //   padding:
                                      // //       const EdgeInsets.only(top: 8, bottom: 16),
                                      // //   child: Column(
                                      // //     crossAxisAlignment: CrossAxisAlignment.start,
                                      // //     children: [
                                      // //       const Text(
                                      // //         "Delivery Date",
                                      // //         style: TextStyle(
                                      // //           fontSize: 12,
                                      // //           fontWeight: FontWeight.w500,
                                      // //           color: Color(0xFF9B9B9B),
                                      // //         ),
                                      // //       ),
                                      // //       const SizedBox(height: 8),
                                      // //       InkWell(
                                      // //         onTap: () async {
                                      // //           final pickedDate = await showDatePicker(
                                      // //             context: context,
                                      // //             initialDate: _orderDate,
                                      // //             firstDate: DateTime.now()
                                      // //                 .subtract(const Duration(days: 30)),
                                      // //             lastDate: DateTime.now()
                                      // //                 .add(const Duration(days: 365)),
                                      // //           );
                                      // //           if (pickedDate != null) {
                                      // //             setState(() {
                                      // //               _orderDate = pickedDate;
                                      // //             });
                                      // //           }
                                      // //         },
                                      // //         child: Container(
                                      // //           padding: const EdgeInsets.symmetric(
                                      // //               horizontal: 16, vertical: 12),
                                      // //           decoration: BoxDecoration(
                                      // //             color: Colors.white,
                                      // //             borderRadius: BorderRadius.circular(12),
                                      // //             border: Border.all(
                                      // //                 color: const Color(0xFFEEEEEE)),
                                      // //           ),
                                      // //           child: Row(
                                      // //             mainAxisAlignment:
                                      // //                 MainAxisAlignment.spaceBetween,
                                      // //             children: [
                                      // //               Text(
                                      // //                 "${_orderDate.day}-${_orderDate.month}-${_orderDate.year}",
                                      // //                 style: const TextStyle(
                                      // //                   fontSize: 14,
                                      // //                   fontWeight: FontWeight.w400,
                                      // //                 ),
                                      // //               ),
                                      // //               const Icon(
                                      // //                 Icons.calendar_month,
                                      // //                 color: Color(0xFF3F9DD1),
                                      // //                 size: 18,
                                      // //               ),
                                      // //             ],
                                      // //           ),
                                      // //         ),
                                      // //       ),
                                      // //     ],
                                      // //   ),
                                      // // ),
                                      // Padding(
                                      //   padding:
                                      //   const EdgeInsets.only(top: 8, bottom: 16),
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
                                      //             initialDate: log
                                      //                 .selectedDeliveryDate, // Use provider value
                                      //             firstDate: DateTime.now()
                                      //                 .subtract(const Duration(days: 30)),
                                      //             lastDate: DateTime.now()
                                      //                 .add(const Duration(days: 365)),
                                      //           );
                                      //           if (pickedDate != null) {
                                      //             log.setDeliveryDate(
                                      //                 pickedDate); // Use provider method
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
                                      //             MainAxisAlignment.spaceBetween,
                                      //             children: [
                                      //               Text(
                                      //                 "${log.selectedDeliveryDate.day}-${log.selectedDeliveryDate.month}-${log.selectedDeliveryDate.year}", // Use provider value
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
                                      // // // Bottle counter
                                      // // _buildCounter(
                                      // //   label: "Five Gallon Bottle",
                                      // //   price: "6.5 AED / Bottle",
                                      // //   value: log.bottleCount,
                                      // //   onChanged: (value) {
                                      // //     log.updateBottleCount(value);
                                      // //   },
                                      // // ),
                                      //
                                      // // sizedBoxHT5,
                                      // // value.selectedProductsForCC.isNotEmpty
                                      // //     ? ListView.builder(
                                      // //         shrinkWrap: true,
                                      // //         itemCount:
                                      // //             value.selectedProductsForCC.length,
                                      // //         itemBuilder: (context, index) {
                                      // //           final product =
                                      // //               value.selectedProductsForCC[index];
                                      // //           return Stack(
                                      // //             children: [
                                      // //               Container(
                                      // //                 padding: EdgeInsets.symmetric(
                                      // //                     vertical: 4),
                                      // //                 margin: EdgeInsets.symmetric(
                                      // //                     vertical: 4, horizontal: 2),
                                      // //                 decoration: BoxDecoration(
                                      // //                   color: whiteFFFF,
                                      // //                   boxShadow: [
                                      // //                     BoxShadow(
                                      // //                       color: Colors.black
                                      // //                           .withOpacity(0.04),
                                      // //                       blurRadius: 8,
                                      // //                       offset: const Offset(0, 2),
                                      // //                     ),
                                      // //                   ],
                                      // //                   borderRadius:
                                      // //                       BorderRadius.circular(12),
                                      // //                 ),
                                      // //                 child: Padding(
                                      // //                   padding:
                                      // //                       const EdgeInsets.symmetric(
                                      // //                           horizontal: 10,
                                      // //                           vertical: 12),
                                      // //                   child: Column(
                                      // //                     children: [
                                      // //                       Row(
                                      // //                         mainAxisAlignment:
                                      // //                             MainAxisAlignment
                                      // //                                 .spaceBetween,
                                      // //                         children: [
                                      // //                           Text_Widget(
                                      // //                             text: product
                                      // //                                 .productName!,
                                      // //                             fontSize: font12,
                                      // //                             fontweight: wt400,
                                      // //                             color: blue3F9D,
                                      // //                           ),
                                      // //                           Text_Widget(
                                      // //                             text: product
                                      // //                                 .displayPrice,
                                      // //                             fontSize: font12,
                                      // //                             fontweight: wt400,
                                      // //                             color: blue3F9D,
                                      // //                           ),
                                      // //                         ],
                                      // //                       ),
                                      // //                       sizedBoxHT15,
                                      // //                       Row(
                                      // //                         mainAxisAlignment:
                                      // //                             MainAxisAlignment
                                      // //                                 .spaceBetween,
                                      // //                         children: [
                                      // //                           Row(
                                      // //                             children: [
                                      // //                               Icon(
                                      // //                                   Icons
                                      // //                                       .sell_outlined,
                                      // //                                   size: 17),
                                      // //                               sizedBoxWT10,
                                      // //                               Text_Widget(
                                      // //                                 text: "Sales",
                                      // //                                 fontSize: font12,
                                      // //                                 fontweight: wt600,
                                      // //                                 color: black1111,
                                      // //                               ),
                                      // //                             ],
                                      // //                           ),
                                      // //                           Row(
                                      // //                             children: [
                                      // //                               GestureDetector(
                                      // //                                 onTap: () {
                                      // //                                   value
                                      // //                                       .decreaseProductQuantity(
                                      // //                                           index);
                                      // //                                 },
                                      // //                                 child: CircleAvatar(
                                      // //                                   backgroundColor:
                                      // //                                       blueF3FF,
                                      // //                                   radius: 12,
                                      // //                                   child: Icon(
                                      // //                                     Icons.remove,
                                      // //                                     color: blue3F9D,
                                      // //                                     size: 15,
                                      // //                                   ),
                                      // //                                 ),
                                      // //                               ),
                                      // //                               sizedBoxWT10,
                                      // //                               Text_Widget(
                                      // //                                 text:
                                      // //                                     "${value.getProductQuantity(index)}",
                                      // //                                 fontSize: font14,
                                      // //                                 fontweight: wt500,
                                      // //                                 color: black1111,
                                      // //                               ),
                                      // //                               sizedBoxWT10,
                                      // //                               GestureDetector(
                                      // //                                 onTap: () {
                                      // //                                   value
                                      // //                                       .increaseProductQuantity(
                                      // //                                           index);
                                      // //                                 },
                                      // //                                 child: CircleAvatar(
                                      // //                                   radius: 12,
                                      // //                                   backgroundColor:
                                      // //                                       blueF3FF,
                                      // //                                   child: Icon(
                                      // //                                     Icons.add,
                                      // //                                     color: blue3F9D,
                                      // //                                     size: 15,
                                      // //                                   ),
                                      // //                                 ),
                                      // //                               ),
                                      // //                             ],
                                      // //                           ),
                                      // //                         ],
                                      // //                       ),
                                      // //                     ],
                                      // //                   ),
                                      // //                 ),
                                      // //               ),
                                      // //               Positioned(
                                      // //                 top: -5,
                                      // //                 right: -5,
                                      // //                 child: IconButton(
                                      // //                   icon: Icon(
                                      // //                     Icons.close,
                                      // //                     size: 16,
                                      // //                     color: black0000,
                                      // //                   ),
                                      // //                   onPressed: () {
                                      // //                     value.removeProduct(index);
                                      // //                   },
                                      // //                 ),
                                      // //               )
                                      // //             ],
                                      // //           );
                                      // //         },
                                      // //       )
                                      // //     : Text("No Products"),
                                      // //
                                      // // sizedBoxHT10,
                                      // // // Add other product dropdown
                                      // // Align(
                                      // //   alignment: Alignment.center,
                                      // //   child:  AddOtherProductDropDown(region: "",),
                                      // // ),
                                      //
                                      // // Urgent order checkbox
                                      //
                                      //
                                      // value.selectedProductsForCC.isNotEmpty
                                      //     ? ListView.builder(
                                      //   shrinkWrap: true,
                                      //   itemCount: value.selectedProductsForCC.length,
                                      //   itemBuilder: (context, index) {
                                      //     final product = value.selectedProductsForCC[index];
                                      //     return Container(
                                      //       padding: const EdgeInsets.symmetric(vertical: 4),
                                      //       margin: const EdgeInsets.symmetric(vertical: 4),
                                      //       decoration: BoxDecoration(
                                      //         color: whiteFFFF,
                                      //         borderRadius: BorderRadius.circular(12),
                                      //       ),
                                      //       child: Padding(
                                      //         padding: const EdgeInsets.symmetric(
                                      //             horizontal: 10, vertical: 12),
                                      //         child: Column(
                                      //           children: [
                                      //             Row(
                                      //               mainAxisAlignment:
                                      //               MainAxisAlignment.spaceBetween,
                                      //               children: [
                                      //                 Text_Widget(
                                      //                   text: product.productName!,
                                      //                   fontSize: font14,
                                      //                   fontweight: wt500,
                                      //                   color: blue3F9D,
                                      //                 ),
                                      //                 Text_Widget(
                                      //                   text: product.displayPrice,
                                      //                   fontSize: font14,
                                      //                   fontweight: wt500,
                                      //                   color: blue3F9D,
                                      //                 ),
                                      //               ],
                                      //             ),
                                      //             sizedBoxHT15,
                                      //             Row(
                                      //               mainAxisAlignment:
                                      //               MainAxisAlignment.spaceBetween,
                                      //               children: [
                                      //                 Row(
                                      //                   children: [
                                      //                     const Icon(Icons.sell_outlined,
                                      //                         size: 17),
                                      //                     sizedBoxWT10,
                                      //                     Text_Widget(
                                      //                       text: "Sales",
                                      //                       fontSize: font12,
                                      //                       fontweight: wt600,
                                      //                       color: black1111,
                                      //                     ),
                                      //                   ],
                                      //                 ),
                                      //                 Row(
                                      //                   children: [
                                      //                     GestureDetector(
                                      //                       onTap: () {
                                      //                         print(index);
                                      //                         print("asdasdasdads");
                                      //                         print(value.selectedProductsForCC.length.toString()+"asdvascasd");
                                      //                         value.decrement(index);
                                      //                         value.selectedProducts[index].proQuantity.text =
                                      //                             value.getCount(index).toStringAsFixed(1); // Sync controller
                                      //                       },
                                      //                       child: const CircleAvatar(
                                      //                         backgroundColor: blueF3FF,
                                      //                         radius: 12,
                                      //                         child: Icon(
                                      //                           Icons.remove,
                                      //                           color: blue3F9D,
                                      //                           size: 15,
                                      //                         ),
                                      //                       ),
                                      //                     ),
                                      //                     sizedBoxWT10, // Ensure this is SizedBox(width: 10)
                                      //                     SizedBox(
                                      //                       width: 50,
                                      //
                                      //                       child: TextField(
                                      //                         controller: value.selectedProducts[index].proQuantity, // Use proQuantity
                                      //                         keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                      //                         textAlign: TextAlign.center,
                                      //                         style:  TextStyle(
                                      //                           fontSize: font14,
                                      //                           fontWeight: FontWeight.w500,
                                      //                           color: black1111,
                                      //                         ),
                                      //                         decoration: const InputDecoration(
                                      //                           border: InputBorder.none,
                                      //                           contentPadding: EdgeInsets.zero,
                                      //                         ),
                                      //                         inputFormatters: [
                                      //                           FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')), // Allow up to 2 decimals
                                      //                         ],
                                      //                         onChanged: (newValue) {
                                      //                           final parsedValue = double.tryParse(newValue) ?? 1.0;
                                      //                           value.updateQuantity(index, parsedValue);
                                      //                         },
                                      //                       ),
                                      //                     ),
                                      //                     sizedBoxWT10, // Ensure this is SizedBox(width: 10)
                                      //                     GestureDetector(
                                      //                       onTap: () {
                                      //                         value.increment(index);
                                      //                         value.selectedProducts[index].proQuantity.text =
                                      //                             value.getCount(index).toStringAsFixed(1); // Sync controller
                                      //                       },
                                      //                       child: const CircleAvatar(
                                      //                         radius: 12,
                                      //                         backgroundColor: blueF3FF,
                                      //                         child: Icon(
                                      //                           Icons.add,
                                      //                           color: blue3F9D,
                                      //                           size: 15,
                                      //                         ),
                                      //                       ),
                                      //                     ),
                                      //                   ],
                                      //                 )
                                      //               ],
                                      //             ),
                                      //           ],
                                      //         ),
                                      //       ),
                                      //     );
                                      //   },
                                      // )
                                      //     : const Text("No Products"),
                                      //
                                      // sizedBoxHT10,
                                      // AddOtherProductDropDown(region: _selectedRegion, from: '',),
                                      // const SizedBox(
                                      //   height: 8,
                                      // ),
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
                                      //       // log.isUrgent ? green00A82A :
                                      //       Colors.white,
                                      //       borderRadius: BorderRadius.circular(20),
                                      //       // border: Border.all(
                                      //       //   color: log.isUrgent
                                      //       //       ? Colors.transparent
                                      //       //       : const Color(0xFFEEEEEE),
                                      //       // ),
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
                                      //               ? green00A82A
                                      //               : Colors.black12,
                                      //         ),
                                      //         const SizedBox(width: 6),
                                      //         Text(
                                      //           "Very Urgent Order",
                                      //           style: TextStyle(
                                      //             fontSize: 12,
                                      //             fontWeight: FontWeight.w500,
                                      //             color: const Color(0xFF545454),
                                      //           ),
                                      //         ),
                                      //       ],
                                      //     ),
                                      //   ),
                                      // ),
                                      // const SizedBox(
                                      //   height: 8,
                                      // ),
                                      // // Urgent order checkbox
                                      //
                                      // // Payment section
                                      // _buildPaymentSection(),
                                      ///
                                      // Assignment section
                                      _buildAssignmentSection(),
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      // Submit and Cancel buttons
                                      Align(
                                        alignment: Alignment.center,
                                        child: SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width /
                                              2,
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
                                                onTap: _clearAndClose,
                                                child: Container(
                                                  height: 48,
                                                  width: formElementWidth / 2,
                                                  decoration: BoxDecoration(
                                                    boxShadow: const [
                                                      BoxShadow(
                                                          color: Colors.black12,
                                                          blurStyle:
                                                              BlurStyle.outer,
                                                          blurRadius: 5)
                                                    ],
                                                    color: whiteFFFF,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            25),
                                                    border: Border.all(
                                                      color: black0000
                                                          .withAlpha(20),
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
                                                  builder: (context, value100,
                                                      child) {
                                                return log
                                                        .addNewCustomerForCCloader
                                                    ? const CircularProgressIndicator(
                                                        color: Colors.blue,
                                                      )
                                                    : PrimaryButton_Widget(
                                                        width:
                                                            formElementWidth /
                                                                2,
                                                        text: 'Submit',
                                                        onPressed: () async {
                                                          final ccProvider =
                                                              Provider.of<
                                                                      CustomerCareWebMainProvider>(
                                                                  context,
                                                                  listen:
                                                                      false);
                                                          final jobRoleError =
                                                              ccProvider
                                                                  .validateJobAssignment(
                                                            rolesList: ccProvider
                                                                .jobRollsList,
                                                            selectedAgents:
                                                                ccProvider
                                                                    .selectedAgents,
                                                            selectedExecutive:
                                                                ccProvider
                                                                    .selectedExecutive,
                                                            selectedRouteId:
                                                                ccProvider
                                                                    .selectedPhoneOrderRouteId,
                                                          );
                                                          if (jobRoleError !=
                                                              null) {
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .showSnackBar(
                                                              SnackBar(
                                                                content: Text(
                                                                    jobRoleError),
                                                                backgroundColor:
                                                                    Colors.red,
                                                                duration:
                                                                    const Duration(
                                                                        seconds:
                                                                            2),
                                                              ),
                                                            );
                                                            return;
                                                          }

                                                          print(value100
                                                              .selectedCustomerID);
                                                          print(
                                                              "value100.selectedCustomerID");

                                                          final mobPro = Provider
                                                              .of<MobileNumberProvider>(
                                                                  context,
                                                                  listen:
                                                                      false);

                                                          await log.updateMobileNumbers(
                                                              mobPro
                                                                  .mobileNumbers,
                                                              mobPro.selectedWhatsAppIndexes,
                                                              [
                                                                mobPro.manualWhatsappNumber ??
                                                                    ''
                                                              ]);

                                                          final validationResult = validateForm(
                                                              mobileNumbers: log
                                                                  .customerMobileNumbers,
                                                              whatsappNumbers: log
                                                                  .whatsappNumbers,
                                                              log: log);
                                                          print(
                                                              "jkhkjkhkjwweewe validationResult = $validationResult mobileNumberController.text = ${log.mobileNumberController.text}");
                                                          if (validationResult[
                                                              'isValid']) {
                                                            if (log.selectedDate ==
                                                                    null ||
                                                                log.selectedDate
                                                                    .toString()
                                                                    .isEmpty) {
                                                              ScaffoldMessenger
                                                                      .of(context)
                                                                  .showSnackBar(
                                                                const SnackBar(
                                                                  content: Text(
                                                                      "Please select a date"),
                                                                  backgroundColor:
                                                                      Colors
                                                                          .red,
                                                                ),
                                                              );
                                                              return;
                                                            }
                                                            log.setDeliveryDate(
                                                                log.selectedDate!);
                                                            if (_formKey
                                                                .currentState!
                                                                .validate()) {
                                                              log.addNewCustomerForCC(
                                                                  context,
                                                                  value100
                                                                      .selectedCustomerID,
                                                                  "New Connection",
                                                                  []);

                                                              // Handle form submission
                                                            }
                                                          } else {
                                                            validationResult[
                                                                    'errors']
                                                                .forEach((field,
                                                                    error) {
                                                              ScaffoldMessenger
                                                                      .of(context)
                                                                  .showSnackBar(
                                                                SnackBar(
                                                                    content: Text(
                                                                        error)),
                                                              );
                                                            });
                                                          }

                                                          print(
                                                              "Clicked submit");
                                                        });
                                              }),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                }),
                              ),
                            ],
                          );
                        }),
                      ),
                    ],
                  );
                }),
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

  Widget buildDropdown({
    required String label,
    required List<String> options,
    required String value,
    required Function(String?) onChanged,
    bool isRequired = false,
  }) {
    final validatedValue =
        options.isNotEmpty && options.contains(value) ? value : null;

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
                value: validatedValue,
                isExpanded: true,
                hint: Text(
                  'Select $label',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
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
}

///don't delete shib commented
// class MobileNumberForm extends StatefulWidget {
//   final Function(List<String>, Set<int>, [List<String>]) onNumbersChanged;
//
//   MobileNumberForm({Key? key, required this.onNumbersChanged})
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
//   String? manualWhatsappNumber; // Changed to single string instead of list
//   String?
//       lastSelectedWhatsAppNumber; // Track the most recently selected WhatsApp number
//
//   String getMobileHintText(int count) {
//     switch (count) {
//       case 0:
//         return 'Enter mobile number';
//       case 1:
//         return 'Enter second mobile number';
//       case 2:
//         return 'Enter third mobile number';
//       default:
//         return 'Enter fourth mobile number';
//     }
//   }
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
//     if (number.isNotEmpty &&
//         number.length == 10 &&
//         manualWhatsappNumber == null) {
//       // Check if this number is already in mobileNumbers to avoid duplication
//       if (mobileNumbers.contains(number)) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text(
//                 'This number is already in your mobile numbers. Please use the checkbox to select it as WhatsApp.'),
//           ),
//         );
//         return;
//       }
//
//       setState(() {
//         manualWhatsappNumber = number;
//         _whatsappController.clear();
//         lastSelectedWhatsAppNumber =
//             null; // Clear last selected number since this is a manual entry
//       });
//       _updateParent();
//     } else if (manualWhatsappNumber != null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('You can only have 1 WhatsApp number'),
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
//   void _updateParent() {
//     widget.onNumbersChanged(mobileNumbers, selectedWhatsAppIndexes,
//         [manualWhatsappNumber ?? '']); // Return as list for compatibility
//   }
//
//   Widget _buildFormField({
//     required TextEditingController controller,
//     required String label,
//     required String hint,
//     required FocusNode focusNode,
//     bool isRequired = false,
//     VoidCallback? onAddPressed,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.only(left: 4, bottom: 5),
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
//           const SizedBox(height: 4),
//           Row(
//             children: [
//               Expanded(
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: TextFormField(
//                     controller: controller,
//                     focusNode: focusNode,
//                     keyboardType: TextInputType.phone,
//                     inputFormatters: [
//                       LengthLimitingTextInputFormatter(10),
//                       FilteringTextInputFormatter.digitsOnly,
//                     ],
//                     onChanged: (value) {
//                       setState(() {
//                         if (controller == _whatsappController &&
//                             value.isNotEmpty) {
//                           lastSelectedWhatsAppNumber =
//                               null; // Manual entry takes precedence
//                         }
//                       });
//                     },
//                     style: const TextStyle(
//                         fontSize: 15,
//                         fontWeight: FontWeight.w400,
//                         fontFamily: 'Google Poppins'),
//                     decoration: InputDecoration(
//                       hoverColor: Colors.white,
//                       hintText: hint,
//                       hintStyle: TextStyle(
//                         fontSize: 13,
//                         color: Colors.grey[400],
//                         fontFamily: 'Google Poppins',
//                       ),
//                       suffixIcon: controller.text.isNotEmpty
//                           ? IconButton(
//                               icon: const Icon(Icons.close),
//                               onPressed: () {
//                                 controller.clear();
//                                 setState(() {
//                                   lastSelectedWhatsAppNumber = null;
//                                 });
//                               },
//                             )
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
//               if (label !=
//                   'WhatsApp Number') // Hide add button for WhatsApp field
//                 const SizedBox(width: 10),
//               if (label !=
//                   'WhatsApp Number') // Hide add button for WhatsApp field
//                 Container(
//                   height: 48,
//                   width: 48,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     shape: BoxShape.circle,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.15),
//                         offset: const Offset(0, 3),
//                         blurRadius: 6,
//                       ),
//                     ],
//                   ),
//                   child: IconButton(
//                     icon: const Icon(
//                       Icons.add,
//                       color: Colors.black,
//                       size: 20,
//                     ),
//                     onPressed: onAddPressed,
//                   ),
//                 ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Expanded(
//           child: _buildFormField(
//             isRequired: true,
//             controller: _mobileController,
//             label: 'Primary Mobile Number',
//             hint: getMobileHintText(mobileNumbers.length),
//             focusNode: _mobileFocus,
//             onAddPressed: _addMobileNumber,
//           ),
//         ),
//
//         // Padding(
//         //   padding: const EdgeInsets.only(left: 8),
//         //   child: Column(
//         //     crossAxisAlignment: CrossAxisAlignment.start,
//         //     children: [
//         //       _buildFormField(
//         //         controller: _whatsappController,
//         //         label: 'WhatsApp Number',
//         //         hint: 'Enter WhatsApp number',
//         //         focusNode: _whatsappFocus,
//         //         onAddPressed: _addWhatsappNumber,
//         //       ),
//         //     ],
//         //   ),
//         // ),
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

class MobileNumberForm extends StatelessWidget {
  final Function(List<String>, Set<int>, [List<String>]) onNumbersChanged;
  final FocusNode? focusNode;

  MobileNumberForm({super.key, required this.onNumbersChanged, this.focusNode});

  // final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _whatsappController = TextEditingController();
  final FocusNode _mobileFocus = FocusNode();
  final FocusNode _whatsappFocus = FocusNode();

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

  String getMobileLabelText(int count) {
    switch (count) {
      case 0:
        return 'Primary Mobile Number';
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
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildFormField(context,
                controller: provider.mobileController,
                label: context.watch<CustomerCareWebMainProvider>().isLandline
                    ? 'Landline Number'
                    : (!provider.mobilenumer1 && provider.mobileNumbers.isNotEmpty
                        ? 'Primary Mobile Number'
                        : getMobileLabelText(provider.mobileNumbers.length)),
                hint: context.watch<CustomerCareWebMainProvider>().isLandline
                    ? 'Enter landline number'
                    : (!provider.mobilenumer1 && provider.mobileNumbers.isNotEmpty
                        ? 'Enter mobile number'
                        : getMobileHintText(provider.mobileNumbers.length)),
                focusNode: focusNode ?? _mobileFocus,
                isRequired: provider.mobileNumbers.isEmpty,
                prefixIcon: InkWell(
                  onTap: () async {
                    final code = await const FlCountryCodePicker()
                        .showPicker(context: context);
                    if (code != null) {
                      provider.setInputCountryCode(code);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      border: Border(
                        right: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        provider.inputCountryCode.flagImage,
                        const SizedBox(width: 6),
                        Text(
                          provider.inputCountryCode.dialCode,
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                        const Icon(Icons.arrow_drop_down,
                            color: Colors.grey, size: 20),
                      ],
                    ),
                  ),
                ), onAddPressed: () {
              String number = provider.mobileController.text.trim();
              provider.addMobileNumber(number);
              provider.mobileController.clear();
              _updateCallback(context);
            }, onChanged: (value) {
              if (provider.mobileController.text.isNotEmpty &&
                  provider.mobileController.text.length <=
                      provider.getMaxLength(provider.inputCountryCode)) {
                context
                    .read<CustomerCareWebMainProvider>()
                    .mobileNumberController
                    .text = provider.mobileController.text;
              }
            }),
            const SizedBox(height: 16),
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
    Widget? prefixIcon,
    VoidCallback? onAddPressed,
    Function(String)? onChanged,
  }) {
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
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(
                        context.watch<CustomerCareWebMainProvider>().isLandline
                            ? 8
                            : context.read<MobileNumberProvider>().getMaxLength(
                                context.read<MobileNumberProvider>().inputCountryCode)),
                    TextInputFormatter.withFunction(
                      (oldValue, newValue) {
                        // Allow clearing the field
                        if (newValue.text.isEmpty) {
                          return newValue;
                        }

                        // Don't allow 0 as the first digit
                        if (newValue.text.startsWith('0')) {
                          return oldValue;
                        }

                        return newValue;
                      },
                    ),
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
                    prefixIcon: prefixIcon,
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
        if (label == "Primary Mobile Number" || label == "Landline Number")
          Consumer2<CustomerCareWebMainProvider, MobileNumberProvider>(
            builder: (context, log, provider, _) {
              return Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        value: log.isLandline ? false : provider.isPrimaryWhatsapp,
                        onChanged: log.isLandline
                            ? null
                            : (bool? checked) {
                                if (checked == true) {
                                  log.whatsAppNumberController.text = controller.text;
                                  provider.selectPrimaryAsWhatsapp(controller.text);
                                  provider.setSingleWhatsappNo(controller.text);
                                } else {
                                  provider.unselectPrimaryAsWhatsapp();
                                }
                              },
                        activeColor: const Color(0xFF3F9DD1),
                      ),
                      Text(
                        "Same as Whatsapp Number",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: log.isLandline ? Colors.grey : Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        value: log.isLandline,
                        onChanged: (bool? checked) {
                          final isLandline = checked ?? false;
                          log.toggleLandline(isLandline);
                          if (isLandline) {
                            if (controller.text.length > 8) {
                              controller.text = controller.text.substring(0, 8);
                            }
                            if (provider.isPrimaryWhatsapp) {
                              provider.unselectPrimaryAsWhatsapp();
                              log.whatsAppNumberController.clear();
                            }
                          }
                        },
                        activeColor: const Color(0xFF3F9DD1),
                      ),
                      const Text(
                        "Landline Number",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
      ],
    );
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
            (currentIndex == 0 && context.watch<CustomerCareWebMainProvider>().isLandline)
                ? 'Landline Number'
                : lable,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF545454),
            ),
          ),
          const SizedBox(
            height: 3,
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextFormField(
                    controller: index == '0'
                        ? provider.mobile1Controller
                        : index == '1'
                            ? provider.mobile2Controller
                            : index == '2'
                                ? provider.mobile3Controller
                                : provider.mobile4Controller,
                    keyboardType: TextInputType.phone,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(
                          (currentIndex == 0 && context.watch<CustomerCareWebMainProvider>().isLandline)
                              ? 8
                              : provider.getMaxLength(provider.getCountryCodeFromNumber(number))),
                      TextInputFormatter.withFunction(
                        (oldValue, newValue) {
                          // Allow clearing the field
                          if (newValue.text.isEmpty) {
                            return newValue;
                          }

                          // Don't allow 0 as the first digit
                          if (newValue.text.startsWith('0')) {
                            return oldValue;
                          }

                          return newValue;
                        },
                      ),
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
                      hintText: (currentIndex == 0 && context.watch<CustomerCareWebMainProvider>().isLandline)
                          ? 'Enter landline number'
                          : provider.formatToShow(number,
                              provider.getCountryCodeFromNumber(number).dialCode),
                      hintStyle: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[400],
                        fontFamily: 'Google Poppins',
                      ),
                      prefixIcon: InkWell(
                        onTap: () async {
                          final code = await const FlCountryCodePicker()
                              .showPicker(context: context);
                          if (code != null) {
                            provider.changeCountryCode(currentIndex, code);
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          margin: const EdgeInsets.only(right: 8),
                          decoration: BoxDecoration(
                            border: Border(
                              right: BorderSide(color: Colors.grey.shade300),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              provider
                                  .getCountryCodeFromNumber(number)
                                  .flagImage,
                              const SizedBox(width: 6),
                              Text(
                                provider
                                    .getCountryCodeFromNumber(number)
                                    .dialCode,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                              ),
                              const Icon(Icons.arrow_drop_down,
                                  color: Colors.grey, size: 20),
                            ],
                          ),
                        ),
                      ),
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
              if (currentIndex == provider.mobileNumbers.length - 1 &&
                  provider.mobileNumbers.length < 4 &&
                  !provider.showSecondaryInput) ...[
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
                    icon: const Icon(Icons.add, color: Colors.black, size: 20),
                    onPressed: () {
                      provider.setShowSecondaryInput(true);
                    },
                  ),
                ),
              ],
            ],
          ),
          if (currentIndex == 0)
            Consumer<CustomerCareWebMainProvider>(
              builder: (context, log, _) {
                return Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Checkbox(
                          value: log.isLandline ? false : provider.isPrimaryWhatsapp,
                          onChanged: log.isLandline
                              ? null
                              : (bool? checked) {
                                  if (checked == true) {
                                    log.whatsAppNumberController.text = number;
                                    provider.selectPrimaryAsWhatsapp(number);
                                    provider.setSingleWhatsappNo(number);
                                  } else {
                                    provider.unselectPrimaryAsWhatsapp();
                                  }
                                },
                          activeColor: const Color(0xFF3F9DD1),
                        ),
                        Text(
                          "Same as Whatsapp Number",
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                            color: log.isLandline ? Colors.grey : Colors.black,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 8),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Checkbox(
                          value: log.isLandline,
                          onChanged: (bool? checked) {
                            final isLandline = checked ?? false;
                            log.toggleLandline(isLandline);
                            if (isLandline) {
                              final currentText = provider.mobile1Controller.text;
                              if (currentText.length > 8) {
                                provider.mobile1Controller.text = currentText.substring(0, 8);
                                provider.changeMobileNumber('0', provider.mobile1Controller.text);
                              }
                              if (provider.isPrimaryWhatsapp) {
                                provider.unselectPrimaryAsWhatsapp();
                                log.whatsAppNumberController.clear();
                              }
                            }
                          },
                          activeColor: const Color(0xFF3F9DD1),
                        ),
                        const Text(
                          "Landline Number",
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
        ],
      );
    });
  }
}

Map<String, dynamic> validateForm({
  required List<String> mobileNumbers,
  required List<String> whatsappNumbers,
  required CustomerCareWebMainProvider log,
}) {
  final Map<String, dynamic> validationResult = {
    'isValid': true,
    'errors': <String, String>{},
  };

  final RegExp digitOnly = RegExp(r'^\+?\d+$');

  List<String> activeMobileNumbers = List.from(mobileNumbers);
  if (activeMobileNumbers.isEmpty &&
      log.mobileNumberController.text.trim().isNotEmpty) {
    activeMobileNumbers = [log.mobileNumberController.text.trim()];
  }

  List<String> activeWhatsappNumbers = List.from(whatsappNumbers);
  if (activeWhatsappNumbers.isEmpty &&
      log.whatsAppNumberController.text.trim().isNotEmpty) {
    activeWhatsappNumbers = [log.whatsAppNumberController.text.trim()];
  } else if (activeWhatsappNumbers.isEmpty &&
      log.isSameAsMobile &&
      activeMobileNumbers.isNotEmpty) {
    activeWhatsappNumbers = [activeMobileNumbers[0]];
  }

  // Validate Mobile Numbers
  if (activeMobileNumbers.isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['mobileNumber'] = log.isLandline
        ? 'Landline number is required'
        : 'At least one mobile number is required';
  } else {
    for (int i = 0; i < activeMobileNumbers.length; i++) {
      String number = activeMobileNumbers[i];
      if (!digitOnly.hasMatch(number)) {
        validationResult['isValid'] = false;
        validationResult['errors']['mobileNumber'] =
            'Mobile number should contain only digits';
        break;
      }
      if (i == 0 && log.isLandline) {
        String localNumber = number;
        if (number.startsWith('+971')) {
          localNumber = number.substring(4);
        } else if (number.startsWith('971')) {
          localNumber = number.substring(3);
        } else if (number.startsWith('+')) {
          localNumber = number.replaceAll(RegExp(r'^\+\d{1,4}'), '');
        }
        if (localNumber.length != 8) {
          validationResult['isValid'] = false;
          validationResult['errors']['mobileNumber'] =
              'Landline phone number must be 8 digits';
          break;
        }
      }
    }
  }

  if (activeWhatsappNumbers.isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['whatsappNumber'] =
        'Exactly one WhatsApp number is required';
  } else {
    String number = activeWhatsappNumbers[0];

    final String digitsOnlyNumber = number.replaceAll(RegExp(r'\D'), '');
    if (digitsOnlyNumber.length > 15) {
      validationResult['isValid'] = false;
      validationResult['errors']['whatsappNumber'] =
          'WhatsApp number cannot exceed 15 digits';
    }
  }

  return validationResult;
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
                          day,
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
        ),
      );
    },
  );
}
