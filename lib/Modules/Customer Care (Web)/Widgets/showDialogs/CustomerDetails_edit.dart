import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl_phone_field/countries.dart' as intl;
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';

class EditCustomerCareDetails extends StatefulWidget {
  final String cusID;

  const EditCustomerCareDetails({super.key, required this.cusID});

  @override
  State<EditCustomerCareDetails> createState() => _EditCustomerCareDetailsState();
}

class _EditCustomerCareDetailsState extends State<EditCustomerCareDetails> {
  final List<TextEditingController> _phoneControllers = List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _phoneFocusNodes = List.generate(4, (_) => FocusNode());
  final _formKey = GlobalKey<FormState>();
  List<String> _phoneNumbers = [];
  List<String> _originalPhoneNumbers = [];
  bool _isSubmitted = false;

  CountryCode _defaultCustomerCountryCode = const CountryCode(
    name: 'United Arab Emirates',
    code: 'AE',
    dialCode: '+971',
  );
  late List<CountryCode> _countryCodes;
  List<CountryCode> _originalCountryCodes = [];

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    _defaultCustomerCountryCode = _resolveCustomerCountryCode(provider);
    _countryCodes = List.generate(4, (_) => _defaultCustomerCountryCode);
    _loadInitialPhoneNumbers(provider);
    _originalPhoneNumbers = List<String>.from(_phoneNumbers);
    _originalCountryCodes = List<CountryCode>.from(_countryCodes);
  }

  CountryCode _resolveCustomerCountryCode(CustomerCareWebMainProvider provider) {
    // 1. Check primary phone from CUSTOMER_PHONE or CUSTOMER_PHONE_NUMBERS[0]
    String primaryPhone = provider.getCustomerValue("CUSTOMER_PHONE", "").trim();
    if (primaryPhone.isEmpty) {
      var phones = provider.customerDetailsForExistingCustomer?['CUSTOMER_PHONE_NUMBERS'];
      if (phones is List && phones.isNotEmpty) {
        primaryPhone = phones[0].toString().trim();
      }
    }
    if (primaryPhone.isNotEmpty && primaryPhone.startsWith('+')) {
      return _getCountryCodeFromNumber(
        primaryPhone,
        const CountryCode(name: 'United Arab Emirates', code: 'AE', dialCode: '+971'),
      );
    }

    // 2. Check COUNTRY_CODE or CUSTOMER_COUNTRY_CODE field
    var cCode = provider.customerDetailsForExistingCustomer?['COUNTRY_CODE'] ??
        provider.customerDetailsForExistingCustomer?['CUSTOMER_COUNTRY_CODE'];
    if (cCode != null && cCode.toString().trim().isNotEmpty) {
      String cStr = cCode.toString().trim();
      for (var element in codes) {
        if (element['code']?.toString().toUpperCase() == cStr.toUpperCase() ||
            element['dial_code']?.toString() == cStr ||
            element['dial_code']?.toString() == '+$cStr') {
          return CountryCode(
            name: element['name'] ?? '',
            code: element['code'] ?? '',
            dialCode: element['dial_code'] ?? '',
          );
        }
      }
    }

    // 3. Fallback to UAE (+971)
    return const CountryCode(
      name: 'United Arab Emirates',
      code: 'AE',
      dialCode: '+971',
    );
  }

  CountryCode _getCountryCodeFromNumber(String number, CountryCode fallback) {
    if (number.startsWith('+')) {
      CountryCode? bestMatch;
      int maxDialLen = 0;
      for (var element in codes) {
        String dialCode = element['dial_code'] ?? '';
        if (dialCode.isNotEmpty && number.startsWith(dialCode)) {
          if (dialCode.length > maxDialLen) {
            maxDialLen = dialCode.length;
            bestMatch = CountryCode(
              name: element['name'] ?? '',
              code: element['code'] ?? '',
              dialCode: dialCode,
            );
          }
        }
      }
      if (bestMatch != null) return bestMatch;
    }
    return fallback;
  }

  String _formatToShow(String number, String dialCode) {
    if (number.isEmpty) return '';
    String rawDial = dialCode.replaceAll('+', '');
    String result = number;
    if (result.startsWith(dialCode)) {
      result = result.substring(dialCode.length);
    } else if (result.startsWith('+$rawDial')) {
      result = result.substring(('+$rawDial').length);
    } else if (result.startsWith(rawDial)) {
      
      result = result.substring(rawDial.length);
    }
    if (result.startsWith('0')) {
      result = result.replaceFirst(RegExp(r'^0+'), '');
    }
    return result;
  }

  String _formatToSave(String number, String dialCode) {
    if (number.isEmpty) return '';
    String cleaned = number.replaceAll(RegExp(r'\D'), '');
    String rawDial = dialCode.replaceAll('+', '');

    if (cleaned.startsWith('00$rawDial')) {
      cleaned = cleaned.substring(2);
    }
    if (cleaned.startsWith(rawDial)) {
      String suffix = cleaned.substring(rawDial.length);
      if (suffix.startsWith('0')) {
        suffix = suffix.replaceFirst(RegExp(r'^0+'), '');
      }
      return '+$rawDial$suffix';
    }
    if (cleaned.startsWith('0')) {
      cleaned = cleaned.replaceFirst(RegExp(r'^0+'), '');
    }
    return dialCode.startsWith('+') ? '$dialCode$cleaned' : '+$dialCode$cleaned';
  }

  int _getMaxLength(CountryCode? country) {
    if (country == null) return 10;
    String iso = country.code.trim();
    String dial = country.dialCode.replaceAll('+', '').trim();

    if (iso.isNotEmpty) {
      try {
        final match = intl.countries.firstWhere(
          (c) => c.code.toUpperCase() == iso.toUpperCase(),
        );
        return match.maxLength;
      } catch (_) {}
    }

    if (dial.isNotEmpty) {
      try {
        final match = intl.countries.firstWhere(
          (c) => c.dialCode == dial,
        );
        return match.maxLength;
      } catch (_) {}
    }

    return 10;
  }

  int _getMinLength(CountryCode? country) {
    if (country == null) return 7;
    String iso = country.code.trim();
    String dial = country.dialCode.replaceAll('+', '').trim();

    if (iso.isNotEmpty) {
      try {
        final match = intl.countries.firstWhere(
          (c) => c.code.toUpperCase() == iso.toUpperCase(),
        );
        return match.minLength;
      } catch (_) {}
    }

    if (dial.isNotEmpty) {
      try {
        final match = intl.countries.firstWhere(
          (c) => c.dialCode == dial,
        );
        return match.minLength;
      } catch (_) {}
    }

    return 7;
  }

  void _loadInitialPhoneNumbers(CustomerCareWebMainProvider provider) {
    var phones = provider.customerDetailsForExistingCustomer?['CUSTOMER_PHONE_NUMBERS'];

    // If array is missing or empty, try to get from the primary phone field
    if (phones == null || (phones is List && phones.isEmpty)) {
      String primaryPhone = provider.getCustomerValue("CUSTOMER_PHONE", "");
      if (primaryPhone.isNotEmpty) {
        phones = [primaryPhone];
      }
    }

    List<String> rawPhoneList = (phones is List)
        ? List<String>.from(phones.take(4).map((e) => e.toString().trim()))
        : [];

    for (int i = 0; i < 4; i++) {
      if (i < rawPhoneList.length && rawPhoneList[i].isNotEmpty) {
        String rawNum = rawPhoneList[i];
        if (rawNum.startsWith('+')) {
          CountryCode detected = _getCountryCodeFromNumber(rawNum, _defaultCustomerCountryCode);
          _countryCodes[i] = detected;
          _phoneControllers[i].text = _formatToShow(rawNum, detected.dialCode);
        } else {
          _countryCodes[i] = _defaultCustomerCountryCode;
          _phoneControllers[i].text = _formatToShow(rawNum, _defaultCustomerCountryCode.dialCode);
        }
      } else {
        _countryCodes[i] = _defaultCustomerCountryCode;
        _phoneControllers[i].text = '';
      }
    }

    _updatePhoneNumbersListOnly();
  }

  void _updatePhoneNumbersListOnly() {
    List<String> updatedList = [];
    for (int i = 0; i < 4; i++) {
      String localText = _phoneControllers[i].text.trim();
      if (localText.isNotEmpty) {
        String savedNum = _formatToSave(localText, _countryCodes[i].dialCode);
        if (savedNum.isNotEmpty) {
          updatedList.add(savedNum);
        }
      }
    }
    _phoneNumbers = updatedList;
  }

  void _updatePhoneNumbers() {
    _updatePhoneNumbersListOnly();
    final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    provider.customerDetailsForExistingCustomer?['CUSTOMER_PHONE_NUMBERS'] = _phoneNumbers;
    if (_phoneNumbers.isNotEmpty) {
      provider.customerDetailsForExistingCustomer?['CUSTOMER_PHONE'] = _phoneNumbers[0];
    }
    if (_countryCodes.isNotEmpty) {
      provider.customerDetailsForExistingCustomer?['COUNTRY_CODE'] = _countryCodes[0].dialCode;
    }
    provider.notifyCustomerDetailsChanged();
  }

  void _revertPhoneNumbers() {
    final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    provider.customerDetailsForExistingCustomer?['CUSTOMER_PHONE_NUMBERS'] = _originalPhoneNumbers;
    if (_originalPhoneNumbers.isNotEmpty) {
      provider.customerDetailsForExistingCustomer?['CUSTOMER_PHONE'] = _originalPhoneNumbers[0];
    }
    if (_originalCountryCodes.isNotEmpty) {
      provider.customerDetailsForExistingCustomer?['COUNTRY_CODE'] = _originalCountryCodes[0].dialCode;
    }
    provider.notifyCustomerDetailsChanged();
  }

  Widget _buildPhoneField(int index) {
    bool isPrimary = index == 0;
    int maxLen = _getMaxLength(_countryCodes[index]);
    int minLen = _getMinLength(_countryCodes[index]);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const SizedBox(width: 16),
            Text_Widget(
              text: isPrimary ? 'Primary Phone Number' : 'Phone Number ${index + 1}',
              fontSize: font13,
              color: isPrimary ? grey9B9B : grey5454,
              fontweight: isPrimary ? wt600 : wt400,
            ),
            if (isPrimary) ...[
              sizedBoxWT5,
              const Icon(Icons.lock, size: 12, color: grey9B9B),
            ],
          ],
        ),
        const SizedBox(height: 2),
        Container(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height / 15,
          ),
          width: MediaQuery.of(context).size.width / 1.1,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: isPrimary ? Colors.white24 : whiteFFFF,
            border: isPrimary ? Border.all(color: grey.withValues(alpha: 0.5)) : null,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Country Code Selector / Display
              InkWell(
                onTap: isPrimary
                    ? null
                    : () async {
                        final code = await const FlCountryCodePicker().showPicker(context: context);
                        if (code != null) {
                          setState(() {
                            _countryCodes[index] = code;
                            int newMaxLen = _getMaxLength(code);
                            if (_phoneControllers[index].text.length > newMaxLen) {
                              _phoneControllers[index].text =
                                  _phoneControllers[index].text.substring(0, newMaxLen);
                            }
                          });
                          _updatePhoneNumbers();
                        }
                      },
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(14),
                  bottomLeft: Radius.circular(14),
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border(
                      right: BorderSide(color: grey.withValues(alpha: 0.3)),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _countryCodes[index].flagImage,
                      const SizedBox(width: 6),
                      Text(
                        _countryCodes[index].dialCode,
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                            color: isPrimary ? grey9B9B : black1111,
                            fontSize: font12,
                            fontWeight: isPrimary ? wt500 : wt400,
                          ),
                        ),
                      ),
                      if (!isPrimary) ...[
                        const SizedBox(width: 4),
                        const Icon(Icons.arrow_drop_down, color: grey9B9B, size: 18),
                      ],
                    ],
                  ),
                ),
              ),

              // Phone Number Input
              Expanded(
                child: TextFormField(
                  controller: _phoneControllers[index],
                  focusNode: _phoneFocusNodes[index],
                  readOnly: isPrimary,
                  enabled: !isPrimary,
                  keyboardType: TextInputType.phone,
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      color: isPrimary ? grey9B9B : black1111,
                      fontSize: font12,
                      fontWeight: isPrimary ? wt500 : wt400,
                    ),
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    TextInputFormatter.withFunction(
                      (oldValue, newValue) {
                        if (newValue.text.isEmpty) {
                          return newValue;
                        }
                        // Clear / remove 0 if typed as first digit
                        if (newValue.text.startsWith('0')) {
                          String stripped = newValue.text.replaceFirst(RegExp(r'^0+'), '');
                          return TextEditingValue(
                            text: stripped,
                            selection: TextSelection.collapsed(offset: stripped.length),
                          );
                        }
                        return newValue;
                      },
                    ),
                    LengthLimitingTextInputFormatter(maxLen),
                  ],
                  decoration: InputDecoration(
                    hintText: isPrimary
                        ? 'First number cannot be changed'
                        : 'Enter phone number ${index + 1}',
                    hintStyle: GoogleFonts.poppins(
                      textStyle: TextStyle(color: grey9B9B, fontSize: font12, fontWeight: wt400),
                    ),
                    border: const OutlineInputBorder(borderSide: BorderSide.none),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 15),
                  ),
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      if (isPrimary) return 'Primary phone number is required';
                      return null; // Optional fields (2,3,4) can be empty
                    }
                    if (!isPrimary) {
                      if (value.length < minLen) {
                        return minLen == maxLen
                            ? 'Must be $maxLen digits'
                            : 'Must be between $minLen and $maxLen digits';
                      }
                    }

                    // Check if this number is already entered in another field
                    String currentFull = _formatToSave(value.trim(), _countryCodes[index].dialCode);
                    int occurrences = 0;
                    for (int i = 0; i < 4; i++) {
                      if (_phoneControllers[i].text.trim().isNotEmpty) {
                        String full = _formatToSave(
                            _phoneControllers[i].text.trim(), _countryCodes[i].dialCode);
                        if (full == currentFull) {
                          occurrences++;
                        }
                      }
                    }
                    if (occurrences > 1) {
                      return 'Duplicate number';
                    }

                    return null;
                  },
                  onChanged: (val) {
                    if (_phoneControllers[index].text.startsWith('0')) {
                      String stripped = _phoneControllers[index].text.replaceFirst(RegExp(r'^0+'), '');
                      _phoneControllers[index].value = TextEditingValue(
                        text: stripped,
                        selection: TextSelection.collapsed(offset: stripped.length),
                      );
                    }
                    _updatePhoneNumbers();
                  },
                ),
              ),
            ],
          ),
        ),
        sizedBoxHT10,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 10),
      backgroundColor: whiteF7F7,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
      child: PopScope(
        onPopInvokedWithResult: (didPop, result) {
          if (didPop && !_isSubmitted) {
            _revertPhoneNumbers();
          }
        },
        child: Form(
          key: _formKey,
          child: Container(
            width: 800,
            padding: const EdgeInsets.all(10),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text_Widget(text: 'Customer Details', fontSize: font13, fontweight: wt600, color: black1111),
                  sizedBoxHT20,

                  // Phone Number Fields (up to 4)
                  for (int i = 0; i < 4; i++) _buildPhoneField(i),

                  sizedBoxHT20,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: SecondaryButton_Widget(
                          text: 'Cancel',
                          fontSize: font12,
                          onPressed: () {
                            // No need to call revert here as PopScope handles it
                            Navigator.pop(context);
                          },
                        ),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Consumer<CustomerCareWebMainProvider>(
                          builder: (context, value, child) => value.editBool
                              ? const Center(child: CircularProgressIndicator(color: blue3F9D))
                              : PrimaryButton_Widget(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                _updatePhoneNumbers();
                                setState(() {
                                  _isSubmitted = true;
                                });
                                value.submitAfterEditCustomerDetails(context, widget.cusID);
                              }
                            },
                            text: 'Submit',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    for (var controller in _phoneControllers) {
      controller.dispose();
    }
    for (var focusNode in _phoneFocusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }
}
