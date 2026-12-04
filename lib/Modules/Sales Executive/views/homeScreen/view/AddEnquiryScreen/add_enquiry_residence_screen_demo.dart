// ignore_for_file: deprecated_member_use

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';

import 'package:riviere/Modules/Sales Executive/widgets/petBottleEnquiry_Widget.dart';
import 'package:riviere/Modules/Sales Executive/widgets/petBottleCheckbox_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/emailDomainDropdown.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/customizedFormField2.dart';
import 'package:riviere/Widgets/enableSwitch_Widget.dart';
import 'package:riviere/Widgets/locationTextfield_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../GoogleMapLocation/locationPicker.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/showBottomSheerCustom.dart';
import 'package:riviere/Modules/Sales Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Widgets/DeliveryDaySelection_Widget.dart';

bool _listsEqual(List<double> a, List<double> b) {
  if (a.length != b.length) return false;
  for (int i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

class Tuple2<T1, T2> {
  final T1 item1;
  final T2 item2;
  const Tuple2(this.item1, this.item2);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Tuple2 &&
          runtimeType == other.runtimeType &&
          item1 == other.item1 &&
          item2 == other.item2;

  @override
  int get hashCode => item1.hashCode ^ item2.hashCode;
}

class AddEnquiryResidenceScreenDemo extends StatefulWidget {
  final String callType;
  final String userId;
  final String userName;
  final String userPhone;
  final String customerPhone;
  final String region;
  final String regionId;
  final String fromWhere;
  final String enquiryId;
  final String loginUserType;
  final String route;
  final String from;
  final String taskId;
  final String customerId;
  final String logId;
  final bool isFromTask;
  final bool isFromCustReq;
  final GlobalKey<FormState> formKey;

  const AddEnquiryResidenceScreenDemo({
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
  });

  @override
  State<AddEnquiryResidenceScreenDemo> createState() => _AddEnquiryResidenceScreenDemoState();
}

class _AddEnquiryResidenceScreenDemoState extends State<AddEnquiryResidenceScreenDemo> {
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
    _phoneDebounce?.cancel();
    super.dispose();
  }

  void _requestFocusForFirstInvalidField(BuildContext context, SalesExecutiveProvider provider) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (provider.enquiryCustomerNameCt.text.isEmpty) {
        FocusScope.of(context).requestFocus(nameFocusNode);
      } else if (provider.customerPhoneControllers[0].text.isEmpty) {
        FocusScope.of(context).requestFocus(phoneFocusNode);
      } else {
        bool altFocused = false;
        for (int i = 1; i < provider.customerPhoneControllers.length; i++) {
          if (provider.customerPhoneControllers[i].text.isEmpty) {
            FocusScope.of(context).requestFocus(getAlternativePhoneFocusNode(i));
            altFocused = true;
            break;
          }
        }
        if (!altFocused) {
          if (provider.enquiryCustomerWhatsappCt.text.isEmpty) {
            FocusScope.of(context).requestFocus(whatsappFocusNode);
          } else if (!provider.isOneTimeCustomer && provider.enquiryCustomerEmailCt.text.isEmpty) {
            FocusScope.of(context).requestFocus(emailFocusNode);
          } else if (!provider.isOneTimeCustomer &&
              provider.enquiryCustomerEmailCt.text.isNotEmpty &&
              !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(provider.enquiryCustomerEmailCt.text)) {
            FocusScope.of(context).requestFocus(emailFocusNode);
          } else if (!provider.isOneTimeCustomer && provider.enquiryCustomerFloorCt.text.isEmpty) {
            FocusScope.of(context).requestFocus(floorFocusNode);
          } else if (!provider.isOneTimeCustomer && provider.enquiryCustomerRoomNumberCt.text.isEmpty) {
            FocusScope.of(context).requestFocus(roomFocusNode);
          } else if (!provider.isExistingCustomer &&
              !provider.isPetBottleCustomer &&
              !provider.isOneTimeCustomer &&
              !_isSalesManager &&
              (provider.enquiryCustomerRequiredBottleCt.text.isEmpty ||
                  (int.tryParse(provider.enquiryCustomerRequiredBottleCt.text) ?? 0) <= 0)) {
            FocusScope.of(context).requestFocus(requiredBottlesFocusNode);
          } else if (!provider.isExistingCustomer &&
              (provider.enquiryCustomerWaterPriceCt.text.isEmpty ||
                  (double.tryParse(provider.enquiryCustomerWaterPriceCt.text) ?? 0.0) <= 0.0)) {
            FocusScope.of(context).requestFocus(bottlePriceFocusNode);
          }
        }
      }
    });
  }

  bool _hasEmptyMandatoryTextFields(SalesExecutiveProvider provider) {
    if (provider.enquiryCustomerNameCt.text.isEmpty) {
      return true;
    }
    if (provider.customerPhoneControllers[0].text.isEmpty) {
      return true;
    }
    for (int i = 1; i < provider.customerPhoneControllers.length; i++) {
      if (provider.customerPhoneControllers[i].text.isEmpty) {
        return true;
      }
    }
    if (provider.enquiryCustomerWhatsappCt.text.isEmpty) {
      return true;
    }
    if (!provider.isOneTimeCustomer && provider.enquiryCustomerEmailCt.text.isEmpty) {
      return true;
    }
    if (!provider.isOneTimeCustomer &&
        provider.enquiryCustomerEmailCt.text.isNotEmpty &&
        !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(provider.enquiryCustomerEmailCt.text)) {
      return true;
    }
    if (!provider.isOneTimeCustomer && provider.enquiryCustomerFloorCt.text.isEmpty) {
      return true;
    }
    if (!provider.isOneTimeCustomer && provider.enquiryCustomerRoomNumberCt.text.isEmpty) {
      return true;
    }
    if (!provider.isExistingCustomer &&
        !provider.isPetBottleCustomer &&
        !provider.isOneTimeCustomer &&
        !_isSalesManager &&
        (provider.enquiryCustomerRequiredBottleCt.text.isEmpty ||
            (int.tryParse(provider.enquiryCustomerRequiredBottleCt.text) ?? 0) <= 0)) {
      return true;
    }
    if (!provider.isExistingCustomer &&
        (provider.enquiryCustomerWaterPriceCt.text.isEmpty ||
            (double.tryParse(provider.enquiryCustomerWaterPriceCt.text) ?? 0.0) <= 0.0)) {
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        children: [
          const SizedBox(height: 22),
          _CustomerNameField(focusNode: nameFocusNode),
          const SizedBox(height: 5),
          const SizedBox(
            width: double.infinity,
            child: Wrap(
              spacing: 0.0,
              runSpacing: 0.0,
              alignment: WrapAlignment.start,
              runAlignment: WrapAlignment.start,
              direction: Axis.horizontal,
              children: [
                _BachelorCheckbox(),
                _ExistingCustomerCheckbox(),
                PetBottleCheckbox_Widget(),
                OneTimeCustomerCheckbox_Widget(),
              ],
            ),
          ),
          _PrimaryPhoneField(
            focusNode: phoneFocusNode,
            phoneDebounce: _phoneDebounce,
            onDebounceUpdated: (timer) {
              setState(() {
                _phoneDebounce = timer;
              });
            },
            onAddPhone: () {
              final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
              provider.addNewPhoneField();
            },
          ),
          _AlternateMobileList(
            getFocusNode: getAlternativePhoneFocusNode,
            phoneDebounce: _phoneDebounce,
            onDebounceUpdated: (timer) {
              setState(() {
                _phoneDebounce = timer;
              });
            },
          ),
          _WhatsAppField(
            focusNode: whatsappFocusNode,
            phoneDebounce: _phoneDebounce,
            onDebounceUpdated: (timer) {
              setState(() {
                _phoneDebounce = timer;
              });
            },
          ),
          _EmailField(focusNode: emailFocusNode),
          const SizedBox(height: 5),
          _LocationField(
            focusNode: locationFocusNode,
            region: widget.region,
            formKeyBottomSheet: formKeyBottomSheet,
            phoneDebounce: _phoneDebounce,
            onDebounceUpdated: (timer) {
              setState(() {
                _phoneDebounce = timer;
              });
            },
          ),
          _BuildingNameField(
            region: widget.region,
            formKeyBottomSheet: formKeyBottomSheet,
            phoneDebounce: _phoneDebounce,
            onDebounceUpdated: (timer) {
              setState(() {
                _phoneDebounce = timer;
              });
            },
          ),
          const SizedBox(height: 5),
          _BuildingNumberRow(
            region: widget.region,
            formKeyBottomSheet: formKeyBottomSheet,
            phoneDebounce: _phoneDebounce,
            onDebounceUpdated: (timer) {
              setState(() {
                _phoneDebounce = timer;
              });
            },
            isSalesManager: _isSalesManager,
          ),
          const _SelectedDeliveryDaysChips(),
          const SizedBox(height: 10),
          _FloorAndRoomFields(
            floorFocusNode: floorFocusNode,
            roomFocusNode: roomFocusNode,
            phoneDebounce: _phoneDebounce,
            onDebounceUpdated: (timer) {
              setState(() {
                _phoneDebounce = timer;
              });
            },
          ),
          const SizedBox(height: 10),
          _BuildingLocationField(
            focusNode: buildingLocationFocusNode,
            isSalesManager: _isSalesManager,
          ),
          const _StreetMainRoadLandmark(),
          const SizedBox(height: 15),
          const _VatTypeSelection(),
          const SizedBox(height: 10),

          // Selector<SalesExecutiveProvider, bool>(
          //   selector: (_, p) => p.isExistingCustomer,
          //   builder: (context, isExisting, child) {
          //     if (isExisting) {
          //       return const _ExistingCustomerDetailsSection();
          //     } else {
          //       return Column(
          //         crossAxisAlignment: CrossAxisAlignment.start,
          //         children: [
          //           _RequiredBottlesAndPrice(
          //             requiredBottlesFocusNode: requiredBottlesFocusNode,
          //             bottlePriceFocusNode: bottlePriceFocusNode,
          //             phoneDebounce: _phoneDebounce,
          //             onDebounceUpdated: (timer) {
          //               setState(() {
          //                 _phoneDebounce = timer;
          //               });
          //             },
          //             isSalesManager: _isSalesManager,
          //           ),
          //           const _DepositOptionSelector(),
          //           _FocBottlesFields(
          //             phoneDebounce: _phoneDebounce,
          //             onDebounceUpdated: (timer) {
          //               setState(() {
          //                 _phoneDebounce = timer;
          //               });
          //             },
          //           ),
          //           const SizedBox(height: 10),
          //           const PetBottleEnquiry_Widget(),
          //           const SizedBox(height: 10),
          //           const _FollowUpDate(),
          //           const SizedBox(height: 13),
          //           const _DndSwitch(),
          //           const SizedBox(height: 10),
          //           const _RemarksField(),
          //           const SizedBox(height: 12),
          //           _CurrentSupplierDetails(
          //             region: widget.region,
          //             formKeyBottomSheet: formKeyBottomSheet,
          //           ),
          //         ],
          //       );
          //     }
          //   },
          // ),
          _ActionButtonsSection(
            formKey: widget.formKey,
            callType: widget.callType,
            userId: widget.userId,
            userName: widget.userName,
            userPhone: widget.userPhone,
            region: widget.region,
            regionId: widget.regionId,
            fromWhere: widget.fromWhere,
            enquiryId: widget.enquiryId,
            loginUserType: widget.loginUserType,
            taskId: widget.taskId,
            customerId: widget.customerId,
            logId: widget.logId,
            isFromTask: widget.isFromTask,
            isFromCustReq: widget.isFromCustReq,
            isSalesManager: _isSalesManager,
            requestFocusForFirstInvalidField: _requestFocusForFirstInvalidField,
            hasEmptyMandatoryTextFields: _hasEmptyMandatoryTextFields,
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

// ==========================================
// INDIVIDUAL OPTIMIZED FIELD SUB-WIDGETS
// ==========================================

class _CustomerNameField extends StatelessWidget {
  final FocusNode focusNode;
  const _CustomerNameField({required this.focusNode});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
    return TextFormField_Widget(
      focusNode: focusNode,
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
  }
}

class _BachelorCheckbox extends StatelessWidget {
  const _BachelorCheckbox();

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesExecutiveProvider>(
      builder: (context, provider, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.scale(
              scale: 0.9,
              child: Checkbox(
                value: provider.isBachelor,
                onChanged: provider.isOneTimeCustomer
                    ? null
                    : (bool? value) {
                        provider.toggleBachelor(value!);
                      },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                activeColor: blue3F9D,
                checkColor: Colors.white,
                side: BorderSide(
                  color: provider.isOneTimeCustomer
                      ? grey9F9F.withOpacity(0.4)
                      : grey9F9F,
                ),
              ),
            ),
            GestureDetector(
              onTap: provider.isOneTimeCustomer
                  ? null
                  : () {
                      provider.toggleBachelor(!provider.isBachelor);
                    },
              child: Text('Bachelor',
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                    color: provider.isOneTimeCustomer ? grey9F9F : black0000,
                    fontWeight: wt500,
                    fontSize: font12,
                  ))),
            )
          ],
        );
      },
    );
  }
}

class _ExistingCustomerCheckbox extends StatelessWidget {
  const _ExistingCustomerCheckbox();

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesExecutiveProvider>(
      builder: (context, provider, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.scale(
              scale: 0.9,
              child: Checkbox(
                value: provider.isExistingCustomer,
                onChanged: provider.isOneTimeCustomer
                    ? null
                    : (bool? value) {
                        provider.existingCustomer(value!);
                      },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                activeColor: blue3F9D,
                checkColor: Colors.white,
                side: BorderSide(
                  color: provider.isOneTimeCustomer
                      ? grey9F9F.withOpacity(0.4)
                      : grey9F9F,
                ),
              ),
            ),
            GestureDetector(
              onTap: provider.isOneTimeCustomer
                  ? null
                  : () {
                      provider.existingCustomer(!provider.isExistingCustomer);
                    },
              child: Text('Existing Customer',
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                    color: provider.isOneTimeCustomer ? grey9F9F : black0000,
                    fontWeight: wt500,
                    fontSize: font12,
                  ))),
            )
          ],
        );
      },
    );
  }
}

class _PrimaryPhoneField extends StatelessWidget {
  final FocusNode focusNode;
  final VoidCallback onAddPhone;
  final Function(Timer?) onDebounceUpdated;
  final Timer? phoneDebounce;

  const _PrimaryPhoneField({
    required this.focusNode,
    required this.onAddPhone,
    required this.onDebounceUpdated,
    required this.phoneDebounce,
  });

  @override
  Widget build(BuildContext context) {
    return Selector<SalesExecutiveProvider, String>(
      selector: (_, p) => p.primaryCountryCodeISO,
      builder: (context, primaryISO, child) {
        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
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
                          "Primary Mobile Number",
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
                      key: Key(primaryISO),
                      focusNode: focusNode,
                      initialCountryCode: primaryISO,
                      languageCode: 'en',
                      keyboardType: TextInputType.phone,
                      controller: provider.customerPhoneControllers[0],
                      showDropdownIcon: true,
                      dropdownIconPosition: IconPosition.trailing,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        const NoLeadingZeroInputFormatter(),
                      ],
                      style: GoogleFonts.poppins(
                        fontSize: font12,
                        fontWeight: wt400,
                        color: black0000,
                      ),
                      decoration: const InputDecoration(
                        counterText: '',
                        contentPadding: EdgeInsets.symmetric(vertical: 1, horizontal: 10),
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onCountryChanged: (country) {
                        provider.setPrimaryCountryCode('+${country.dialCode}', country.code);
                      },
                      onChanged: (phone) {
                        if (provider.isSameAsMobile) {
                          provider.updateWhatsAppNumber(phone.number);
                        }
                        phoneDebounce?.cancel();
                        final timer = Timer(const Duration(milliseconds: 500), () {
                          provider.validateRoomAndPhones(changedPhoneIndex: 0);
                        });
                        onDebounceUpdated(timer);
                      },
                      validator: (phone) {
                        if (phone == null || phone.number.isEmpty) {
                          return "Please enter Primary Mobile Number";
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
                onPressed: onAddPhone,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _AlternateMobileList extends StatelessWidget {
  final FocusNode Function(int) getFocusNode;
  final Function(Timer?) onDebounceUpdated;
  final Timer? phoneDebounce;

  const _AlternateMobileList({
    required this.getFocusNode,
    required this.onDebounceUpdated,
    required this.phoneDebounce,
  });

  @override
  Widget build(BuildContext context) {
    return Selector<SalesExecutiveProvider, int>(
      selector: (_, p) => p.customerPhoneControllers.length,
      builder: (context, controllersLength, child) {
        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controllersLength - 1,
          itemBuilder: (context, index) {
            final realIndex = index + 1;
            final countryISO = provider.alternateCountryCodesISO[realIndex - 1];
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
                          key: Key("${realIndex}_$countryISO"),
                          focusNode: getFocusNode(realIndex),
                          initialCountryCode: countryISO,
                          languageCode: 'en',
                          keyboardType: TextInputType.phone,
                          controller: provider.customerPhoneControllers[realIndex],
                          showDropdownIcon: true,
                          dropdownIconPosition: IconPosition.trailing,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            const NoLeadingZeroInputFormatter(),
                          ],
                          style: GoogleFonts.poppins(
                            fontSize: font12,
                            fontWeight: wt400,
                            color: black0000,
                          ),
                          decoration: const InputDecoration(
                            counterText: '',
                            contentPadding: EdgeInsets.symmetric(vertical: 1, horizontal: 10),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                          ),
                          onCountryChanged: (country) {
                            provider.setAlternateCountryCode(realIndex - 1, '+${country.dialCode}', country.code);
                          },
                          onChanged: (phone) {
                            phoneDebounce?.cancel();
                            final timer = Timer(const Duration(milliseconds: 500), () {
                              provider.validateRoomAndPhones(changedPhoneIndex: realIndex);
                            });
                            onDebounceUpdated(timer);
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
    );
  }
}

class _WhatsAppFieldData {
  final String code;
  final bool same;
  _WhatsAppFieldData(this.code, this.same);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _WhatsAppFieldData &&
          runtimeType == other.runtimeType &&
          code == other.code &&
          same == other.same;

  @override
  int get hashCode => code.hashCode ^ same.hashCode;
}

class _WhatsAppField extends StatelessWidget {
  final FocusNode focusNode;
  final Function(Timer?) onDebounceUpdated;
  final Timer? phoneDebounce;

  const _WhatsAppField({
    required this.focusNode,
    required this.onDebounceUpdated,
    required this.phoneDebounce,
  });

  @override
  Widget build(BuildContext context) {
    return Selector<SalesExecutiveProvider, _WhatsAppFieldData>(
      selector: (_, p) => _WhatsAppFieldData(p.whatsAppCountryCodeISO, p.isSameAsMobile),
      builder: (context, data, child) {
        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CheckboxListTile(
              title: const Text('Same as Primary Number '),
              value: data.same,
              onChanged: (value) => provider.toggleSameAsMobileNumber(value!),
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
                    key: Key(data.code),
                    focusNode: focusNode,
                    initialCountryCode: data.code,
                    languageCode: 'en',
                    keyboardType: TextInputType.phone,
                    controller: provider.enquiryCustomerWhatsappCt,
                    enabled: !data.same,
                    showDropdownIcon: true,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      const NoLeadingZeroInputFormatter(),
                    ],
                    dropdownIconPosition: IconPosition.trailing,
                    style: GoogleFonts.poppins(
                      fontSize: font12,
                      fontWeight: wt400,
                      color: black0000,
                    ),
                    decoration: const InputDecoration(
                      counterText: '',
                      contentPadding: EdgeInsets.symmetric(vertical: 1, horizontal: 10),
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onCountryChanged: (country) {
                      provider.setWhatsAppCountryCode('+${country.dialCode}', country.code);
                    },
                    onChanged: (phone) {
                      phoneDebounce?.cancel();
                      final timer = Timer(const Duration(milliseconds: 500), () {
                        provider.validateRoomAndPhones(changedPhoneIndex: 999);
                      });
                      onDebounceUpdated(timer);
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
    );
  }
}

class _EmailField extends StatelessWidget {
  final FocusNode focusNode;
  const _EmailField({required this.focusNode});

  @override
  Widget build(BuildContext context) {
    return Selector<SalesExecutiveProvider, bool>(
      selector: (_, p) => p.isOneTimeCustomer,
      builder: (context, isOneTimeCustomer, child) {
        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
        return TextFormField_Widget(
          focusNode: focusNode,
          controller: provider.enquiryCustomerEmailCt,
          showMandatoryIcon: !isOneTimeCustomer,
          title: "Email",
          keyboardType: TextInputType.emailAddress,
          suffixIcon: EmailDomainDropdown(
            controller: provider.enquiryCustomerEmailCt,
            focusNode: focusNode,
          ),
          validator: (value) {
            if (!isOneTimeCustomer && (value == null || value.isEmpty)) {
              return 'Please enter email';
            } else if (value != null && value.isNotEmpty) {
              if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                return 'Please enter a valid email';
              }
            }
            return null;
          },
        );
      },
    );
  }
}

class _LocationFieldData {
  final bool isLoading;
  final bool isNew;
  _LocationFieldData(this.isLoading, this.isNew);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _LocationFieldData &&
          runtimeType == other.runtimeType &&
          isLoading == other.isLoading &&
          isNew == other.isNew;

  @override
  int get hashCode => isLoading.hashCode ^ isNew.hashCode;
}

class _LocationField extends StatelessWidget {
  final FocusNode focusNode;
  final String region;
  final GlobalKey<FormState> formKeyBottomSheet;
  final Function(Timer?) onDebounceUpdated;
  final Timer? phoneDebounce;

  const _LocationField({
    required this.focusNode,
    required this.region,
    required this.formKeyBottomSheet,
    required this.onDebounceUpdated,
    required this.phoneDebounce,
  });

  @override
  Widget build(BuildContext context) {
    return Selector<SalesExecutiveProvider, _LocationFieldData>(
      selector: (_, p) => _LocationFieldData(p.isLocationLoading, p.isNewLocation()),
      builder: (context, data, child) {
        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
        return Column(
          children: [
            TextFormField_Widget(
              focusNode: focusNode,
              onPressed: () {
                provider.setSelectedLocation();
                showLocationBottomSheet(
                  context,
                  provider.enquiryCustomerLocationCt.text,
                  provider.selectedRoute,
                  region,
                  formKeyBottomSheet,
                );
                phoneDebounce?.cancel();
                final timer = Timer(const Duration(milliseconds: 500), () {
                  provider.checkFiveFieldSameCustomer();
                });
                onDebounceUpdated(timer);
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
            if (data.isLoading)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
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
            if (data.isNew)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 8, bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.amber.shade50,
                  border: Border.all(color: Colors.amber.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: Colors.amber.shade800, size: 18),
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
      },
    );
  }
}

class _BuildingNameField extends StatelessWidget {
  final String region;
  final GlobalKey<FormState> formKeyBottomSheet;
  final Function(Timer?) onDebounceUpdated;
  final Timer? phoneDebounce;

  const _BuildingNameField({
    required this.region,
    required this.formKeyBottomSheet,
    required this.onDebounceUpdated,
    required this.phoneDebounce,
  });

  @override
  Widget build(BuildContext context) {
    return Selector<SalesExecutiveProvider, bool>(
      selector: (_, p) => p.isBuildingLoading,
      builder: (context, isBuildingLoading, child) {
        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
        return TextFormField_Widget(
          onPressed: isBuildingLoading
              ? () => showSnackbar(context, "Please wait, loading buildings...")
              : () {
                  provider.setSelectedBuildingNameOrNumber(from: "NAME");
                  showBuildingNameBottomSheet(
                    context,
                    provider.selectedRoute,
                    region,
                    provider.enquiryCustomerBuildingNameCt.text,
                    formKeyBottomSheet,
                  );
                  phoneDebounce?.cancel();
                  final timer = Timer(const Duration(milliseconds: 500), () {
                    provider.checkFiveFieldSameCustomer();
                  });
                  onDebounceUpdated(timer);
                },
          readOnly: true,
          controller: provider.enquiryCustomerBuildingNameCt,
          showMandatoryIcon: false,
          title: "Building Name",
          validator: (_) => null,
        );
      },
    );
  }
}

class _BuildingNumberRowData {
  final bool isLoading;
  final bool isNew;
  final bool isOneTime;
  _BuildingNumberRowData(this.isLoading, this.isNew, this.isOneTime);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _BuildingNumberRowData &&
          runtimeType == other.runtimeType &&
          isLoading == other.isLoading &&
          isNew == other.isNew &&
          isOneTime == other.isOneTime;

  @override
  int get hashCode => isLoading.hashCode ^ isNew.hashCode ^ isOneTime.hashCode;
}

class _BuildingNumberRow extends StatelessWidget {
  final String region;
  final GlobalKey<FormState> formKeyBottomSheet;
  final Function(Timer?) onDebounceUpdated;
  final Timer? phoneDebounce;
  final bool isSalesManager;

  const _BuildingNumberRow({
    required this.region,
    required this.formKeyBottomSheet,
    required this.onDebounceUpdated,
    required this.phoneDebounce,
    required this.isSalesManager,
  });

  @override
  Widget build(BuildContext context) {
    return Selector<SalesExecutiveProvider, _BuildingNumberRowData>(
      selector: (_, p) => _BuildingNumberRowData(p.isBuildingLoading, p.isNewBuilding(), p.isOneTimeCustomer),
      builder: (context, data, child) {
        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  flex: 1,
                  child: TextFormField_Widget(
                    onPressed: data.isLoading
                        ? () => showSnackbar(context, "Please wait, loading buildings...")
                        : () {
                            provider.setSelectedBuildingNameOrNumber(from: "NUMBER");
                            showBuildingNumberBottomSheet(
                              context,
                              provider.selectedRoute,
                              region,
                              provider.enquiryCustomerBuildingNumberCt.text,
                              formKeyBottomSheet,
                            );
                            phoneDebounce?.cancel();
                            final timer = Timer(const Duration(milliseconds: 500), () {
                              provider.checkFiveFieldSameCustomer();
                            });
                            onDebounceUpdated(timer);
                          },
                    readOnly: true,
                    controller: provider.enquiryCustomerBuildingNumberCt,
                    showMandatoryIcon: false,
                    title: "Building Number",
                    validator: (_) => null,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15.0),
                    child: data.isOneTime
                        ? const SizedBox.shrink()
                        : DeliveryDaySelectionButton_Widget(
                            provider: provider,
                            isMandatory: !isSalesManager,
                          ),
                  ),
                ),
              ],
            ),
            if (data.isLoading)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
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
            if (data.isNew)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 8, bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.amber.shade50,
                  border: Border.all(color: Colors.amber.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: Colors.amber.shade800, size: 18),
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
      },
    );
  }
}

class _SelectedDeliveryDaysChips extends StatelessWidget {
  const _SelectedDeliveryDaysChips();

  @override
  Widget build(BuildContext context) {
    return Selector<SalesExecutiveProvider, List<String>>(
      selector: (_, p) => List<String>.from(p.selectedDeliveryDays),
      builder: (context, selectedDeliveryDays, child) {
        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
        return SelectedDeliveryDaysChips_Widget(provider: provider);
      },
    );
  }
}

class _FloorAndRoomFields extends StatelessWidget {
  final FocusNode floorFocusNode;
  final FocusNode roomFocusNode;
  final Function(Timer?) onDebounceUpdated;
  final Timer? phoneDebounce;

  const _FloorAndRoomFields({
    required this.floorFocusNode,
    required this.roomFocusNode,
    required this.onDebounceUpdated,
    required this.phoneDebounce,
  });

  @override
  Widget build(BuildContext context) {
    return Selector<SalesExecutiveProvider, bool>(
      selector: (_, p) => p.isOneTimeCustomer,
      builder: (context, isOneTimeCustomer, child) {
        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: TextFormField2_Widget(
                focusNode: floorFocusNode,
                controller: provider.enquiryCustomerFloorCt,
                showMandatoryIcon: !isOneTimeCustomer,
                textCapitalization: TextCapitalization.characters,
                title: "Floor",
                inputFormatters: [
                  LengthLimitingTextInputFormatter(5),
                ],
                onChanged: (value) async {
                  provider.enquiryCustomerRoomNumberCt.clear();
                  phoneDebounce?.cancel();
                  final timer = Timer(const Duration(milliseconds: 500), () {
                    provider.checkFiveFieldSameCustomer();
                  });
                  onDebounceUpdated(timer);
                },
                validator: (value) {
                  if (!isOneTimeCustomer) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Floor';
                    }
                  }
                  return null;
                },
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: TextFormField2_Widget(
                  focusNode: roomFocusNode,
                  controller: provider.enquiryCustomerRoomNumberCt,
                  textCapitalization: TextCapitalization.characters,
                  showMandatoryIcon: !isOneTimeCustomer,
                  title: "Room Number",
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(10),
                  ],
                  onChanged: (value) async {
                    phoneDebounce?.cancel();
                    final timer = Timer(const Duration(milliseconds: 500), () {
                      provider.validateRoomAndPhones();
                      provider.checkFiveFieldSameCustomer();
                    });
                    onDebounceUpdated(timer);
                  },
                  validator: (value) {
                    if (!isOneTimeCustomer) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Room Number';
                      }
                    }
                    return null;
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _BuildingLocationData {
  final bool isOneTime;
  final double lat;
  final double lng;
  final String address;
  _BuildingLocationData(this.isOneTime, this.lat, this.lng, this.address);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _BuildingLocationData &&
          runtimeType == other.runtimeType &&
          isOneTime == other.isOneTime &&
          lat == other.lat &&
          lng == other.lng &&
          address == other.address;

  @override
  int get hashCode => isOneTime.hashCode ^ lat.hashCode ^ lng.hashCode ^ address.hashCode;
}

class _BuildingLocationField extends StatelessWidget {
  final FocusNode focusNode;
  final bool isSalesManager;

  const _BuildingLocationField({
    required this.focusNode,
    required this.isSalesManager,
  });

  @override
  Widget build(BuildContext context) {
    return Selector<SalesExecutiveProvider, _BuildingLocationData>(
      selector: (_, p) => _BuildingLocationData(
        p.isOneTimeCustomer,
        p.enquiryBuildingLocationLatitude,
        p.enquiryBuildingLocationLongitude,
        p.enquiryCustomerBuildingLocationCt.text,
      ),
      builder: (context, data, child) {
        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
        final showMandatory = !data.isOneTime && !isSalesManager;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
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
                  if (showMandatory)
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
            LocationTextfield_Widget(
              focusNode: focusNode,
              controller: provider.enquiryCustomerBuildingLocationCt,
              readOnly: true,
              showLinkIcon: true,
              latitude: data.lat,
              longitude: data.lng,
              onLocationPicked:
                  (LatLng location, String address, String streetName) {
                provider.pickLocationLatAndLong(location, address);
                provider.enquiryCustomerStreetCt.text = streetName;
                Navigator.pop(context);
              },
              onPressed: () {
                callNext(DetailedMapScreen(
                  initialLocation: (data.lat != 0 && data.lng != 0)
                      ? LatLng(data.lat, data.lng)
                      : null,
                  initialAddress: data.address,
                  onLocationPicked: (LatLng location, String address, String streetName) {
                    provider.pickLocationLatAndLong(location, address);
                    provider.enquiryCustomerStreetCt.text = streetName;
                    Navigator.pop(context);
                  },
                ), context);
              },
              validator: (value) {
                if (showMandatory) {
                  if (value == null || value.isEmpty) {
                    return 'Please select Building Location';
                  }
                }
                return null;
              },
            ),
          ],
        );
      },
    );
  }
}

class _StreetMainRoadLandmark extends StatelessWidget {
  const _StreetMainRoadLandmark();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
    return Column(
      children: [
        TextFormField_Widget(
          controller: provider.enquiryCustomerStreetCt,
          showMandatoryIcon: false,
          title: "Street Name ",
          validator: (value) => null,
        ),
        TextFormField_Widget(
          controller: provider.enquiryCustomerMainRoadCt,
          title: "Main Road",
          showMandatoryIcon: false,
          validator: (value) => null,
        ),
        TextFormField_Widget(
          controller: provider.enquiryCustomerLandmarkCt,
          title: "Landmark",
          showMandatoryIcon: false,
          validator: (value) => null,
        ),
      ],
    );
  }
}

class _VatTypeSelection extends StatelessWidget {
  const _VatTypeSelection();

  @override
  Widget build(BuildContext context) {
    return Selector<SalesExecutiveProvider, String>(
      selector: (_, p) => p.customerVatType,
      builder: (context, vatType, child) {
        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: InkWell(
                onTap: () => provider.updateCustomerVatType('INCLUDING'),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 7),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    children: [
                      Radio<String>(
                        value: 'INCLUDING',
                        groupValue: vatType,
                        onChanged: (String? value) {
                          if (value != null) {
                            provider.updateCustomerVatType(value);
                          }
                        },
                        activeColor: blue8ED0,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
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
                onTap: () => provider.updateCustomerVatType('EXCLUDING'),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 7),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    children: [
                      Radio<String>(
                        value: 'EXCLUDING',
                        groupValue: vatType,
                        onChanged: (String? value) {
                          if (value != null) {
                            provider.updateCustomerVatType(value);
                          }
                        },
                        activeColor: blue8ED0,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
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
              ),
            ),
          ],
        );
      },
    );
  }
}

class _RequiredBottlesAndPriceData {
  final bool isPetBottle;
  final bool isOneTime;
  _RequiredBottlesAndPriceData(this.isPetBottle, this.isOneTime);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _RequiredBottlesAndPriceData &&
          runtimeType == other.runtimeType &&
          isPetBottle == other.isPetBottle &&
          isOneTime == other.isOneTime;

  @override
  int get hashCode => isPetBottle.hashCode ^ isOneTime.hashCode;
}

class _RequiredBottlesAndPrice extends StatelessWidget {
  final FocusNode requiredBottlesFocusNode;
  final FocusNode bottlePriceFocusNode;
  final Function(Timer?) onDebounceUpdated;
  final Timer? phoneDebounce;
  final bool isSalesManager;

  const _RequiredBottlesAndPrice({
    required this.requiredBottlesFocusNode,
    required this.bottlePriceFocusNode,
    required this.onDebounceUpdated,
    required this.phoneDebounce,
    required this.isSalesManager,
  });

  @override
  Widget build(BuildContext context) {
    return Selector<SalesExecutiveProvider, _RequiredBottlesAndPriceData>(
      selector: (_, p) => _RequiredBottlesAndPriceData(p.isPetBottleCustomer, p.isOneTimeCustomer),
      builder: (context, data, child) {
        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextFormField2_Widget(
                focusNode: requiredBottlesFocusNode,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                keyboardType: TextInputType.number,
                controller: provider.enquiryCustomerRequiredBottleCt,
                showMandatoryIcon: !data.isPetBottle && !data.isOneTime && !isSalesManager,
                title: "Required Bottles",
                onChanged: (String value) {
                  phoneDebounce?.cancel();
                  final timer = Timer(const Duration(milliseconds: 500), () {
                    provider.fetchBottlePriceCalculation(value);
                  });
                  onDebounceUpdated(timer);
                },
                validator: (value) {
                  if (!data.isPetBottle && !data.isOneTime && !isSalesManager) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Bottle Count';
                    }
                    int? bottleCount = int.tryParse(value);
                    if (bottleCount == null || bottleCount <= 0) {
                      return 'Please enter a valid number greater than zero';
                    }
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: TextFormField2_Widget(
                focusNode: bottlePriceFocusNode,
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$'))],
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                controller: provider.enquiryCustomerWaterPriceCt,
                showMandatoryIcon: !data.isOneTime,
                title: "Bottle Price (AED)",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter Bottle Price';
                  }
                  double? bottlePrice = double.tryParse(value);
                  if (bottlePrice == null || bottlePrice <= 0) {
                    return 'Please enter a valid price greater than zero';
                  }
                  return null;
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DepositOptionSelectorData {
  final double fiveGallonPrice;
  final List<double> availablePrices;
  _DepositOptionSelectorData(this.fiveGallonPrice, this.availablePrices);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _DepositOptionSelectorData &&
          runtimeType == other.runtimeType &&
          fiveGallonPrice == other.fiveGallonPrice &&
          _listsEqual(availablePrices, other.availablePrices);

  @override
  int get hashCode => fiveGallonPrice.hashCode ^ availablePrices.hashCode;
}

class _DepositOptionSelector extends StatelessWidget {
  const _DepositOptionSelector();

  @override
  Widget build(BuildContext context) {
    return Selector<SalesExecutiveProvider, _DepositOptionSelectorData>(
      selector: (_, p) => _DepositOptionSelectorData(p.fiveGallonBottlePrice, p.availableDepositPrices),
      builder: (context, data, child) {
        if (data.availablePrices.isEmpty) {
          return const SizedBox.shrink();
        }
        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: data.availablePrices.map((priceVal) {
                    final isSelected = (data.fiveGallonPrice == priceVal);
                    final labelText =
                        "${priceVal.toStringAsFixed(priceVal.truncateToDouble() == priceVal ? 0 : 2)} AED";
                    return GestureDetector(
                      onTap: () {
                        provider.selectDepositPrice(priceVal);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xFF2C3F9D) : const Color(0xFFF4F5F7),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected ? const Color(0xFF2C3F9D) : const Color(0xFFE2E8F0),
                            width: isSelected ? 1.5 : 1.0,
                          ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: const Color(0xFF2C3F9D).withValues(alpha: 0.25),
                                    blurRadius: 6,
                                    offset: const Offset(0, 2),
                                  )
                                ]
                              : null,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isSelected ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                              size: 14,
                              color: isSelected ? Colors.white : Colors.grey.shade500,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              labelText,
                              style: TextStyle(
                                color: isSelected ? Colors.white : const Color(0xFF2D3748),
                                fontSize: 12,
                                fontWeight: isSelected ? wt600 : wt500,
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
    );
  }
}

class _FocBottlesFields extends StatelessWidget {
  final Function(Timer?) onDebounceUpdated;
  final Timer? phoneDebounce;

  const _FocBottlesFields({
    required this.onDebounceUpdated,
    required this.phoneDebounce,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
    return Row(
      children: [
        Expanded(
          child: TextFormField_Widget(
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            keyboardType: TextInputType.number,
            controller: provider.enquiryCustomerFOCBottleCt,
            showMandatoryIcon: false,
            title: "FOC Bottles",
            onChanged: (String value) {
              phoneDebounce?.cancel();
              final timer = Timer(const Duration(milliseconds: 500), () {
                provider.fetchBottlePriceCalculation(value);
              });
              onDebounceUpdated(timer);
            },
            validator: (value) => null,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: TextFormField_Widget(
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            keyboardType: TextInputType.number,
            controller: provider.enquiryCustomerMarketingFOCBottleCt,
            showMandatoryIcon: false,
            title: "M-FOC Bottles",
            onChanged: (String value) {},
            validator: (value) => null,
          ),
        ),
      ],
    );
  }
}

class _FollowUpDate extends StatelessWidget {
  const _FollowUpDate();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
        const SizedBox(height: 5),
        CalendarTextfield_Widget(
          controller: provider.enquiryCustomerFollowUpDateCt,
        ),
      ],
    );
  }
}

class _DndSwitch extends StatelessWidget {
  const _DndSwitch();

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Selector<SalesExecutiveProvider, bool>(
      selector: (_, p) => p.enquiryDndStatus,
      builder: (context, dndStatus, child) {
        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
        return Container(
          padding: const EdgeInsets.only(left: 16.0),
          height: height / 18.7,
          width: width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: whiteFFFF,
          ),
          child: Row(
            children: [
              Row(
                children: [
                  Icon(
                    Icons.do_not_disturb_on,
                    color: Colors.red,
                    size: width / 24,
                  ),
                  const SizedBox(width: 5),
                  Text_Widget(text: 'Do Not Disturb', fontSize: font12)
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
                            onPressed: () => Navigator.pop(_, false),
                            child: Text('Cancel',
                                style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                        fontSize: font15,
                                        fontWeight: wt400,
                                        color: Colors.blue))),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(_, true),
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
          ),
        );
      },
    );
  }
}

class _RemarksField extends StatelessWidget {
  const _RemarksField();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
    return TextFormField_Widget(
      controller: provider.enquiryCustomerRemarkCt,
      keyboardType: TextInputType.multiline,
      title: "Remarks",
      validator: (value) => null,
    );
  }
}

class _CurrentSupplierDetails extends StatelessWidget {
  final String region;
  final GlobalKey<FormState> formKeyBottomSheet;

  const _CurrentSupplierDetails({
    required this.region,
    required this.formKeyBottomSheet,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
    return Container(
      padding: const EdgeInsets.all(14),
      color: const Color.fromARGB(255, 230, 247, 255),
      child: Column(
        children: [
          TextFormField_Widget(
            onPressed: () {
              provider.setSelectedCurrentSupplier();
              showCurrentSupplierBottomSheet(
                context,
                provider.selectedRoute,
                region,
                provider.enquiryCustomerCurrentSupplierCt.text,
                formKeyBottomSheet,
              );
            },
            readOnly: true,
            controller: provider.enquiryCustomerCurrentSupplierCt,
            showMandatoryIcon: false,
            title: "Current Supplier",
            validator: (value) => null,
          ),
          TextFormField_Widget(
            controller: provider.enquiryCustomerCurrentPrizeCt,
            title: "Current Price",
            keyboardType: TextInputType.phone,
            inputFormatters: [
              LengthLimitingTextInputFormatter(6),
            ],
            validator: (value) => null,
          ),
          TextFormField_Widget(
            controller: provider.enquiryCustomerCurrentWeeklyConsumptionCt,
            title: "Current Weekly Consumption",
            keyboardType: TextInputType.phone,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(10),
            ],
            validator: (value) => null,
          ),
        ],
      ),
    );
  }
}

class _ExistingCustomerDetailsSection extends StatelessWidget {
  const _ExistingCustomerDetailsSection();

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Selector<SalesExecutiveProvider, int>(
      selector: (_, p) => p.existingAccessoriesList.length,
      builder: (context, accessoriesLength, child) {
        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
        return Column(
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 15),
              padding: const EdgeInsets.only(left: 16.0),
              height: height / 18.7,
              width: width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: whiteFFFF,
              ),
              child: Row(
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.do_not_disturb_on,
                        color: Colors.red,
                        size: width / 24,
                      ),
                      const SizedBox(width: 5),
                      Text_Widget(text: 'Do Not Disturb', fontSize: font12)
                    ],
                  ),
                  const Spacer(),
                  EnableSwitch_Widget(
                    onSwitchChanged: (value) {
                      provider.setDndStatus(value);
                    },
                  ),
                ],
              ),
            ),
            TextFormField2_Widget(
              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$'))],
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              controller: provider.enquiryCustomerWaterPriceCt,
              showMandatoryIcon: !provider.isOneTimeCustomer,
              title: "Customer Price (AED)",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter Customer Price';
                }
                double? bottlePrice = double.tryParse(value);
                if (bottlePrice == null || bottlePrice <= 0) {
                  return 'Please enter a valid price greater than zero';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: TextFormField2_Widget(
                    controller: provider.existingDepositCt,
                    showMandatoryIcon: false,
                    title: "Deposit",
                    keyboardType: TextInputType.phone,
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(5),
                    ],
                    validator: (value) => null,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15.0),
                    child: TextFormField2_Widget(
                      controller: provider.existingFacilityCt,
                      showMandatoryIcon: false,
                      title: "Facility",
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(5),
                      ],
                      validator: (value) => null,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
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
            ListView.builder(
              shrinkWrap: true,
              itemCount: accessoriesLength,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (BuildContext context5, int index) {
                var item = provider.existingAccessoriesList[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 5),
                    Text_Widget(
                      text: item.productName,
                      fontSize: font14,
                      fontweight: wt400,
                      color: Colors.black,
                    ),
                    const SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                            validator: (value) => null,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: TextFormField2_Widget(
                              keyboardType: TextInputType.phone,
                              inputFormatters: [LengthLimitingTextInputFormatter(5)],
                              controller: item.productFacilityQuantity,
                              showMandatoryIcon: false,
                              title: "Facility",
                              validator: (value) => null,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 15),
          ],
        );
      },
    );
  }
}

class _ActionButtonsSection extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final String callType;
  final String userId;
  final String userName;
  final String userPhone;
  final String region;
  final String regionId;
  final String fromWhere;
  final String enquiryId;
  final String loginUserType;
  final String taskId;
  final String customerId;
  final String logId;
  final bool isFromTask;
  final bool isFromCustReq;
  final bool isSalesManager;
  final Function(BuildContext, SalesExecutiveProvider) requestFocusForFirstInvalidField;
  final Function(SalesExecutiveProvider) hasEmptyMandatoryTextFields;

  const _ActionButtonsSection({
    required this.formKey,
    required this.callType,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.region,
    required this.regionId,
    required this.fromWhere,
    required this.enquiryId,
    required this.loginUserType,
    required this.taskId,
    required this.customerId,
    required this.logId,
    required this.isFromTask,
    required this.isFromCustReq,
    required this.isSalesManager,
    required this.requestFocusForFirstInvalidField,
    required this.hasEmptyMandatoryTextFields,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Selector<SalesExecutiveProvider, Tuple2<bool, bool>>(
      selector: (_, p) => Tuple2(p.isExistingCustomer, p.isEnquiryLoading),
      builder: (context, data, child) {
        final isExisting = data.item1;
        final isEnquiryLoading = data.item2;
        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);

        if (isEnquiryLoading) {
          return const Center(
            child: SizedBox(
              height: 28,
              width: 28,
              child: CircularProgressIndicator(color: blue0DED),
            ),
          );
        }

        if (isExisting) {
          return Column(
            children: [
              const PetBottleEnquiry_Widget(),
              const SizedBox(height: 15),
              SizedBox(
                width: width,
                child: SecondaryButton_Widget(
                  text: 'Save',
                  onPressed: () {
                    if (provider.isPetBottleCustomer) {
                      var selectedProducts = provider.petBottleList
                          .where((product) => product.isSelected)
                          .toList();
                      if (selectedProducts.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please select at least one pet bottle product'),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                    }
                    if (provider.customerPhoneControllers.isEmpty ||
                        provider.customerPhoneControllers[0].text
                            .trim()
                            .isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter Primary Mobile Number'),
                          behavior: SnackBarBehavior.floating,
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }
                    for (int i = 1;
                        i < provider.customerPhoneControllers.length;
                        i++) {
                      if (provider.customerPhoneControllers[i].text
                          .trim()
                          .isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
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
                    if (provider.isSameAsMobile) {
                      provider.enquiryCustomerWhatsappCt.text =
                          provider.customerPhoneControllers[0].text.trim();
                    }
                    if (provider.enquiryCustomerWhatsappCt.text
                        .trim()
                        .isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter WhatsApp number'),
                          behavior: SnackBarBehavior.floating,
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }
                    if (formKey.currentState!.validate()) {
                      if (isSalesManager) {
                        String key;
                        String custId;
                        if (fromWhere == "NEW") {
                          key = "EN${DateTime.now().millisecondsSinceEpoch}";
                          custId = "CT${DateTime.now().millisecondsSinceEpoch}";
                        } else {
                          key = enquiryId;
                          String newCode = enquiryId.replaceFirst("CCE", "").replaceFirst("EN", "").replaceFirst("CT", "");
                          custId = "CT$newCode";
                        }
                        provider.isEnquiryLoaderOn();
                        if (provider.isEnquiryLoading) {
                          provider.addEnquiry(
                            context,
                            callType,
                            provider.selectedRoute,
                            region,
                            regionId,
                            userName,
                            userId,
                            userPhone,
                            key,
                            'Save',
                            fromWhere,
                            custId,
                            (logId.isEmpty || logId == 'ENQUIRY') ? taskId : logId,
                            isFromTask,
                            isFromCustReq,
                          );
                        }
                      } else {
                        if (fromWhere == "NEW" ||
                            fromWhere == "NEW_CONNECTION" ||
                            callType.trim().toUpperCase() == "EXISTING CUSTOMER" ||
                            callType.trim().toUpperCase() == "EXISTING_CUSTOMER") {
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
                                    final mainPro = Provider.of<MainProvider>(context, listen: false);
                                    processSave(
                                      fromWhere,
                                      loginUserType,
                                      enquiryId,
                                      provider,
                                      mainPro,
                                      region,
                                      regionId,
                                      userName,
                                      userId,
                                      userPhone,
                                      isFromTask,
                                      (logId.isEmpty || logId == 'ENQUIRY') ? taskId : logId,
                                      context,
                                    );
                                  },
                                  child: Text("Yes",
                                      style: GoogleFonts.poppins(
                                          textStyle: TextStyle(
                                              fontSize: font15,
                                              fontWeight: wt500,
                                              color: Colors.red))),
                                ),
                              ],
                            ),
                          );
                        } else {
                          final mainPro = Provider.of<MainProvider>(context, listen: false);
                          processSave(
                            fromWhere,
                            loginUserType,
                            enquiryId,
                            provider,
                            mainPro,
                            region,
                            regionId,
                            userName,
                            userId,
                            userPhone,
                            isFromTask,
                            (logId.isEmpty || logId == 'ENQUIRY') ? taskId : logId,
                            context,
                          );
                        }
                      }
                    } else {
                      requestFocusForFirstInvalidField(context, provider);
                      if (hasEmptyMandatoryTextFields(provider)) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please fill all required fields'),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Colors.red,
                          ),
                        );
                      } else if (!provider.isOneTimeCustomer && provider.enquiryCustomerLocationCt.text.isEmpty) {
                        showSnackbar(context, "Please select Location");
                      } else if (!provider.isOneTimeCustomer && !isSalesManager && provider.enquiryCustomerBuildingLocationCt.text.isEmpty) {
                        showSnackbar(context, "Please select Building Location");
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please fill all required fields'),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                ),
              ),
            ],
          );
        } else {
          return Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                      text: 'Save as Enquiry',
                      onPressed: () {
                        void proceed() {
                          if (provider.isPetBottleCustomer) {
                            var selectedProducts = provider.petBottleList
                                .where((product) => product.isSelected)
                                .toList();
                            if (selectedProducts.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Please select at least one pet bottle product'),
                                  behavior: SnackBarBehavior.floating,
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }
                          }
                          if (provider.customerPhoneControllers.isEmpty ||
                              provider.customerPhoneControllers[0].text
                                  .trim()
                                  .isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please enter Primary Mobile Number'),
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                          for (int i = 1;
                              i < provider.customerPhoneControllers.length;
                              i++) {
                            if (provider.customerPhoneControllers[i].text
                                .trim()
                                .isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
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
                          if (provider.isSameAsMobile) {
                            provider.enquiryCustomerWhatsappCt.text =
                                provider.customerPhoneControllers[0].text.trim();
                          }
                          if (provider.enquiryCustomerWhatsappCt.text
                              .trim()
                              .isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please enter WhatsApp number'),
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                          if (formKey.currentState!.validate()) {
                            if (!provider.isOneTimeCustomer && !isSalesManager && provider.selectedDeliveryDays.isEmpty) {
                              showSnackbar(context, "Please select delivery days");
                              return;
                            }
                            if (!provider.isOneTimeCustomer &&
                                provider.enquiryCustomerBuildingNameCt.text.isEmpty &&
                                provider.enquiryCustomerBuildingNumberCt.text.isEmpty) {
                              showSnackbar(context, "Please enter Building Name or Number");
                              return;
                            }
                            if (loginUserType.trim().toUpperCase() == "SALESMAN") {
                              if (provider.selectedCustomerCategory.isNotEmpty) {
                                String key;
                                if (fromWhere == "NEW") {
                                  key = "EN${DateTime.now().millisecondsSinceEpoch}";
                                } else {
                                  key = enquiryId;
                                }

                                provider.isEnquiryLoaderOn();
                                if (provider.isEnquiryLoading) {
                                  provider.addEnquiry(
                                    context,
                                    callType,
                                    provider.selectedRoute,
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

                                  if (provider.discountedPetBottleList.isNotEmpty) {
                                    provider.addPetBottleDiscountRequest(
                                      context,
                                      callType,
                                      provider.selectedRoute,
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
                                showSnackbar(context, "Please select customer category");
                              }
                            } else {
                              if (provider.selectedRoute.isNotEmpty) {
                                if (provider.selectedCustomerCategory.isNotEmpty) {
                                  final mainPro = Provider.of<MainProvider>(context, listen: false);
                                  mainPro.updateTabHome('Enquiries');
                                  String key;
                                  if (fromWhere == "NEW") {
                                    key = "EN${DateTime.now().millisecondsSinceEpoch}";
                                  } else {
                                    key = enquiryId;
                                  }
                                  provider.isEnquiryLoaderOn();
                                  if (provider.isEnquiryLoading) {
                                    provider.addEnquiry(
                                      context,
                                      callType,
                                      provider.selectedRoute,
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
                                    if (provider.discountedPetBottleList.isNotEmpty) {
                                      provider.addPetBottleDiscountRequest(
                                        context,
                                        callType,
                                        provider.selectedRoute,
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
                                  showSnackbar(context, "Please select customer category");
                                }
                              } else {
                                showSnackbar(context, "Please select route");
                              }
                            }
                            bool isSameCustomer = !provider.roomExists &&
                                !provider.hasAnyPhoneConflict &&
                                !provider.sameCustomerFiveFieldMatch;

                            if (!isSameCustomer) {
                              showSuccessSnackbar(context, "Same customer request sent successfully.");
                            }
                          } else {
                            requestFocusForFirstInvalidField(context, provider);
                            if (hasEmptyMandatoryTextFields(provider)) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Please fill all required fields'),
                                  behavior: SnackBarBehavior.floating,
                                  backgroundColor: Colors.red,
                                ),
                              );
                            } else if (!provider.isOneTimeCustomer && provider.enquiryCustomerLocationCt.text.isEmpty) {
                              showSnackbar(context, "Please select Location");
                            } else if (!provider.isOneTimeCustomer && !isSalesManager && provider.enquiryCustomerBuildingLocationCt.text.isEmpty) {
                              showSnackbar(context, "Please select Building Location");
                            } else if (!provider.isOneTimeCustomer && !isSalesManager && provider.selectedDeliveryDays.isEmpty) {
                              showSnackbar(context, "Please select delivery days");
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Please fill all required fields'),
                                  behavior: SnackBarBehavior.floating,
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          }
                        }

                        if (callType.trim().toUpperCase() == "NEW_CONNECTION") {
                          showDialog(
                            context: context,
                            builder: (context56) => AlertDialog(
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
                                              fontSize: font15,
                                              fontWeight: wt500,
                                              color: Colors.red))),
                                ),
                              ],
                            ),
                          );
                        } else {
                          proceed();
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          );
        }
      },
    );
  }
}

// ==========================================
// OUTSIDE PROCESS SAVE HELPER
// ==========================================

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
    String newCode = enquiryId.replaceFirst("CCE", "").replaceFirst("EN", "").replaceFirst("CT", "");
    customerId = "CT$newCode";
  }

  bool isSameCustomer =
      !value3.roomExists &&
          !value3.hasAnyPhoneConflict &&
          !value3.sameCustomerFiveFieldMatch;
  if (!isSameCustomer) {
    showSuccessSnackbar(context, "Same customer request sent successfully.");
  }

  if (loginUserType == "SALESMAN") {
    if (value3.selectedCustomerCategory.isNotEmpty) {
      value3.isEnquiryLoaderOn();
      if (value3.isEnquiryLoading) {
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
        if (!context.mounted) return;
        value3.addExistingCustomerProducts(key, customerId, context, isFromTask: isFromTask);
      }
    } else {
      showSnackbar(context, "Please select customer category");
    }
  } else {
    if (value3.selectedRoute.isNotEmpty) {
      if (value3.selectedCustomerCategory.isNotEmpty) {
        mainPro.updateTabHome('Enquiries');
        value3.isEnquiryLoaderOn();
        if (value3.isEnquiryLoading) {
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
          if (!context.mounted) return;
          value3.addExistingCustomerProducts(key, customerId, context, isFromTask: isFromTask);
        }
      } else {
        showSnackbar(context, "Please select customer category");
      }
    } else {
      showSnackbar(context, "Please select route");
    }
  }
}
