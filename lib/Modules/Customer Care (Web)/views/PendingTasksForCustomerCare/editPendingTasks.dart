import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../GoogleMapLocation/locationPickerWeb.dart';
import 'package:riviere/GoogleMapLocation/map_utils.dart';
import '../../../../Models/newProductModel.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/new_addcustomer.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/controllers/admin_controllers.dart';
import '../../../Admin(web)/widgets/custom_dropdown_for_add_customer.dart';
import '../../../Admin(web)/widgets/keyboardAutoCompleteTextField.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../Sales Executive/models/buildingModel.dart';
import '../../../Store Operator/modals/staffDetails.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/mapProvider.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../../Widgets/AddotherProduct_DropDown.dart';
import '../../Widgets/AssignCheckBoxForCustomer.dart';
import '../../Widgets/product_accessory_count_list_widget.dart'; 
import '../../Widgets/showDialogs/addNewCustomer.dart';
import '../../modalClass/jobRoles.dart';
import '../widgets/customerFormData.dart';
import '../../../../add_customer.dart';
import '../newConnectionScreen.dart' as new_connection;

class CustomerFormScreen extends StatefulWidget {
  String id, from;
  final List<String>? existingMobileNumbers;
  final Set<int>? existingWhatsAppIndexes;
  final List<String>? existingManualWhatsApp;
  final bool isEditing;
  final bool isReassign;
  CustomerFormScreen({
    Key? key,
    required this.id,
    required this.from,
    this.existingMobileNumbers,
    this.existingWhatsAppIndexes,
    this.existingManualWhatsApp,
    this.isEditing = false,
    this.isReassign = false,
  }) : super(key: key);

  @override
  State<CustomerFormScreen> createState() => _CustomerFormScreenState();
}

class _CustomerFormScreenState extends State<CustomerFormScreen> {
  // Focus nodes for form navigation
  final _customerFormData = CustomerFormData();
  String _selectedRegion = 'Dubai';
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _deliveryDateController = TextEditingController();

  bool _isBachelor = false;
  bool _isPetBottleCustomer = false;
  bool _isLandline = false;
  bool _isInHandProductsExpanded = false;
  final List<int> _activeSecondaryIndexes = [];

  @override
  void initState() {
    super.initState();
    // Fetch existing customer data when editing
    if (widget.isEditing) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final provider = Provider.of<CustomerCareWebMainProvider>(
          context,
          listen: false,
        );
        await provider.fetchDataForEdit(context, widget.id);

        setState(() {
          _isBachelor = provider.isBachelor;
          _isPetBottleCustomer = provider.isPetBottleCustomer;
          _isLandline = provider.isLandline;
          _selectedRegion = provider.regionName;
          _deliveryDateController.text = provider.formattedDeliveryDate;
        });

        // Initialize MobileNumberProvider with existing numbers
        final mobPro =
            Provider.of<MobileNumberProvider>(context, listen: false);
        
        // Use fetchedMobileNumbers from provider (preferred) or fallback to widget parameters
        final mobileNumbersToUse = provider.fetchedMobileNumbers.isNotEmpty
            ? provider.fetchedMobileNumbers
            : (widget.existingMobileNumbers ?? []);

        mobPro.setMobileNumbers(mobileNumbersToUse);

        // Set WhatsApp indexes - use provider's selectedWhatsAppIndexes or widget parameter
        final whatsappIndexesToUse = provider.selectedWhatsAppIndexes.isNotEmpty
            ? provider.selectedWhatsAppIndexes
            : (widget.existingWhatsAppIndexes ?? {});

        // Set manual WhatsApp numbers first (if any)
        final manualWhatsappToUse = provider.fetchedWhatsAppNumbers.isNotEmpty
            ? provider.fetchedWhatsAppNumbers
            : (widget.existingManualWhatsApp ?? []);

        if (manualWhatsappToUse.isNotEmpty) {
          String whatsapp = manualWhatsappToUse.first;
          if (whatsapp.isNotEmpty) {
            mobPro.setManualWhatsApp(whatsapp);
            provider.whatsAppNumberController.text = whatsapp;
          }
        } else if (whatsappIndexesToUse.isNotEmpty) {
          for (int index in whatsappIndexesToUse) {
            if (index < 4) {
              mobPro.selectWhatsAppIndex(index);
              provider.whatsAppNumberController.text = mobPro.getRawNumberAt(index);
              break; 
            }
          }
        }

        // Auto-check "Same as Whatsapp Number" if the numbers match
        String loadedWhatsappClean = provider.whatsAppNumberController.text.replaceAll(RegExp(r'\D'), '');
        String primaryMobileClean = mobPro.getRawNumberAt(0).replaceAll(RegExp(r'\D'), '');
        if (!_isLandline && loadedWhatsappClean.isNotEmpty && primaryMobileClean.isNotEmpty && loadedWhatsappClean == primaryMobileClean) {
          mobPro.selectWhatsAppIndex(0);
        }

        // Sync initialized numbers to CustomerCareWebMainProvider
        provider.updateMobileNumbers(
          mobPro.mobileNumbers,
          mobPro.selectedWhatsAppIndexes,
          mobPro.manualWhatsappNumber != null ? [mobPro.manualWhatsappNumber!] : [],
        );

        // Initialize active secondary indexes
        setState(() {
          _activeSecondaryIndexes.clear();
          for (int i = 1; i < 4; i++) {
            if (mobPro.getRawNumberAt(i).isNotEmpty) {
              _activeSecondaryIndexes.add(i);
            }
          }
        });
      });
    }
  }

  Widget _buildStaticPhoneField({
    required BuildContext context,
    required MobileNumberProvider provider,
    required int index,
    required String label,
    required String hint,
    required TextEditingController controller,
    required FocusNode focusNode,
    FocusNode? nextFocus,
    bool isRequired = false,
    bool isWhatsApp = false,
    CustomerCareWebMainProvider? logProvider,
    VoidCallback? onClear,
  }) {
    String rawNumber = provider.getRawNumberAt(index);
    CountryCode countryCode = provider.getCountryCodeFromNumber(rawNumber);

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
        Container(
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
                  (index == 0 && _isLandline) ? 8 : provider.getMaxLength(countryCode)),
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
            onChanged: (val) {
              provider.changeMobileNumber(index.toString(), val);
              if (provider.selectedWhatsAppIndexes.contains(index) && logProvider != null) {
                logProvider.whatsAppNumberController.text = val;
                provider.setSingleWhatsappNo(provider.mobileNumbers.isNotEmpty ? provider.mobileNumbers[0] : '');
              }
              if (logProvider != null) {
                logProvider.updateMobileNumbers(
                  provider.mobileNumbers,
                  provider.selectedWhatsAppIndexes,
                  provider.manualWhatsappNumber != null ? [provider.manualWhatsappNumber!] : [],
                );
              }
            },
            onFieldSubmitted: (_) {
              if (nextFocus != null) {
                FocusScope.of(context).requestFocus(nextFocus);
              }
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
              prefixIcon: InkWell(
                onTap: () async {
                  final code = await const FlCountryCodePicker().showPicker(context: context);
                  if (code != null) {
                    provider.changeCountryCode(index, code);
                    if (logProvider != null) {
                      logProvider.updateMobileNumbers(
                        provider.mobileNumbers,
                        provider.selectedWhatsAppIndexes,
                        provider.manualWhatsappNumber != null ? [provider.manualWhatsappNumber!] : [],
                      );
                    }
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
                      countryCode.flagImage,
                      const SizedBox(width: 6),
                      Text(
                        countryCode.dialCode,
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                      const Icon(Icons.arrow_drop_down, color: Colors.grey, size: 20),
                    ],
                  ),
                ),
              ),
              suffixIcon: controller.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        controller.clear();
                        provider.changeMobileNumber(index.toString(), '');
                        if (provider.selectedWhatsAppIndexes.contains(index) && logProvider != null) {
                          logProvider.whatsAppNumberController.clear();
                        }
                        if (logProvider != null) {
                          logProvider.updateMobileNumbers(
                            provider.mobileNumbers,
                            provider.selectedWhatsAppIndexes,
                            provider.manualWhatsappNumber != null ? [provider.manualWhatsappNumber!] : [],
                          );
                        }
                        if (onClear != null) {
                          onClear();
                        }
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
        if (!isWhatsApp && index == 0)
          Consumer<MobileNumberProvider>(
            builder: (context, valPro, _) {
              bool isChecked = valPro.selectedWhatsAppIndexes.contains(index);
              return Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        value: _isLandline ? false : isChecked,
                        onChanged: _isLandline
                            ? null
                            : (bool? checked) {
                                if (checked == true) {
                                  if (logProvider != null) {
                                    logProvider.whatsAppNumberController.text = controller.text;
                                  }
                                  valPro.selectWhatsAppIndex(index);
                                } else {
                                  valPro.unselectWhatsAppIndex(index);
                                }
                                if (logProvider != null) {
                                  logProvider.updateMobileNumbers(
                                    valPro.mobileNumbers,
                                    valPro.selectedWhatsAppIndexes,
                                    valPro.manualWhatsappNumber != null ? [valPro.manualWhatsappNumber!] : [],
                                  );
                                }
                              },
                        activeColor: const Color(0xFF3F9DD1),
                      ),
                      Text(
                        "Same as Whatsapp Number",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: _isLandline ? Colors.grey : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        value: _isLandline,
                        onChanged: (bool? checked) {
                          setState(() {
                            _isLandline = checked ?? false;
                            if (logProvider != null) {
                              logProvider.toggleLandline(_isLandline);
                            }
                            if (_isLandline) {
                              if (controller.text.length > 8) {
                                controller.text = controller.text.substring(0, 8);
                                provider.changeMobileNumber(index.toString(), controller.text);
                              }
                              if (isChecked) {
                                final currentWhatsapp = (logProvider != null &&
                                        logProvider.whatsAppNumberController.text.isNotEmpty)
                                    ? logProvider.whatsAppNumberController.text
                                    : controller.text;
                                valPro.unselectWhatsAppIndex(index);
                                valPro.setSingleWhatsappNo(currentWhatsapp);
                                if (logProvider != null) {
                                  logProvider.whatsAppNumberController.text = currentWhatsapp;
                                  logProvider.updateMobileNumbers(
                                    valPro.mobileNumbers,
                                    valPro.selectedWhatsAppIndexes,
                                    [currentWhatsapp],
                                  );
                                }
                              }
                            }
                          });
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

  Widget _buildStaticWhatsappField({
    required BuildContext context,
    required MobileNumberProvider provider,
    required String label,
    required String hint,
    required TextEditingController controller,
    required FocusNode focusNode,
    bool isRequired = false,
    required CustomerCareWebMainProvider logProvider,
  }) {
    CountryCode countryCode = provider.whatsappCountryCode;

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
        Container(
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
              LengthLimitingTextInputFormatter(provider.getMaxLength(countryCode)),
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
            onChanged: (val) {
              provider.unselectWhatsAppIndex(0);
              provider.unselectWhatsAppIndex(1);
              provider.unselectWhatsAppIndex(2);
              provider.setManualWhatsApp(val);
              logProvider.updateMobileNumbers(
                provider.mobileNumbers,
                provider.selectedWhatsAppIndexes,
                provider.manualWhatsappNumber != null ? [provider.manualWhatsappNumber!] : [],
              );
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
              prefixIcon: InkWell(
                onTap: () async {
                  final code = await const FlCountryCodePicker().showPicker(context: context);
                  if (code != null) {
                    provider.setWhatsappCountryCode(code);
                    int maxLen = provider.getMaxLength(code);
                    if (controller.text.length > maxLen) {
                      controller.text = controller.text.substring(0, maxLen);
                    }
                    if (controller.text.isNotEmpty) {
                      provider.setManualWhatsApp(controller.text.trim());
                    }
                    logProvider.updateMobileNumbers(
                      provider.mobileNumbers,
                      provider.selectedWhatsAppIndexes,
                      provider.manualWhatsappNumber != null ? [provider.manualWhatsappNumber!] : [],
                    );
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
                      countryCode.flagImage,
                      const SizedBox(width: 6),
                      Text(
                        countryCode.dialCode,
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                      const Icon(Icons.arrow_drop_down, color: Colors.grey, size: 20),
                    ],
                  ),
                ),
              ),
              suffixIcon: controller.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        controller.clear();
                        provider.removeManualWhatsApp();
                        logProvider.updateMobileNumbers(
                          provider.mobileNumbers,
                          provider.selectedWhatsAppIndexes,
                          provider.manualWhatsappNumber != null ? [provider.manualWhatsappNumber!] : [],
                        );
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
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    print(widget.from + "asasdasdasdd");
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit details'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      backgroundColor: Colors.grey[50],
      body: Consumer<CustomerCareWebMainProvider>(
        builder: (context, log, child) {
          final bool isCorporate =
              log.selectedCustomerType == "Corporate Customer" ||
                  log.selectedCustomerType == "Corporate" ||
                  log.selectedCustomerType == "CORPORATE";
          final bool isNewCustomer =
              widget.from == "New" || widget.from == "New Connection";
          // print("selectedRegion: ${log.regionName}, selectedCustomerType: ${log.selectedCustomerType}");
          return Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                        controller: log.messageController,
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
                _buildRegionSelector(),
                const SizedBox(height: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Row 1: Customer/Company Name, Mobile Number Form, WhatsApp Input
                    Consumer<MobileNumberProvider>(
                      builder: (context, value, child) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildFormField(
                                    controller: log.customerNameController,
                                    label: isCorporate ? "Company Name" : "Customer Name",
                                    hint: isCorporate ? "Enter company name" : "Enter customer name",
                                    focusNode: isCorporate
                                        ? _customerFormData.companyNameFocus
                                        : _customerFormData.customerNameFocus,
                                    nextFocus: isCorporate
                                        ? _customerFormData.authorityNameFocus
                                        : _customerFormData.mobileNumberFocus,
                                    isRequired: true,
                                    keyboardType: TextInputType.text,
                                  ),
                                  Row(
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          Checkbox(
                                            value: _isBachelor,
                                            onChanged: (val) {
                                              setState(() {
                                                _isBachelor = val ?? false;
                                                context
                                                    .read<CustomerCareWebMainProvider>()
                                                    .toggleBachelor(val ?? false);
                                              });
                                            },
                                            activeColor: const Color(0xFF3F9DD1),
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
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          Checkbox(
                                            value: _isPetBottleCustomer,
                                            onChanged: (val) {
                                              setState(() {
                                                _isPetBottleCustomer = val ?? false;
                                                context
                                                    .read<CustomerCareWebMainProvider>()
                                                    .togglePetBottleCustomer(val ?? false);
                                              });
                                            },
                                            activeColor: const Color(0xFF3F9DD1),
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
                              child: _buildStaticPhoneField(
                                context: context,
                                provider: value,
                                index: 0,
                                label: _isLandline ? 'Landline Number' : 'Primary Mobile Number',
                                hint: _isLandline ? 'Enter landline number' : 'Enter mobile number',
                                controller: value.mobile1Controller,
                                focusNode: _customerFormData.mobileNumberFocus,
                                isRequired: true,
                                logProvider: log,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _buildStaticWhatsappField(
                                context: context,
                                provider: value,
                                label: 'WhatsApp Number',
                                hint: 'Enter WhatsApp number',
                                controller: log.whatsAppNumberController,
                                focusNode: _customerFormData.whatsappNumberFocus,
                                isRequired: true,
                                logProvider: log,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    Consumer<MobileNumberProvider>(
                      builder: (context, value, child) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: _activeSecondaryIndexes.contains(1)
                                      ? _buildStaticPhoneField(
                                          context: context,
                                          provider: value,
                                          index: 1,
                                          label: 'Second mobile number',
                                          hint: 'Enter second mobile number',
                                          controller: value.mobile2Controller,
                                          focusNode: FocusNode(),
                                          logProvider: log,
                                          onClear: () {
                                            setState(() {
                                              _activeSecondaryIndexes.remove(1);
                                            });
                                          },
                                        )
                                      : const SizedBox.shrink(),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _activeSecondaryIndexes.contains(2)
                                      ? _buildStaticPhoneField(
                                          context: context,
                                          provider: value,
                                          index: 2,
                                          label: 'Third mobile number',
                                          hint: 'Enter third mobile number',
                                          controller: value.mobile3Controller,
                                          focusNode: FocusNode(),
                                          logProvider: log,
                                          onClear: () {
                                            setState(() {
                                              _activeSecondaryIndexes.remove(2);
                                            });
                                          },
                                        )
                                      : const SizedBox.shrink(),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _activeSecondaryIndexes.contains(3)
                                      ? _buildStaticPhoneField(
                                          context: context,
                                          provider: value,
                                          index: 3,
                                          label: 'Fourth mobile number',
                                          hint: 'Enter fourth mobile number',
                                          controller: value.mobile4Controller,
                                          focusNode: FocusNode(),
                                          logProvider: log,
                                          onClear: () {
                                            setState(() {
                                              _activeSecondaryIndexes.remove(3);
                                            });
                                          },
                                        )
                                      : const SizedBox.shrink(),
                                ),
                              ],
                            ),
                            if (_activeSecondaryIndexes.length < 3) ...[
                              const SizedBox(height: 8),
                              TextButton.icon(
                                onPressed: () {
                                  // 1. Check if primary number is empty
                                  if (value.getRawNumberAt(0).trim().isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Please enter the primary mobile number first'),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                    return;
                                  }

                                  // 2. Check if any active secondary number field is empty
                                  bool hasEmptyField = false;
                                  for (int idx in _activeSecondaryIndexes) {
                                    if (value.getRawNumberAt(idx).trim().isEmpty) {
                                      hasEmptyField = true;
                                      break;
                                    }
                                  }

                                  if (hasEmptyField) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Please fill the empty mobile number field first'),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                    return;
                                  }

                                  for (int i = 1; i < 4; i++) {
                                    if (!_activeSecondaryIndexes.contains(i)) {
                                      setState(() {
                                        _activeSecondaryIndexes.add(i);
                                      });
                                      break;
                                    }
                                  }
                                },
                                icon: const Icon(Icons.add, size: 18, color: Color(0xFF3F9DD1)),
                                label: const Text(
                                  "Add Mobile Number",
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF3F9DD1),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        );
                      },
                    ),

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
                                  ],
                                ),
                              ),
                              CustomDropdownForAddCustomer(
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
                                focusNode: _customerFormData.customerTypeFocusNode,
                                options: log.customerTypeNames,
                                initialValue: log.selectedCustomerType,
                                onSelected: (String? selected) {
                                  if (selected != null) {
                                    if (selected != "Corporate Customer" && selected != "Corporate" && selected != "CORPORATE") {
                                      log.toggleCreditCustomer(false);
                                    }
                                    log.updateCustomerType(selected);
                                  }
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
                              log.routesLoading
                                  ? const CircularProgressIndicator()
                                  : KeyboardAutocompleteTextFieldNewForRoute(
                                      hint: 'Select Route',
                                      nextFocusNode: _customerFormData.locationFocus,
                                      options: log.availableRoutes,
                                      controller: log.routeController,
                                      focusNode: _customerFormData.routeFocus,
                                      onOptionSelected: (RouteModel selection) async {
                                        log.setRoute(selection.routeNo, selection.routeId);
                                        log.setRouteSelection(selection.routeNo);
                                        await log.getLocationByRoutesCC(context, selection.routeNo);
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
                              KeyboardAutocompleteTextFieldNew(
                                hint: 'Select Location',
                                nextFocusNode: _customerFormData.buildingLocationFocus,
                                options: log.availableLoc,
                                controller: log.locationController,
                                focusNode: _customerFormData.locationFocus,
                                onTap: () {
                                  bool isRouteSelected = log.routeController.text.isNotEmpty;
                                  if (!isRouteSelected) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        backgroundColor: Colors.red,
                                        content: Text('Please select a route first.'),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                    _customerFormData.locationFocus.unfocus();
                                    return;
                                  }
                                  _customerFormData.locationFocus.requestFocus();
                                },
                                onOptionSelected: (String selection) async {
                                  log.setLocationSelection(selection);
                                  bool isRouteSelected = log.routeController.text.isNotEmpty;
                                  if (isRouteSelected) {
                                    try {
                                      await log.getBuldingNameByLocationCCForNew(
                                          _selectedRegion,
                                          log.routeNo,
                                          selection);
                                    } catch (e) {
                                      print("Error location: $e");
                                    }
                                  }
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
                              KeyboardAutocompleteTextFieldNewForBuildingLocation(
                                hint: 'Select Building Name',
                                nextFocusNode: _customerFormData.buildingNumberFocus,
                                options: log.buildingsList,
                                controller: log.buildingNameController,
                                focusNode: _customerFormData.buildingNameFocus,
                                enabled: log.locationController.text.isNotEmpty,
                                onTap: () {
                                  if (log.locationController.text.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        backgroundColor: Colors.red,
                                        content: Text('Please select a location first.'),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  }
                                },
                                onOptionSelected: (BuildingModel selection) {
                                  log.setBuildingNAme(selection);
                                  log.setBuildingNameSelection(selection.buildingName);
                                  log.setSectionNo(selection.section);

                                  String buildingId = selection.buildingId.isNotEmpty
                                      ? selection.buildingId
                                      : (log.buildingIdMap[selection.buildingName] ?? "");
                                  log.setBuildingId(buildingId);
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildFormField(
                            controller: log.buildingNumberController,
                            label: "Building Number",
                            hint: "Number",
                            isRequired: true,
                            focusNode: _customerFormData.buildingNumberFocus,
                            nextFocus: _customerFormData.floorFocus,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Consumer<MapProvider>(
                            builder: (context12, mapPro, child) {
                              final buildingLocText = log.customerBuildingLocation.text.trim();
                              final isMapLink = isGoogleMapsUrl(buildingLocText);

                              return _buildFormField(
                                controller: log.customerBuildingLocation,
                                label: "Building Location",
                                hint: "Enter Building Location",
                                focusNode: _customerFormData.buildingLocationFocus,
                                onTap: () async {
                                  if (isMapLink) {
                                    await openGoogleMapsLocation(buildingLocText);
                                    return;
                                  }

                                  final savedLat = double.tryParse(log.enquiryBuildingLocationLatitude ?? '');
                                  final savedLng = double.tryParse(log.enquiryBuildingLocationLongitude ?? '');

                                  if (savedLat != null &&
                                      savedLng != null &&
                                      savedLat != 0.0 &&
                                      savedLng != 0.0) {
                                    mapPro.setLocationAndAddress(
                                      LatLng(savedLat, savedLng),
                                      log.customerBuildingLocation.text,
                                    );
                                  } else {
                                    final parsed = parseLatLngFromUrlOrText(log.customerBuildingLocation.text);
                                    if (parsed != null) {
                                      log.enquiryBuildingLocationLatitude = parsed.latitude.toString();
                                      log.enquiryBuildingLocationLongitude = parsed.longitude.toString();
                                      mapPro.setLocationAndAddress(parsed, log.customerBuildingLocation.text);
                                    } else if (mapPro.selectedLocation == null) {
                                      await mapPro.clearMapControllers();
                                    }
                                  }

                                  callNext(
                                    DetailedMapWebScreen(
                                      onLocationPicked: (LatLng location, String address) {
                                        log.enquiryBuildingLocationLatitude =
                                            location.latitude.toString();
                                        log.enquiryBuildingLocationLongitude =
                                            location.longitude.toString();
                                        log.customerBuildingLocation.text = address;
                                        mapPro.setLocationAndAddress(location, address);
                                        FocusScope.of(context).requestFocus(_customerFormData.streetNameFocus);
                                      },
                                    ),
                                    context,
                                  );
                                },
                                prefixIcon: IconButton(
                                  icon: const Icon(Icons.location_on, color: Colors.red),
                                  tooltip: "Pick location on map",
                                  onPressed: () async {
                                    final savedLat = double.tryParse(log.enquiryBuildingLocationLatitude ?? '');
                                    final savedLng = double.tryParse(log.enquiryBuildingLocationLongitude ?? '');

                                    if (savedLat != null && savedLng != null && savedLat != 0.0 && savedLng != 0.0) {
                                      mapPro.setLocationAndAddress(
                                        LatLng(savedLat, savedLng),
                                        log.customerBuildingLocation.text,
                                      );
                                    } else {
                                      final parsed = parseLatLngFromUrlOrText(log.customerBuildingLocation.text);
                                      if (parsed != null) {
                                        mapPro.setLocationAndAddress(parsed, log.customerBuildingLocation.text);
                                      }
                                    }

                                    callNext(
                                      DetailedMapWebScreen(
                                        onLocationPicked: (LatLng location, String address) {
                                          log.enquiryBuildingLocationLatitude =
                                              location.latitude.toString();
                                          log.enquiryBuildingLocationLongitude =
                                              location.longitude.toString();
                                          log.customerBuildingLocation.text = address;
                                          mapPro.setLocationAndAddress(location, address);
                                          FocusScope.of(context).requestFocus(_customerFormData.streetNameFocus);
                                        },
                                      ),
                                      context,
                                    );
                                  },
                                ),
                                suffix: isMapLink
                                    ? IconButton(
                                        icon: const Icon(Icons.open_in_new, color: Color(0xFF3F9DD1), size: 18),
                                        tooltip: "Open link in Google Maps",
                                        onPressed: () {
                                          openGoogleMapsLocation(buildingLocText);
                                        },
                                      )
                                    : null,
                                readOnly: true,
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    if (!isCorporate) ...[
                      // Non-Corporate Layout
                      // Row 4: Floor/Room, Email, Street Name
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: _buildFormField(
                                    controller: log.floorController,
                                    label: "Floor Number",
                                    hint: "Floor",
                                    isRequired: true,
                                    focusNode: _customerFormData.floorFocus,
                                    nextFocus: _customerFormData.roomNumberFocus,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: _buildFormField(
                                    controller: log.roomController,
                                    label: "Room Number",
                                    hint: "Room",
                                    isRequired: true,
                                    focusNode: _customerFormData.roomNumberFocus,
                                    nextFocus: _customerFormData.emailFocus,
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
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Row 5: Landmark, Service Day, Required/In Hand Bottle
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _buildFormField(
                              controller: log.landMarkController,
                              label: "Landmark",
                              hint: "Enter landmark",
                              focusNode: _customerFormData.landmarkFocus,
                              nextFocus: _customerFormData.numberofDispenserFocus,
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
                            child: _buildFormField(
                              controller: log.noOfDispenserController,
                              label: isNewCustomer ? "Required Bottle" : "In Hand Bottle",
                              hint: "Enter number of bottles",
                              focusNode: _customerFormData.numberofDispenserFocus,
                              nextFocus: isNewCustomer
                                  ? _customerFormData.weeklyConsumptionFocus
                                  : _customerFormData.remarkFocus,
                              keyboardType: TextInputType.number,
                              isNumeric: true,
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
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                                  Switch(
                                    value: log.isDoNotDisturb == "yes",
                                    onChanged: (value) {
                                      log.toggleDND(value ? "yes" : "no");
                                    },
                                    activeColor: const Color(0xFF3F9DD1),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          if (isNewCustomer) ...[
                            Expanded(
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Padding(
                                          padding: EdgeInsets.only(left: 4, bottom: 4),
                                          child: Text(
                                            'Previous Weekly Consumption',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                              color: Color(0xFF545454),
                                            ),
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
                                            decoration: InputDecoration(
                                              hintText: 'Enter amount',
                                              hintStyle: TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey[400],
                                                fontFamily: 'Google Poppins',
                                              ),
                                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                              border: InputBorder.none,
                                            ),
                                            onChanged: (String value) {
                                              log.fetchBottlePriceCalculation(value);
                                            },
                                            validator: (value) {
                                              if (value == null || value.isEmpty) {
                                                return null;
                                              }
                                              int? bottleCount = int.tryParse(value);
                                              if (bottleCount != null && bottleCount <= 0) {
                                                return 'Please enter a valid number greater than zero';
                                              }
                                              return null;
                                            },
                                            onFieldSubmitted: (_) {
                                              FocusScope.of(context).requestFocus(_customerFormData.previousPrizeFocus);
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Padding(
                                          padding: EdgeInsets.only(left: 4, bottom: 4),
                                          child: Text(
                                            'Current Price',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                              color: Color(0xFF545454),
                                            ),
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
                                            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                            decoration: InputDecoration(
                                              hintText: 'Enter amount',
                                              hintStyle: TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey[400],
                                                fontFamily: 'Google Poppins',
                                              ),
                                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                              border: InputBorder.none,
                                            ),
                                            onChanged: (String value) {},
                                            validator: (value) {
                                              if (value == null || value.isEmpty) {
                                                return null;
                                              }
                                              int? bottleCount = int.tryParse(value);
                                              if (bottleCount != null && bottleCount < 0) {
                                                return 'Please enter a valid price';
                                              }
                                              return null;
                                            },
                                            onFieldSubmitted: (_) {
                                              _customerFormData.remarkFocus.requestFocus();
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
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
                                    hint: 'Select Supplier',
                                    options: log.getSupplierNames().isEmpty ? [] : log.getSupplierNames(),
                                    controller: log.currentSupplierController,
                                    focusNode: _customerFormData.currentSupplierFocus,
                                    nextFocusNode: _customerFormData.currentSupplierFocus,
                                    onOptionSelected: (String selection) {
                                      log.currentSupplierController.text = selection;
                                      FocusScope.of(context).requestFocus(_customerFormData.currentSupplierFocus);
                                    },
                                  ),
                                ],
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
                      const SizedBox(height: 16),
                    ] else ...[
                      // Corporate Layout
                      // Row 4 (Corporate): Floor/Room, Email, Authority Name
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: _buildFormField(
                                    controller: log.floorController,
                                    label: "Floor Number",
                                    hint: "Floor",
                                    isRequired: true,
                                    focusNode: _customerFormData.floorFocus,
                                    nextFocus: _customerFormData.roomNumberFocus,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: _buildFormField(
                                    controller: log.roomController,
                                    label: "Room Number",
                                    hint: "Room",
                                    isRequired: true,
                                    focusNode: _customerFormData.roomNumberFocus,
                                    nextFocus: _customerFormData.emailFocus,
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

                      // Row 5 (Corporate): Authority Number, Designation, TRN Number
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

                      // Row 6 (Corporate): Credit Customer Switch, Credit Limit (if Credit), Payment Mode (if Credit)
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
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500),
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
                                    value: log.selectedPaymentMode ?? (log.paymentModeOptions.isNotEmpty ? log.paymentModeOptions.first : ''),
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

                      // Row 7 (Corporate): Payment Term (if Credit)
                      if (log.isCreditCustomer) ...[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: buildDropdown(
                                label: 'Payment Term',
                                options: log.paymentTermOptions,
                                value: log.selectedPaymentTerm ?? (log.paymentTermOptions.isNotEmpty ? log.paymentTermOptions.first : ''),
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

                      // Row 8 (Corporate): Street Name, Landmark, Service Day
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
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildFormField(
                              controller: log.landMarkController,
                              label: "Landmark",
                              hint: "Enter landmark",
                              focusNode: _customerFormData.landmarkFocus,
                              nextFocus: _customerFormData.numberofDispenserFocus,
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

                      // Row 9 (Corporate): Required/In Hand Bottle, DND, Previous Weekly Consumption & Current Price (if New Connection)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _buildFormField(
                              controller: log.noOfDispenserController,
                              label: isNewCustomer ? "Required Bottle" : "In Hand Bottle",
                              hint: "Enter number of bottles",
                              focusNode: _customerFormData.numberofDispenserFocus,
                              nextFocus: isNewCustomer
                                  ? _customerFormData.weeklyConsumptionFocus
                                  : _customerFormData.remarkFocus,
                              keyboardType: TextInputType.number,
                              isNumeric: true,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Container(
                              height: 50,
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                                  Switch(
                                    value: log.isDoNotDisturb == "yes",
                                    onChanged: (value) {
                                      log.toggleDND(value ? "yes" : "no");
                                    },
                                    activeColor: const Color(0xFF3F9DD1),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          if (isNewCustomer) ...[
                            Expanded(
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Padding(
                                          padding: EdgeInsets.only(left: 4, bottom: 4),
                                          child: Text(
                                            'Previous Weekly Consumption',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                              color: Color(0xFF545454),
                                            ),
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
                                            decoration: InputDecoration(
                                              hintText: 'Enter amount',
                                              hintStyle: TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey[400],
                                                fontFamily: 'Google Poppins',
                                              ),
                                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                              border: InputBorder.none,
                                            ),
                                            onChanged: (String value) {
                                              log.fetchBottlePriceCalculation(value);
                                            },
                                            validator: (value) {
                                              if (value == null || value.isEmpty) {
                                                return null;
                                              }
                                              int? bottleCount = int.tryParse(value);
                                              if (bottleCount != null && bottleCount <= 0) {
                                                return 'Please enter a valid number greater than zero';
                                              }
                                              return null;
                                            },
                                            onFieldSubmitted: (_) {
                                              FocusScope.of(context).requestFocus(_customerFormData.previousPrizeFocus);
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Padding(
                                          padding: EdgeInsets.only(left: 4, bottom: 4),
                                          child: Text(
                                            'Current Price',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                              color: Color(0xFF545454),
                                            ),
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
                                            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                            decoration: InputDecoration(
                                              hintText: 'Enter amount',
                                              hintStyle: TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey[400],
                                                fontFamily: 'Google Poppins',
                                              ),
                                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                              border: InputBorder.none,
                                            ),
                                            onChanged: (String value) {},
                                            validator: (value) {
                                              if (value == null || value.isEmpty) {
                                                return null;
                                              }
                                              int? bottleCount = int.tryParse(value);
                                              if (bottleCount != null && bottleCount < 0) {
                                                return 'Please enter a valid price';
                                              }
                                              return null;
                                            },
                                            onFieldSubmitted: (_) {
                                              _customerFormData.remarkFocus.requestFocus();
                                            },
                                          ),
                                        ),
                                      ],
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

                      // Row 10 (Corporate): Current Supplier (if New Connection)
                      if (isNewCustomer) ...[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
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
                                    hint: 'Select Supplier',
                                    options: log.getSupplierNames().isEmpty ? [] : log.getSupplierNames(),
                                    controller: log.currentSupplierController,
                                    focusNode: _customerFormData.currentSupplierFocus,
                                    nextFocusNode: _customerFormData.currentSupplierFocus,
                                    onOptionSelected: (String selection) {
                                      log.currentSupplierController.text = selection;
                                      FocusScope.of(context).requestFocus(_customerFormData.currentSupplierFocus);
                                    },
                                  ),
                                ],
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
                  ],
                ),
                Consumer2<CustomerCareWebMainProvider, SalesExecutiveProvider>(
                    builder: (context32, tabProvider, salesPro, child) {
                  if (!isNewCustomer) {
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
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: Colors.grey.shade300),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.02),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                              salesPro.existingAccessoriesList, _customerFormData),
                        ],
                        const SizedBox(height: 15),
                      ],
                    );
                  } else {
                    return const SizedBox();
                  }
                }),

                // Column(
                //   crossAxisAlignment: CrossAxisAlignment.start,
                //   children: [
                //     Text_Widget(
                //       text: "Upload Photo",
                //       fontSize: font11,
                //       color: grey5454,
                //       fontweight: wt400,
                //     ),
                //     sizedBoxHT5,
                //     Consumer<CustomerCareWebMainProvider>(
                //       builder: (context, value12, child) {
                //         return value12.selectedNewConnectionImage != null
                //             ? Stack(
                //                 children: [
                //                   GestureDetector(
                //                     onTap: () {
                //                       value12.pickTicketImage(
                //                           context, "new_connection", "", 0);
                //                     },
                //                     child: Container(
                //                       padding: const EdgeInsets.symmetric(
                //                           vertical: 10),
                //                       height: height / 4,
                //                       width: width / 4,
                //                       // width: formElementWidth,
                //                       decoration: BoxDecoration(
                //                         color: whiteF4F4,
                //                         borderRadius: BorderRadius.circular(12),
                //                       ),
                //                       child: Image.memory(
                //                         value12.selectedNewConnectionImage!,
                //                         fit: BoxFit.contain,
                //                       ),
                //                     ),
                //                   ),
                //                   Positioned(
                //                     top: 4,
                //                     right: 4,
                //                     child: InkWell(
                //                       onTap: () {
                //                         value12
                //                             .clearSelectedImage(); // <-- you need to implement this in your provider
                //                       },
                //                       child: Container(
                //                         decoration: BoxDecoration(
                //                           color: Colors.black54,
                //                           shape: BoxShape.circle,
                //                         ),
                //                         padding: const EdgeInsets.all(4),
                //                         child: const Icon(
                //                           Icons.close,
                //                           size: 18,
                //                           color: Colors.white,
                //                         ),
                //                       ),
                //                     ),
                //                   ),
                //                 ],
                //               )
                //             : InkWell(
                //                 onTap: () {
                //                   value12.pickTicketImage(
                //                       context, "new_connection", "", 0);
                //                 },
                //                 child: Container(
                //                   padding: const EdgeInsets.symmetric(
                //                       horizontal: 10, vertical: 7),
                //                   height: height / 15.5,
                //                   width: width / 4,
                //                   // width: formElementWidth,
                //                   decoration: BoxDecoration(
                //                     color: blueDBF3,
                //                     borderRadius: BorderRadius.circular(12),
                //                   ),
                //                   child: Row(
                //                     mainAxisAlignment:
                //                         MainAxisAlignment.spaceBetween,
                //                     children: [
                //                       Align(
                //                         alignment: Alignment.centerLeft,
                //                         child: Text_Widget(
                //                           text: "Upload Photo",
                //                           fontSize: font11,
                //                           fontweight: wt400,
                //                           color: black1111,
                //                         ),
                //                       ),
                //                       const Icon(
                //                         Icons.add_photo_alternate_outlined,
                //                         color: violet3F9D,
                //                       )
                //                     ],
                //                   ),
                //                 ),
                //               );
                //       },
                //     ),
                //   ],
                // ),
                _buildFormField(
                  controller: log.remarkController,
                  label: "Remarks",
                  hint: "Enter any additional notes",
                  focusNode: _customerFormData.remarkFocus,
                  nextFocus: null,
                ),
                // 1. Delivery Date field
                Consumer<CustomerCareWebMainProvider>(
                  builder: (context, provider, child) {
                    return _buildFormField(
                      controller: _deliveryDateController,
                      label: "Delivery Date",
                      hint: "Select Delivery Date",
                      focusNode: FocusNode(),
                      readOnly: true,
                      isRequired: true,
                      onTap: () async {
                        final pickedDate = await showDatePicker(
                          context: context,
                          initialDate: provider.selectedDeliveryDate,
                          firstDate: DateTime.now().subtract(const Duration(days: 30)),
                          lastDate: DateTime.now().add(const Duration(days: 365)),
                        );
                        if (pickedDate != null) {
                          provider.setDeliveryDate(pickedDate);
                          _deliveryDateController.text = provider.formattedDeliveryDate;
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
                const SizedBox(height: 14),

                // 2. FOC Field for Watchman if applicable
                Consumer<CustomerCareWebMainProvider>(
                  builder: (context, provider, child) {
                    if (provider.selectedCustomerType == "Watchman") {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: _buildFormField(
                          controller: provider.customerfocController,
                          label: "Enter FOC",
                          hint: "Enter FOC",
                          focusNode: _customerFormData.customerfocFocus,
                          nextFocus: _customerFormData.focFocus,
                          isRequired: true,
                          keyboardType: TextInputType.number,
                          isNumeric: true,
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),

                // 3. Selected Products (always visible if not empty)
                Consumer<CustomerCareWebMainProvider>(
                  builder: (context, value, child) {
                    if (value.regionName.isEmpty) {
                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 12),
                        padding: const EdgeInsets.symmetric(
                            vertical: 40, horizontal: 24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                              color: const Color(0xFFE0E0E0), width: 1),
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

                    if (value.isLoadingProducts) {
                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 12),
                        padding: const EdgeInsets.symmetric(vertical: 48),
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

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        value.selectedProductsForCC.isNotEmpty
                            ? Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: List.generate(
                                    value.selectedProductsForCC.length,
                                    (index) {
                                  final product =
                                      value.selectedProductsForCC[index];

                                  if (product.productName ==
                                      "Empty Five Gallon Bottle") {
                                    return const SizedBox();
                                  }

                                  return Container(
                                    width: 500,
                                    constraints: const BoxConstraints(
                                        minHeight: 120),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 4, horizontal: 4),
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius:
                                          BorderRadius.circular(12),
                                      border: Border.all(
                                          color: Colors.black,
                                          width: 0.5),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 12),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment
                                                    .spaceBetween,
                                            children: [
                                              Flexible(
                                                child: Text_Widget(
                                                  text:
                                                      product.productName!,
                                                  fontSize: font12,
                                                  fontweight: wt600,
                                                  color: blue51C2,
                                                ),
                                              ),
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                    text: product.price,
                                                    fontSize: font12,
                                                    fontweight: wt600,
                                                    color: blue51C2,
                                                  ),
                                                  const SizedBox(width: 8),
                                                  InkWell(
                                                    onTap: () {
                                                      value.removeProduct(
                                                          index);
                                                    },
                                                    child: const Icon(
                                                      Icons.close,
                                                      color: Colors.red,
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
                                                      Icons.sell_outlined,
                                                      size: 17),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: "Qty",
                                                    fontSize: font12,
                                                    fontweight: wt600,
                                                    color: black1111,
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  SizedBox(
                                                    width: 400,
                                                    height: 50,
                                                    child: TextFormField(
                                                      controller: value
                                                          .selectedProducts[
                                                              index]
                                                          .proQuantity,
                                                      keyboardType: const TextInputType
                                                          .numberWithOptions(
                                                          decimal: true),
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
                                                          InputDecoration(
                                                        hintText:
                                                            "Enter quantity",
                                                        hintStyle: TextStyle(
                                                            color: Colors
                                                                .grey
                                                                .shade400,
                                                            fontSize:
                                                                font12),
                                                        isDense: true,
                                                        contentPadding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                vertical:
                                                                    8,
                                                                horizontal:
                                                                    10),
                                                        filled: true,
                                                        fillColor:
                                                            greyF4F4,
                                                        border:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8),
                                                          borderSide:
                                                              const BorderSide(
                                                                  color: Colors
                                                                      .black12),
                                                        ),
                                                        enabledBorder:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8),
                                                          borderSide:
                                                              const BorderSide(
                                                                  color: Colors
                                                                      .black26),
                                                        ),
                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8),
                                                          borderSide:
                                                              const BorderSide(
                                                                  color:
                                                                      blue3F9D),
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
                                                            double.tryParse(
                                                                    newValue) ??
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
                            : const SizedBox.shrink(),

                        sizedBoxHT10,
                        Container(
                          width: width,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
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
                                    value.regionName,
                                    "Five Gallon Bottle",
                                    value.fiveGallonListNew,
                                    width,
                                    height,
                                    context),
                                const SizedBox(height: 24),
                                _buildCategory(
                                    value.regionName,
                                    "Accessories",
                                    value.accessoriesListNew,
                                    width * 0.1,
                                    height,
                                    context),
                                const SizedBox(height: 24),
                                _buildCategory(
                                    value.regionName,
                                    "Pet Bottles",
                                    value.petBottlesListNew,
                                    width * 2,
                                    height,
                                    context),
                                const SizedBox(height: 24),
                                _buildCategory(
                                    value.regionName,
                                    "Others",
                                    value.othersListNew,
                                    width,
                                    height,
                                    context),
                                const SizedBox(height: 24),
                                _buildCategoryForCoupon(
                                    "Coupons",
                                    value.couponsListNewForPhoneOrder,
                                    width,
                                    height,
                                    context),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 32),

                // 4. Assign To section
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

                    final selectedRole = provider.jobRollsList.firstWhere(
                      (role) => role.isJobRollSelected == true,
                      orElse: () => JobRolls(
                        isJobRollSelected: false,
                        jobRollID: '',
                        jobRollName: 'No Role',
                      ),
                    );

                    String displayText = '';
                    if (selectedRole.isJobRollSelected) {
                      if (selectedRole.jobRollName == 'Route') {
                        displayText = provider.selectedPhoneOrderRouteId != null &&
                                provider.selectedPhoneOrderRouteId!.isNotEmpty
                            ? 'Route: ${provider.selectedPhoneOrderRouteId}'
                            : 'Route: Not selected';
                      } else if (selectedRole.jobRollName == 'Sales Manager') {
                        if (provider.selectedAgents.isNotEmpty) {
                          final names = provider.selectedAgents
                              .map((a) => a.agentName)
                              .join(', ');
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
                    }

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
                        if (selectedRole.isJobRollSelected && displayText.isNotEmpty)
                          Container(
                            margin: const EdgeInsets.only(top: 10),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF3F9DD1).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  color: const Color(0xFF3F9DD1).withOpacity(0.3)),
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
                          ),
                        const SizedBox(height: 16),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 32),

                // 5. Cancel and Submit Buttons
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
                        const SizedBox(
                          width: 15,
                        ),
                        Expanded(
                          flex: 2,
                          child: Consumer<CustomerCareWebMainProvider>(
                            builder: (context, log, child) {
                              return log.isSubmitting
                                  ? const Center(
                                      child: CircularProgressIndicator())
                                  : PrimaryButton_Widget(
                                      text: widget.isReassign
                                          ? 'Reassign'
                                          : (log.selectedCustomerType == "Watchman"
                                              ? "Request and Submit"
                                              : 'Submit'),
                                      onPressed: () async {
                                        final mobPro = Provider.of<MobileNumberProvider>(
                                          context,
                                          listen: false,
                                        );
                                        final String typedNumber =
                                            mobPro.mobileController.text.trim();

                                        if (typedNumber.isNotEmpty &&
                                            !mobPro.mobileNumbers.contains(typedNumber)) {
                                          mobPro.addMobileNumber(typedNumber);
                                          mobPro.mobileController.clear();
                                          if (mobPro.isPrimaryWhatsapp) {
                                            mobPro.setSingleWhatsappNo(typedNumber);
                                            log.whatsAppNumberController.text = typedNumber;
                                          }
                                        }

                                        log.toggleLandline(_isLandline);

                                        await log.updateMobileNumbers(
                                          mobPro.mobileNumbers,
                                          mobPro.selectedWhatsAppIndexes,
                                          [mobPro.manualWhatsappNumber ?? ''],
                                        );

                                        final validationResult = validateForm(log);
                                        if (validationResult['isValid']) {
                                          if (_formKey.currentState!.validate()) {
                                            final logPending = Provider.of<
                                                    PendingTasksProvider>(
                                                context,
                                                listen: false);
                                            await log.submitData(
                                                context,
                                                widget.id,
                                                widget.from,
                                                isReassign: widget.isReassign);
                                          }
                                        } else {
                                          validationResult['errors'].forEach((field, error) {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text(error),
                                                backgroundColor: Colors.red,
                                              ),
                                            );
                                          });
                                        }
                                      },
                                    );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),);
        },
      ),
    );
  }

  Widget _buildLeftColumn(CustomerCareWebMainProvider log) {
    return Column(
      children: [
        // Customer Type Dropdown
        // _buildCustomerTypeDropdown(log),
        // const SizedBox(height: 10),

        // Customer Name Field
        _buildFormField(
          controller: log.customerNameController,
          label: "Customer Name",
          hint: "Enter customer name",
          focusNode: _customerFormData.customerNameFocus,
          nextFocus: _customerFormData.mobileNumberFocus,
          isRequired: true,
          keyboardType: TextInputType.text,
        ),

        Column(
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 4, bottom: 4),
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
                focusNode: _customerFormData.customerTypeFocusNode,
                nextFocusNode: _customerFormData.customerNameFocus,
                options:
                    databaseProvider.customerTypeNames, // Changed this line
                onSelected: (String? selected) {
                  if (selected != null) {
                    databaseProvider.updateCustomerType(selected);
                  }
                },
              );
            }),
          ],
        ),
        Consumer<CustomerCareWebMainProvider>(builder: (context, log, child) {
          return log.selectedCustomerType == "Watchman"
              ? _buildFormField(
                  controller: log.customerfocController,
                  label: "Enter FOC",
                  hint: "Enter FOC",
                  focusNode: _customerFormData.customerfocFocus,
                  nextFocus: _customerFormData.focFocus,
                  isRequired: true,
                  keyboardType: TextInputType.number)
              : SizedBox();
        }),
        sizedBoxHT10,
        Consumer<CustomerCareWebMainProvider>(
            builder: (context, tabProvider, child) {
          return _buildFormField(
              controller: log.noOfDispenserController,
              // _customerFormData  .numberOfDispenseController,
              label: "Required Bottles",
              hint: "Enter number of bottles",
              focusNode: _customerFormData.numberofDispenserFocus,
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
                controller: log.floorController,
                // _customerFormData.floorController,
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
                  controller: log.roomController,
                  // _customerFormData.roomNumberController,
                  label: "Room Number",
                  hint: "Room",
                  focusNode: _customerFormData.roomNumberFocus,
                  nextFocus: pro.selectedIndex == 0
                      ? _customerFormData.currentSupplierFocus
                      : _customerFormData.weeklyConsumptionFocus,
                );
              }),
            ),
          ],
        ),

        // Mobile Number Form
        // MobileNumberForms(
        //   initialMobileNumbers: widget.existingMobileNumbers,
        //   initialSelectedWhatsAppIndexes: widget.existingWhatsAppIndexes,
        //   initialManualWhatsappNumbers: widget.existingManualWhatsApp,
        //   onNumbersChanged: (List<String> mobileNumbers, Set<int> whatsappIndexes, [List<String> manualWhatsappNumbers = const []]) {
        //     log.updateMobileNumbers(mobileNumbers, whatsappIndexes, manualWhatsappNumbers);
        //     // Handle the updated data
        //     print('Mobile Numbers: $mobileNumbers');
        //     print('WhatsApp Indexes: $whatsappIndexes');
        //     print('Manual WhatsApp: $manualWhatsappNumbers');
        //   },
        // ),
        //
        // // // WhatsApp Numbers Display
        // if (log.whatsappNumbers.isNotEmpty) _buildWhatsAppNumbersList(log),

        _buildFormField(
          controller: log.mobileNumberController,
          label: "Mobile Number",
          hint: "Enter Mobile Number",
          focusNode: _customerFormData.mobileNumberFocus,
          nextFocus: _customerFormData.whatsappNumberFocus,
          keyboardType: TextInputType.phone,
        ),
        _buildFormField(
          controller: log.whatsAppNumberController,
          label: "WhatsApp Number",
          hint: "Enter WhatsApp number",
          focusNode: _customerFormData.whatsappNumberFocus,
          nextFocus: _customerFormData.emailFocus,
          keyboardType: TextInputType.phone,
        ),

        const SizedBox(height: 16),
        Text(
          "Route",
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Color(0xFF545454),
          ),
        ),
        Consumer<CustomerCareWebMainProvider>(
            builder: (context3434, routeValue, child) {
          print("2222222222222222222222222222");

          print(routeValue.availableRoutes.length.toString() +
              "routeValue.availableRoutes.length");
          return routeValue.routesLoading
              ? CircularProgressIndicator()
              : KeyboardAutocompleteTextFieldNewForRoute(
                  hint: 'Select Route',
                  nextFocusNode: _customerFormData.locationFocus,
                  options: routeValue
                      .availableRoutes, // Use provider's availableRoutes
                  controller: routeValue.routeController,
                  focusNode: _customerFormData.routeFocus,
                  onOptionSelected: (RouteModel selection) async {
                    routeValue.setRoute(selection.routeNo, selection.routeId);
                    routeValue.setRouteSelection(selection.routeNo);
                    routeValue.getLocationByRoutesCC(
                        context, selection.routeNo);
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
        }),
      ],
    );
  }

  Widget _buildMiddleColumn(CustomerCareWebMainProvider log) {
    return Column(
      children: [
        // Location Selection
        _buildLocationSelection(log),
        const SizedBox(height: 15),

        // Building Name Selection
        _buildBuildingNameSelection(log),
        const SizedBox(height: 15),
        _buildFormField(
          controller: log.customerBuildingLocation,
          // controller: _customerFormData
          //     .buildingLocationController,
          label: "Building Location",
          hint: "Enter Building Location",
          focusNode: _customerFormData.buildingLocationFocus,
          nextFocus: _customerFormData.streetNameFocus,
          isRequired: true,
        ),
        _buildFormField(
          controller: log.streetNameController,
          // _customerFormData.streetNameController,
          label: "Street Name",
          hint: "Enter street name",
          focusNode: _customerFormData.streetNameFocus,
          nextFocus: _customerFormData.mainRoadFocus,
        ),

        _buildFormField(
          controller: log.mainRoadController,
          // _customerFormData.mainRoadController,
          label: "Main Road",
          hint: "Enter Main Road",
          focusNode: _customerFormData.mainRoadFocus,
          nextFocus: _customerFormData.landmarkFocus,
        ),
        _buildFormField(
          controller: log.landMarkController,
          // _customerFormData.landmarkController,
          label: "Landmark",
          hint: "Enter landmark",
          focusNode: _customerFormData.landmarkFocus,
          nextFocus: _customerFormData.buildingNameFocus,
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            Expanded(
              child: _buildFormField(
                controller: log.buildingNumberController,
                // _customerFormData
                //     .buildingNumberController,
                label: "Building Number",
                hint: "Number",
                focusNode: _customerFormData.buildingNumberFocus,
                nextFocus: _customerFormData.floorFocus,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildFormField(
                controller: log.floorController,
                // _customerFormData.floorController,
                label: "Floor",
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
                  controller: log.roomController,
                  // _customerFormData.roomNumberController,
                  label: "Room",
                  hint: "Room",
                  focusNode: _customerFormData.roomNumberFocus,
                  nextFocus: pro.selectedIndex == 0
                      ? _customerFormData.currentSupplierFocus
                      : _customerFormData.weeklyConsumptionFocus,
                );
              }),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRightColumn(CustomerCareWebMainProvider log) {
    return Column(
      children: [
        // Current Supplier and Consumption (Tab 0)
        Consumer<CustomerCareWebMainProvider>(
          builder: (context, tabProvider, child) {
            return widget.from == "New"
                ? Column(
                    children: [
                      _buildFormField(
                        controller: log.currentSupplierController,
                        label: "Current Supplier",
                        hint: "Enter supplier",
                        focusNode: _customerFormData.currentSupplierFocus,
                        nextFocus:
                            _customerFormData.currentWeeklyConsumptionFocus,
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
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          enabled: true,
                          decoration: InputDecoration(
                            hintText: 'Enter amount',
                            hintStyle: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[400],
                              fontFamily:
                                  'Google Popins', // Update to 'Poppins' if using GoogleFonts.poppins
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 14),
                            border: InputBorder.none,
                          ),
                          onChanged: (String value) {
                            print("onChanged triggered with value: $value");
                            log.fetchBottlePriceCalculation(value);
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
                              FocusScope.of(context).requestFocus(
                                  _customerFormData.bottlePrizeFocus);
                            }
                          },
                          onTap: () {
                            print("TextFormField tapped");
                          },
                        ),
                      ),
                    ],
                  )
                : const SizedBox();
          },
        ),

        // Weekly Consumption and Bottle Price
        _buildWeeklyConsumptionRow(log),

        Consumer<CustomerCareWebMainProvider>(
          builder: (context, tabProvider, child) {
            return widget.from == "New"
                ? _buildFormField(
                    controller: log.noOfDispenserController,
                    label: "Number Of Dispenser",
                    hint: "Enter number of dispenser",
                    focusNode: _customerFormData.numberofDispenserFocus,
                    nextFocus: _customerFormData.remarkFocus,
                    keyboardType: TextInputType.number,
                    isNumeric: true,
                  )
                : const SizedBox();
          },
        ),

        // Do Not Disturb Toggle
        _buildDoNotDisturbToggle(log),
      ],
    );
  }

  Widget _buildWhatsAppNumbersList(CustomerCareWebMainProvider log) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        const Text(
          'Selected WhatsApp Numbers',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Color(0xFF545454),
          ),
        ),
        const SizedBox(height: 4),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: log.whatsappNumbers.length,
          itemBuilder: (context, index) {
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.green.shade300),
              ),
              child: Text(log.whatsappNumbers[index]),
            );
          },
        ),
      ],
    );
  }

  Widget _buildRouteField({
    required String hint,
    required List<String> options,
    required TextEditingController controller,
    required Function(String) onOptionSelected,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Route',
          style: TextStyle(
            color: Color(0xFF545454),
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 5),
        KeyboardAutocompleteTextFieldNew(
          hint: hint,
          nextFocusNode: _customerFormData.locationFocus,
          options: options,
          controller: controller,
          focusNode: _customerFormData.routeFocus,
          onOptionSelected: onOptionSelected,
        ),
      ],
    );
  }

  Widget _buildRouteSelection(CustomerCareWebMainProvider log) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context34567, routeValue, child) {
        final selectedRegion = routeValue.regionName;

        return FutureBuilder<List<String>>(
          key: ValueKey(selectedRegion),
          future: routeValue.getRoutesByRegionCC(context, selectedRegion),
          builder: (context3, snapshot) {
            List<String> availableRoutes = [];

            if (snapshot.connectionState == ConnectionState.waiting) {
              return _buildRouteField(
                hint: 'Loading Routes...',
                options: [],
                controller: routeValue.routeController,
                onOptionSelected: (String selection) {},
              );
            }

            if (snapshot.hasData) {
              availableRoutes = snapshot.data!;
            }

            if (snapshot.hasError) {
              return _buildRouteField(
                hint: 'Error loading routes',
                options: [],
                controller: routeValue.routeController,
                onOptionSelected: (String selection) {},
              );
            }

            return _buildRouteField(
              hint: 'Select Route',
              options: availableRoutes,
              controller: routeValue.routeController,
              onOptionSelected: (String selection) async {
                routeValue.setRoute(selection, '');
                routeValue.setRouteSelection(selection);
                print("Selected route: $selection");

                try {
                  List<String> routesLocation = await routeValue
                      .getLocationByRoutesCC(context, selection);
                  print(
                      "Selected route: $selection, Available Locations: $routesLocation");
                } catch (e) {
                  print("Error fetching locations: $e");
                }
              },
            );
          },
        );
      },
    );
  }

  Widget _buildLocationSelection(CustomerCareWebMainProvider log) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, locValue, child) {
        final selectedRoute = locValue.routeNo;
        print("selectedRoute11111111111: $selectedRoute");

        return FutureBuilder<List<String>>(
          key: ValueKey(selectedRoute),
          future: locValue.getLocationByRoutesCC(context, selectedRoute),
          builder: (context, snapshot) {
            List<String> availableLoc = [];

            if (snapshot.connectionState == ConnectionState.waiting) {
              return _buildLocationField(
                hint: 'Loading Locations...',
                options: [],
                controller: locValue.locationController,
                onOptionSelected: (String selection) {},
                onTap: () {},
              );
            }

            if (snapshot.hasData && snapshot.data != null) {
              availableLoc = snapshot.data!;
            }

            if (snapshot.hasError) {
              return _buildLocationField(
                hint: 'Error loading locations',
                options: [],
                controller: locValue.locationController,
                onOptionSelected: (String selection) {},
                onTap: () {},
              );
            }

            return _buildLocationField(
              hint: 'Select Location',
              options: availableLoc,
              controller: locValue.locationController,
              onOptionSelected: (String selection) async {
                final routeValue = Provider.of<CustomerCareWebMainProvider>(
                    context,
                    listen: false);
                bool isRouteSelected =
                    routeValue.routeController.text.isNotEmpty;

                if (!isRouteSelected) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      backgroundColor: Colors.red,
                      content: Text('Please select a route first.'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                  return;
                }

                // locValue.setBuildingNAme(selection);
                locValue.setLocationSelection(selection);
                print("Selected location-----: $selection");

                try {
                  List locationBuildingNAme = await locValue
                      .getBuldingNameByLocationCC(context, selection);
                  print(
                      "Selected location--: $selection, Available Buildings: $locationBuildingNAme");
                } catch (e) {
                  print("Error fetching buildings: $e");
                }
              },
              onTap: () {
                final routeValue = Provider.of<CustomerCareWebMainProvider>(
                    context,
                    listen: false);
                bool isRouteSelected =
                    routeValue.routeController.text.isNotEmpty;

                if (!isRouteSelected) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      backgroundColor: Colors.red,
                      content: Text('Please select a route first.'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                  _customerFormData.locationFocus.unfocus();
                  return;
                }
                _customerFormData.locationFocus.requestFocus();
              },
            );
          },
        );
      },
    );
  }

  Widget _buildLocationField({
    required String hint,
    required List<String> options,
    required TextEditingController controller,
    required Function(String) onOptionSelected,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Location',
          style: TextStyle(
            color: Color(0xFF545454),
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 8),
        KeyboardAutocompleteTextFieldNew(
          hint: hint,
          nextFocusNode: _customerFormData.buildingLocationFocus,
          options: options,
          controller: controller,
          focusNode: _customerFormData.locationFocus,
          onOptionSelected: onOptionSelected,
          onTap: onTap,
        ),
      ],
    );
  }

  Widget _buildBuildingNameSelection(CustomerCareWebMainProvider log) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, nValue, child) {
        final selectedBuildingNAme = nValue.buildingName;
        return FutureBuilder<List<String>>(
          future:
              nValue.getBuldingNameByLocationCC(context, selectedBuildingNAme),
          builder: (context, snapshot) {
            List<String> availablenames = [];
            if (snapshot.hasData && snapshot.data != null) {
              availablenames = snapshot.data!;
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Building Name',
                  style: TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 5),
                Consumer<CustomerCareWebMainProvider>(
                  builder: (context, nValue, child) {
                    bool isLocationSelected =
                        nValue.locationController.text.isNotEmpty;

                    return KeyboardAutocompleteTextFieldNew(
                      hint: 'Select Building Name',
                      nextFocusNode: _customerFormData.buildingNumberFocus,
                      options: availablenames,
                      controller: nValue.buildingNameController,
                      focusNode: _customerFormData.buildingNameFocus,
                      onTap: () {
                        if (!isLocationSelected) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: Colors.red,
                              content: Text('Please select a location first.'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                          _customerFormData.buildingNameFocus.unfocus();
                          return;
                        }
                        _customerFormData.buildingNameFocus.requestFocus();
                      },
                      onOptionSelected: (String selection) {
                        if (!isLocationSelected) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: Colors.red,
                              content: Text('Please select a location first.'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                          return;
                        }

                        // nValue.setBuildingNAme(selection);
                        nValue.setBuildingNameSelection(selection);
                        String buildingId =
                            nValue.buildingIdMap[selection] ?? "";
                        nValue.setBuildingId(buildingId);
                        print("Selected buildingname-----: $selection");
                        print("Selected building ID: $buildingId");
                      },
                    );
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildWeeklyConsumptionRow(CustomerCareWebMainProvider log) {
    return Row(
      children: [
        Expanded(
          child: Consumer<CustomerCareWebMainProvider>(
            builder: (context, pro, child) {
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
                      child: Text(
                        'Weekly Consumption',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF545454),
                        ),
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
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        enabled: true,
                        decoration: InputDecoration(
                          hintText: 'Enter amount',
                          hintStyle: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[400],
                            fontFamily: 'Poppins',
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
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
                            FocusScope.of(context).requestFocus(
                                _customerFormData.bottlePrizeFocus);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 14),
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
                          color: Color(0xFF545454),
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 10),
                Consumer<CustomerCareWebMainProvider>(
                  builder: (context, pro, child) {
                    print(
                        "Bottle Price updated: ${pro.bottlePriceController.text}");
                    return Text(
                      '${pro.enquiryBottlePrice == 0 ? pro.waterPrice : pro.bottlePriceController.text.toString()} AED',
                      style: GoogleFonts.poppins(
                        textStyle: const TextStyle(
                          color: Color(0xFF000000),
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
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
    );
  }

  Widget _buildAccessoriesSection(CustomerCareWebMainProvider log) {
    return Column(
      children: [
        // Five Gallon Row
        Row(
          children: [
            Expanded(
              child: _buildFormField(
                controller: log.fiveGallonDepositController,
                label: "Five Gallon Deposit",
                hint: "Enter Count",
                focusNode: _customerFormData.fiveGalloneDepositFocusNode,
                nextFocus: _customerFormData.fiveGallonFacilityFocusNode,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildFormField(
                controller: log.fiveGallonFacilityController,
                label: "Five Gallon Facility",
                hint: "Enter Count",
                focusNode: _customerFormData.fiveGallonFacilityFocusNode,
                nextFocus: _customerFormData.miniDispenserSaleFocusNode,
              ),
            ),
          ],
        ),
        // Mini Dispenser Row
        Row(
          children: [
            Expanded(
              child: _buildFormField(
                controller: log.miniDispenserSaleController,
                label: "Mini Water Dispenser Sale",
                hint: "Enter Count",
                focusNode: _customerFormData.miniDispenserSaleFocusNode,
                nextFocus: _customerFormData.miniDispenserFacilityFocusNode,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildFormField(
                controller: log.miniDispenserFacilityController,
                label: "Mini Water Dispenser Facility",
                hint: "Enter Count",
                focusNode: _customerFormData.miniDispenserFacilityFocusNode,
                nextFocus: _customerFormData.hotCoolSaleFocusNode,
              ),
            ),
          ],
        ),
        // Hot & Cool Dispenser Row
        Row(
          children: [
            Expanded(
              child: _buildFormField(
                controller: log.hotCoolDispenserSaleController,
                label: "Hot & Cool Dispenser Sale",
                hint: "Enter Count",
                focusNode: _customerFormData.hotCoolSaleFocusNode,
                nextFocus: _customerFormData.hotCoolFacilityFocusNode,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildFormField(
                controller: log.hotCoolDispenserFacilityController,
                label: "Hot & Cool Dispenser Facility",
                hint: "Enter Count",
                focusNode: _customerFormData.hotCoolFacilityFocusNode,
                nextFocus: _customerFormData.manualPumpSaleFocusNode,
              ),
            ),
          ],
        ),
        // Manual Pump Row
        Row(
          children: [
            Expanded(
              child: _buildFormField(
                controller: log.manualPumpSaleController,
                label: "Manual Pump Sale",
                hint: "Enter Count",
                focusNode: _customerFormData.manualPumpSaleFocusNode,
                nextFocus: _customerFormData.manualPumpFacilityFocusNode,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildFormField(
                controller: log.manualPumpFacilityController,
                label: "Manual Pump Facility",
                hint: "Enter Count",
                focusNode: _customerFormData.manualPumpFacilityFocusNode,
                nextFocus: _customerFormData.bottleRackSaleFocusNode,
              ),
            ),
          ],
        ),
        // Bottle Rack Row
        Row(
          children: [
            Expanded(
              child: _buildFormField(
                controller: log.bottleRackSaleController,
                label: "Bottle Rack Sale",
                hint: "Enter Count",
                focusNode: _customerFormData.bottleRackSaleFocusNode,
                nextFocus: _customerFormData.bottleRackFacilityFocusNode,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildFormField(
                controller: log.bottleRackFacilityController,
                label: "Bottle Rack Facility",
                hint: "Enter Count",
                focusNode: _customerFormData.bottleRackFacilityFocusNode,
                nextFocus: _customerFormData.remarkFocus,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDoNotDisturbToggle(CustomerCareWebMainProvider log) {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(vertical: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
              onChanged: onChanged,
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
                prefixIcon: prefixIcon,
                suffixIcon: suffix,
              ),
              validator: validator ??
                  (isRequired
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
      ),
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
        print("asld,al,sdalsdalsd,asld");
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
                final priceData = item.productPrices[region] ??
                    ProductPrice(price: 0.0, offerPrice: 0.0, offPrice: 0.0);
                final price = priceData.price;
                print(priceData.price);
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

  Map<String, dynamic> validateForm(CustomerCareWebMainProvider log) {
    final Map<String, dynamic> validationResult = {
      'isValid': true,
      'errors': <String, String>{},
    };

    final isCorporate = log.selectedCustomerType == "Corporate Customer" ||
        log.selectedCustomerType == "Corporate" ||
        log.selectedCustomerType == "CORPORATE";

    if (_selectedRegion.isEmpty) {
      validationResult['isValid'] = false;
      validationResult['errors']['region'] = 'Please select a region';
    }

    if (log.selectedCustomerType.isEmpty) {
      validationResult['isValid'] = false;
      validationResult['errors']['customerType'] = 'Please select a customer type';
    }

    if (log.customerNameController.text.trim().isEmpty) {
      validationResult['isValid'] = false;
      validationResult['errors']['customerName'] = 'Customer name is required';
    }

    // Validate Primary Mobile Number
    final mobPro = Provider.of<MobileNumberProvider>(context, listen: false);
    if (mobPro.mobile1Controller.text.trim().isEmpty) {
      validationResult['isValid'] = false;
      validationResult['errors']['primaryMobileNumber'] = _isLandline
          ? 'Landline number is required'
          : 'Primary mobile number is required';
    } else if (_isLandline && mobPro.mobile1Controller.text.trim().length != 8) {
      validationResult['isValid'] = false;
      validationResult['errors']['primaryMobileNumber'] =
          'Landline phone number must be 8 digits';
    }

    // Validate Active Secondary Mobile Numbers
    if (_activeSecondaryIndexes.contains(1) && mobPro.mobile2Controller.text.trim().isEmpty) {
      validationResult['isValid'] = false;
      validationResult['errors']['secondMobileNumber'] = 'Second mobile number is required';
    }
    if (_activeSecondaryIndexes.contains(2) && mobPro.mobile3Controller.text.trim().isEmpty) {
      validationResult['isValid'] = false;
      validationResult['errors']['thirdMobileNumber'] = 'Third mobile number is required';
    }
    if (_activeSecondaryIndexes.contains(3) && mobPro.mobile4Controller.text.trim().isEmpty) {
      validationResult['isValid'] = false;
      validationResult['errors']['fourthMobileNumber'] = 'Fourth mobile number is required';
    }

    // Validate WhatsApp Number
    if (log.whatsAppNumberController.text.trim().isEmpty) {
      validationResult['isValid'] = false;
      validationResult['errors']['whatsappNumber'] = 'WhatsApp number is required';
    }

    // Location
    if (log.locationController.text.isEmpty) {
      validationResult['isValid'] = false;
      validationResult['errors']['location'] = 'Please select a location';
    }

    // Floor and Room
    if (log.floorController.text.trim().isEmpty) {
      validationResult['isValid'] = false;
      validationResult['errors']['floor'] = 'Floor number is required';
    }
    if (log.roomController.text.trim().isEmpty) {
      validationResult['isValid'] = false;
      validationResult['errors']['room'] = 'Room number is required';
    }

    // Email is mandatory (both corporate and non-corporate)
    if (log.emailController.text.trim().isEmpty) {
      validationResult['isValid'] = false;
      validationResult['errors']['email'] = 'Email is required';
    }

    // Service Days (Delivery Days) - Not mandatory
    // if (log.selectedDeliveryDays.isEmpty) {
    //   validationResult['isValid'] = false;
    //   validationResult['errors']['serviceDays'] = 'At least one delivery day is required';
    // }

    // FOC for Watchman
    if (log.selectedCustomerType == "Watchman") {
      if (log.customerfocController.text.trim().isEmpty) {
        validationResult['isValid'] = false;
        validationResult['errors']['foc'] = 'FOC count is required';
      }
    }

    if (isCorporate) {
      if (log.authorityNameController.text.trim().isEmpty) {
        validationResult['isValid'] = false;
        validationResult['errors']['authorityName'] = 'Authority name is required';
      }
      if (log.authorityNumberController.text.trim().isEmpty) {
        validationResult['isValid'] = false;
        validationResult['errors']['authorityNumber'] = 'Authority number is required';
      }
      if (log.designationController.text.trim().isEmpty) {
        validationResult['isValid'] = false;
        validationResult['errors']['designation'] = 'Designation is required';
      }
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
            builder: (context34, rValue, salesProvider, child) {
              return ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: rValue.regionList.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final region = rValue.regionList[index];
                  final isSelected =
                      region.regionName.trim() == rValue.regionName.trim();

                  return InkWell(
                    onTap: () async {
                      // ✅ Update region values safely
                      rValue.toggleRegion(region.regionName, region.regionId);
                      setState(() {
                        _selectedRegion = region.regionName;
                      });

                      // ✅ Load region-based data
                      List<String> regionRoutes = await rValue
                          .getRoutesByRegionCC(context, region.regionName);
                      print(
                          "Selected Region: ${region.regionName}, Available Routes: $regionRoutes");

                      rValue.fetchCoupons();
                      rValue.updateProductPricesForRegion(
                        region.regionName,
                      );
                      rValue.addDefaultFiveGallonBottle(
                        region.regionName,
                      );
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
                        color: isSelected ? Colors.blue : Colors.white,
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

  Widget buildDropdown({
    required String label,
    required List<String> options,
    required String value,
    required Function(String?) onChanged,
    bool isRequired = false,
  }) {
    // Validate that the value exists in options, or set to null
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

  Widget buildDeliveryDayDropdown(BuildContext context, TextEditingController serviceDayController) {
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
                        'Select Service Day(s)',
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

                // Selected Days Display (Chips)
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
                                null, // Always null to allow repeated selection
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
                              provider.addAllDeliveryDays(defaultDays);
                              serviceDayController.text =
                                  provider.selectedDeliveryDays.join(', ');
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
}


class MobileNumberForms extends StatefulWidget {
  final Function(List<String>, Set<int>, [List<String>]) onNumbersChanged;

  // Add these parameters for editing support
  final List<String>? initialMobileNumbers;
  final Set<int>? initialSelectedWhatsAppIndexes;
  final List<String>? initialManualWhatsappNumbers;

  MobileNumberForms({
    Key? key,
    required this.onNumbersChanged,
    this.initialMobileNumbers,
    this.initialSelectedWhatsAppIndexes,
    this.initialManualWhatsappNumbers,
  }) : super(key: key);

  @override
  State<MobileNumberForms> createState() => _MobileNumberFormsState();
}

class _MobileNumberFormsState extends State<MobileNumberForms> {
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _whatsappController = TextEditingController();
  final FocusNode _mobileFocus = FocusNode();
  final FocusNode _whatsappFocus = FocusNode();

  List<String> mobileNumbers = [];
  Set<int> selectedWhatsAppIndexes = {};
  List<String> manualWhatsappNumbers = [];
  String? lastSelectedWhatsAppNumber;

  @override
  void initState() {
    super.initState();
    _initializeWithExistingData();
  }

  // Initialize form with existing data when editing
  void _initializeWithExistingData() {
    if (widget.initialMobileNumbers != null) {
      mobileNumbers = List<String>.from(widget.initialMobileNumbers!);
    }

    if (widget.initialSelectedWhatsAppIndexes != null) {
      selectedWhatsAppIndexes =
          Set<int>.from(widget.initialSelectedWhatsAppIndexes!);
    }

    if (widget.initialManualWhatsappNumbers != null) {
      manualWhatsappNumbers =
          List<String>.from(widget.initialManualWhatsappNumbers!);
    }

    // Update parent with initial data
    if (mobileNumbers.isNotEmpty || manualWhatsappNumbers.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _updateParent();
      });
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

    // Calculate total WhatsApp numbers (selected + manual)
    int totalWhatsappNumbers =
        selectedWhatsAppIndexes.length + manualWhatsappNumbers.length;

    if (number.isNotEmpty &&
        number.length == 10 &&
        totalWhatsappNumbers < 2 &&
        !manualWhatsappNumbers.contains(number)) {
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
        manualWhatsappNumbers.add(number);
        _whatsappController.clear();
        lastSelectedWhatsAppNumber = null;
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

  // New method to edit mobile number
  void _editMobileNumber(int index, String currentNumber) {
    TextEditingController editController =
        TextEditingController(text: currentNumber);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Edit Mobile Number ${index + 1}'),
          content: TextFormField(
            controller: editController,
            keyboardType: TextInputType.phone,
            inputFormatters: [LengthLimitingTextInputFormatter(10)],
            decoration: const InputDecoration(
              hintText: 'Enter mobile number',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                String newNumber = editController.text.trim();
                if (newNumber.isNotEmpty &&
                    newNumber.length == 10 &&
                    newNumber != currentNumber &&
                    !mobileNumbers.contains(newNumber)) {
                  setState(() {
                    mobileNumbers[index] = newNumber;
                    // If this number was selected as WhatsApp, update the WhatsApp field
                    if (selectedWhatsAppIndexes.contains(index)) {
                      _whatsappController.text = newNumber;
                      lastSelectedWhatsAppNumber = newNumber;
                    }
                  });
                  _updateParent();
                  Navigator.of(context).pop();
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Enter a valid and unique 10-digit number'),
                    ),
                  );
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  // New method to edit manual WhatsApp number
  void _editManualWhatsappNumber(int index, String currentNumber) {
    TextEditingController editController =
        TextEditingController(text: currentNumber);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Edit WhatsApp Number'),
          content: TextFormField(
            controller: editController,
            keyboardType: TextInputType.phone,
            inputFormatters: [LengthLimitingTextInputFormatter(10)],
            decoration: const InputDecoration(
              hintText: 'Enter WhatsApp number',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                String newNumber = editController.text.trim();
                if (newNumber.isNotEmpty &&
                    newNumber.length == 10 &&
                    newNumber != currentNumber &&
                    !manualWhatsappNumbers.contains(newNumber) &&
                    !mobileNumbers.contains(newNumber)) {
                  setState(() {
                    manualWhatsappNumbers[index] = newNumber;
                  });
                  _updateParent();
                  Navigator.of(context).pop();
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                          'Enter a valid and unique 10-digit WhatsApp number'),
                    ),
                  );
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _updateParent() {
    widget.onNumbersChanged(
        mobileNumbers, selectedWhatsAppIndexes, manualWhatsappNumbers);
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
                      setState(() {
                        if (controller == _whatsappController &&
                            value.isNotEmpty) {
                          lastSelectedWhatsAppNumber = null;
                        }
                      });
                    },
                    decoration: InputDecoration(
                      hintText: hint,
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
    int totalWhatsappNumbers =
        selectedWhatsAppIndexes.length + manualWhatsappNumbers.length;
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
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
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

        // Display manually entered WhatsApp numbers with edit option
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
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.green.shade300),
                    ),
                    child: Row(
                      children: [
                        Expanded(child: Text(number)),
                        IconButton(
                          icon: const Icon(Icons.edit,
                              color: Colors.blue, size: 20),
                          onPressed: () =>
                              _editManualWhatsappNumber(index, number),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close,
                              color: Colors.red, size: 20),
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

        // List of mobile numbers with WhatsApp checkboxes and edit option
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
                          icon: const Icon(Icons.edit,
                              color: Colors.blue, size: 20),
                          onPressed: () => _editMobileNumber(index, number),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close,
                              color: Colors.red, size: 20),
                          onPressed: () {
                            setState(() {
                              mobileNumbers.removeAt(index);
                              selectedWhatsAppIndexes.remove(index);
                              selectedWhatsAppIndexes = selectedWhatsAppIndexes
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
                              if (totalWhatsappNumbers < 2) {
                                selectedWhatsAppIndexes.add(index);
                                _whatsappController.text = number;
                                lastSelectedWhatsAppNumber = number;
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        "You can only select up to 2 WhatsApp numbers in total."),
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

