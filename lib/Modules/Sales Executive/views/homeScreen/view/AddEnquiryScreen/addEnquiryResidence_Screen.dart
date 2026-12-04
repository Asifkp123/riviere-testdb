import 'dart:async';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';
import 'package:riviere/Services/PrefsHelper.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/New%20Customer/CustomAutoComplete_GM.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveHomeScreenProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/salesDetailsScreen_AddEnquirySE.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/showAddOtherProductsDialog.dart';

import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/widgets/petBottleEnquiry_Widget.dart';
import 'package:riviere/Modules/Sales%20Executive/widgets/petBottleCheckbox_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/emailDomainDropdown.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/customizedFormField2.dart';
import 'package:riviere/Widgets/enableSwitch_Widget.dart';
import 'package:riviere/Widgets/locationTextfield_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../GoogleMapLocation/locationPicker.dart';
import 'package:riviere/GoogleMapLocation/map_utils.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/showBottomSheerCustom.dart';
import 'package:riviere/Modules/Sales%20Executive/models/customerDetailsModel.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Widgets/DeliveryDaySelection_Widget.dart';

import '../../../../../Salesman/views/customerScreen/widgets/customerSalesDetails_screen.dart';

class AddEnquiryResidence_Screen extends StatefulWidget {
  String callType;
  String userId,
      userName,
      userPhone,
      customerPhone,
      region,
      regionId,
      fromWhere,
      enquiryId,
      loginUserType,
      route,
      from,
      taskId,
      customerId,
      logId;
  bool isFromTask;
  bool isFromCustReq;
  final String? acknowledgmentStatus;
  final GlobalKey<FormState> formKey;
  AddEnquiryResidence_Screen({
    super.key,
    required this.callType,
    required this.formKey,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.customerPhone,
    required this.region,
    required this.regionId,
    required this.fromWhere,
    required this.enquiryId,
    required this.loginUserType,
    required this.route,
    required this.from,
    required this.taskId,
    required this.customerId,
    required this.logId,
    required this.isFromTask,
    required this.isFromCustReq,
    this.acknowledgmentStatus,
  });

  @override
  State<AddEnquiryResidence_Screen> createState() =>
      _AddEnquiryResidence_ScreenState();
}

class _AddEnquiryResidence_ScreenState
    extends State<AddEnquiryResidence_Screen> {
  bool get _isSalesManager {
    final role = widget.loginUserType.trim().toLowerCase();
    return role == 'sales manager' || role == 'salesmanager';
  }

  late FocusNode nameFocusNode;
  late FocusNode phoneFocusNode;
  late FocusNode whatsappFocusNode;
  late FocusNode emailFocusNode;
  late FocusNode locationFocusNode;
  late FocusNode floorFocusNode;
  late FocusNode roomFocusNode;
  late FocusNode buildingLocationFocusNode;
  late FocusNode requiredBottlesFocusNode;
  late FocusNode bottlePriceFocusNode;

  final Map<int, FocusNode> alternatePhoneFocusNodes = {};
  final GlobalKey<FormState> formKeyBottomSheet = GlobalKey<FormState>();
  List<String> phoneNumbers = [];
  Timer? _phoneDebounce;
  FocusNode getAlternativePhoneFocusNode(int index) {
    if (!alternatePhoneFocusNodes.containsKey(index)) {
      alternatePhoneFocusNodes[index] = FocusNode();
    }
    return alternatePhoneFocusNodes[index]!;
  }

  @override
  void initState() {
    super.initState();
    nameFocusNode = FocusNode();
    phoneFocusNode = FocusNode();
    whatsappFocusNode = FocusNode();
    emailFocusNode = FocusNode();
    locationFocusNode = FocusNode();
    floorFocusNode = FocusNode();
    roomFocusNode = FocusNode();
    buildingLocationFocusNode = FocusNode();
    requiredBottlesFocusNode = FocusNode();
    bottlePriceFocusNode = FocusNode();
  }

  @override
  void dispose() {
    nameFocusNode.dispose();
    phoneFocusNode.dispose();
    whatsappFocusNode.dispose();
    emailFocusNode.dispose();
    locationFocusNode.dispose();
    floorFocusNode.dispose();
    roomFocusNode.dispose();
    buildingLocationFocusNode.dispose();
    requiredBottlesFocusNode.dispose();
    bottlePriceFocusNode.dispose();
    for (var node in alternatePhoneFocusNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  void _requestFocusForFirstInvalidField(
      BuildContext context, SalesExecutiveProvider provider) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (provider.enquiryCustomerNameCt.text.isEmpty) {
        FocusScope.of(context).requestFocus(nameFocusNode);
      } else if (provider.customerPhoneControllers[0].text.isEmpty) {
        FocusScope.of(context).requestFocus(phoneFocusNode);
      } else {
        bool altFocused = false;
        for (int i = 1; i < provider.customerPhoneControllers.length; i++) {
          if (provider.customerPhoneControllers[i].text.isEmpty) {
            FocusScope.of(context)
                .requestFocus(getAlternativePhoneFocusNode(i));
            altFocused = true;
            break;
          }
        }
        if (!altFocused) {
          if (provider.enquiryCustomerWhatsappCt.text.isEmpty) {
            FocusScope.of(context).requestFocus(whatsappFocusNode);
          } else if (!provider.isOneTimeCustomer &&
              provider.enquiryCustomerEmailCt.text.isEmpty) {
            FocusScope.of(context).requestFocus(emailFocusNode);
          } else if (!provider.isOneTimeCustomer &&
              provider.enquiryCustomerEmailCt.text.isNotEmpty &&
              !RegExp(r'^[^@]+@[^@]+\.[^@]+')
                  .hasMatch(provider.enquiryCustomerEmailCt.text)) {
            FocusScope.of(context).requestFocus(emailFocusNode);
          } else if (!provider.isOneTimeCustomer &&
              provider.enquiryCustomerFloorCt.text.isEmpty) {
            FocusScope.of(context).requestFocus(floorFocusNode);
          } else if (!provider.isOneTimeCustomer &&
              provider.enquiryCustomerRoomNumberCt.text.isEmpty) {
            FocusScope.of(context).requestFocus(roomFocusNode);
          } else if (!provider.isExistingCustomer &&
              !provider.isPetBottleCustomer &&
              !provider.isOneTimeCustomer &&
              !_isSalesManager &&
              (provider.enquiryCustomerRequiredBottleCt.text.isEmpty ||
                  (int.tryParse(
                              provider.enquiryCustomerRequiredBottleCt.text) ??
                          0) <=
                      0)) {
            FocusScope.of(context).requestFocus(requiredBottlesFocusNode);
          } else if (!provider.isExistingCustomer &&
              !_isSalesManager &&
              (provider.enquiryCustomerWaterPriceCt.text.isEmpty ||
                  (double.tryParse(provider.enquiryCustomerWaterPriceCt.text) ??
                          0.0) <=
                      0.0)) {
            FocusScope.of(context).requestFocus(bottlePriceFocusNode);
          }
        }
      }
    });
  }

  bool _hasEmptyMandatoryTextFields(SalesExecutiveProvider provider) {
    if (provider.enquiryCustomerNameCt.text.isEmpty) return true;
    if (provider.customerPhoneControllers[0].text.isEmpty) return true;
    for (int i = 1; i < provider.customerPhoneControllers.length; i++) {
      if (provider.customerPhoneControllers[i].text.isEmpty) return true;
    }
    if (provider.enquiryCustomerWhatsappCt.text.isEmpty) return true;
    if (!provider.isOneTimeCustomer &&
        provider.enquiryCustomerEmailCt.text.isEmpty) return true;
    if (!provider.isOneTimeCustomer &&
        provider.enquiryCustomerEmailCt.text.isNotEmpty &&
        !RegExp(r'^[^@]+@[^@]+\.[^@]+')
            .hasMatch(provider.enquiryCustomerEmailCt.text)) return true;
    if (!provider.isOneTimeCustomer &&
        provider.enquiryCustomerFloorCt.text.isEmpty) return true;
    if (!provider.isOneTimeCustomer &&
        provider.enquiryCustomerRoomNumberCt.text.isEmpty) return true;
    if (!provider.isExistingCustomer &&
        !provider.isPetBottleCustomer &&
        !provider.isOneTimeCustomer &&
        !_isSalesManager &&
        (provider.enquiryCustomerRequiredBottleCt.text.isEmpty ||
            (int.tryParse(provider.enquiryCustomerRequiredBottleCt.text) ??
                    0) <=
                0)) return true;
    if (!provider.isExistingCustomer &&
        !_isSalesManager &&
        (provider.enquiryCustomerWaterPriceCt.text.isEmpty ||
            (double.tryParse(provider.enquiryCustomerWaterPriceCt.text) ??
                    0.0) <=
                0.0)) return true;
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final formKey = widget.formKey;
    final callType = widget.callType;
    final userId = widget.userId;
    final userName = widget.userName;
    final userPhone = widget.userPhone;
    final customerPhone = widget.customerPhone;
    final region = widget.region;
    final regionId = widget.regionId;
    final fromWhere = widget.fromWhere;
    final enquiryId = widget.enquiryId;
    final loginUserType = widget.loginUserType;
    final route = widget.route;
    final from = widget.from;
    final taskId = widget.taskId;
    final customerId = widget.customerId;
    final logId = widget.logId;
    final isFromTask = widget.isFromTask;
    final isFromCustReq = widget.isFromCustReq;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // print(from + ' FKRFMRF ');
    // print(fromWhere + ' FsdsdsdsdKRFMRF ');
    print(loginUserType + ' FsdsasasadsdsdKRFMRF ');
    return Form(
      key: formKey,
      child: Column(
        children: [
          const SizedBox(
            height: 22,
          ),
          Consumer<SalesExecutiveProvider>(
              builder: (context12, provider, child) {
            return TextFormField_Widget(
              focusNode: nameFocusNode,
              controller: provider.enquiryCustomerNameCt,
              showMandatoryIcon: true,
              inputFormatters: [
                CapitalizeFirstLetterFormatter(),
              ],
              title: "Residence Customer Name",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
            );
          }),
          SizedBox(
            width: double.infinity,
            child: Wrap(
              spacing: 0.0,
              runSpacing: 0.0,
              alignment: WrapAlignment.start,
              runAlignment: WrapAlignment.start,
              direction: Axis.horizontal,
              children: [
                Consumer<SalesExecutiveProvider>(
                  builder: (context45, value, child) {
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Transform.scale(
                          scale: 0.9,
                          child: Checkbox(
                            value: value.isBachelor,
                            onChanged: value.isOneTimeCustomer
                                ? null
                                : (bool? value1) {
                                    value.toggleBachelor(value1!);
                                  },
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4.0),
                            ),
                            activeColor: blue3F9D,
                            checkColor: Colors.white,
                            side: BorderSide(
                              color: value.isOneTimeCustomer
                                  ? grey9F9F.withOpacity(0.4)
                                  : grey9F9F,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: value.isOneTimeCustomer
                              ? null
                              : () {
                                  value.toggleBachelor(!value.isBachelor);
                                },
                          child: Text('Bachelor',
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                color: value.isOneTimeCustomer
                                    ? grey9F9F
                                    : black0000,
                                fontWeight: wt500,
                                fontSize: font12,
                              ))),
                        )
                      ],
                    );
                  },
                ),
                Consumer<SalesExecutiveProvider>(
                  builder: (context7, value, child) {
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Transform.scale(
                          scale: 0.9,
                          child: Checkbox(
                            value: value.isExistingCustomer,
                            onChanged: value.isOneTimeCustomer
                                ? null
                                : (bool? value1) {
                                    value.existingCustomer(value1!);
                                  },
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4.0),
                            ),
                            activeColor: blue3F9D,
                            checkColor: Colors.white,
                            side: BorderSide(
                              color: value.isOneTimeCustomer
                                  ? grey9F9F.withOpacity(0.4)
                                  : grey9F9F,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: value.isOneTimeCustomer
                              ? null
                              : () {
                                  value.existingCustomer(
                                      !value.isExistingCustomer);
                                },
                          child: Text('Existing Customer',
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                color: value.isOneTimeCustomer
                                    ? grey9F9F
                                    : black0000,
                                fontWeight: wt500,
                                fontSize: font12,
                              ))),
                        )
                      ],
                    );
                  },
                ),
                const PetBottleCheckbox_Widget(),
                const OneTimeCustomerCheckbox_Widget(),
              ],
            ),
          ),
          Consumer<SalesExecutiveProvider>(
            builder: (context12, provider, child) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Row(
                            children: [
                              Text(
                                provider.isLandline
                                    ? "Landline Number"
                                    : "Primary Mobile Number",
                                style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                        color: grey5454,
                                        fontSize: font12,
                                        fontWeight: wt400)),
                              ),
                              Text(
                                ' *',
                                style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                        color: red04700,
                                        fontSize: font13,
                                        fontWeight: wt400)),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 2),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: whiteFFFF,
                          ),
                          child: IntlPhoneField(
                            disableLengthCheck: provider.isLandline,
                            key: Key(provider.primaryCountryCodeISO),
                            focusNode: phoneFocusNode,
                            initialCountryCode: provider.primaryCountryCodeISO,
                            languageCode: 'en',
                            keyboardType: TextInputType.phone,
                            controller: provider.customerPhoneControllers[0],
                            showDropdownIcon: true,
                            dropdownIconPosition: IconPosition.trailing,

                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(
                                  provider.isLandline ? 8 : 15),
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
                            style: GoogleFonts.poppins(
                              fontSize: font12,
                              fontWeight: wt400,
                              color: black0000,
                            ),
                            decoration: InputDecoration(
                              hintText: provider.isLandline
                                  ? 'Enter landline number'
                                  : 'Enter mobile number',
                              counterText: '',
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 1, horizontal: 10),
                              border: const OutlineInputBorder(
                                borderSide: BorderSide.none,
                              ),
                            ),
                            onCountryChanged: (country) {
                              provider.setPrimaryCountryCode(
                                  '+${country.dialCode}', country.code);
                            },
                            // onChanged: (phone) {
                            //   provider.validateRoomAndPhones(changedPhoneIndex: 0);
                            //   if (provider.isSameAsMobile) {
                            //     provider.updateWhatsAppNumber(phone.number);
                            //   }
                            // },
                            onChanged: (phone) {
                              if (provider.isSameAsMobile) {
                                provider.updateWhatsAppNumber(phone.number);
                              }
                              _phoneDebounce?.cancel();
                              _phoneDebounce =
                                  Timer(const Duration(milliseconds: 500), () {
                                provider.validateRoomAndPhones(
                                    changedPhoneIndex: 0);
                              });
                            },
                            validator: (phone) {
                              if (phone == null || phone.number.isEmpty) {
                                return provider.isLandline
                                    ? "Please enter Landline Number"
                                    : "Please enter Primary Mobile Number";
                              }
                              if (provider.isLandline &&
                                  phone.number.length != 8) {
                                return "Landline Phone Number validation Limit to 8";
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 15),
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: provider.addNewPhoneField,
                    ),
                  ),
                ],
              );
            },
          ),
          Consumer<SalesExecutiveProvider>(
            builder: (context12, provider, child) {
              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: provider.customerPhoneControllers.length - 1,
                itemBuilder: (context, index) {
                  final realIndex = index + 1;
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 10),
                            Padding(
                              padding: const EdgeInsets.only(left: 16.0),
                              child: Row(
                                children: [
                                  Text(
                                    "Alternate Mobile Number($realIndex)",
                                    style: GoogleFonts.poppins(
                                        textStyle: TextStyle(
                                            color: grey5454,
                                            fontSize: font12,
                                            fontWeight: wt400)),
                                  ),
                                  Text(
                                    ' *',
                                    style: GoogleFonts.poppins(
                                        textStyle: TextStyle(
                                            color: red04700,
                                            fontSize: font13,
                                            fontWeight: wt400)),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: whiteFFFF,
                              ),
                              child: IntlPhoneField(
                                disableLengthCheck: false,
                                key: Key(
                                    "${realIndex}_${provider.alternateCountryCodesISO[realIndex - 1]}"),
                                focusNode:
                                    getAlternativePhoneFocusNode(realIndex),
                                initialCountryCode: provider
                                    .alternateCountryCodesISO[realIndex - 1],
                                languageCode: 'en',
                                keyboardType: TextInputType.phone,
                                controller: provider
                                    .customerPhoneControllers[realIndex],
                                showDropdownIcon: true,
                                dropdownIconPosition: IconPosition.trailing,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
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
                                style: GoogleFonts.poppins(
                                  fontSize: font12,
                                  fontWeight: wt400,
                                  color: black0000,
                                ),
                                decoration: const InputDecoration(
                                  counterText: '',
                                  contentPadding: EdgeInsets.symmetric(
                                      vertical: 1, horizontal: 10),
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                onCountryChanged: (country) {
                                  provider.setAlternateCountryCode(
                                      realIndex - 1,
                                      '+${country.dialCode}',
                                      country.code);
                                },
                                // onChanged: (phone) {
                                //   provider.validateRoomAndPhones(changedPhoneIndex: realIndex);
                                // },
                                onChanged: (phone) {
                                  _phoneDebounce?.cancel();
                                  _phoneDebounce = Timer(
                                      const Duration(milliseconds: 500), () {
                                    provider.validateRoomAndPhones(
                                        changedPhoneIndex: realIndex);
                                  });
                                },
                                validator: (phone) {
                                  if (phone == null || phone.number.isEmpty) {
                                    return 'Please enter your phone number';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () => provider.removePhoneField(realIndex),
                      ),
                    ],
                  );
                },
              );
            },
          ),
          Consumer<SalesExecutiveProvider>(
            builder: (context58, provider, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8.0, vertical: 4.0),
                    child: Wrap(
                      spacing: 16,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Checkbox(
                              value: provider.isLandline
                                  ? false
                                  : provider.isSameAsMobile,
                              onChanged: provider.isLandline
                                  ? null
                                  : (value) => provider
                                      .toggleSameAsMobileNumber(value ?? false),
                            ),
                            Text(
                              'Same as Whatsapp Number',
                              style: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                  fontSize: 13,
                                  color: provider.isLandline
                                      ? Colors.grey
                                      : black0000,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Checkbox(
                              value: provider.isLandline,
                              onChanged: (value) =>
                                  provider.toggleLandline(value ?? false),
                            ),
                            Text(
                              'Landline Number',
                              style: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                  fontSize: 13,
                                  color: black0000,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.only(left: 16.0),
                        child: Row(
                          children: [
                            Text(
                              "WhatsApp Number",
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                      color: grey5454,
                                      fontSize: font12,
                                      fontWeight: wt400)),
                            ),
                            Text(
                              ' *',
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                      color: red04700,
                                      fontSize: font13,
                                      fontWeight: wt400)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 2),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: whiteFFFF,
                        ),
                        child: IntlPhoneField(
                          disableLengthCheck: false,
                          key: Key(provider.whatsAppCountryCodeISO),
                          focusNode: whatsappFocusNode,
                          initialCountryCode: provider.whatsAppCountryCodeISO,
                          languageCode: 'en',
                          keyboardType: TextInputType.phone,
                          controller: provider.enquiryCustomerWhatsappCt,
                          enabled: !provider.isSameAsMobile,
                          showDropdownIcon: true,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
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
                          dropdownIconPosition: IconPosition.trailing,
                          style: GoogleFonts.poppins(
                            fontSize: font12,
                            fontWeight: wt400,
                            color: black0000,
                          ),
                          decoration: const InputDecoration(
                            counterText: '',
                            contentPadding: EdgeInsets.symmetric(
                                vertical: 1, horizontal: 10),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                          ),
                          onCountryChanged: (country) {
                            provider.setWhatsAppCountryCode(
                                '+${country.dialCode}', country.code);
                          },
                          // onChanged: (phone) {
                          //   provider.validateRoomAndPhones(changedPhoneIndex: 999);
                          // },
                          onChanged: (phone) {
                            _phoneDebounce?.cancel();
                            _phoneDebounce =
                                Timer(const Duration(milliseconds: 500), () {
                              provider.validateRoomAndPhones(
                                  changedPhoneIndex: 999);
                            });
                          },
                          validator: (phone) {
                            if (phone == null || phone.number.isEmpty) {
                              return 'Please enter your WhatsApp number';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
          Consumer<SalesExecutiveProvider>(
              builder: (context12, provider, child) {
            return TextFormField_Widget(
                focusNode: emailFocusNode,
                controller: provider.enquiryCustomerEmailCt,
                showMandatoryIcon: !provider.isOneTimeCustomer,
                title: "Email",
                keyboardType: TextInputType.emailAddress,
                suffixIcon: EmailDomainDropdown(
                  controller: provider.enquiryCustomerEmailCt,
                  focusNode: emailFocusNode,
                ),
                validator: (value) {
                  if (!provider.isOneTimeCustomer &&
                      (value == null || value.isEmpty)) {
                    return 'Please enter email';
                  } else if (value != null && value.isNotEmpty) {
                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                      return 'Please enter a valid email';
                    }
                  }
                  return null;
                });
          }),
          const SizedBox(
            height: 5,
          ),
          Consumer<SalesExecutiveProvider>(
              builder: (context12, provider, child) {
            final isNewLocation = provider.isNewLocation();

            return Column(
              children: [
                TextFormField_Widget(
                  focusNode: locationFocusNode,
                  onPressed: () {
                    provider.setSelectedLocation();
                    showLocationBottomSheet(
                        context,
                        provider.enquiryCustomerLocationCt.text,
                        provider.selectedRoute,
                        region,
                        formKeyBottomSheet);
                    _phoneDebounce?.cancel();
                    _phoneDebounce =
                        Timer(const Duration(milliseconds: 500), () {
                      provider.checkFiveFieldSameCustomer();
                    });
                  },
                  readOnly: true,
                  controller: provider.enquiryCustomerLocationCt,
                  showMandatoryIcon: !provider.isOneTimeCustomer,
                  title: "Location",
                  validator: (value) {
                    if (!provider.isOneTimeCustomer) {
                      if (value == null || value.isEmpty) {
                        return 'Please select your Location';
                      }
                    }
                    return null;
                  },
                ),
                if (provider.isLocationLoading)
                  const Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Row(
                      children: [
                        SizedBox(
                          height: 12,
                          width: 12,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: blue008E,
                          ),
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Loading locations...",
                          style: TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                if (isNewLocation)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(top: 8, bottom: 8),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade50,
                      border: Border.all(color: Colors.amber.shade300),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.warning_amber_rounded,
                            color: Colors.amber.shade800, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            "Location '${provider.enquiryCustomerLocationCt.text}' is not registered under this route and region.",
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: Colors.amber.shade900,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            );
          }),
          Consumer<SalesExecutiveProvider>(
              builder: (context12, provider, child) {
            return TextFormField_Widget(
              onPressed: () {
                provider.setSelectedBuildingNameOrNumber(from: "NAME");

                showBuildingNameBottomSheet(
                    context,
                    provider.selectedRoute,
                    region,
                    provider.enquiryCustomerBuildingNameCt.text,
                    formKeyBottomSheet);
                // provider.checkFiveFieldSameCustomer();
                _phoneDebounce?.cancel();
                _phoneDebounce = Timer(const Duration(milliseconds: 500), () {
                  provider.checkFiveFieldSameCustomer();
                });
              },
              readOnly: true,
              controller: provider.enquiryCustomerBuildingNameCt,
              showMandatoryIcon: false,
              title: "Building Name",
              validator: (_) => null,
            );
          }),
          const SizedBox(
            height: 5,
          ),
          Consumer<SalesExecutiveProvider>(
              builder: (context15, provider, child) {
            final isNewBuilding = provider.isNewBuilding();

            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Consumer<SalesExecutiveProvider>(
                          builder: (context12, provider, child) {
                        return TextFormField_Widget(
                          onPressed: () {
                            provider.setSelectedBuildingNameOrNumber(
                                from: "NUMBER");
                            showBuildingNumberBottomSheet(
                              context,
                              provider.selectedRoute,
                              region,
                              provider.enquiryCustomerBuildingNumberCt.text,
                              formKeyBottomSheet,
                            );
                            // provider.checkFiveFieldSameCustomer();
                            _phoneDebounce?.cancel();
                            _phoneDebounce =
                                Timer(const Duration(milliseconds: 500), () {
                              provider.checkFiveFieldSameCustomer();
                            });
                          },
                          readOnly: true,
                          controller: provider.enquiryCustomerBuildingNumberCt,
                          showMandatoryIcon: false,
                          title: "Building Number",
                          validator: (_) => null,
                        );
                      }),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 15.0),
                        child: Consumer<SalesExecutiveProvider>(
                            builder: (context12, provider, child) {
                          return provider.isOneTimeCustomer
                              ? const SizedBox.shrink()
                              : DeliveryDaySelectionButton_Widget(
                                  provider: provider,
                                  isMandatory: !_isSalesManager,
                                );
                        }),
                      ),
                    ),
                  ],
                ),
                if (provider.isBuildingLoading)
                  const Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Row(
                      children: [
                        SizedBox(
                          height: 12,
                          width: 12,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: blue008E,
                          ),
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Loading buildings...",
                          style: TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                if (isNewBuilding)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(top: 8, bottom: 8),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade50,
                      border: Border.all(color: Colors.amber.shade300),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.warning_amber_rounded,
                            color: Colors.amber.shade800, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            "Building '${provider.enquiryCustomerBuildingNameCt.text}' (No: ${provider.enquiryCustomerBuildingNumberCt.text}) is not registered.",
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: Colors.amber.shade900,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            );
          }),
          Consumer<SalesExecutiveProvider>(
            builder: (context, provider, child) {
              return SelectedDeliveryDaysChips_Widget(provider: provider);
            },
          ),
          const SizedBox(height: 10),
          Consumer<SalesExecutiveProvider>(builder: (context14, value3, child) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: TextFormField2_Widget(
                      focusNode: floorFocusNode,
                      controller: value3.enquiryCustomerFloorCt,
                      showMandatoryIcon: !value3.isOneTimeCustomer,
                      textCapitalization: TextCapitalization.characters,
                      title: "Floor",
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(5),
                      ],
                      onChanged: (value) async {
                        value3.enquiryCustomerRoomNumberCt.clear();
                        // value3.checkFiveFieldSameCustomer();
                        _phoneDebounce?.cancel();
                        _phoneDebounce =
                            Timer(const Duration(milliseconds: 500), () {
                          value3.checkFiveFieldSameCustomer();
                        });
                      },
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter your Floor';
                      //   }
                      //   return null;
                      // },
                      validator: (value) {
                        if (!value3.isOneTimeCustomer) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your Floor';
                          }
                        }
                        return null;
                      }),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 15.0,
                    ),
                    child: Column(
                      children: [
                        TextFormField2_Widget(
                            focusNode: roomFocusNode,
                            controller: value3.enquiryCustomerRoomNumberCt,
                            textCapitalization: TextCapitalization.characters,
                            showMandatoryIcon: !value3.isOneTimeCustomer,
                            title: "Room Number",
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(10),
                            ],
                            // onChanged: (value) async {
                            //   value3.validateRoomAndPhones();
                            //   value3.checkFiveFieldSameCustomer();
                            // },
                            onChanged: (value) async {
                              _phoneDebounce?.cancel();
                              _phoneDebounce =
                                  Timer(const Duration(milliseconds: 500), () {
                                value3.validateRoomAndPhones();
                                value3.checkFiveFieldSameCustomer();
                              });
                            },
                            // validator: (value) {
                            //   if (value == null || value.isEmpty) {
                            //     return 'Please enter your Room Number';
                            //   }
                            //   return null;
                            // },
                            validator: (value) {
                              if (!value3.isOneTimeCustomer) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your Room Number';
                                }
                              }
                              return null;
                            }),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }),
          const SizedBox(
            height: 10,
          ),
          Consumer<SalesExecutiveProvider>(builder: (context15, value3, child) {
            return Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: Row(
                children: [
                  Text(
                    "Building Location",
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: grey5454,
                            fontSize: font13,
                            fontWeight: wt400)),
                  ),
                  sizedBoxWT3,
                  (value3.isOneTimeCustomer || _isSalesManager)
                      ? const SizedBox.shrink()
                      : Text(
                          ' *',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  color: red04700,
                                  fontSize: font13,
                                  fontWeight: wt400)),
                        )
                ],
              ),
            );
          }),
          const SizedBox(
            height: 2,
          ),
          Consumer<SalesExecutiveProvider>(
              builder: (context12, provider, child) {
            return LocationTextfield_Widget(
              focusNode: buildingLocationFocusNode,
              controller: provider.enquiryCustomerBuildingLocationCt,
              readOnly: true,
              showLinkIcon: true,
              latitude: provider.enquiryBuildingLocationLatitude,
              longitude: provider.enquiryBuildingLocationLongitude,
              onLocationPicked:
                  (LatLng location, String address, String streetName) {
                provider.pickLocationLatAndLong(location, address);
                provider.enquiryCustomerStreetCt.text = streetName;
                Navigator.pop(context);
              },
              onPressed: () {
                callNext(
                    DetailedMapScreen(
                      initialLocation: (provider
                                      .enquiryBuildingLocationLatitude !=
                                  0 &&
                              provider.enquiryBuildingLocationLongitude != 0)
                          ? LatLng(provider.enquiryBuildingLocationLatitude,
                              provider.enquiryBuildingLocationLongitude)
                          : parseLatLngFromUrlOrText(
                              provider.enquiryCustomerBuildingLocationCt.text),
                      initialAddress:
                          provider.enquiryCustomerBuildingLocationCt.text,
                      onLocationPicked:
                          (LatLng location, String address, String streetName) {
                        print("jnvdjnvidinvi $address");
                        provider.pickLocationLatAndLong(location, address);
                        provider.enquiryCustomerStreetCt.text = streetName;
                        Navigator.pop(context);
                      },
                    ),
                    context);
              },
              onMapPressed: () {
                callNext(
                    DetailedMapScreen(
                      initialLocation: (provider
                                      .enquiryBuildingLocationLatitude !=
                                  0 &&
                              provider.enquiryBuildingLocationLongitude != 0)
                          ? LatLng(provider.enquiryBuildingLocationLatitude,
                              provider.enquiryBuildingLocationLongitude)
                          : parseLatLngFromUrlOrText(
                              provider.enquiryCustomerBuildingLocationCt.text),
                      initialAddress:
                          provider.enquiryCustomerBuildingLocationCt.text,
                      onLocationPicked:
                          (LatLng location, String address, String streetName) {
                        print("jnvdjnvidinvi $address");
                        provider.pickLocationLatAndLong(location, address);
                        provider.enquiryCustomerStreetCt.text = streetName;
                        Navigator.pop(context);
                      },
                    ),
                    context);
              },
              // validator: (value) {
              //   if (value == null || value.isEmpty) {
              //     return 'Please select Building Location';
              //   }
              //   return null;
              // },
              validator: (value) {
                if (!provider.isOneTimeCustomer && !_isSalesManager) {
                  if (value == null || value.isEmpty) {
                    return 'Please select Building Location';
                  }
                }
                return null;
              },
            );
          }),
          Consumer<SalesExecutiveProvider>(
              builder: (context586, provider, child) {
            return TextFormField_Widget(
              controller: provider.enquiryCustomerStreetCt,
              showMandatoryIcon: false,
              title: "Street Name ",
              validator: (value) {
                // if (value == null || value.isEmpty) {
                //   return 'Please enter your Street name';
                // }
                return null;
              },
            );
          }),
          Consumer<SalesExecutiveProvider>(
              builder: (context586, provider, child) {
            return TextFormField_Widget(
              controller: provider.enquiryCustomerMainRoadCt,
              title: "Main Road",
              showMandatoryIcon: false,
              validator: (value) {
                // if (value == null || value.isEmpty) {
                //   return 'Please enter your Main Road name';
                // }
                return null;
              },
            );
          }),
          Consumer<SalesExecutiveProvider>(
              builder: (context56, provider, child) {
            return TextFormField_Widget(
              controller: provider.enquiryCustomerLandmarkCt,
              title: "Landmark",
              showMandatoryIcon: false,
              validator: (value) {
                // if (value == null || value.isEmpty) {
                //   return 'Please enter your Landmark';
                // }
                return null;
              },
            );
          }),
          const SizedBox(
            height: 15,
          ),
          Consumer<SalesExecutiveProvider>(
            builder: (context, salesExPro, child) {
              return Container(
                // padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                // decoration: BoxDecoration(
                //   borderRadius: BorderRadius.circular(8),
                //   color: whiteFFFF,
                //   // border: Border.all(color: grey.withOpacity(0.3)),
                // ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          salesExPro.updateCustomerVatType('INCLUDING');
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 4, vertical: 7),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(17),
                            color: whiteFFFF,
                            // border: Border.all(color: grey.withOpacity(0.3)),
                          ),
                          child: Row(
                            children: [
                              Radio<String>(
                                value: 'INCLUDING',
                                groupValue: salesExPro.customerVatType,
                                onChanged: (String? value) {
                                  if (value != null) {
                                    salesExPro.updateCustomerVatType(value);
                                  }
                                },
                                activeColor: blue8ED0,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                visualDensity: VisualDensity.compact,
                              ),
                              Text_Widget(
                                text: 'Including Customer',
                                fontSize: font11,
                                color: Colors.black,
                                fontweight: FontWeight.w500,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                        child: InkWell(
                      onTap: () {
                        salesExPro.updateCustomerVatType('EXCLUDING');
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 7),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(17),
                          color: whiteFFFF,
                          // border: Border.all(color: grey.withOpacity(0.3)),
                        ),
                        child: Row(
                          children: [
                            Radio<String>(
                              value: 'EXCLUDING',
                              groupValue: salesExPro.customerVatType,
                              onChanged: (String? value) {
                                if (value != null) {
                                  salesExPro.updateCustomerVatType(value);
                                }
                              },
                              activeColor: blue8ED0,
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                              visualDensity: VisualDensity.compact,
                            ),
                            Text_Widget(
                              text: 'Excluding Customer',
                              fontSize: font11,
                              color: Colors.black,
                              fontweight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ),
                    ))
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          Consumer<SalesExecutiveProvider>(builder: (context7, value, child) {
            return !value.isExistingCustomer
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   children: [
                      //     Expanded(
                      //       child: Consumer<SalesExecutiveProvider>(
                      //           builder: (context34,value4,child) {
                      //             return TextFormField2_Widget(
                      //               inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      //               keyboardType: TextInputType.number,
                      //               controller:value4. enquiryCustomerRequiredBottleCt,
                      //               showMandatoryIcon: !provider.isOneTimeCustomer,
                      //               title: "Required Bottles",
                      //               onChanged: (String value){
                      //                 value4.fetchBottlePriceCalculation(value);
                      //               },
                      //               validator: (value) {
                      //                 if (value == null || value.isEmpty) {
                      //                   return 'Please enter Bottle Count';
                      //                 }
                      //                 int? bottleCount = int.tryParse(value);
                      //                 if (bottleCount == null || bottleCount <= 0) {
                      //                   return 'Please enter a valid number greater than zero';
                      //                 }
                      //                 return null;
                      //               },
                      //             );
                      //           }
                      //       ),
                      //     ),
                      //     Expanded(
                      //       child: Padding(
                      //         padding: const EdgeInsets.only(left: 20.0),
                      //         child: Column(
                      //           crossAxisAlignment: CrossAxisAlignment.start,
                      //           children: [
                      //             Consumer<SalesExecutiveProvider>(
                      //                 builder: (context55,saleExPro,child) {
                      //                   return Text(
                      //                     "Bottle Price (${saleExPro.waterPrice} AED)",
                      //                     style: GoogleFonts.poppins(
                      //                         textStyle: TextStyle(
                      //                             color: grey5454,
                      //                             fontSize: font13,
                      //                             fontWeight: wt400)),
                      //                   );
                      //                 }
                      //             ),
                      //             sizedBoxHT10,
                      //             Consumer<SalesExecutiveProvider>(
                      //                 builder: (context55,saleExPro,child) {
                      //                   return Text(
                      //                     '${saleExPro.enquiryBottlePrice==0?
                      //                     saleExPro.waterPrice:saleExPro.enquiryBottlePrice} AED',
                      //                     style: GoogleFonts.poppins(
                      //                         textStyle: TextStyle(
                      //                             color: black0000,
                      //                             fontSize: font13,
                      //                             fontWeight: wt400)),
                      //                   );
                      //                 }
                      //             )
                      //           ],
                      //         ),
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// 🔹 Required Bottles Field (Starting of row)
                          Expanded(
                            child: Consumer<SalesExecutiveProvider>(
                              builder: (context, value4, child) {
                                print(value4.availableDepositPrices);
                                print("value4.availableDepositPrices");

                                return TextFormField2_Widget(
                                  focusNode: requiredBottlesFocusNode,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly
                                  ],
                                  keyboardType: TextInputType.number,
                                  controller:
                                      value4.enquiryCustomerRequiredBottleCt,
                                  showMandatoryIcon:
                                      !value4.isPetBottleCustomer &&
                                          !value4.isOneTimeCustomer &&
                                          !_isSalesManager,
                                  title: "Required Bottles",
                                  onChanged: (String value) {
                                    _phoneDebounce?.cancel();
                                    _phoneDebounce = Timer(
                                        const Duration(milliseconds: 500), () {
                                      value4.fetchBottlePriceCalculation(value);
                                    });
                                  },
                                  validator: (value) {
                                    if (!value4.isPetBottleCustomer &&
                                        !value4.isOneTimeCustomer &&
                                        !_isSalesManager) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please enter Bottle Count';
                                      }
                                      int? bottleCount = int.tryParse(value);
                                      if (bottleCount == null ||
                                          bottleCount <= 0) {
                                        return 'Please enter a valid number greater than zero';
                                      }
                                    }
                                    return null;
                                  },
                                );
                              },
                            ),
                          ),

                          const SizedBox(width: 20),

                          Expanded(
                            child: Consumer<SalesExecutiveProvider>(
                              builder: (context, value5, child) {
                                return TextFormField2_Widget(
                                  focusNode: bottlePriceFocusNode,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(
                                        RegExp(r'^\d*\.?\d*$'))
                                  ],
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                          decimal: true),
                                  controller:
                                      value5.enquiryCustomerWaterPriceCt,
                                  showMandatoryIcon:
                                      !value5.isOneTimeCustomer &&
                                          !_isSalesManager,
                                  title: "Bottle Price (AED)",
                                  validator: (value) {
                                    if (!_isSalesManager) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please enter Bottle Price';
                                      }
                                      double? bottlePrice =
                                          double.tryParse(value);
                                      if (bottlePrice == null ||
                                          bottlePrice <= 0) {
                                        return 'Please enter a valid price greater than zero';
                                      }
                                    }
                                    return null;
                                  },
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      Consumer<SalesExecutiveProvider>(
                        builder: (context, value4, child) {
                          if (value4.availableDepositPrices.isEmpty) {
                            return const SizedBox.shrink();
                          }
                          return SizedBox(
                            width: double.infinity,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT8,
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text_Widget(
                                    text: 'Select Deposit Option',
                                    fontSize: font12,
                                    fontweight: wt600,
                                    color: grey5454,
                                  ),
                                ),
                                sizedBoxHT6,
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  physics: const BouncingScrollPhysics(),
                                  clipBehavior: Clip.none,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: value4.availableDepositPrices
                                        .map((priceVal) {
                                      final isSelected =
                                          (value4.fiveGallonBottlePrice ==
                                              priceVal);
                                      final labelText =
                                          "${priceVal.toStringAsFixed(priceVal.truncateToDouble() == priceVal ? 0 : 2)} AED";
                                      return GestureDetector(
                                        onTap: () {
                                          value4.selectDepositPrice(priceVal);
                                        },
                                        child: AnimatedContainer(
                                          duration:
                                              const Duration(milliseconds: 200),
                                          margin:
                                              const EdgeInsets.only(right: 8),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 6),
                                          decoration: BoxDecoration(
                                            color: isSelected
                                                ? const Color(0xFF2C3F9D)
                                                : const Color(0xFFF4F5F7),
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            border: Border.all(
                                              color: isSelected
                                                  ? const Color(0xFF2C3F9D)
                                                  : const Color(0xFFE2E8F0),
                                              width: isSelected ? 1.5 : 1.0,
                                            ),
                                            boxShadow: isSelected
                                                ? [
                                                    BoxShadow(
                                                      color: const Color(
                                                              0xFF2C3F9D)
                                                          .withValues(
                                                              alpha: 0.25),
                                                      blurRadius: 6,
                                                      offset:
                                                          const Offset(0, 2),
                                                    )
                                                  ]
                                                : null,
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                isSelected
                                                    ? Icons.check_circle_rounded
                                                    : Icons
                                                        .radio_button_unchecked_rounded,
                                                size: 14,
                                                color: isSelected
                                                    ? Colors.white
                                                    : Colors.grey.shade500,
                                              ),
                                              const SizedBox(width: 5),
                                              Text(
                                                labelText,
                                                style: TextStyle(
                                                  color: isSelected
                                                      ? Colors.white
                                                      : const Color(0xFF2D3748),
                                                  fontSize: 12,
                                                  fontWeight: isSelected
                                                      ? wt600
                                                      : wt500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ),
                                sizedBoxHT8,
                              ],
                            ),
                          );
                        },
                      ),
                      Consumer<SalesExecutiveProvider>(
                          builder: (context34, value4, child) {
                        return Row(
                          children: [
                            Expanded(
                              child: TextFormField_Widget(
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                keyboardType: TextInputType.number,
                                controller: value4.enquiryCustomerFOCBottleCt,
                                showMandatoryIcon: false,
                                title: "FOC Bottles",
                                onChanged: (String value) {
                                  _phoneDebounce?.cancel();
                                  _phoneDebounce = Timer(
                                      const Duration(milliseconds: 500), () {
                                    value4.fetchBottlePriceCalculation(value);
                                    value4.notifyListeners();
                                  });
                                },
                                validator: (value) {
                                  return null;
                                },
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextFormField_Widget(
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                keyboardType: TextInputType.number,
                                controller:
                                    value4.enquiryCustomerMarketingFOCBottleCt,
                                showMandatoryIcon: false,
                                title: "M-FOC Bottles",
                                onChanged: (String value) {
                                  // value4.notifyListeners();
                                },
                                validator: (value) {
                                  return null;
                                },
                              ),
                            ),
                          ],
                        );
                      }),
                      const SizedBox(height: 10),
                      const PetBottleEnquiry_Widget(),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.only(left: 16.0),
                        child: Row(
                          children: [
                            Text(
                              "Follow Up Date",
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                      color: grey5454,
                                      fontSize: font13,
                                      fontWeight: wt400)),
                            ),
                            sizedBoxWT3,
                            Text(
                              ' *',
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                      color: red04700,
                                      fontSize: font13,
                                      fontWeight: wt400)),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Consumer<SalesExecutiveProvider>(
                          builder: (context23, provider, child) {
                        return CalendarTextfield_Widget(
                          controller: provider.enquiryCustomerFollowUpDateCt,
                        );
                      }),
                      const SizedBox(height: 13),
                      Container(
                        padding: const EdgeInsets.only(
                          left: 16.0,
                        ),
                        height: height / 18.7,
                        width: width / 1,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: whiteFFFF,
                        ),
                        child: Consumer<SalesExecutiveProvider>(
                            builder: (context12, provider, child) {
                          return Row(
                            //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.do_not_disturb_on,
                                    color: Colors.red,
                                    size: width / 24,
                                  ),
                                  const SizedBox(width: 5),
                                  Text_Widget(
                                      text: 'Do Not Disturb', fontSize: font12)
                                ],
                              ),
                              const Spacer(),
                              EnableSwitch_Widget(
                                onSwitchChanged: (val) async {
                                  if (val) {
                                    final confirmed = await showDialog<bool>(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (_) => AlertDialog(
                                        backgroundColor: Colors.white,
                                        title: Text(
                                          'Enable DND?',
                                          style: GoogleFonts.poppins(
                                              textStyle: TextStyle(
                                                  fontSize: font14,
                                                  fontWeight: wt500,
                                                  color: Colors.black)),
                                        ),
                                        content: Text(
                                          'Are you sure you want to enable DND?',
                                          style: GoogleFonts.poppins(
                                              textStyle: TextStyle(
                                                  fontSize: font14,
                                                  fontWeight: wt400,
                                                  color: Colors.black)),
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(_, false),
                                            child: Text('Cancel',
                                                style: GoogleFonts.poppins(
                                                    textStyle: TextStyle(
                                                        fontSize: font15,
                                                        fontWeight: wt400,
                                                        color: Colors.blue))),
                                          ),
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(_, true),
                                            child: Text('Confirm',
                                                style: GoogleFonts.poppins(
                                                    textStyle: TextStyle(
                                                        fontSize: font15,
                                                        fontWeight: wt400,
                                                        color: Colors.red))),
                                          ),
                                        ],
                                      ),
                                    );
                                    if (confirmed != true) return;
                                  }
                                  provider.setDndStatus(val);
                                },
                              ),
                            ],
                          );
                        }),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Consumer<SalesExecutiveProvider>(
                          builder: (context12, provider, child) {
                        return TextFormField_Widget(
                          controller: provider.enquiryCustomerRemarkCt,
                          keyboardType: TextInputType.multiline,
                          title: "Remarks",
                          validator: (value) {
                            return null;
                          },
                        );
                      }),
                      const SizedBox(
                        height: 12,
                      ),
                      Container(
                        padding: const EdgeInsets.all(14),
                        color: const Color.fromARGB(255, 230, 247, 255),
                        child: Column(
                          children: [
                            Consumer<SalesExecutiveProvider>(
                                builder: (context12, provider, child) {
                              return TextFormField_Widget(
                                onPressed: () {
                                  provider.setSelectedCurrentSupplier();
                                  showCurrentSupplierBottomSheet(
                                      context,
                                      provider.selectedRoute,
                                      region,
                                      provider.enquiryCustomerCurrentSupplierCt
                                          .text,
                                      formKeyBottomSheet);
                                },
                                readOnly: true,
                                controller:
                                    provider.enquiryCustomerCurrentSupplierCt,
                                showMandatoryIcon: false,
                                title: "Current Supplier",
                                validator: (value) {
                                  return null;
                                },
                              );
                            }),
                            Consumer<SalesExecutiveProvider>(
                                builder: (context152, provider, child) {
                              return TextFormField_Widget(
                                controller:
                                    provider.enquiryCustomerCurrentPrizeCt,
                                title: "Current Price",
                                keyboardType: TextInputType.phone,
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(6),
                                ],
                                validator: (value) {
                                  return null;
                                },
                              );
                            }),
                            Consumer<SalesExecutiveProvider>(
                                builder: (context125, provider, child) {
                              return TextFormField_Widget(
                                controller: provider
                                    .enquiryCustomerCurrentWeeklyConsumptionCt,
                                title: "Current Weekly Consumption",
                                keyboardType: TextInputType.phone,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(10),
                                ],
                                validator: (value) {
                                  return null;
                                },
                              );
                            }),
                          ],
                        ),
                      ),
                      sizedBoxHT15,
                      Consumer<SalesExecutiveProvider>(
                        builder: (context, provider, child) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF1F8FF),
                                  borderRadius: BorderRadius.circular(14),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.blue.withOpacity(0.10),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: TextFormField(
                                  controller:
                                      provider.enquiryCustomerReferralCodeCt,
                                  onChanged:
                                      provider.onReferralCodeChanged, // NEW
                                  validator: (value) => null,
                                  style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF0D47A1),
                                  ),
                                  decoration: InputDecoration(
                                    labelText: "Referral Code",
                                    labelStyle: GoogleFonts.poppins(
                                      fontSize: 13,
                                      color: const Color(0xFF1565C0),
                                    ),
                                    prefixIcon: const Icon(
                                      Icons.badge_outlined,
                                      color: Color(0xFF1976D2),
                                    ),
                                    filled: true,
                                    fillColor: Colors.transparent,
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 16),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: const BorderSide(
                                          color: Color(0xFF90CAF9), width: 1.2),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: const BorderSide(
                                          color: Color(0xFF1976D2), width: 2),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: const BorderSide(
                                          color: Colors.red, width: 1.2),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: const BorderSide(
                                          color: Colors.red, width: 2),
                                    ),
                                  ),
                                ),
                              ),

                              // NEW: staff name box, expand down
                              AnimatedSize(
                                duration: const Duration(milliseconds: 250),
                                curve: Curves.easeInOut,
                                alignment: Alignment.topCenter,
                                child: _buildReferralStaffBox(provider),
                              ),
                            ],
                          );
                        },
                      ),
                      sizedBoxHT15,
                    ],
                  )
                : Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(bottom: 15),
                        padding: const EdgeInsets.only(
                          left: 16.0,
                        ),
                        height: height / 18.7,
                        width: width / 1,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: whiteFFFF,
                        ),
                        child: Consumer<SalesExecutiveProvider>(
                            builder: (context12, provider, child) {
                          return Row(
                            //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.do_not_disturb_on,
                                    color: Colors.red,
                                    size: width / 24,
                                  ),
                                  const SizedBox(width: 5),
                                  Text_Widget(
                                      text: 'Do Not Disturb', fontSize: font12)
                                ],
                              ),
                              const Spacer(),
                              EnableSwitch_Widget(
                                onSwitchChanged: (value) {
                                  provider.setDndStatus(value);
                                },
                              ),
                            ],
                          );
                        }),
                      ),
                      Consumer<SalesExecutiveProvider>(
                        builder: (context, value5, child) {
                          return TextFormField2_Widget(
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                  RegExp(r'^\d*\.?\d*$'))
                            ],
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: true),
                            controller: value5.enquiryCustomerWaterPriceCt,
                            showMandatoryIcon: !value5.isOneTimeCustomer,
                            title: "Customer Price (AED)",
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter Customer Price';
                              }
                              double? bottlePrice = double.tryParse(value);
                              if (bottlePrice == null || bottlePrice <= 0) {
                                return 'Please enter a valid price greater than zero';
                              }
                              // if (value5.regionWaterPrice > 0 && bottlePrice < value5.regionWaterPrice) {
                              //   return 'Price cannot be less than ${value5.regionWaterPrice} AED';
                              // }
                              return null;
                            },
                          );
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Text_Widget(
                            text: 'Five Gallon Bottle  ',
                            fontSize: font14,
                            fontweight: wt500,
                            color: blue3F9D,
                          )
                        ],
                      ),
                      Consumer<SalesExecutiveProvider>(
                          builder: (context14, value3, child) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: TextFormField2_Widget(
                                controller: value3.existingDepositCt,
                                showMandatoryIcon: false,
                                title: "Deposit",
                                keyboardType: TextInputType.phone,
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(5),
                                ],
                                validator: (value) {
                                  return null;
                                },
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: 15.0,
                                ),
                                child: TextFormField2_Widget(
                                  controller: value3.existingFacilityCt,
                                  showMandatoryIcon: false,
                                  title: "Facility",
                                  keyboardType: TextInputType.phone,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(5),
                                  ],
                                  validator: (value) {
                                    // if (value == null || value.isEmpty) {
                                    //   return 'Please enter your Room Number';
                                    // }
                                    return null;
                                  },
                                ),
                              ),
                            ),
                          ],
                        );
                      }),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Text_Widget(
                            text: 'Accessories',
                            fontSize: font14,
                            fontweight: wt500,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                      Consumer<SalesExecutiveProvider>(
                          builder: (context14, value3, child) {
                        return ListView.builder(
                            shrinkWrap: true,
                            itemCount: value3.existingAccessoriesList.length,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (BuildContext context5, int index) {
                              var item = value3.existingAccessoriesList[index];
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Text_Widget(
                                    text: item.productName,
                                    fontSize: font14,
                                    fontweight: wt400,
                                    color: Colors.black,
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: TextFormField2_Widget(
                                          controller: item.productSaleQuantity,
                                          showMandatoryIcon: false,
                                          title: "Sale",
                                          keyboardType: TextInputType.phone,
                                          inputFormatters: [
                                            LengthLimitingTextInputFormatter(5),
                                          ],
                                          validator: (value) {
                                            return null;
                                          },
                                        ),
                                      ),
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 15.0,
                                          ),
                                          child: TextFormField2_Widget(
                                            keyboardType: TextInputType.phone,
                                            inputFormatters: [
                                              LengthLimitingTextInputFormatter(
                                                  5)
                                            ],
                                            controller:
                                                item.productFacilityQuantity,
                                            showMandatoryIcon: false,
                                            title: "Facility",
                                            validator: (value) {
                                              // if (value == null || value.isEmpty) {
                                              //   return 'Please enter your Room Number';
                                              // }
                                              return null;
                                            },
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              );
                            });
                      }),
                      const SizedBox(
                        height: 15,
                      ),
                    ],
                  );
          }),
          // sizedBoxHT10,
          Consumer<SalesExecutiveProvider>(builder: (context7, value, child) {
            return value.isExistingCustomer
                ? Consumer3<SalesExecutiveProvider, MainProvider,
                        SalesManProvider>(
                    builder: (context523, value3, mainPro, salesmanPro, child) {
                    return value3.isEnquiryLoading
                        ? const SizedBox(
                            height: 28,
                            width: 28,
                            child: CircularProgressIndicator(
                              color: blue0DED,
                            ))
                        : Column(
                            children: [
                              const PetBottleEnquiry_Widget(),
                              const SizedBox(height: 15),
                              SizedBox(
                                width: width,
                                child: SecondaryButton_Widget(
                                  text: ((widget.acknowledgmentStatus ??
                                              value3
                                                  .taskAcknowledgmentStatus) ==
                                          'ACCEPTED')
                                      ? 'Save & Continue'
                                      : 'Save',
                                  onPressed: () {
                                    if (value3.isPetBottleCustomer) {
                                      var selectedProducts = value3
                                          .petBottleList
                                          .where(
                                              (product) => product.isSelected)
                                          .toList();
                                      if (selectedProducts.isEmpty) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                                'Please select at least one pet bottle product'),
                                            behavior: SnackBarBehavior.floating,
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                        return;
                                      }
                                    }
                                    if (value3
                                            .customerPhoneControllers.isEmpty ||
                                        value3.customerPhoneControllers[0].text
                                            .trim()
                                            .isEmpty) {
                                      FocusScope.of(context)
                                          .requestFocus(phoneFocusNode);
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(value3.isLandline
                                              ? 'Please enter Landline Number'
                                              : 'Please enter Primary Mobile Number'),
                                          behavior: SnackBarBehavior.floating,
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }
                                    if (value3.isLandline &&
                                        value3.customerPhoneControllers[0].text
                                                .trim()
                                                .length !=
                                            8) {
                                      FocusScope.of(context)
                                          .requestFocus(phoneFocusNode);
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              'Landline Phone Number validation Limit to 8'),
                                          behavior: SnackBarBehavior.floating,
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }
                                    for (int i = 1;
                                        i <
                                            value3.customerPhoneControllers
                                                .length;
                                        i++) {
                                      if (value3
                                          .customerPhoneControllers[i].text
                                          .trim()
                                          .isEmpty) {
                                        FocusScope.of(context).requestFocus(
                                            getAlternativePhoneFocusNode(i));
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                                'Please enter Alternate Mobile Number $i'),
                                            behavior: SnackBarBehavior.floating,
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                        return;
                                      }
                                    }
                                    if (value3.isSameAsMobile) {
                                      value3.enquiryCustomerWhatsappCt.text =
                                          value3
                                              .customerPhoneControllers[0].text
                                              .trim();
                                    }
                                    if (value3.enquiryCustomerWhatsappCt.text
                                        .trim()
                                        .isEmpty) {
                                      FocusScope.of(context)
                                          .requestFocus(whatsappFocusNode);
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              'Please enter WhatsApp number'),
                                          behavior: SnackBarBehavior.floating,
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }
                                    if (formKey.currentState!.validate()) {
                                      if (_isSalesManager) {
                                        String key;
                                        String customerId;
                                        if (fromWhere == "NEW") {
                                          key =
                                              "EN${DateTime.now().millisecondsSinceEpoch}";
                                          customerId =
                                              "CT${DateTime.now().millisecondsSinceEpoch}";
                                        } else {
                                          key = enquiryId;
                                          String newCode = enquiryId
                                              .replaceFirst("CCE", "")
                                              .replaceFirst("EN", "")
                                              .replaceFirst("CT", "");
                                          customerId = "CT$newCode";
                                        }
                                        value3.isEnquiryLoaderOn();
                                        if (value3.isEnquiryLoading) {
                                          value3.addEnquiry(
                                            context,
                                            callType,
                                            value3.selectedRoute,
                                            region,
                                            regionId,
                                            userName,
                                            userId,
                                            userPhone,
                                            key,
                                            'Save',
                                            fromWhere,
                                            customerId,
                                            (logId.isEmpty ||
                                                    logId == 'ENQUIRY')
                                                ? taskId
                                                : logId,
                                            isFromTask,
                                            isFromCustReq,
                                          );
                                        }
                                      } else {
                                        if (fromWhere == "NEW" ||
                                            fromWhere == "NEW_CONNECTION" ||
                                            fromWhere == "EDIT" ||
                                            callType.trim().toUpperCase() ==
                                                "EXISTING CUSTOMER" ||
                                            callType.trim().toUpperCase() ==
                                                "EXISTING_CUSTOMER") {
                                          showDialog(
                                            context: context,
                                            builder: (context56) => AlertDialog(
                                              backgroundColor: Colors.white,
                                              content: Text(
                                                "Are you sure you want to add this as an existing customer?",
                                                style: GoogleFonts.poppins(
                                                  fontSize: 16,
                                                ),
                                              ),
                                              actions: [
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                  },
                                                  child: Text_Widget(
                                                    text: 'Cancel',
                                                    fontSize: font14,
                                                    color: Colors.blue,
                                                    fontweight: wt500,
                                                  ),
                                                ),
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                    processSave(
                                                        fromWhere,
                                                        loginUserType,
                                                        enquiryId,
                                                        value3,
                                                        mainPro,
                                                        region,
                                                        regionId,
                                                        userName,
                                                        userId,
                                                        userPhone,
                                                        isFromTask,
                                                        (logId.isEmpty ||
                                                                logId ==
                                                                    'ENQUIRY')
                                                            ? taskId
                                                            : logId,
                                                        context);
                                                  },
                                                  child: Text("Yes",
                                                      style: GoogleFonts.poppins(
                                                          textStyle: TextStyle(
                                                              fontSize: font15,
                                                              fontWeight: wt500,
                                                              color:
                                                                  Colors.red))),
                                                ),
                                              ],
                                            ),
                                          );
                                        } else {
                                          processSave(
                                              fromWhere,
                                              loginUserType,
                                              enquiryId,
                                              value3,
                                              mainPro,
                                              region,
                                              regionId,
                                              userName,
                                              userId,
                                              userPhone,
                                              isFromTask,
                                              (logId.isEmpty ||
                                                      logId == 'ENQUIRY')
                                                  ? taskId
                                                  : logId,
                                              context);
                                        }
                                      }
                                    } else {
                                      // Invalid form — show snackbar
                                      _requestFocusForFirstInvalidField(
                                          context, value3);
                                      if (_hasEmptyMandatoryTextFields(
                                          value3)) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                                'Please fill all required fields'),
                                            behavior: SnackBarBehavior.floating,
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                      } else if (!value3.isOneTimeCustomer &&
                                          value3.enquiryCustomerLocationCt.text
                                              .isEmpty) {
                                        showSnackbar(
                                            context, "Please select Location");
                                      } else if (!value3.isOneTimeCustomer &&
                                          !_isSalesManager &&
                                          value3
                                              .enquiryCustomerBuildingLocationCt
                                              .text
                                              .isEmpty) {
                                        showSnackbar(context,
                                            "Please select Building Location");
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                                'Please fill all required fields'),
                                            behavior: SnackBarBehavior.floating,
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                      }
                                    }
                                  },
                                ),
                              )
                            ],
                          );
                  })
                : Consumer3<SalesExecutiveProvider, MainProvider,
                        SalesManProvider>(
                    builder: (context523, value3, mainPro, salesmanPro, child) {
                    // value3.isEnquiryLoading=false;
                    return value3.isEnquiryLoading
                        ? const SizedBox(
                            height: 28,
                            width: 28,
                            child: CircularProgressIndicator(
                              color: blue0DED,
                            ))
                        : Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                      child: SecondaryButton_Widget(
                                          text: ((widget.acknowledgmentStatus ??
                                                      value3
                                                          .taskAcknowledgmentStatus) ==
                                                  'ACCEPTED')
                                              ? 'Save & Continue'
                                              : (widget.fromWhere == 'EDIT'
                                                  ? 'Save'
                                                  : 'Save as Enquiry'),
                                          onPressed: () {
                                            Future<void> proceed() async {
                                              /// new code........
                                              // 🟢 ONE TIME CUSTOMER DUPLICATE CHECK & DIRECT SALES FLOW
                                              print(
                                                  "🔵 [PROCEED] Save as Enquiry clicked. isOneTimeCustomer: ${value3.isOneTimeCustomer}");
                                              if (value3.isOneTimeCustomer) {
                                                final custName = value3
                                                    .enquiryCustomerNameCt.text
                                                    .trim();
                                                final phone = value3
                                                    .customerPhoneControllers[0]
                                                    .text
                                                    .trim();

                                                print(
                                                    "🔵 [PROCEED] Checking One Time: Name='$custName', Phone='$phone'");

                                                if (custName.isEmpty) {
                                                  FocusScope.of(context)
                                                      .requestFocus(
                                                          nameFocusNode);
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    const SnackBar(
                                                      content: Text(
                                                          'Please enter customer name'),
                                                      behavior: SnackBarBehavior
                                                          .floating,
                                                      backgroundColor:
                                                          Colors.red,
                                                    ),
                                                  );
                                                  return;
                                                }

                                                // 1. Show loading gif
                                                showDialog(
                                                  context: context,
                                                  barrierDismissible: false,
                                                  builder: (context) => Center(
                                                    child: Image.asset(
                                                      'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                                      scale: 5,
                                                    ),
                                                  ),
                                                );

                                                print(
                                                    "🔵 [PROCEED] Calling checkOneTimeCustomerExists...");
                                                CustomerDetailsModel?
                                                    existingCustomer =
                                                    await value3
                                                        .checkOneTimeCustomerExists(
                                                            phone);

                                                print(
                                                    "🔵 [PROCEED] existingCustomer Result: ${existingCustomer != null ? existingCustomer.customerId : 'NULL'}");

                                                if (context.mounted) {
                                                  Navigator.pop(
                                                      context); // Dismiss loader
                                                }

                                                // 3. If customer exists, show Alert Dialog
                                                if (existingCustomer != null) {
                                                  print(
                                                      "🔵 [PROCEED] Showing Alert Dialog!");
                                                  if (!context.mounted) return;
                                                  showDialog(
                                                    context: context,
                                                    barrierDismissible: false,
                                                    builder: (dialogCtx) =>
                                                        AlertDialog(
                                                      backgroundColor:
                                                          Colors.white,
                                                      title: Text(
                                                        "One Time Customer Exists",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 16,
                                                        ),
                                                      ),
                                                      content: Text(
                                                        "This one-time customer already exists. Do you want to proceed directly to the Sales page?",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          fontSize: 14,
                                                        ),
                                                      ),
                                                      actions: [
                                                        TextButton(
                                                          onPressed: () {
                                                            Navigator.pop(
                                                                dialogCtx); // Cancel
                                                          },
                                                          child: Text(
                                                            'Cancel',
                                                            style: GoogleFonts
                                                                .poppins(
                                                              fontSize: 14,
                                                              color:
                                                                  Colors.grey,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                            ),
                                                          ),
                                                        ),
                                                        TextButton(
                                                          onPressed: () async {
                                                            Navigator.pop(
                                                                dialogCtx); // Close alert

                                                            // Show loader while preparing sales data
                                                            showDialog(
                                                              context: context,
                                                              barrierDismissible:
                                                                  false,
                                                              builder:
                                                                  (context) =>
                                                                      Center(
                                                                child:
                                                                    Image.asset(
                                                                  'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                                                  scale: 5,
                                                                ),
                                                              ),
                                                            );

                                                            salesmanPro
                                                                .getCustomerCoupons(
                                                              region,
                                                              customerId:
                                                                  existingCustomer
                                                                      .customerId,
                                                            );
                                                            salesmanPro
                                                                .getFiveGallonProductId();
                                                            value3
                                                                .clearAddEnquiryControllers();
                                                            value3
                                                                .setCustomerWaterPrice(
                                                              existingCustomer
                                                                  .customerPrice,
                                                            );
                                                            value3
                                                                .continueEnquiryOff();
                                                            // value3.updateIndex(
                                                            //   existingCustomer.classification,
                                                            // );
                                                            value3
                                                                .updateCustomerVatType(
                                                              existingCustomer
                                                                      .customerTaxCategory ??
                                                                  'EXCLUDING',
                                                            );
                                                            for (var element
                                                                in salesmanPro
                                                                    .couponsDataList) {
                                                              element.isSelected =
                                                                  false;
                                                            }
                                                            if (value3
                                                                .petBottleList
                                                                .isEmpty) {
                                                              await value3
                                                                  .fetchPetBottlesAndAccessories(
                                                                      region);
                                                            }
                                                            await value3
                                                                .fetchPetBottleFocStatus(
                                                              existingCustomer
                                                                  .customerId,
                                                            );
                                                            await value3
                                                                .fetchPetBottleDiscountByCustomerId(
                                                              existingCustomer
                                                                  .customerId,
                                                            );

                                                            if (existingCustomer
                                                                .products
                                                                .isNotEmpty) {
                                                              await value3
                                                                  .preloadProductsSelectionsWithOriginalPrice(
                                                                existingCustomer
                                                                    .products,
                                                              );
                                                            }
                                                            value3.isPetBottleCustomer =
                                                                existingCustomer
                                                                        .isPetBottleCustomer
                                                                        .toString()
                                                                        .toUpperCase() ==
                                                                    'YES';

                                                            if (context
                                                                .mounted) {
                                                              Navigator.pop(
                                                                  context); // Close loader
                                                              callNext(
                                                                CustomerSalesDetailsScreen(
                                                                  docId: existingCustomer
                                                                          .enquiryId
                                                                          .isNotEmpty
                                                                      ? existingCustomer
                                                                          .enquiryId
                                                                      : existingCustomer
                                                                          .customerId,
                                                                  userId:
                                                                      userId,
                                                                  userName:
                                                                      userName,
                                                                  userPhone:
                                                                      userPhone,
                                                                  region:
                                                                      region,
                                                                  regionId:
                                                                      regionId,
                                                                  route: existingCustomer
                                                                          .route
                                                                          .isNotEmpty
                                                                      ? existingCustomer
                                                                          .route
                                                                      : value3
                                                                          .selectedRoute,
                                                                  fromWhere:
                                                                      'NEW',
                                                                  loginUserType:
                                                                      loginUserType,
                                                                  customerId:
                                                                      existingCustomer
                                                                          .customerId,
                                                                  fromAddedEnquiry:
                                                                      '',
                                                                  customerCategory:
                                                                      existingCustomer
                                                                          .classification,
                                                                  customerData:
                                                                      existingCustomer,
                                                                  taskId: '',
                                                                  isExistingOneTimeCustomer:
                                                                      true,
                                                                ),
                                                                context,
                                                              );
                                                            }
                                                          },
                                                          child: Text(
                                                            "OK",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              fontSize: 15,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              color: blue0DED,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                  return; // Stop here, do not run addEnquiry
                                                } else {
                                                  print(
                                                      "🔵 [PROCEED] existingCustomer is NULL, moving to downside code!");
                                                }
                                              }

                                              /// ending..........................................

                                              final refCode = value3
                                                  .enquiryCustomerReferralCodeCt
                                                  .text
                                                  .trim();
                                              if (refCode.isNotEmpty) {
                                                if (value3.referralLoading) {
                                                  showToast(
                                                      'Checking referral code — please wait');
                                                  return;
                                                }
                                                if (value3.referralNotFound) {
                                                  showToast(
                                                      'Referral code not found — enter a valid staff code');
                                                  return;
                                                }
                                              }
                                              if (value3.isPetBottleCustomer) {
                                                var selectedProducts = value3
                                                    .petBottleList
                                                    .where((product) =>
                                                        product.isSelected)
                                                    .toList();
                                                if (selectedProducts.isEmpty) {
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    const SnackBar(
                                                      content: Text(
                                                          'Please select at least one pet bottle product'),
                                                      behavior: SnackBarBehavior
                                                          .floating,
                                                      backgroundColor:
                                                          Colors.red,
                                                    ),
                                                  );
                                                  return;
                                                }
                                              }
                                              if (value3
                                                      .customerPhoneControllers
                                                      .isEmpty ||
                                                  value3
                                                      .customerPhoneControllers[
                                                          0]
                                                      .text
                                                      .trim()
                                                      .isEmpty) {
                                                FocusScope.of(context)
                                                    .requestFocus(
                                                        phoneFocusNode);
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                    content: Text(value3
                                                            .isLandline
                                                        ? 'Please enter Landline Number'
                                                        : 'Please enter Primary Mobile Number'),
                                                    behavior: SnackBarBehavior
                                                        .floating,
                                                    backgroundColor: Colors.red,
                                                  ),
                                                );
                                                return;
                                              }
                                              if (value3.isLandline &&
                                                  value3.customerPhoneControllers[0]
                                                          .text
                                                          .trim()
                                                          .length !=
                                                      8) {
                                                FocusScope.of(context)
                                                    .requestFocus(
                                                        phoneFocusNode);
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                        'Landline Phone Number validation Limit to 8'),
                                                    behavior: SnackBarBehavior
                                                        .floating,
                                                    backgroundColor: Colors.red,
                                                  ),
                                                );
                                                return;
                                              }
                                              for (int i = 1;
                                                  i <
                                                      value3
                                                          .customerPhoneControllers
                                                          .length;
                                                  i++) {
                                                if (value3
                                                    .customerPhoneControllers[i]
                                                    .text
                                                    .trim()
                                                    .isEmpty) {
                                                  FocusScope.of(context)
                                                      .requestFocus(
                                                          getAlternativePhoneFocusNode(
                                                              i));
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                          'Please enter Alternate Mobile Number $i'),
                                                      behavior: SnackBarBehavior
                                                          .floating,
                                                      backgroundColor:
                                                          Colors.red,
                                                    ),
                                                  );
                                                  return;
                                                }
                                              }
                                              if (value3.isSameAsMobile) {
                                                value3.enquiryCustomerWhatsappCt
                                                        .text =
                                                    value3
                                                        .customerPhoneControllers[
                                                            0]
                                                        .text
                                                        .trim();
                                              }
                                              if (value3
                                                  .enquiryCustomerWhatsappCt
                                                  .text
                                                  .trim()
                                                  .isEmpty) {
                                                FocusScope.of(context)
                                                    .requestFocus(
                                                        whatsappFocusNode);
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                        'Please enter WhatsApp number'),
                                                    behavior: SnackBarBehavior
                                                        .floating,
                                                    backgroundColor: Colors.red,
                                                  ),
                                                );
                                                return;
                                              }
                                              if (formKey.currentState!
                                                  .validate()) {
                                                if (!value3.isOneTimeCustomer &&
                                                    !_isSalesManager &&
                                                    value3.selectedDeliveryDays
                                                        .isEmpty) {
                                                  showSnackbar(context,
                                                      "Please select delivery days");
                                                  return;
                                                }
                                                // if (value3
                                                //         .enquiryCustomerBuildingNameCt
                                                //         .text
                                                //         .isEmpty &&
                                                //     value3
                                                //         .enquiryCustomerBuildingNumberCt
                                                //         .text
                                                //         .isEmpty) {
                                                //   showSnackbar(context,
                                                //       "Please enter Building Name or Number");
                                                //   return;
                                                // }
                                                if (!value3.isOneTimeCustomer &&
                                                    !_isSalesManager &&
                                                    value3
                                                        .enquiryCustomerBuildingNameCt
                                                        .text
                                                        .isEmpty &&
                                                    value3
                                                        .enquiryCustomerBuildingNumberCt
                                                        .text
                                                        .isEmpty) {
                                                  showSnackbar(context,
                                                      "Please enter Building Name or Number");
                                                  return;
                                                }
                                                if (loginUserType
                                                        .trim()
                                                        .toUpperCase() ==
                                                    "SALESMAN") {
                                                  if (value3
                                                      .selectedCustomerCategory
                                                      .isNotEmpty) {
                                                    String key;
                                                    if (fromWhere == "NEW") {
                                                      key =
                                                          "EN${DateTime.now().millisecondsSinceEpoch}";
                                                    } else {
                                                      key = enquiryId;
                                                    }

                                                    value3.isEnquiryLoaderOn();
                                                    if (value3
                                                        .isEnquiryLoading) {
                                                      value3.addEnquiry(
                                                        context,
                                                        callType,
                                                        value3.selectedRoute,
                                                        region,
                                                        regionId,
                                                        userName,
                                                        userId,
                                                        userPhone,
                                                        key,
                                                        'Save',
                                                        fromWhere,
                                                        customerId,
                                                        logId,
                                                        isFromTask,
                                                        isFromCustReq,
                                                      );

                                                      if (value3
                                                          .discountedPetBottleList
                                                          .isNotEmpty) {
                                                        value3
                                                            .addPetBottleDiscountRequest(
                                                          context,
                                                          callType,
                                                          value3.selectedRoute,
                                                          region,
                                                          regionId,
                                                          userName,
                                                          userId,
                                                          userPhone,
                                                          key,
                                                          'Save',
                                                          fromWhere,
                                                          customerId,
                                                          logId,
                                                          isFromTask,
                                                        );
                                                      }
                                                    }
                                                  } else {
                                                    showSnackbar(context,
                                                        "Please select customer category");
                                                  }
                                                } else {
                                                  if (value3.selectedRoute
                                                          .isNotEmpty ||
                                                      _isSalesManager) {
                                                    if (value3
                                                        .selectedCustomerCategory
                                                        .isNotEmpty) {
                                                      mainPro.updateTabHome(
                                                          'Enquiries');
                                                      String key;
                                                      if (fromWhere == "NEW") {
                                                        key =
                                                            "EN${DateTime.now().millisecondsSinceEpoch}";
                                                      } else {
                                                        key = enquiryId;
                                                      }
                                                      value3
                                                          .isEnquiryLoaderOn();
                                                      if (value3
                                                          .isEnquiryLoading) {
                                                        value3.addEnquiry(
                                                          context,
                                                          callType,
                                                          value3.selectedRoute,
                                                          region,
                                                          regionId,
                                                          userName,
                                                          userId,
                                                          userPhone,
                                                          key,
                                                          'Save',
                                                          fromWhere,
                                                          customerId,
                                                          logId,
                                                          isFromTask,
                                                          isFromCustReq,
                                                        );
                                                        if (value3
                                                            .discountedPetBottleList
                                                            .isNotEmpty) {
                                                          value3
                                                              .addPetBottleDiscountRequest(
                                                            context,
                                                            callType,
                                                            value3
                                                                .selectedRoute,
                                                            region,
                                                            regionId,
                                                            userName,
                                                            userId,
                                                            userPhone,
                                                            key,
                                                            'Save',
                                                            fromWhere,
                                                            customerId,
                                                            logId,
                                                            isFromTask,
                                                          );
                                                        }
                                                      }
                                                    } else {
                                                      showSnackbar(context,
                                                          "Please select customer category");
                                                    }
                                                  } else {
                                                    showSnackbar(context,
                                                        "Please select route");
                                                  }
                                                }
                                                // bool isSameCustomer = !value3
                                                //         .roomExists &&
                                                //     !value3
                                                //         .hasAnyPhoneConflict &&
                                                //     !value3
                                                //         .sameCustomerFiveFieldMatch;
                                                //
                                                // if (!isSameCustomer) {
                                                //   showSuccessSnackbar(context,
                                                //       "Same customer request sent successfully.");
                                                // }
                                                if (!value3.isOneTimeCustomer) {
                                                  bool isSameCustomer = !value3
                                                          .roomExists &&
                                                      !value3
                                                          .hasAnyPhoneConflict &&
                                                      !value3
                                                          .sameCustomerFiveFieldMatch;
                                                  if (!isSameCustomer) {
                                                    showSuccessSnackbar(context,
                                                        "Same customer request sent successfully.");
                                                  }
                                                }
                                              } else {
                                                // Show snackbar if any field is invalid
                                                _requestFocusForFirstInvalidField(
                                                    context, value3);
                                                if (_hasEmptyMandatoryTextFields(
                                                    value3)) {
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    const SnackBar(
                                                      content: Text(
                                                          'Please fill all required fields'),
                                                      behavior: SnackBarBehavior
                                                          .floating,
                                                      backgroundColor:
                                                          Colors.red,
                                                    ),
                                                  );
                                                } else if (!value3
                                                        .isOneTimeCustomer &&
                                                    value3
                                                        .enquiryCustomerLocationCt
                                                        .text
                                                        .isEmpty) {
                                                  showSnackbar(context,
                                                      "Please select Location");
                                                } else if (!value3
                                                        .isOneTimeCustomer &&
                                                    !_isSalesManager &&
                                                    value3
                                                        .enquiryCustomerBuildingLocationCt
                                                        .text
                                                        .isEmpty) {
                                                  showSnackbar(context,
                                                      "Please select Building Location");
                                                } else if (!value3
                                                        .isOneTimeCustomer &&
                                                    !_isSalesManager &&
                                                    value3.selectedDeliveryDays
                                                        .isEmpty) {
                                                  showSnackbar(context,
                                                      "Please select delivery days");
                                                } else {
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    const SnackBar(
                                                      content: Text(
                                                          'Please fill all required fields'),
                                                      behavior: SnackBarBehavior
                                                          .floating,
                                                      backgroundColor:
                                                          Colors.red,
                                                    ),
                                                  );
                                                }
                                              }
                                            }

                                            if (callType.trim().toUpperCase() ==
                                                "NEW_CONNECTION") {
                                              showDialog(
                                                context: context,
                                                builder: (context56) =>
                                                    AlertDialog(
                                                  backgroundColor: Colors.white,
                                                  content: Text(
                                                    "Are you sure you want to add this as a new connection?",
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 16,
                                                    ),
                                                  ),
                                                  actions: [
                                                    TextButton(
                                                      onPressed: () {
                                                        Navigator.pop(context);
                                                      },
                                                      child: Text_Widget(
                                                        text: 'Cancel',
                                                        fontSize: font14,
                                                        color: Colors.blue,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                    TextButton(
                                                      onPressed: () {
                                                        Navigator.pop(context);
                                                        proceed();
                                                      },
                                                      child: Text("Yes",
                                                          style: GoogleFonts.poppins(
                                                              textStyle: TextStyle(
                                                                  fontSize:
                                                                      font15,
                                                                  fontWeight:
                                                                      wt500,
                                                                  color: Colors
                                                                      .red))),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            } else {
                                              proceed();
                                            }
                                          })),
                                ],
                              ),
                            ],
                          );
                  });
          }),
          sizedBoxHT10,
        ],
      ),
    );
  }
}

Future<void> processSave(
    String fromWhere,
    String loginUserType,
    String enquiryId,
    SalesExecutiveProvider value3,
    MainProvider mainPro,
    region,
    regionId,
    userName,
    userId,
    userPhone,
    bool isFromTask,
    String logId,
    BuildContext context) async {
  String key;
  String customerId;

  if (fromWhere == "NEW") {
    key = "EN${DateTime.now().millisecondsSinceEpoch}";
    customerId = "CT${DateTime.now().millisecondsSinceEpoch}";
  } else {
    key = enquiryId;
    String newCode = enquiryId
        .replaceFirst("CCE", "")
        .replaceFirst("EN", "")
        .replaceFirst("CT", "");
    customerId = "CT$newCode";
  }

  bool isSameCustomer = !value3.roomExists &&
      !value3.hasAnyPhoneConflict &&
      !value3.sameCustomerFiveFieldMatch;
  if (!isSameCustomer) {
    showSuccessSnackbar(context, "Same customer request sent successfully.");
  }

  if (loginUserType == "SALESMAN") {
    if (value3.selectedCustomerCategory.isNotEmpty) {
      value3.isEnquiryLoaderOn();
      if (value3.isEnquiryLoading) {
        print("safsafsdfsdfsfsdfsd");
        await value3.addEnquiryForExistingCustomer(
            context,
            value3.selectedRoute,
            region,
            regionId,
            userName,
            userId,
            userPhone,
            key,
            'Save',
            fromWhere,
            isFromTask,
            logId: logId);
        value3.addExistingCustomerProducts(key, customerId, context,
            isFromTask: isFromTask);
        if (fromWhere == "EDIT" && value3.isExistingCustomer) {
          await FirebaseFirestore.instance
              .collection('ENQUIRIES')
              .doc(enquiryId)
              .delete();

          if (context.mounted) {
            SalesManProvider salesmanPro =
                Provider.of<SalesManProvider>(context, listen: false);
            Navigator.pop(context);
            Navigator.pop(context);
            salesmanPro.categorySelection('Customers');
          }
        }
      }
    } else {
      showSnackbar(context, "Please select customer category");
    }
  } else {
    final bool isManager =
        loginUserType.trim().toLowerCase() == 'sales manager' ||
            loginUserType.trim().toLowerCase() == 'salesmanager';
    if (value3.selectedRoute.isNotEmpty || isManager) {
      if (value3.selectedCustomerCategory.isNotEmpty) {
        mainPro.updateTabHome('Enquiries');
        value3.isEnquiryLoaderOn();
        if (value3.isEnquiryLoading) {
          print("sdfasdfasdfasdfasdfsadf");
          await value3.addEnquiryForExistingCustomer(
              context,
              value3.selectedRoute,
              region,
              regionId,
              userName,
              userId,
              userPhone,
              key,
              'Save',
              fromWhere,
              isFromTask,
              logId: logId);
          value3.addExistingCustomerProducts(key, customerId, context,
              isFromTask: isFromTask);
          if (fromWhere == "EDIT" && value3.isExistingCustomer) {
            await FirebaseFirestore.instance
                .collection('ENQUIRIES')
                .doc(enquiryId)
                .delete();
            if (context.mounted) {
              SalesManProvider salesmanPro =
                  Provider.of<SalesManProvider>(context, listen: false);
              Navigator.pop(context);
              Navigator.pop(context);
              salesmanPro.categorySelection('Customers');
            }
          }
        }
      } else {
        showSnackbar(context, "Please select customer category");
      }
    } else {
      showSnackbar(context, "Please select route");
    }
  }
}

Widget _phoneErrorText() {
  return Padding(
    padding: const EdgeInsets.only(top: 6),
    child: Text(
      "This mobile number already belongs to an existing customer.",
      style: GoogleFonts.poppins(
        fontSize: 12,
        color: Colors.red.shade600,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}

Widget _buildReferralStaffBox(SalesExecutiveProvider provider) {
  final hasText = provider.enquiryCustomerReferralCodeCt.text.trim().isNotEmpty;
  if (!hasText) return const SizedBox(width: double.infinity);

  Color bg, border, fg;
  IconData icon;
  Widget content;

  if (provider.referralLoading) {
    bg = const Color(0xFFF1F8FF);
    border = const Color(0xFF90CAF9);
    fg = const Color(0xFF1565C0);
    icon = Icons.search;
    content = Row(
      children: [
        const SizedBox(
          width: 16,
          height: 16,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
        const SizedBox(width: 10),
        Text("Checking...",
            style: GoogleFonts.poppins(fontSize: 13, color: fg)),
      ],
    );
  } else if (provider.referralNotFound) {
    bg = const Color(0xFFFFEBEE);
    border = const Color(0xFFEF9A9A);
    fg = Colors.red.shade700;
    icon = Icons.error_outline;
    content = Text("No staff found",
        style: GoogleFonts.poppins(
            fontSize: 13, fontWeight: FontWeight.w600, color: fg));
  } else {
    bg = const Color(0xFFE8F5E9);
    border = const Color(0xFFA5D6A7);
    fg = const Color(0xFF2E7D32);
    icon = Icons.verified_user_outlined;
    content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Referred by",
            style: GoogleFonts.poppins(fontSize: 11, color: fg)),
        Text(provider.referralStaffName,
            style: GoogleFonts.poppins(
                fontSize: 15, fontWeight: FontWeight.w700, color: fg)),
      ],
    );
  }

  return Container(
    width: double.infinity,
    margin: const EdgeInsets.only(top: 8),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: border, width: 1.2),
    ),
    child: Row(
      children: [
        Icon(icon, color: fg, size: 22),
        const SizedBox(width: 10),
        Expanded(child: content),
      ],
    ),
  );
}
