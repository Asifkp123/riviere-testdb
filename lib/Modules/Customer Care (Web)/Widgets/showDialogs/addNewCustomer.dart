import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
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
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/my_functions.dart';
import '../../../../GoogleMapLocation/locationPickerWeb.dart';
import '../../../../Widgets/locationTextfield_Widget.dart';
import 'package:riviere/utils/form_clipboard_helper.dart';
import '../../../../Models/newProductModel.dart';
import '../../../../Models/productModel.dart';
import 'package:riviere/Models/callBackModel.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../Sales Executive/models/buildingModel.dart';
import '../../../Store Operator/modals/staffDetails.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../Controllers/mapProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/modalClass/jobRoles.dart';
import '../../modalClass/modals.dart';
import '../../views/ExistingCustomer_Details.dart';
import '../../views/widgets/customerFormData.dart';
import '../AssignCheckBoxForCustomer.dart';
import '../appbarWidget/navigation_row_widget.dart';
import '../product_accessory_count_list_widget.dart';
import '../save_draft_button.dart';

class AddNewCustomerScreen extends StatefulWidget {
  const AddNewCustomerScreen({super.key});

  @override
  State<AddNewCustomerScreen> createState() => _AddNewCustomerScreenState();
}

class _AddNewCustomerScreenState extends State<AddNewCustomerScreen> {
  static const String _clipboardPayloadType = 'riviere_add_new_customer_form';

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
  bool _isLandline = false;
  bool _isSameAsMobile = false;
  String? _customerVatType;
  DateTime? _followUpDate;
  // int _bottleCount = 11;
  String _selectedRegion = '';
  bool _isInHandProductsExpanded = false;
  bool _hasUserEdited = false;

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

  // Effective Date controller & focus node
  final TextEditingController _effectiveDateController =
      TextEditingController();
  final FocusNode _effectiveDateFocusNode = FocusNode();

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
  }

  Future<void> loadInitialData() async {
    print('🚀 [loadInitialData] START - Initial data loading begun');

    final carePro = context.read<CustomerCareWebMainProvider>();
    final mobPro = context.read<MobileNumberProvider>();
    final salesPro = context.read<SalesExecutiveProvider>();

    // Clear all providers, selections, and form fields immediately before fetching remote data
    carePro.changeTab(0);
    carePro.cleardata();
    carePro.clearStaffAssignment();
    carePro.toggleLandline(false);
    _isLandline = false;
    carePro.clearCustomerSearchData();
    carePro.jobrollSelectionFalse();
    mobPro.clearAll();
    mobPro.setIsPrimaryWhatsapp(false);
    salesPro.clearAllSelections();
    context.read<ActivityLogsProvider>().clearSelectedCustomer();
    _clearFormFields();
    print('🧹 Providers and form fields cleared synchronously');

    print('📍 [Step 1] Fetching regions...');
    await carePro.getRegionsForAddNewCustomer();

    if (carePro.regionList.isEmpty) {
      print('❌ [Step 1] Region list is EMPTY - Returning early!');
      return;
    }

    print(
        '📍 [Step 2] Fetching bottle price calculation, job roles & suppliers in parallel...');
    await Future.wait([
      carePro.fetchBottlePriceCalculation("0"),
      carePro.fetchJobRolesForNewConnection(),
      carePro.getSuppliers(),
    ]);
    print('✅ [Step 2] Bottle price, job roles & suppliers loaded');

    carePro.changeTab(0);
    carePro.jobrollSelectionFalse();

    print('🎉 [loadInitialData] COMPLETE - All data loaded successfully');
  }

  Future<void> _showDraftDropdownMenu(BuildContext buttonContext) async {
    final carePro =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    if (carePro.isAddCustomerDraftLoading) return;

    final RenderBox? button = buttonContext.findRenderObject() as RenderBox?;
    final RenderBox? overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox?;
    if (button == null || overlay == null) return;

    final Offset topLeft = button.localToGlobal(Offset.zero, ancestor: overlay);
    final RelativeRect position = RelativeRect.fromRect(
      Rect.fromLTWH(
        topLeft.dx,
        topLeft.dy + button.size.height + 4,
        button.size.width,
        button.size.height,
      ),
      Offset.zero & overlay.size,
    );

    final currentPage =
        carePro.selectedIndex == 1 ? 'EXISTING_CUSTOMER' : 'NEW_CUSTOMER';
    final drafts = await carePro.fetchAddCustomerDraftsList(
      shouldAbort: () => !mounted,
      page: currentPage,
    );
    if (!mounted) return;

    if (drafts.isEmpty) {
      await showMenu<void>(
        context: context,
        position: position,
        color: whiteFFFF,
        items: const [
          PopupMenuItem<void>(
            enabled: false,
            child: Text('No saved draft'),
          ),
        ],
      );
      return;
    }

    final selectedData = await showMenu<Map<String, dynamic>>(
      context: context,
      position: position,
      color: whiteFFFF,
      items: drafts.map((data) {
        final customerName = (data['customerName']?.toString().trim() ?? '');
        final tabLabel = (data['selectedTabIndex'] == 1)
            ? 'Existing Customer'
            : 'New Customer';
        final routeVal = (data['route']?.toString().trim() ?? '');
        final regionVal = (data['regionName']?.toString().trim() ?? '');
        final rawUpdatedAt = data['updatedAt'];
        DateTime? updatedDate;
        if (rawUpdatedAt is Timestamp) {
          updatedDate = rawUpdatedAt.toDate();
        } else if (rawUpdatedAt is DateTime) {
          updatedDate = rawUpdatedAt;
        } else if (rawUpdatedAt is String) {
          updatedDate = DateTime.tryParse(rawUpdatedAt);
        }
        final updatedAtText = updatedDate != null
            ? DateFormat('dd/MM/yyyy hh:mm a').format(updatedDate)
            : '';
        final subtitleParts = [
          tabLabel,
          if (regionVal.isNotEmpty) regionVal,
          if (routeVal.isNotEmpty) 'Route: $routeVal',
          if (updatedAtText.isNotEmpty) updatedAtText,
        ];
        final draftDocId = data['_draftDocId']?.toString();
        return PopupMenuItem<Map<String, dynamic>>(
          value: data,
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      customerName.isNotEmpty ? customerName : 'Saved Draft',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: black1111,
                      ),
                    ),
                    Text(
                      subtitleParts.join(' • '),
                      style: const TextStyle(
                        fontSize: 10,
                        color: grey5454,
                      ),
                    ),
                  ],
                ),
              ),
              if (draftDocId != null && draftDocId.isNotEmpty) ...[
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(
                    Icons.delete_outline,
                    color: Colors.red,
                    size: 18,
                  ),
                  tooltip: 'Delete draft',
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 28,
                    minHeight: 28,
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                    _deleteDraft(draftDocId);
                  },
                ),
              ],
            ],
          ),
        );
      }).toList(),
    );

    if (selectedData == null || !mounted) return;

    await carePro.applyAddCustomerDraft(selectedData, context);
    if (!mounted) return;

    final regionVal = (selectedData['regionName']?.toString().trim() ?? '');
    final restoredRegion = regionVal.isNotEmpty ? regionVal : carePro.regionName;
    final restoredEffectiveDate =
        selectedData['effectiveDate']?.toString() ?? '';

    setState(() {
      if (restoredRegion.isNotEmpty) {
        _selectedRegion = restoredRegion;
      }
      if (restoredEffectiveDate.isNotEmpty) {
        _effectiveDateController.text = restoredEffectiveDate;
      }
    });
  }

  Future<void> _deleteDraft(String? draftDocId) async {
    final docId = (draftDocId ?? '').trim();
    if (docId.isEmpty) return;

    final carePro =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final currentPage =
        carePro.selectedIndex == 1 ? 'EXISTING_CUSTOMER' : 'NEW_CUSTOMER';

    final deleted = await carePro.deleteAddCustomerDraft(
      page: currentPage,
      draftDocId: docId,
    );
    if (!mounted) return;

    if (deleted) {
      _clearAllFieldsAfterDraftDelete(carePro);
      final screenWidth = MediaQuery.of(context).size.width;
      final leftMargin = (screenWidth - 320).clamp(16.0, double.infinity);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Draft deleted'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.only(left: leftMargin, right: 20, bottom: 20),
          duration: const Duration(seconds: 2),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to delete draft'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  void _clearAllFieldsAfterDraftDelete(CustomerCareWebMainProvider carePro) {
    carePro.cleardata();
    carePro.clearStaffAssignment();
    carePro.clearCustomerSearchData();
    carePro.jobrollSelectionFalse();
    carePro.clearAllDeliveryDays();
    _clearFormFields();
    Provider.of<SalesExecutiveProvider>(context, listen: false)
        .clearAllSelections();
    final mobPro = Provider.of<MobileNumberProvider>(context, listen: false);
    mobPro.clearAll();
    mobPro.setIsPrimaryWhatsapp(false);
    Provider.of<ActivityLogsProvider>(context, listen: false)
        .clearSelectedCustomer();
    _hasUserEdited = false;
  }

  Future<void> _saveDraft() async {
    _hasUserEdited = true;
    final carePro =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    if (carePro.isSavingAddCustomerDraft) return;

    try {
      final currentPage =
          carePro.selectedIndex == 1 ? 'EXISTING_CUSTOMER' : 'NEW_CUSTOMER';
      final error = await carePro.saveAddCustomerDraft(
        context,
        selectedRegion: _selectedRegion,
        effectiveDateText: _effectiveDateController.text,
        page: currentPage,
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

  void _clearAndClose() {
    try {
      final carePro =
          Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      carePro.cleardata();
      carePro.clearCustomerSearchData();
      Provider.of<MobileNumberProvider>(context, listen: false).clearAll();
      Provider.of<ActivityLogsProvider>(context, listen: false)
          .clearSelectedCustomer();
    } catch (e) {
      debugPrint('Error clearing add customer state: $e');
    }
    Navigator.pop(context);
  }

  bool isAltPressed = false;
  bool isCtrlPressed = false;
  @override
  void dispose() {
    try {
      Provider.of<CustomerCareWebMainProvider>(context, listen: false)
          .clearCustomerSearchData();
      Provider.of<ActivityLogsProvider>(context, listen: false)
          .clearSelectedCustomer();
    } catch (_) {}
    _effectiveDateController.dispose();
    _effectiveDateFocusNode.dispose();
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
          const Row(
            children: [
              Text(
                "Select Region",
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
          const SizedBox(height: 5),
          SizedBox(
            height: 36,
            child:
                Consumer2<CustomerCareWebMainProvider, SalesExecutiveProvider>(
              builder: (context, rValue, salesProvider, child) {
                if (rValue.regionName.isNotEmpty &&
                    (rValue.currentStockRegion == null ||
                        rValue.currentStockRegion!.toLowerCase() !=
                            rValue.regionName.toLowerCase())) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    rValue.listenToStoreInventoryStock(
                      region: rValue.regionName,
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
                        rValue.toggleRegion(region.regionName, region.regionId);
                        rValue.listenToStoreInventoryStock(
                          region: region.regionName,
                          regionId: region.regionId,
                        );
                        _customerFormData.locationController.clear();
                        _customerFormData.buildingNameController.clear();
                        _customerFormData.buildingNumberController.clear();
                        _customerFormData.buildingLocationController.clear();

                        // Start fetching routes immediately
                        final routesFuture = rValue.getRoutesByRegionCCForRoute(
                            context, region.regionName);

                        await rValue.getAllProducts(region.regionName, "");
                        setState(() {
                          _selectedRegion = region.regionName; // ✅ ADD THIS
                        });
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

                        // Await the routes fetch to complete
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
                            Flexible(
                              child: Text(
                                region.regionName,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: GoogleFonts.poppins(
                                  color: isSelected
                                      ? Colors.white
                                      : const Color(0xFF545454),
                                  fontWeight: FontWeight.w400,
                                  fontSize: 13,
                                ),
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
    List<TextInputFormatter>? inputFormatters,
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
            inputFormatters: inputFormatters ??
                (isNumeric
                    ? [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(maxLength ?? 15),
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
                      ]
                    : (maxLength != null
                        ? [LengthLimitingTextInputFormatter(maxLength)]
                        : null)),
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
    _effectiveDateController.clear();
    if (mounted) {
      setState(() {
        _sameAsWhatsapp = false;
        _doNotDisturb = false;
        // _bottleCount = 11;
        _selectedRegion = '';
        _orderDate = DateTime.now();
        _paymentType = 1;
        _assignedType = 1;
        _isVeryUrgentOrder = false;
        _isBachelor = false;
        _isExistingCustomer = false;
        _isPetBottleCustomer = false;
        _isLandline = false;
        context.read<CustomerCareWebMainProvider>().toggleLandline(false);
        _isSameAsMobile = false;
        _customerVatType = null;
        _followUpDate = null;
        _isInHandProductsExpanded = false;
      });
    }
  }

  void _switchTab(int index, CustomerCareWebMainProvider tabProvider) {
    tabProvider.changeTab(index);
    tabProvider.cleardata();
    tabProvider.clearCustomerSearchData();
    _clearFormFields();
    Provider.of<SalesExecutiveProvider>(context, listen: false)
        .clearAllSelections();
    final mobPro = Provider.of<MobileNumberProvider>(context, listen: false);
    mobPro.clearAll();
    mobPro.setIsPrimaryWhatsapp(false);
    Provider.of<ActivityLogsProvider>(context, listen: false)
        .clearSelectedCustomer();
    setState(() {
      _isInHandProductsExpanded = false;
    });
  }

  /// copy form fields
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
    JobRolls? selectedRole;
    for (final role in log.jobRollsList) {
      if (role.isJobRollSelected) {
        selectedRole = role;
        break;
      }
    }

    return FormClipboardHelper.copyFields(
      context: context,
      formType: _clipboardPayloadType,
      readFields: () => {
        'selectedTabIndex': log.selectedIndex.toString(),
        'selectedActionIndex': log.selectedActionIndex.toString(),
        'regionId': log.regionId,
        'regionName': regionName,
        'customerType': log.selectedCustomerType,
        'customerMessage': log.customerMsgController.text,
        'customerName': log.customerNameController.text,
        'routeId': log.routeID,
        'route': log.routeController.text,
        'location': log.locationController.text,
        'buildingName': log.buildingNameController.text,
        'buildingNumber': log.buildingNumberController.text,
        'buildingId': log.buildingId,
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
        'effectiveDate': _effectiveDateController.text,
        'remarks': log.remarkController.text,
        'mobileNumberText': primaryMobile,
        'whatsAppNumberText': whatsappText,
        'contactDetails': jsonEncode({
          'mobileNumbers': mobPro.mobileNumbers,
          'mobileNumberText': primaryMobile,
          'whatsAppIndexes': mobPro.selectedWhatsAppIndexes.toList(),
          'whatsAppNumberText': whatsappText,
          'isPrimaryWhatsapp': mobPro.isPrimaryWhatsapp,
          'isSameAsMobile': _isSameAsMobile,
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
        'deliveryDays': jsonEncode(log.selectedDeliveryDays),
        'serviceDayText': log.customerDeliveryDayNameController.text,
        'isDoNotDisturb': log.isDoNotDisturb,
        'isUrgent': log.isUrgent.toString(),
        'isBachelor': log.isBachelor.toString(),
        'isExistingCustomer': log.isExistingCustomer.toString(),
        'isPetBottleCustomer': log.isPetBottleCustomer.toString(),
        'isCreditCustomer': log.isCreditCustomer.toString(),
        'customerVatType': log.customerVatType.toString(),
        'selectedPaymentMethod': log.selectedPaymentMethod,
        'selectedPaymentMode': log.selectedPaymentMode ?? '',
        'selectedPaymentTerm': log.selectedPaymentTerm ?? '',
        'selectedDeliveryDate':
            log.selectedDeliveryDate?.toIso8601String() ?? '',
        'enquiryFollowUpDate': log.enquiryFollowUpDate?.toIso8601String() ?? '',
        'deliveryDate': log.selectedDate?.toIso8601String() ?? '',
        'assignTo': jsonEncode({
          'selectedJobRoleId': selectedRole?.jobRollID ?? '',
          'selectedJobRoleName': selectedRole?.jobRollName ?? '',
          'selectedAgents': log.selectedAgents.map((a) => a.toJson()).toList(),
          'selectedExecutive':
              log.selectedExecutive.map((a) => a.toJson()).toList(),
          'selectedPhoneOrderRouteId':
              selectedRole == null ? '' : (log.selectedPhoneOrderRouteId ?? ''),
          'selectedPhoneOrderRegionId':
              selectedRole == null ? '' : (log.selectedPhoneOrderRegionId ?? ''),
          'selectedPhoneOrderRegionName': selectedRole == null
              ? ''
              : (log.selectedPhoneOrderRegionName ?? ''),
        }),
      },
    );
  }

  // paste form fields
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
        'selectedTabIndex': (v) {
          final idx = int.tryParse(v);
          if (idx != null) {
            log.changeTab(idx);
          }
        },
        'selectedActionIndex': (v) {
          final idx = int.tryParse(v);
          if (idx != null) {
            log.setSelectedActionIndex(idx);
          }
        },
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
          log.updateProductPricesForRegion(regionVal);
          log.addDefaultFiveGallonBottle(regionVal);
          log.fetchSuppliers(regionVal);
          salesPro.fetchPetBottlesAndAccessories(regionVal);
        },
        'customerType': (v) => log.updateCustomerType(v),
        'customerMessage': (v) {
          log.customerMsgController.text = v;
          log.messageController.text = v;
        },
        'customerName': (v) => log.customerNameController.text = v,
        'routeId': (v) => pastedRouteId = v.trim(),
        'route': (v) {
          log.routeController.text = v;
          log.setRoute(v, pastedRouteId.isNotEmpty ? pastedRouteId : log.routeID);
        },
        'location': (v) {
          log.locationController.text = v;
          if (log.regionName.isNotEmpty) {
            log.getBuildingsByRegion(log.regionName, v);
          }
        },
        'buildingName': (v) => log.buildingNameController.text = v,
        'buildingNumber': (v) => log.buildingNumberController.text = v,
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
        'effectiveDate': (v) => _effectiveDateController.text = v,
        'remarks': (v) => log.remarkController.text = v,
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
              final landline = decoded['isLandline'] as bool;
              log.toggleLandline(landline);
              if (mounted) {
                setState(() => _isLandline = landline);
              }
            }
            if (decoded['isSameAsMobile'] is bool) {
              final sameAsMobile = decoded['isSameAsMobile'] as bool;
              log.isSameAsMobile = sameAsMobile;
              if (mounted) {
                setState(() => _isSameAsMobile = sameAsMobile);
              }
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
        'isDoNotDisturb': (v) {
          log.toggleDND(v);
          if (mounted) {
            setState(() => _doNotDisturb = v.toLowerCase() == 'yes');
          }
        },
        'isUrgent': (v) {
          final val = v == 'true';
          log.toggleUrgency(val);
          if (mounted) setState(() => _isVeryUrgentOrder = val);
        },
        'isBachelor': (v) {
          final val = v == 'true';
          log.toggleBachelor(val);
          if (mounted) setState(() => _isBachelor = val);
        },
        'isExistingCustomer': (v) {
          final val = v == 'true';
          log.toggleExistingCustomer(val);
          if (mounted) setState(() => _isExistingCustomer = val);
        },
        'isPetBottleCustomer': (v) {
          final val = v == 'true';
          log.togglePetBottleCustomer(val);
          if (mounted) setState(() => _isPetBottleCustomer = val);
        },
        'isCreditCustomer': (v) => log.toggleCreditCustomer(v == 'true'),
        'customerVatType': (v) {
          log.setCustomerVatType(v);
          if (mounted) setState(() => _customerVatType = v);
        },
        'selectedPaymentMethod': (v) => log.toggleSetPayment(v),
        'selectedPaymentMode': (v) => log.setPaymentMode(v),
        'selectedPaymentTerm': (v) => log.setPaymentTerm(v),
        'selectedDeliveryDate': (v) {
          final parsed = DateTime.tryParse(v);
          if (parsed != null) log.setDeliveryDate(parsed);
        },
        'enquiryFollowUpDate': (v) {
          final parsed = DateTime.tryParse(v);
          if (parsed != null) {
            log.enquiryFollowUpDate = parsed;
            if (mounted) setState(() => _followUpDate = parsed);
          }
        },
        'deliveryDate': (v) {
          final parsed = DateTime.tryParse(v);
          if (parsed != null) log.updateDate(parsed);
        },
        'assignTo': (v) {
          try {
            final decoded = jsonDecode(v);
            if (decoded is! Map) return;
            final roleId =
                (decoded['selectedJobRoleId']?.toString() ?? '').trim();
            final roleName =
                (decoded['selectedJobRoleName']?.toString() ?? '').trim();
            if (roleId.isNotEmpty || roleName.isNotEmpty) {
              for (final role in log.jobRollsList) {
                role.isJobRollSelected =
                    (roleId.isNotEmpty && role.jobRollID == roleId) ||
                        (roleName.isNotEmpty &&
                            role.jobRollName.toLowerCase() ==
                                roleName.toLowerCase());
              }
            }
            final rawAgents = decoded['selectedAgents'];
            if (rawAgents is List) {
              log.selectedAgents = rawAgents
                  .whereType<Map>()
                  .map((m) =>
                      Callbackmodel.fromJson(Map<String, dynamic>.from(m)))
                  .toList();
            }
            final rawExecutive = decoded['selectedExecutive'];
            if (rawExecutive is List) {
              log.selectedExecutive = rawExecutive
                  .whereType<Map>()
                  .map((m) =>
                      Callbackmodel.fromJson(Map<String, dynamic>.from(m)))
                  .toList();
            }
            final routeId =
                (decoded['selectedPhoneOrderRouteId']?.toString() ?? '').trim();
            if (routeId.isNotEmpty) {
              log.selectedPhoneOrderRouteId = routeId;
            }
            final regionId =
                (decoded['selectedPhoneOrderRegionId']?.toString() ?? '')
                    .trim();
            if (regionId.isNotEmpty) {
              log.selectedPhoneOrderRegionId = regionId;
            }
            final regionName =
                (decoded['selectedPhoneOrderRegionName']?.toString() ?? '')
                    .trim();
            if (regionName.isNotEmpty) {
              log.selectedPhoneOrderRegionName = regionName;
            }
            log.notifyListeners();
          } catch (_) {}
        },
      },
    );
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
            _pasteFormFields(context.read<CustomerCareWebMainProvider>());
          },
          const SingleActivator(
            LogicalKeyboardKey.keyV,
            meta: true,
            shift: true,
          ): () {
            _pasteFormFields(context.read<CustomerCareWebMainProvider>());
          },
        },
        child: Scaffold(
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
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
                            const Text(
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
                            const Spacer(),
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
                        const SizedBox(height: 8),
                        SizedBox(
                            width: width * 0.5, child: SelectableActionRow()),
                        const SizedBox(height: 8),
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
                                    onTap: () => _switchTab(0, tabProvider),
                                  ),
                                  const SizedBox(width: 16),
                                  _buildTabItem(
                                    //  context,
                                    text: 'Existing Customer',
                                    index: 1,
                                    isSelected: tabProvider.selectedIndex == 1,
                                    onTap: () => _switchTab(1, tabProvider),
                                  ),
                                  const Spacer(),
                                  Builder(
                                    builder: (btnContext) {
                                      return InkWell(
                                        onTap: tabProvider
                                                .isAddCustomerDraftLoading
                                            ? null
                                            : () => _showDraftDropdownMenu(
                                                btnContext),
                                        borderRadius: BorderRadius.circular(8),
                                        child: Container(
                                          height: 28,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                              color: blue3F9D.withValues(
                                                  alpha: 0.4),
                                            ),
                                          ),
                                          child: Center(
                                            child: tabProvider
                                                    .isAddCustomerDraftLoading
                                                ? const SizedBox(
                                                    width: 14,
                                                    height: 14,
                                                    child:
                                                        CircularProgressIndicator(
                                                      strokeWidth: 2,
                                                      color: blue3F9D,
                                                    ),
                                                  )
                                                : Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Text_Widget(
                                                        text: 'Drafts',
                                                        fontSize: font10,
                                                        fontweight: wt600,
                                                        color: blue3F9D,
                                                      ),
                                                      const SizedBox(width: 2),
                                                      const Icon(
                                                        Icons.arrow_drop_down,
                                                        color: blue3F9D,
                                                        size: 16,
                                                      ),
                                                    ],
                                                  ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  const SizedBox(width: 10),
                                  SaveDraftButton(
                                    onTap: _saveDraft,
                                    isLoading:
                                        tabProvider.isSavingAddCustomerDraft,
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

                        // Row-wise structured form fields grid
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Row 1: Customer Details (Customer Name, Phone input, WhatsApp number)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      buildFormField(
                                        controller: log.customerNameController,
                                        label: isCorporate
                                            ? "Company Name"
                                            : "Customer Name",
                                        hint: isCorporate
                                            ? "Enter company name"
                                            : "Enter customer name",
                                        focusNode: isCorporate
                                            ? _customerFormData.companyNameFocus
                                            : _customerFormData
                                                .customerNameFocus,
                                        nextFocus: isCorporate
                                            ? _customerFormData
                                                .authorityNameFocus
                                            : _customerFormData
                                                .mobileNumberFocus,
                                        isRequired: true,
                                        keyboardType: TextInputType.text,
                                      ),
                                      Row(
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Checkbox(
                                                value: _isBachelor,
                                                onChanged: (value) {
                                                  setState(() {
                                                    _isBachelor =
                                                        value ?? false;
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
                                          const SizedBox(width: 16),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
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
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Consumer<MobileNumberProvider>(
                                    builder: (context, value, child) {
                                      if (value.mobileNumbers.isEmpty) {
                                        return MobileNumberForm(
                                          focusNode: _customerFormData
                                              .mobileNumberFocus,
                                          onNumbersChanged: (List<String>
                                                  mobileNumbers,
                                              Set<int> whatsappIndexes,
                                              [List<String> manualWhatsappNumbers =
                                                  const []]) {
                                            print(
                                                "📲 Mobile numbers changed: $mobileNumbers, whatsapp: $whatsappIndexes");
                                            final mainLog = Provider.of<
                                                    CustomerCareWebMainProvider>(
                                                context,
                                                listen: false);
                                            mainLog.updateMobileNumbers(
                                              mobileNumbers,
                                              whatsappIndexes,
                                              manualWhatsappNumbers,
                                            );
                                          },
                                        );
                                      } else {
                                        final isCorporate =
                                            log.selectedCustomerType ==
                                                    "Corporate Customer" ||
                                                log.selectedCustomerType ==
                                                    "Corporate" ||
                                                log.selectedCustomerType ==
                                                    "CORPORATE";
                                        return mobileNumber(
                                          number: value.mobileNumbers[0],
                                          lable: log.isLandline
                                              ? "Landline Number"
                                              : (isCorporate
                                                  ? "Company Primary Number"
                                                  : "Primary Mobile Number"),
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
                                      return buildFormField(
                                        isNumeric: true,
                                        maxLength: value.getMaxLength(
                                            value.whatsappCountryCode),
                                        controller:
                                            log.whatsAppNumberController,
                                        label: 'WhatsApp Number',
                                        hint: 'Enter WhatsApp number',
                                        focusNode: _customerFormData
                                            .whatsappNumberFocus,
                                        isRequired: true,
                                        onChanged: (number) =>
                                            value.setManualWhatsApp(number),
                                        prefixIcon: InkWell(
                                          onTap: () async {
                                            final code =
                                                await const FlCountryCodePicker()
                                                    .showPicker(
                                                        context: context);
                                            if (code != null) {
                                              value
                                                  .setWhatsappCountryCode(code);
                                              int maxLen =
                                                  value.getMaxLength(code);
                                              if (log.whatsAppNumberController
                                                      .text.length >
                                                  maxLen) {
                                                log.whatsAppNumberController
                                                        .text =
                                                    log.whatsAppNumberController
                                                        .text
                                                        .substring(0, maxLen);
                                              }
                                              if (log.whatsAppNumberController
                                                  .text.isNotEmpty) {
                                                value.setManualWhatsApp(log
                                                    .whatsAppNumberController
                                                    .text
                                                    .trim());
                                              }
                                            }
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8),
                                            margin:
                                                const EdgeInsets.only(right: 8),
                                            decoration: BoxDecoration(
                                              border: Border(
                                                right: BorderSide(
                                                    color:
                                                        Colors.grey.shade300),
                                              ),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                value.whatsappCountryCode
                                                    .flagImage,
                                                const SizedBox(width: 6),
                                                Text(
                                                  value.whatsappCountryCode
                                                      .dialCode,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 14,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                                const Icon(
                                                    Icons.arrow_drop_down,
                                                    color: Colors.grey,
                                                    size: 20),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),

                            // Row 1.5: Dynamic Mobile Numbers (added 1, 2, 3)
                            Consumer<MobileNumberProvider>(
                              builder: (context, value, child) {
                                final int visibleCount =
                                    (value.mobileNumbers.length - 1) +
                                        (value.showSecondaryInput ? 1 : 0);
                                if (visibleCount == 0) {
                                  return const SizedBox.shrink();
                                }

                                List<Widget> rowChildren = [];

                                // 1. Show existing secondary mobile numbers (index 1 and 2)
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

                                // 2. Show the input form for the next number if showSecondaryInput is true
                                if (value.mobileNumbers.length < 4 &&
                                    value.showSecondaryInput) {
                                  rowChildren.add(
                                    Expanded(
                                      child: MobileNumberForm(
                                        focusNode:
                                            _customerFormData.mobileNumberFocus,
                                        onNumbersChanged: (List<String>
                                                mobileNumbers,
                                            Set<int> whatsappIndexes,
                                            [List<String> manualWhatsappNumbers =
                                                const []]) {
                                          print(
                                              "📲 Mobile numbers changed: $mobileNumbers, whatsapp: $whatsappIndexes");
                                          final mainLog = Provider.of<
                                                  CustomerCareWebMainProvider>(
                                              context,
                                              listen: false);
                                          mainLog.updateMobileNumbers(
                                            mobileNumbers,
                                            whatsappIndexes,
                                            manualWhatsappNumbers,
                                          );
                                        },
                                      ),
                                    ),
                                  );
                                }

                                // 3. Pad the remaining columns with SizedBox to align with the 3-column layout
                                while (rowChildren.length < 3) {
                                  rowChildren
                                      .add(const Expanded(child: SizedBox()));
                                }

                                // Build the row with spacing between items
                                List<Widget> spacedChildren = [];
                                for (int i = 0; i < rowChildren.length; i++) {
                                  spacedChildren.add(rowChildren[i]);
                                  if (i < rowChildren.length - 1) {
                                    spacedChildren
                                        .add(const SizedBox(width: 16));
                                  }
                                }

                                return Column(
                                  children: [
                                    const SizedBox(height: 16),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: spacedChildren,
                                    ),
                                  ],
                                );
                              },
                            ),

                            const SizedBox(height: 16),

                            // Row 2: Customer Type, Route, Location
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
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
                                            options: databaseProvider
                                                .customerTypeNames,
                                            value: databaseProvider
                                                    .customerTypeNames
                                                    .contains(databaseProvider
                                                        .selectedCustomerType)
                                                ? databaseProvider
                                                    .selectedCustomerType
                                                : null,
                                            onSelected: (String? selected) {
                                              if (selected != null) {
                                                if (selected !=
                                                    "Corporate Customer") {
                                                  log.toggleCreditCustomer(
                                                      false);
                                                }
                                                databaseProvider
                                                    .updateCustomerType(
                                                        selected);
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                                  nextFocusNode:
                                                      _customerFormData
                                                          .locationFocus,
                                                  options: routeValue
                                                      .availableRoutes,
                                                  controller: routeValue
                                                      .routeController,
                                                  focusNode: _customerFormData
                                                      .routeFocus,
                                                  onOptionSelected: (RouteModel
                                                      selection) async {
                                                    routeValue.locationController.clear();
                                                    routeValue.updateSelectedLocations('');
                                                    routeValue.buildingNameController.clear();
                                                    routeValue.buildingNumberController.clear();
                                                    _customerFormData.locationController.clear();
                                                    _customerFormData.buildingNameController.clear();
                                                    _customerFormData.buildingNumberController.clear();
                                                    _customerFormData.buildingLocationController.clear();

                                                    routeValue.setRoute(
                                                        selection.routeNo,
                                                        selection.routeId);
                                                    routeValue
                                                        .setRouteSelection(
                                                            selection.routeNo);
                                                    await routeValue
                                                        .getLocationByRoutesCC(
                                                            context,
                                                            selection.routeNo);
                                                    await routeValue
                                                        .getBuldingNameByLocationCCForNew(
                                                      routeValue.regionName,
                                                      selection.routeNo,
                                                      "",
                                                      filterByRoute: true,
                                                    );
                                                    if (routeValue.buildingsList
                                                        .isNotEmpty) {
                                                      final b = routeValue
                                                          .buildingsList
                                                          .firstWhere(
                                                        (element) => element
                                                            .section.isNotEmpty,
                                                        orElse: () => routeValue
                                                            .buildingsList
                                                            .first,
                                                      );
                                                      if (b
                                                          .section.isNotEmpty) {
                                                        await routeValue
                                                            .fetchStaffByRouteAndSection(
                                                          selection.routeNo,
                                                          b.section,
                                                          region: routeValue
                                                              .regionName,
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                          final bool isRouteSelected = locValue
                                              .routeController
                                              .text
                                              .trim()
                                              .isNotEmpty;
                                          return KeyboardAutocompleteTextFieldNew(
                                            hint: isRouteSelected
                                                ? 'Select Location'
                                                : 'Select Route first',
                                            enabled: isRouteSelected,
                                            nextFocusNode: _customerFormData
                                                .buildingLocationFocus,
                                            options: isRouteSelected
                                                ? locValue.availableLoc
                                                : const [],
                                            controller:
                                                locValue.locationController,
                                            focusNode:
                                                _customerFormData.locationFocus,
                                            onTap: () {
                                              if (isRouteSelected) {
                                                _customerFormData.locationFocus
                                                    .requestFocus();
                                              }
                                            },
                                            onOptionSelected:
                                                (String selection) async {
                                              locValue.setLocationSelection(
                                                  selection);
                                              // Clear previous building selection when location changes
                                              locValue.buildingNameController.clear();
                                              locValue.buildingNumberController.clear();
                                              _customerFormData.buildingNameController.clear();
                                              _customerFormData.buildingNumberController.clear();

                                              final routeValue = Provider.of<
                                                      CustomerCareWebMainProvider>(
                                                  context,
                                                  listen: false);
                                              bool isRouteSelected = routeValue
                                                  .routeController
                                                  .text
                                                  .isNotEmpty;

                                              if (isRouteSelected) {
                                                try {
                                                  await locValue
                                                      .getBuldingNameByLocationCCForNew(
                                                          locValue.regionName,
                                                          locValue.routeNo,
                                                          selection,
                                                          filterByRoute: true);
                                                } catch (e) {}
                                              }

                                              if (!locValue.isCreditCustomer) {
                                                Future.delayed(
                                                    const Duration(
                                                        milliseconds: 100), () {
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
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            // Row 3: Building Name, Building Number, Building Location
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                          bool isLocationSelected = nValue
                                              .locationController
                                              .text
                                              .isNotEmpty;

                                          return KeyboardAutocompleteTextFieldNewForBuildingLocation(
                                            hint: nValue.buildingsList
                                                        .isEmpty &&
                                                    isLocationSelected
                                                ? 'Type Building Name (no buildings found)'
                                                : 'Select or type Building Name',
                                            nextFocusNode: _customerFormData
                                                .buildingNumberFocus,
                                            options: nValue.buildingsList,
                                            controller:
                                                nValue.buildingNameController,
                                            focusNode: _customerFormData
                                                .buildingNameFocus,
                                            enabled: true,
                                            onOptionSelected: (BuildingModel
                                                selection) async {
                                              nValue.setBuildingNAme(selection);
                                              nValue.setBuildingNameSelection(
                                                  selection.buildingName);
                                              nValue.setSectionNo(
                                                  selection.section);
                                              if (selection.section.isNotEmpty) {
                                                await nValue
                                                    .fetchStaffByRouteAndSection(
                                                  selection.buildingRoute
                                                          .isNotEmpty
                                                      ? selection.buildingRoute
                                                      : nValue.routeNo,
                                                  selection.section,
                                                  region: nValue.regionName,
                                                );
                                              }

                                              String buildingId = selection
                                                      .buildingId.isNotEmpty
                                                  ? selection.buildingId
                                                  : (nValue.buildingIdMap[
                                                          selection
                                                              .buildingName] ??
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
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                            nextFocusNode:
                                                _customerFormData.floorFocus,
                                            options: nValue.buildingsList,
                                            controller:
                                                nValue.buildingNumberController,
                                            focusNode: _customerFormData
                                                .buildingNumberFocus,
                                            enabled: true,
                                            onOptionSelected: (BuildingModel
                                                selection) async {
                                              nValue.setBuildingNAme(selection);
                                              nValue.setBuildingNumberSelection(
                                                  selection.buildingNumber);
                                              nValue.setSectionNo(
                                                  selection.section);
                                              if (selection.section.isNotEmpty) {
                                                await nValue
                                                    .fetchStaffByRouteAndSection(
                                                  selection.buildingRoute
                                                          .isNotEmpty
                                                      ? selection.buildingRoute
                                                      : nValue.routeNo,
                                                  selection.section,
                                                  region: nValue.regionName,
                                                );
                                              }

                                              String buildingId = selection
                                                      .buildingId.isNotEmpty
                                                  ? selection.buildingId
                                                  : (nValue.buildingIdMap[
                                                          selection
                                                              .buildingName] ??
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
                                       
                                        return buildFormField(
                                          controller:
                                              log.customerBuildingLocation,
                                          label: "Building Location",
                                          hint: "Enter Building Location",
                                          focusNode: _customerFormData
                                              .buildingLocationFocus,
                                          nextFocus: _customerFormData.floorFocus,
                                          readOnly: false,
                                          isRequired: false,
                                          prefixIcon: IconButton(
                                            icon: const Icon(
                                              Icons.location_on,
                                              color: Colors.red,
                                            ),
                                            onPressed: () async {
                                              final savedLat = double.tryParse(log.enquiryBuildingLocationLatitude ?? '');
                                              final savedLng = double.tryParse(log.enquiryBuildingLocationLongitude ?? '');

                                              if (mapPro.selectedLocation == null &&
                                                  savedLat != null &&
                                                  savedLng != null &&
                                                  savedLat != 0.0 &&
                                                  savedLng != 0.0) {
                                                mapPro.setLocationAndAddress(
                                                  LatLng(savedLat, savedLng),
                                                  log.customerBuildingLocation.text,
                                                );
                                              } else if (mapPro.selectedLocation == null) {
                                                await mapPro.clearMapControllers();
                                              }

                                              callNext(
                                                DetailedMapWebScreen(
                                                  onLocationPicked:
                                                      (LatLng location,
                                                          String address) {
                                                    log.enquiryBuildingLocationLatitude =
                                                        location.latitude.toString();
                                                    log.enquiryBuildingLocationLongitude =
                                                        location.longitude.toString();
                                                    log.customerBuildingLocation
                                                        .text = address;
                                                    mapPro.setLocationAndAddress(location, address);
                                                  },
                                                ),
                                                context,
                                              );
                                            },
                                          ),
                                        );
                                      

                                        // ============================================================================
                                        // NEW 2GIS & GOOGLE MAPS IMPLEMENTATION
                                        // Default selection: 2GIS.
                                        // ============================================================================
                                        /*
                                        final savedLat = double.tryParse(log.enquiryBuildingLocationLatitude ?? '');
                                        final savedLng = double.tryParse(log.enquiryBuildingLocationLongitude ?? '');

                                        return Column(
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
                                        );
                                        */
                                    },
                                  ),
                                ),
                              ],
                            ),

                            Consumer<CustomerCareWebMainProvider>(
                              builder: (context, p, _) {
                                final sec = p.sectionNo ?? '';
                                final route = p.routeNo.isNotEmpty ? p.routeNo : p.routeController.text.trim();
                                final staffFromMap = p.getStaffForRouteAndSection(route, sec);
                                final staff = staffFromMap.isNotEmpty
                                    ? staffFromMap
                                    : (p.salesmanName.isNotEmpty && p.salesmanName != '-'
                                        ? p.salesmanName
                                        : '');
                                if (sec.isEmpty || staff.isEmpty) {
                                  return const SizedBox.shrink();
                                }
                                return Container(
                                  margin: const EdgeInsets.only(top: 10),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF8ED0FF)
                                        .withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                        color: const Color(0xFF3F9DFF)
                                            .withOpacity(0.3)),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.person,
                                          size: 16, color: Color(0xFF3F9DFF)),
                                      const SizedBox(width: 8),
                                      Text(
                                        [
                                          if (sec.isNotEmpty) "Section: $sec",
                                          if (staff.isNotEmpty)
                                            "Staff Name: $staff",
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
                                          child: buildFormField(
                                            isRequired: true,
                                            controller: log.floorController,
                                            label: "Floor Number",
                                            hint: "Floor",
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
                                                label: "Room Number",
                                                hint: "Room",
                                                focusNode: _customerFormData
                                                    .roomNumberFocus,
                                                nextFocus: _customerFormData
                                                    .emailFocus,
                                              );
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: buildFormField(
                                      controller: log.emailController,
                                      label: "Email",
                                      hint: "Enter email",
                                      focusNode: _customerFormData.emailFocus,
                                      nextFocus:
                                          _customerFormData.streetNameFocus,
                                      keyboardType: TextInputType.emailAddress,
                                      isRequired: true,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: buildFormField(
                                      controller: log.streetNameController,
                                      label: "Street Name",
                                      hint: "Enter street name",
                                      focusNode:
                                          _customerFormData.streetNameFocus,
                                      nextFocus:
                                          _customerFormData.landmarkFocus,
                                      isRequired: false,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              // Row 5: Landmark, Service Day, In Hand Bottle
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: buildFormField(
                                      controller: log.landMarkController,
                                      label: "Landmark",
                                      hint: "Enter landmark",
                                      isRequired: false,
                                      focusNode:
                                          _customerFormData.landmarkFocus,
                                      nextFocus: _customerFormData
                                          .numberofDispenserFocus,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: buildDeliveryDayDropdown(
                                      context,
                                      _customerFormData.serviceDayController,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: buildFormField(
                                      controller: log.noOfDispenserController,
                                      label: log.selectedIndex == 1
                                          ? "In Hand Bottle"
                                          : "Required Bottle",
                                      hint: "Enter number of bottles",
                                      focusNode: _customerFormData
                                          .numberofDispenserFocus,
                                      nextFocus: _customerFormData
                                          .weeklyConsumptionFocus,
                                      keyboardType: TextInputType.number,
                                      isNumeric: true,
                                      isRequired: false,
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
                                                // activeThumbColor:
                                                //     const Color(0xFF3F9DD1),
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (log.selectedIndex == 0) ...[
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Consumer<
                                                CustomerCareWebMainProvider>(
                                              builder: (context, pro, child) {
                                                log.weeklyConsumptionController ??=
                                                    TextEditingController();
                                                return Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          bottom: 12),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                                left: 4,
                                                                bottom: 4),
                                                        child: Row(
                                                          children: [
                                                            Text(
                                                              'Previous Weekly Consumption',
                                                              style: TextStyle(
                                                                fontSize: 12,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                color: Color(
                                                                    0xFF545454),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.white,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(12),
                                                        ),
                                                        child: TextFormField(
                                                          controller: log
                                                              .weeklyConsumptionController,
                                                          focusNode:
                                                              _customerFormData
                                                                  .weeklyConsumptionFocus,
                                                          keyboardType:
                                                              TextInputType
                                                                  .number,
                                                          inputFormatters: [
                                                            FilteringTextInputFormatter
                                                                .digitsOnly
                                                          ],
                                                          enabled: true,
                                                          decoration:
                                                              InputDecoration(
                                                            hintText:
                                                                'Enter amount',
                                                            hintStyle:
                                                                TextStyle(
                                                              fontSize: 13,
                                                              color: Colors
                                                                  .grey[400],
                                                              fontFamily:
                                                                  'Google Poppins',
                                                            ),
                                                            contentPadding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        16,
                                                                    vertical:
                                                                        14),
                                                            border: InputBorder
                                                                .none,
                                                          ),
                                                          onChanged:
                                                              (String value) {
                                                            pro.fetchBottlePriceCalculation(
                                                                value);
                                                          },
                                                          validator: (value) {
                                                            if (value == null ||
                                                                value.isEmpty) {
                                                              return null;
                                                            }
                                                            int? bottleCount =
                                                                int.tryParse(
                                                                    value);
                                                            if (bottleCount !=
                                                                    null &&
                                                                bottleCount <=
                                                                    0) {
                                                              return 'Please enter a valid number greater than zero';
                                                            }
                                                            return null;
                                                          },
                                                          onFieldSubmitted:
                                                              (_) {
                                                            FocusScope.of(
                                                                    context)
                                                                .requestFocus(
                                                                    _customerFormData
                                                                        .previousPrizeFocus);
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
                                            child: Consumer<
                                                CustomerCareWebMainProvider>(
                                              builder: (context, pro, child) {
                                                log.previousAmountController ??=
                                                    TextEditingController();
                                                return Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          bottom: 12),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                                left: 4,
                                                                bottom: 4),
                                                        child: Row(
                                                          children: [
                                                            Text(
                                                              'Current Price',
                                                              style: TextStyle(
                                                                fontSize: 12,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                color: Color(
                                                                    0xFF545454),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.white,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(12),
                                                        ),
                                                        child: TextFormField(
                                                          controller: log
                                                              .previousAmountController,
                                                          focusNode:
                                                              _customerFormData
                                                                  .previousPrizeFocus,
                                                          keyboardType:
                                                              TextInputType
                                                                  .number,
                                                          inputFormatters: [
                                                            FilteringTextInputFormatter
                                                                .digitsOnly
                                                          ],
                                                          enabled: true,
                                                          decoration:
                                                              InputDecoration(
                                                            hintText:
                                                                'Enter amount',
                                                            hintStyle:
                                                                TextStyle(
                                                              fontSize: 13,
                                                              color: Colors
                                                                  .grey[400],
                                                              fontFamily:
                                                                  'Google Poppins',
                                                            ),
                                                            contentPadding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        16,
                                                                    vertical:
                                                                        14),
                                                            border: InputBorder
                                                                .none,
                                                          ),
                                                          onChanged:
                                                              (String value) {},
                                                          validator: (value) {
                                                            if (value == null ||
                                                                value.isEmpty) {
                                                              return null;
                                                            }
                                                            int? bottleCount =
                                                                int.tryParse(
                                                                    value);
                                                            if (bottleCount !=
                                                                    null &&
                                                                bottleCount <=
                                                                    0) {
                                                              return 'Please enter a valid number greater than zero';
                                                            }
                                                            return null;
                                                          },
                                                          onFieldSubmitted:
                                                              (_) {
                                                            _customerFormData
                                                                .remarkFocus
                                                                .requestFocus();
                                                          },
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
                                      child:
                                          Consumer<CustomerCareWebMainProvider>(
                                        builder: (context, log, child) {
                                          return buildFormField(
                                            controller:
                                                log.currentSupplierController,
                                            label: "Current Supplier",
                                            hint: "Select Current Supplier",
                                            focusNode: _customerFormData
                                                .currentSupplierFocus,
                                            isRequired: false,
                                            readOnly: true,
                                            onTap: () {
                                              showCurrentSupplierBottomSheetForCC(
                                                  context, log);
                                            },
                                          );
                                        },
                                      ),
                                    ),
                                  ] else ...[
                                    const SizedBox(width: 16),
                                    const Expanded(child: SizedBox()),
                                    const SizedBox(width: 16),
                                    const Expanded(child: SizedBox()),
                                  ],
                                ],
                              ),
                            ] else ...[
                              // Corporate Customer selected:
                              // Row 4: Floor/Room, Email, Authority Name
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: buildFormField(
                                            isRequired: true,
                                            controller: log.floorController,
                                            label: "Floor Number",
                                            hint: "Floor",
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
                                                label: "Room Number",
                                                hint: "Room",
                                                focusNode: _customerFormData
                                                    .roomNumberFocus,
                                                nextFocus: _customerFormData
                                                    .emailFocus,
                                              );
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: buildFormField(
                                      controller: log.emailController,
                                      label: "Email",
                                      hint: "Enter email",
                                      focusNode: _customerFormData.emailFocus,
                                      nextFocus:
                                          _customerFormData.authorityNameFocus,
                                      keyboardType: TextInputType.emailAddress,
                                      isRequired: true,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: buildFormField(
                                      controller: log.authorityNameController,
                                      label: "Authority Name",
                                      hint: "Enter authority name",
                                      focusNode:
                                          _customerFormData.authorityNameFocus,
                                      nextFocus: _customerFormData
                                          .authorityNumberFocus,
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
                                    child: buildFormField(
                                      controller: log.authorityNumberController,
                                      label: "Authority Number",
                                      hint: "Enter authority number",
                                      focusNode: _customerFormData
                                          .authorityNumberFocus,
                                      nextFocus:
                                          _customerFormData.designationFocus,
                                      isRequired: true,
                                      keyboardType: TextInputType.number,
                                      isNumeric: true,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: buildFormField(
                                      controller: log.designationController,
                                      label: "Designation",
                                      hint: "Enter designation",
                                      focusNode:
                                          _customerFormData.designationFocus,
                                      nextFocus: log.isCreditCustomer
                                          ? _customerFormData.creditLimitFocus
                                          : _customerFormData.streetNameFocus,
                                      isRequired: true,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: buildFormField(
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
                              // Row 6: Credit Customer Switch, Credit Limit (if Credit), Payment Mode (if Credit)
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 50,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text(
                                            "Credit Customer",
                                            style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500),
                                          ),
                                          Switch(
                                            value: log.isCreditCustomer,
                                            onChanged: (v) =>
                                                log.toggleCreditCustomer(v),
                                            // activeThumbColor:
                                            //     const Color(0xFF3F9DD1),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: log.isCreditCustomer
                                        ? buildFormField(
                                            controller:
                                                log.creditLimitController,
                                            label: "Credit Limit",
                                            hint: "Enter credit limit",
                                            focusNode: _customerFormData
                                                .creditLimitFocus,
                                            nextFocus: _customerFormData
                                                .streetNameFocus,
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
                                              if (v != null)
                                                log.setPaymentMode(v);
                                            },
                                            isRequired: true,
                                          )
                                        : const SizedBox(),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              // Row 7: Payment Term (if Credit)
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
                                    child: buildFormField(
                                      controller: log.streetNameController,
                                      label: "Street Name",
                                      hint: "Enter street name",
                                      focusNode:
                                          _customerFormData.streetNameFocus,
                                      nextFocus:
                                          _customerFormData.landmarkFocus,
                                      isRequired: false,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: buildFormField(
                                      controller: log.landMarkController,
                                      label: "Landmark",
                                      hint: "Enter landmark",
                                      isRequired: false,
                                      focusNode:
                                          _customerFormData.landmarkFocus,
                                      nextFocus: _customerFormData
                                          .numberofDispenserFocus,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: buildDeliveryDayDropdown(
                                      context,
                                      _customerFormData.serviceDayController,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              // Row 9: In Hand Bottle, DND, Consumption/Price
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: buildFormField(
                                      controller: log.noOfDispenserController,
                                      label: log.selectedIndex == 1
                                          ? "In Hand Bottle"
                                          : "Required Bottle",
                                      hint: "Enter number of bottles",
                                      focusNode: _customerFormData
                                          .numberofDispenserFocus,
                                      nextFocus: _customerFormData
                                          .weeklyConsumptionFocus,
                                      keyboardType: TextInputType.number,
                                      isNumeric: true,
                                      isRequired: false,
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
                                                // activeThumbColor:
                                                //     const Color(0xFF3F9DD1),
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  if (log.selectedIndex == 0) ...[
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Consumer<
                                                CustomerCareWebMainProvider>(
                                              builder: (context, pro, child) {
                                                log.weeklyConsumptionController ??=
                                                    TextEditingController();
                                                return Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          bottom: 12),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                                left: 4,
                                                                bottom: 4),
                                                        child: Row(
                                                          children: [
                                                            Text(
                                                              'Previous Weekly Consumption',
                                                              style: TextStyle(
                                                                fontSize: 12,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                color: Color(
                                                                    0xFF545454),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.white,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(12),
                                                        ),
                                                        child: TextFormField(
                                                          controller: log
                                                              .weeklyConsumptionController,
                                                          focusNode:
                                                              _customerFormData
                                                                  .weeklyConsumptionFocus,
                                                          keyboardType:
                                                              TextInputType
                                                                  .number,
                                                          inputFormatters: [
                                                            FilteringTextInputFormatter
                                                                .digitsOnly
                                                          ],
                                                          enabled: true,
                                                          decoration:
                                                              InputDecoration(
                                                            hintText:
                                                                'Enter amount',
                                                            hintStyle:
                                                                TextStyle(
                                                              fontSize: 13,
                                                              color: Colors
                                                                  .grey[400],
                                                              fontFamily:
                                                                  'Google Poppins',
                                                            ),
                                                            contentPadding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        16,
                                                                    vertical:
                                                                        14),
                                                            border: InputBorder
                                                                .none,
                                                          ),
                                                          onChanged:
                                                              (String value) {
                                                            pro.fetchBottlePriceCalculation(
                                                                value);
                                                          },
                                                          validator: (value) {
                                                            if (value == null ||
                                                                value.isEmpty) {
                                                              return null;
                                                            }
                                                            int? bottleCount =
                                                                int.tryParse(
                                                                    value);
                                                            if (bottleCount !=
                                                                    null &&
                                                                bottleCount <=
                                                                    0) {
                                                              return 'Please enter a valid number greater than zero';
                                                            }
                                                            return null;
                                                          },
                                                          onFieldSubmitted:
                                                              (_) {
                                                            FocusScope.of(
                                                                    context)
                                                                .requestFocus(
                                                                    _customerFormData
                                                                        .previousPrizeFocus);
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
                                            child: Consumer<
                                                CustomerCareWebMainProvider>(
                                              builder: (context, pro, child) {
                                                log.previousAmountController ??=
                                                    TextEditingController();
                                                return Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          bottom: 12),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                                left: 4,
                                                                bottom: 4),
                                                        child: Row(
                                                          children: [
                                                            Text(
                                                              'Current Price',
                                                              style: TextStyle(
                                                                fontSize: 12,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                color: Color(
                                                                    0xFF545454),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.white,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(12),
                                                        ),
                                                        child: TextFormField(
                                                          controller: log
                                                              .previousAmountController,
                                                          focusNode:
                                                              _customerFormData
                                                                  .previousPrizeFocus,
                                                          keyboardType:
                                                              TextInputType
                                                                  .number,
                                                          inputFormatters: [
                                                            FilteringTextInputFormatter
                                                                .digitsOnly
                                                          ],
                                                          enabled: true,
                                                          decoration:
                                                              InputDecoration(
                                                            hintText:
                                                                'Enter amount',
                                                            hintStyle:
                                                                TextStyle(
                                                              fontSize: 13,
                                                              color: Colors
                                                                  .grey[400],
                                                              fontFamily:
                                                                  'Google Poppins',
                                                            ),
                                                            contentPadding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        16,
                                                                    vertical:
                                                                        14),
                                                            border: InputBorder
                                                                .none,
                                                          ),
                                                          onChanged:
                                                              (String value) {},
                                                          validator: (value) {
                                                            if (value == null ||
                                                                value.isEmpty) {
                                                              return null;
                                                            }
                                                            int? bottleCount =
                                                                int.tryParse(
                                                                    value);
                                                            if (bottleCount !=
                                                                    null &&
                                                                bottleCount <=
                                                                    0) {
                                                              return 'Please enter a valid number greater than zero';
                                                            }
                                                            return null;
                                                          },
                                                          onFieldSubmitted:
                                                              (_) {
                                                            _customerFormData
                                                                .remarkFocus
                                                                .requestFocus();
                                                          },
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
                                  ] else ...[
                                    const Expanded(child: SizedBox()),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 16),
                              // Row 10: Current Supplier
                              if (log.selectedIndex == 0) ...[
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child:
                                          Consumer<CustomerCareWebMainProvider>(
                                        builder: (context, log, child) {
                                          return buildFormField(
                                            controller:
                                                log.currentSupplierController,
                                            label: "Current Supplier",
                                            hint: "Select Current Supplier",
                                            focusNode: _customerFormData
                                                .currentSupplierFocus,
                                            isRequired: false,
                                            readOnly: true,
                                            onTap: () {
                                              showCurrentSupplierBottomSheetForCC(
                                                  context, log);
                                            },
                                          );
                                        },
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
                            ],
                            const SizedBox(height: 16),

                            Consumer2<CustomerCareWebMainProvider,
                                    SalesExecutiveProvider>(
                                builder:
                                    (context32, tabProvider, salesPro, child) {
                              if (tabProvider.selectedIndex == 1) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        setState(() {
                                          _isInHandProductsExpanded =
                                              !_isInHandProductsExpanded;
                                        });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16, vertical: 12),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          border: Border.all(
                                              color: Colors.grey.shade300),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black
                                                  .withOpacity(0.02),
                                              blurRadius: 4,
                                              offset: const Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            const Text(
                                              "In Hand Products",
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                color: Color(0xFF545454),
                                              ),
                                            ),
                                            Icon(
                                              _isInHandProductsExpanded
                                                  ? Icons.keyboard_arrow_up
                                                  : Icons.keyboard_arrow_down,
                                              color: Colors.grey.shade600,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    if (_isInHandProductsExpanded) ...[
                                      const SizedBox(height: 16),
                                      accessoryProductListWidget(
                                          salesPro.existingAccessoriesList,
                                          _customerFormData),
                                    ],
                                    const SizedBox(height: 15),
                                  ],
                                );
                              } else {
                                return const SizedBox();
                              }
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

                            // Effective Date & Remarks Row
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Consumer<CustomerCareWebMainProvider>(
                                    builder: (context, log, child) {
                                      if (_effectiveDateController
                                          .text.isEmpty) {
                                        _effectiveDateController.text =
                                            DateFormat('dd-MM-yyyy').format(
                                                log.selectedDeliveryDate);
                                      }
                                      return buildFormField(
                                        controller: _effectiveDateController,
                                        label: "Effective Date",
                                        hint: "Select Effective Date",
                                        focusNode: _effectiveDateFocusNode,
                                        isRequired: true,
                                        readOnly: true,
                                        onTap: () async {
                                          final DateTime? pickedDate =
                                              await showDatePicker(
                                            context: context,
                                            initialDate:
                                                log.selectedDeliveryDate,
                                            firstDate: DateTime(2000),
                                            lastDate: DateTime(2100),
                                          );
                                          if (pickedDate != null) {
                                            log.setDeliveryDate(pickedDate);
                                            _effectiveDateController.text =
                                                DateFormat('dd-MM-yyyy')
                                                    .format(pickedDate);
                                          }
                                        },
                                        suffix: const Icon(
                                          Icons.calendar_month,
                                          color: Color(0xFF3F9DD1),
                                          size: 18,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: buildFormField(
                                      controller: log.remarkController,
                                      label: "Remarks",
                                      hint: "Enter any additional notes",
                                      focusNode: _customerFormData.remarkFocus,
                                      nextFocus: null,
                                      isRequired: false),
                                ),
                                const SizedBox(width: 16),
                                const Expanded(child: SizedBox()),
                              ],
                            ),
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

                            // Product section (always visible)
                            Consumer<CustomerCareWebMainProvider>(
                              builder: (context65, value, child) {
                                // No region selected yet — show placeholder
                                if (value.regionName.isEmpty) {
                                  return Container(
                                    margin: const EdgeInsets.symmetric(
                                        vertical: 12),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 40, horizontal: 24),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                          color: const Color(0xFFE0E0E0),
                                          width: 1),
                                    ),
                                    child: Center(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.location_city_outlined,
                                            size: 48,
                                            color: Colors.grey[400],
                                          ),
                                          const SizedBox(height: 12),
                                          Text(
                                            'Please select a region',
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.grey[500],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }

                                // Region selected but products still loading
                                if (value.isLoadingProducts) {
                                  return Container(
                                    margin: const EdgeInsets.symmetric(
                                        vertical: 12),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 48),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: const Center(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          CircularProgressIndicator(
                                            color: Color(0xFF3F9DD1),
                                            strokeWidth: 3,
                                          ),
                                          SizedBox(height: 16),
                                          Text(
                                            'Loading products...',
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: Color(0xFF888888),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }

                                // Products loaded — show full section
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    value.selectedProductsForCC.isNotEmpty
                                        ? Wrap(
                                            spacing: 8,
                                            runSpacing: 8,
                                            children: List.generate(
                                                value.selectedProductsForCC
                                                    .length, (index) {
                                              final product = value
                                                  .selectedProductsForCC[index];

                                              if (product.productName ==
                                                  "Empty Five Gallon Bottle")
                                                return const SizedBox();

                                              return Container(
                                                width: 500,
                                                constraints:
                                                    const BoxConstraints(
                                                        minHeight: 120),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 4,
                                                        horizontal: 4),
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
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
                                                          Flexible(
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              children: [
                                                                Text_Widget(
                                                                  text: product
                                                                      .productName,
                                                                  fontSize: font12,
                                                                  fontweight: wt600,
                                                                  color: blue51C2,
                                                                ),
                                                                if (value.isProductOutOfStock(
                                                                    product.productID,
                                                                    product.productName)) ...[
                                                                  const SizedBox(height: 2),
                                                                  Text_Widget(
                                                                    text: "Out of Stock",
                                                                    fontSize: 10,
                                                                    fontweight: wt600,
                                                                    color: Colors.red,
                                                                  ),
                                                                ],
                                                              ],
                                                            ),
                                                          ),
                                                          Row(
                                                            children: [
                                                              Text_Widget(
                                                                text: product
                                                                    .price,
                                                                fontSize:
                                                                    font12,
                                                                fontweight:
                                                                    wt600,
                                                                color: blue51C2,
                                                              ),
                                                              const SizedBox(
                                                                  width: 8),
                                                              InkWell(
                                                                onTap: () {
                                                                  value.removeProduct(
                                                                      index);
                                                                },
                                                                child:
                                                                    const Icon(
                                                                  Icons.close,
                                                                  color: Colors
                                                                      .red,
                                                                  size: 18,
                                                                ),
                                                              ),
                                                            ],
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
                                                                          BorderRadius.circular(
                                                                              8),
                                                                      borderSide:
                                                                          const BorderSide(
                                                                              color: Colors.black12),
                                                                    ),
                                                                    enabledBorder:
                                                                        OutlineInputBorder(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8),
                                                                      borderSide:
                                                                          const BorderSide(
                                                                              color: Colors.black26),
                                                                    ),
                                                                    focusedBorder:
                                                                        OutlineInputBorder(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8),
                                                                      borderSide:
                                                                          const BorderSide(
                                                                              color: blue3F9D),
                                                                    ),
                                                                  ),
                                                                  inputFormatters: [
                                                                    FilteringTextInputFormatter
                                                                        .allow(RegExp(
                                                                            r'^\d*\.?\d{0,2}')),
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
                                        : const SizedBox(),
                                    sizedBoxHT10,
                                    Container(
                                      width: width,
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(15),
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
                                                "Five Gallon Bottle",
                                                log.fiveGallonListNew,
                                                width,
                                                height,
                                                context),
                                            const SizedBox(height: 24),
                                            _buildCategory(
                                                log.regionName,
                                                "Accessories",
                                                log.accessoriesListNew,
                                                width * 0.1,
                                                height,
                                                context),
                                            const SizedBox(height: 24),
                                            _buildCategory(
                                                log.regionName,
                                                "Pet Bottles",
                                                log.petBottlesListNew,
                                                width * 2,
                                                height,
                                                context),
                                            const SizedBox(height: 24),
                                            _buildCategory(
                                                log.regionName,
                                                "Others",
                                                log.othersListNew,
                                                width,
                                                height,
                                                context),
                                            const SizedBox(height: 24),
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
                                    const SizedBox(height: 32),
                                  ],
                                );
                              },
                            ),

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

                                return _buildAssignmentSection(provider);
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
                                    const SizedBox(width: 15),
                                    Expanded(
                                      flex: 2,
                                      child: log.addNewCustomerForCCloader
                                          ? const Center(
                                              child: CircularProgressIndicator(
                                                color: Colors.blue,
                                              ),
                                            )
                                          : PrimaryButton_Widget(
                                              text: log.selectedCustomerType ==
                                                      "Watchman"
                                                  ? "Request and Submit"
                                                  : 'Submit',
                                              onPressed: () async {
                                                final log = Provider.of<
                                                    CustomerCareWebMainProvider>(
                                                  context,
                                                  listen: false,
                                                );
                                                if (log
                                                    .addNewCustomerForCCloader)
                                                  return;

                                                try {
                                                  log.setAddNewCustomerForCCloader(
                                                      true);

                                                  final salesPro = Provider.of<
                                                      SalesExecutiveProvider>(
                                                    context,
                                                    listen: false,
                                                  );
                                                  final mobPro = Provider.of<
                                                      MobileNumberProvider>(
                                                    context,
                                                    listen: false,
                                                  );
                                                  final String typedNumber =
                                                      mobPro
                                                          .mobileController.text
                                                          .trim();

                                                  if (typedNumber.isNotEmpty &&
                                                      !mobPro.mobileNumbers
                                                          .contains(
                                                              typedNumber)) {
                                                    mobPro.addMobileNumber(
                                                        typedNumber);
                                                    mobPro.mobileController
                                                        .clear();
                                                    if (mobPro
                                                        .isPrimaryWhatsapp) {
                                                      mobPro
                                                          .setSingleWhatsappNo(
                                                              typedNumber);
                                                      log.whatsAppNumberController
                                                          .text = typedNumber;
                                                    } else {
                                                      print(
                                                          "📲 isPrimaryWhatsapp = false → Skipping WhatsApp set");
                                                    }
                                                  } else {
                                                    print(
                                                        "⚠️ typedNumber is empty OR already exists → Skipping add");
                                                  }
                                                  await log.updateMobileNumbers(
                                                    mobPro.mobileNumbers,
                                                    mobPro
                                                        .selectedWhatsAppIndexes,
                                                    [
                                                      mobPro.manualWhatsappNumber ??
                                                          ''
                                                    ],
                                                  );
                                                  final Map<String, dynamic>
                                                      validationResult =
                                                      validateForm(
                                                    selectedRegion:
                                                        _selectedRegion,
                                                    customerType: log
                                                        .selectedCustomerType,
                                                    customerName: log
                                                        .customerNameController
                                                        .text,
                                                    mobileNumbers: log
                                                        .customerMobileNumbers,
                                                    whatsappNumbers:
                                                        log.whatsappNumbers,
                                                    route: log
                                                        .routeController.text,
                                                    location: log
                                                        .locationController
                                                        .text,
                                                    buildingName: log
                                                        .buildingNameController
                                                        .text,
                                                    buildingNumber: log
                                                        .buildingNumberController
                                                        .text,
                                                    floor: log
                                                        .floorController.text,
                                                    previousWeeklyConception: log
                                                        .weeklyConsumptionController
                                                        .text,
                                                    previousAmount: log
                                                        .previousAmountController
                                                        .text,
                                                    room:
                                                        log.roomController.text,
                                                    assignTo: log.jobRollsList,
                                                    // serviceDays:
                                                    //     log.selectedDeliveryDays,
                                                    log: log,
                                                  );
                                                  if (validationResult[
                                                          'isValid'] ==
                                                      true) {
                                                    if (log.selectedIndex ==
                                                        1) {
                                                      await log
                                                          .addNewCustomerForCC(
                                                        context,
                                                        "",
                                                        "Existing Customer",
                                                        salesPro
                                                            .existingAccessoriesList,
                                                      );
                                                    } else {
                                                      await log
                                                          .addNewCustomerForCC(
                                                        context,
                                                        "",
                                                        "New Customer",
                                                        [],
                                                      );
                                                    }
                                                  } else {
                                                    log.setAddNewCustomerForCCloader(
                                                        false);
                                                    final Map<String, dynamic>
                                                        errors =
                                                        validationResult[
                                                            'errors'];
                                                    errors.forEach(
                                                        (String field,
                                                            dynamic error) {
                                                      showToast(
                                                          error.toString());
                                                    });
                                                  }
                                                } catch (e) {
                                                  log.setAddNewCustomerForCCloader(
                                                      false);
                                                  print(
                                                      "Error during submission: $e");
                                                }
                                              },
                                            ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        )
                      ]);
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
    final bool isCorporate = log.selectedCustomerType == "Corporate Customer" ||
        log.selectedCustomerType == "Corporate" ||
        log.selectedCustomerType == "CORPORATE";

    if (_customerFormData.customerTypeFocusNode.hasFocus) {
      _customerFormData.customerNameFocus.requestFocus();
    } else if (_customerFormData.customerNameFocus.hasFocus) {
      _customerFormData.mobileNumberFocus.requestFocus();
    } else if (_customerFormData.mobileNumberFocus.hasFocus) {
      _customerFormData.whatsappNumberFocus.requestFocus();
    } else if (_customerFormData.whatsappNumberFocus.hasFocus) {
      _customerFormData.routeFocus.requestFocus();
    } else if (_customerFormData.routeFocus.hasFocus) {
      _customerFormData.locationFocus.requestFocus();
    } else if (_customerFormData.locationFocus.hasFocus) {
      _customerFormData.buildingNameFocus.requestFocus();
    } else if (_customerFormData.buildingNameFocus.hasFocus) {
      _customerFormData.buildingNumberFocus.requestFocus();
    } else if (_customerFormData.buildingNumberFocus.hasFocus) {
      _customerFormData.buildingLocationFocus.requestFocus();
    } else if (_customerFormData.buildingLocationFocus.hasFocus) {
      _customerFormData.floorFocus.requestFocus();
    } else if (_customerFormData.floorFocus.hasFocus) {
      _customerFormData.roomNumberFocus.requestFocus();
    } else if (_customerFormData.roomNumberFocus.hasFocus) {
      _customerFormData.emailFocus.requestFocus();
    } else if (_customerFormData.emailFocus.hasFocus) {
      if (isCorporate) {
        _customerFormData.authorityNameFocus.requestFocus();
      } else {
        _customerFormData.streetNameFocus.requestFocus();
      }
    } else if (_customerFormData.authorityNameFocus.hasFocus) {
      _customerFormData.authorityNumberFocus.requestFocus();
    } else if (_customerFormData.authorityNumberFocus.hasFocus) {
      _customerFormData.designationFocus.requestFocus();
    } else if (_customerFormData.designationFocus.hasFocus) {
      if (log.isCreditCustomer) {
        _customerFormData.creditLimitFocus.requestFocus();
      } else {
        _customerFormData.streetNameFocus.requestFocus();
      }
    } else if (_customerFormData.creditLimitFocus.hasFocus) {
      _customerFormData.streetNameFocus.requestFocus();
    } else if (_customerFormData.streetNameFocus.hasFocus) {
      _customerFormData.landmarkFocus.requestFocus();
    } else if (_customerFormData.landmarkFocus.hasFocus) {
      _customerFormData.numberofDispenserFocus.requestFocus();
    } else if (_customerFormData.numberofDispenserFocus.hasFocus) {
      _customerFormData.weeklyConsumptionFocus.requestFocus();
    } else if (_customerFormData.weeklyConsumptionFocus.hasFocus) {
      _customerFormData.previousPrizeFocus.requestFocus();
    } else if (_customerFormData.previousPrizeFocus.hasFocus) {
      log.selectedIndex == 0
          ? _customerFormData.remarkFocus.requestFocus()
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
    }
  }

  void _focusPreviousField() {
    CustomerCareWebMainProvider log =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final bool isCorporate = log.selectedCustomerType == "Corporate Customer" ||
        log.selectedCustomerType == "Corporate" ||
        log.selectedCustomerType == "CORPORATE";

    if (_customerFormData.remarkFocus.hasFocus) {
      if (log.selectedIndex == 0) {
        _customerFormData.previousPrizeFocus.requestFocus();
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
      _customerFormData.previousPrizeFocus.requestFocus();
    } else if (_customerFormData.previousPrizeFocus.hasFocus) {
      _customerFormData.weeklyConsumptionFocus.requestFocus();
    } else if (_customerFormData.weeklyConsumptionFocus.hasFocus) {
      _customerFormData.numberofDispenserFocus.requestFocus();
    } else if (_customerFormData.numberofDispenserFocus.hasFocus) {
      _customerFormData.landmarkFocus.requestFocus();
    } else if (_customerFormData.landmarkFocus.hasFocus) {
      _customerFormData.streetNameFocus.requestFocus();
    } else if (_customerFormData.streetNameFocus.hasFocus) {
      if (isCorporate) {
        if (log.isCreditCustomer) {
          _customerFormData.creditLimitFocus.requestFocus();
        } else {
          _customerFormData.designationFocus.requestFocus();
        }
      } else {
        _customerFormData.emailFocus.requestFocus();
      }
    } else if (_customerFormData.creditLimitFocus.hasFocus) {
      _customerFormData.designationFocus.requestFocus();
    } else if (_customerFormData.designationFocus.hasFocus) {
      _customerFormData.authorityNumberFocus.requestFocus();
    } else if (_customerFormData.authorityNumberFocus.hasFocus) {
      _customerFormData.authorityNameFocus.requestFocus();
    } else if (_customerFormData.authorityNameFocus.hasFocus) {
      _customerFormData.emailFocus.requestFocus();
    } else if (_customerFormData.emailFocus.hasFocus) {
      _customerFormData.roomNumberFocus.requestFocus();
    } else if (_customerFormData.roomNumberFocus.hasFocus) {
      _customerFormData.floorFocus.requestFocus();
    } else if (_customerFormData.floorFocus.hasFocus) {
      _customerFormData.buildingLocationFocus.requestFocus();
    } else if (_customerFormData.buildingLocationFocus.hasFocus) {
      _customerFormData.buildingNumberFocus.requestFocus();
    } else if (_customerFormData.buildingNumberFocus.hasFocus) {
      _customerFormData.buildingNameFocus.requestFocus();
    } else if (_customerFormData.buildingNameFocus.hasFocus) {
      _customerFormData.locationFocus.requestFocus();
    } else if (_customerFormData.locationFocus.hasFocus) {
      _customerFormData.routeFocus.requestFocus();
    } else if (_customerFormData.routeFocus.hasFocus) {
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
    final log = Provider.of<CustomerCareWebMainProvider>(context);
    final int currentIndex = int.tryParse(index) ?? -1;
    // bool? selectedValue;
    return Consumer<MobileNumberProvider>(builder: (context, provider, _) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            (currentIndex == 0 && log.isLandline) ? 'Landline Number' : lable,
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
                            : index == '2'
                                ? provider.mobile3Controller
                                : provider.mobile4Controller,
                    keyboardType: TextInputType.phone,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter((currentIndex == 0 && log.isLandline)
                          ? 8
                          : provider.getMaxLength(
                              provider.getCountryCodeFromNumber(number))),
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
                      return null;
                    },
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Google Poppins'),
                    decoration: InputDecoration(
                      hoverColor: Colors.white,
                      hintText: (currentIndex == 0 && log.isLandline)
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
            Wrap(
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
                    ),
                    Text(
                      "Same as Whatsapp Number",
                      style: TextStyle(
                        fontSize: 12,
                        color: log.isLandline ? Colors.grey : null,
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
                        final isLand = checked ?? false;
                        log.toggleLandline(isLand);
                        if (isLand) {
                          if (provider.mobile1Controller.text.length > 8) {
                            provider.mobile1Controller.text = provider
                                .mobile1Controller.text
                                .substring(0, 8);
                            provider.changeMobileNumber(
                                '0', provider.mobile1Controller.text);
                          }
                          if (provider.isPrimaryWhatsapp) {
                            provider.unselectPrimaryAsWhatsapp();
                            log.whatsAppNumberController.clear();
                          }
                        }
                      },
                    ),
                    const Text(
                      "Landline Number",
                      style: TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ],
            )
        ],
      );
    });
  }
}

class MobileNumberForm extends StatelessWidget {
  final Function(List<String>, Set<int>, [List<String>]) onNumbersChanged;
  final FocusNode? focusNode;

  MobileNumberForm({super.key, required this.onNumbersChanged, this.focusNode});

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
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildFormField(context,
                controller: provider.mobileController,
                // dynamic label/hint based on corporate selection
                label: (() {
                  final log = context.watch<CustomerCareWebMainProvider>();
                  if (log.isLandline) return 'Landline Number';

                  final isCorporate = log.selectedCustomerType ==
                          "Corporate Customer" ||
                      log.selectedCustomerType == "Corporate" ||
                      log.selectedCustomerType == "CORPORATE";

                  return !provider.mobilenumer1 &&
                          provider.mobileNumbers.isNotEmpty
                      ? (isCorporate
                          ? 'Company Primary Number'
                          : 'Primary Mobile Number')
                      : getMobileLabelText(
                          provider.mobileNumbers.length, isCorporate);
                })(),
                hint: (() {
                  final log = context.watch<CustomerCareWebMainProvider>();
                  if (log.isLandline) return 'Enter landline number';

                  final isCorporate = log.selectedCustomerType ==
                          "Corporate Customer" ||
                      log.selectedCustomerType == "Corporate" ||
                      log.selectedCustomerType == "CORPORATE";

                  return !provider.mobilenumer1 &&
                          provider.mobileNumbers.isNotEmpty
                      ? (isCorporate
                          ? 'Enter company primary number'
                          : 'Enter mobile number')
                      : getMobileHintText(
                          provider.mobileNumbers.length, isCorporate);
                })(),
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
                ),
                onAddPressed: () {
                  String number = provider.mobileController.text.trim();
                  provider.addMobileNumber(number);
                  provider.mobileController.clear();

                  _updateCallback(context);
                },
                onChanged: (value) {
                  // if (controller.text.isNotEmpty) {
                  //   context.read<MobileNumberProvider>().unselectWhatsAppIndex(0); // force clear if needed
                  // }
                  if (provider.mobileController.text.isNotEmpty &&
                      provider.mobileController.text.length <=
                          provider.getMaxLength(provider.inputCountryCode)) {
                    context
                        .read<CustomerCareWebMainProvider>()
                        .mobileNumberController
                        .text = provider.mobileController.text;
                    // provider.addMobileNumberOnlyOne(provider.mobileController.text);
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
                        (context.watch<CustomerCareWebMainProvider>().isLandline &&
                                (label == 'Primary Mobile Number' ||
                                    label == 'Company Primary Number' ||
                                    label == 'Landline Number'))
                            ? 8
                            : context
                                .read<MobileNumberProvider>()
                                .getMaxLength(context
                                    .read<MobileNumberProvider>()
                                    .inputCountryCode)),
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
        if (label == "Primary Mobile Number" ||
            label == "Company Primary Number" ||
            label == "Landline Number")
          Consumer<MobileNumberProvider>(
            builder: (context, provider, _) {
              final log = Provider.of<CustomerCareWebMainProvider>(context);
              final bool isLandline = log.isLandline;

              return Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        value: isLandline ? false : provider.isPrimaryWhatsapp,
                        onChanged: isLandline
                            ? null
                            : (bool? checked) {
                                if (checked == true) {
                                  log.whatsAppNumberController.text =
                                      controller.text;
                                  provider.selectPrimaryAsWhatsapp(
                                      controller.text);
                                  provider.setSingleWhatsappNo(controller.text);
                                } else {
                                  provider.unselectPrimaryAsWhatsapp();
                                }
                              },
                      ),
                      Text(
                        "Same as Whatsapp Number",
                        style: TextStyle(
                          fontSize: 12,
                          color: isLandline ? Colors.grey : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        value: isLandline,
                        onChanged: (bool? checked) {
                          final newVal = checked ?? false;
                          log.toggleLandline(newVal);
                          if (newVal) {
                            if (controller.text.length > 8) {
                              controller.text = controller.text.substring(0, 8);
                            }
                            if (provider.isPrimaryWhatsapp) {
                              provider.unselectPrimaryAsWhatsapp();
                              log.whatsAppNumberController.clear();
                            }
                          }
                        },
                      ),
                      const Text(
                        "Landline Number",
                        style: TextStyle(fontSize: 12),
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
    // required List<String> serviceDays,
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
  } else if (RegExp(r'^\d+$').hasMatch(customerName.trim())) {
    validationResult['isValid'] = false;
    validationResult['errors']['customerName'] =
        'Customer name cannot contain only numbers';
  }
  final RegExp digitOnly = RegExp(r'^\+?\d+$');

// Validate Mobile Numbers
  if (mobileNumbers.isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['mobileNumber'] = log.isLandline
        ? 'Landline number is required'
        : 'At least one mobile number is required';
  } else {
    for (String number in mobileNumbers) {
      if (!digitOnly.hasMatch(number)) {
        validationResult['isValid'] = false;
        validationResult['errors']['mobileNumber'] =
            'Mobile number should contain only digits';
        break;
      }
    }
    if (log.isLandline && mobileNumbers.isNotEmpty) {
      String clean = mobileNumbers[0].replaceAll(RegExp(r'\D'), '');
      if (clean.startsWith('971')) {
        clean = clean.substring(3);
      }
      if (clean.length != 8) {
        validationResult['isValid'] = false;
        validationResult['errors']['mobileNumber'] =
            'Landline phone number must be 8 digits';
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

    final String digitsOnlyNumber = number.replaceAll(RegExp(r'\D'), '');
    if (digitsOnlyNumber.length > 15) {
      // validationResult['isValid'] = false;
      // validationResult['errors']['whatsappNumber'] =
      //     'WhatsApp number must be a valid 10-digit number';
      validationResult['isValid'] = false;
      validationResult['errors']['whatsappNumber'] =
          'WhatsApp number cannot exceed 15 digits';
    }
  }

  // Validate Email
  if (log.emailController.text.trim().isEmpty) {
    validationResult['isValid'] = false;
    validationResult['errors']['email'] = 'Email is required';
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
  // if (serviceDays.isEmpty) {
  //   validationResult['isValid'] = false;
  //   validationResult['errors']['serviceDays'] =
  //       'At least one service day is required';
  // }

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
  if (log.selectedIndex == 0 || log.selectedIndex == 1) {
    final selectedRole = assignTo.firstWhere(
      (e) => e.isJobRollSelected,
      orElse: () =>
          JobRolls(isJobRollSelected: false, jobRollID: '', jobRollName: ''),
    );
    if (!selectedRole.isJobRollSelected) {
      validationResult['isValid'] = false;
      validationResult['errors']['Assigned'] = 'Assigned to is required';
    } else if (selectedRole.jobRollName == 'Route') {
      if (log.selectedPhoneOrderRouteId == null ||
          log.selectedPhoneOrderRouteId!.isEmpty) {
        validationResult['isValid'] = false;
        validationResult['errors']['Assigned'] =
            'Please select a route for assignment';
      }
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
                      '', context, value.selectedCustomerRouteId,
                      region: provider.regionName);
                  provider.selectedAgents.clear();
                  provider.selectedAll = false;

                  selectStaffList(context, '');
                } // Call method to select only this role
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
          Builder(builder: (context) {
            final currentItems = title == "Five Gallon Bottle"
                ? (provider.fiveGallonListNew.isNotEmpty
                    ? provider.fiveGallonListNew
                    : items)
                : (title == "Accessories"
                    ? (provider.accessoriesListNew.isNotEmpty
                        ? provider.accessoriesListNew
                        : items)
                    : (title == "Pet Bottles"
                        ? (provider.petBottlesListNew.isNotEmpty
                            ? provider.petBottlesListNew
                            : items)
                        : (title == "Others"
                            ? (provider.othersListNew.isNotEmpty
                                ? provider.othersListNew
                                : items)
                            : items)));

            return Wrap(
              spacing: 10,
              runSpacing: 10,
              children: currentItems
                  .where((item) => !(title == "Accessories" &&
                    (item.productName.toLowerCase() ==
                            'filled five gallon bottle' ||
                        item.productName.toLowerCase() ==
                            'serviced hot and cool dispenser' ||
                        item.productName.toLowerCase() ==
                            'damaged hot and cool dispenser')))
                .map((item) {
              bool isSelected = provider.isProductSelected(
                  item.productId, item.productName, title);

              final activeRegion =
                  region.isNotEmpty ? region : provider.regionName;

              // Get price based on region - prioritize region-specific price
              ProductPrice priceData = item.getPriceForRegion(activeRegion);

              final isFiveGallon = title.toLowerCase() == 'five gallon bottle' ||
                  item.productCategoryName.toLowerCase() == 'five gallon bottle' ||
                  item.productName.toLowerCase() == 'filled five gallon bottle';

              // If this is Five Gallon Bottle and it exists in selectedProductsForCC, match that exact price
              double price = priceData.price;
              if (isFiveGallon) {
                final selectedBottle = provider.selectedProductsForCC.firstWhere(
                  (p) =>
                      p.productCategory.toLowerCase() == 'five gallon bottle' ||
                      p.productName.toLowerCase() == 'filled five gallon bottle',
                  orElse: () => SelectedProduct(
                    productID: '',
                    productName: '',
                    productCategory: '',
                    price: '',
                    quantity: 0,
                  ),
                );
                if (selectedBottle.productID.isNotEmpty &&
                    selectedBottle.price.isNotEmpty) {
                  final cleaned =
                      selectedBottle.price.replaceAll('AED', '').trim();
                  final parsed = double.tryParse(cleaned);
                  if (parsed != null && parsed > 0) {
                    price = parsed;
                  }
                }
              }

              return InkWell(
                onTap: () {
                  provider.addProductForCC(
                    item.productId,
                    item.productName,
                    title,
                    activeRegion,
                  );
                },
                child: Container(
                  constraints: const BoxConstraints(minHeight: 50),
                  width: 270,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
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
                              boxShadow: const [
                                BoxShadow(
                                    color: Colors.grey,
                                    blurRadius: 2,
                                    blurStyle: BlurStyle.outer)
                              ],
                              color: Colors.white,
                              border: Border.all(color: Colors.black26),
                              borderRadius: BorderRadius.circular(15)),
                          child: Image.network(
                              item.productImage,
                              width: 30,
                              height: 30,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.inventory_2_outlined,
                                  size: 20,
                                  color: Colors.grey,
                                );
                              })),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text_Widget(
                              text: item.productName,
                              fontSize: font14,
                              fontweight: wt500,
                              color: black1111,
                              maxLine: 2,
                              textOverflow: TextOverflow.ellipsis,
                            ),
                            if (provider.isProductOutOfStock(
                                item.productId, item.productName)) ...[
                              const SizedBox(height: 2),
                              Text_Widget(
                                text: "Out of Stock",
                                fontSize: 10,
                                fontweight: wt600,
                                color: Colors.red,
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text_Widget(
                        text: isFiveGallon
                            ? '${price.toStringAsFixed(2)} AED'
                            : (price % 1 == 0
                                ? '${price.toStringAsFixed(0)} AED'
                                : '${price.toStringAsFixed(2)} AED'),
                        fontSize: font14,
                        fontweight: wt500,
                        color: black1111,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          );
        }),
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
                },
                child: Container(
                  constraints: const BoxConstraints(minHeight: 50),
                  width: 270,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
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
                              boxShadow: const [
                                BoxShadow(
                                    color: Colors.grey,
                                    blurRadius: 2,
                                    blurStyle: BlurStyle.outer)
                              ],
                              color: Colors.white,
                              border: Border.all(color: Colors.black26),
                              borderRadius: BorderRadius.circular(15)),
                          child: Image.network(
                              item.couponImage,
                              width: 30,
                              height: 30,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.confirmation_number_outlined,
                                  size: 20,
                                  color: Colors.grey,
                                );
                              })),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text_Widget(
                              text: item.name,
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                              maxLine: 2,
                              textOverflow: TextOverflow.ellipsis,
                            ),
                            if (provider.isProductOutOfStock(
                                item.couponId, item.name)) ...[
                              const SizedBox(height: 2),
                              Text_Widget(
                                text: "Out of Stock",
                                fontSize: 10,
                                fontweight: wt600,
                                color: Colors.red,
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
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
                    // const Text(
                    //   ' *',
                    //   style: TextStyle(
                    //     fontSize: 12,
                    //     color: Colors.red,
                    //     fontWeight: FontWeight.bold,
                    //   ),
                    // ),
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
                      const Padding(
                        padding: EdgeInsets.symmetric(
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
                              color: Color(0xFF545454),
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

void showCurrentSupplierBottomSheetForCC(
    BuildContext context, CustomerCareWebMainProvider provider) {
  TextEditingController searchController = TextEditingController();
  searchController.text = provider.currentSupplierController.text;
  int? selectedIndex;

  // Set initial filtered list to all suppliers
  provider.filteredCurrentSupplierList =
      List.from(provider.currentSupplierList);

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
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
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
                            .where((supplier) =>
                                supplier.SupplierName.toLowerCase()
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
                                  provider.enquiryCustomerCurrentSupplierIdCt
                                          .text ==
                                      item.supplierId;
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

void showAddNewSupplierBottomSheetForCC(
    BuildContext context, CustomerCareWebMainProvider provider) {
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
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black),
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
                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(
                                  vertical: 1, horizontal: 10),
                              hintText: "Current Supplier",
                              border: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: Color(0xFFB4B4B4)),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: Color(0xFFB4B4B4)),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              disabledBorder: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: Color(0xFFB4B4B4)),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10.0)),
                              ),
                              hintStyle: TextStyle(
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
