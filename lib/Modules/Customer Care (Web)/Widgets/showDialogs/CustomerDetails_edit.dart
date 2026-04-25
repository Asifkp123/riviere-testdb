import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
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

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    _loadInitialPhoneNumbers(provider);
    _originalPhoneNumbers = List<String>.from(_phoneNumbers);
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

    _phoneNumbers = (phones is List) 
        ? List<String>.from(phones.take(4).map((e) => e.toString())) 
        : [];
        
    for (int i = 0; i < _phoneNumbers.length && i < 4; i++) {
      _phoneControllers[i].text = _phoneNumbers[i];
    }
  }

  void _updatePhoneNumbers() {
    _phoneNumbers = _phoneControllers
        .where((controller) => controller.text.isNotEmpty)
        .map((controller) => controller.text.trim())
        .toList();
    final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    provider.customerDetailsForExistingCustomer?['CUSTOMER_PHONE_NUMBERS'] = _phoneNumbers;
    // We notify listeners so the dialog UI stays in sync, but this also updates the background.
    // We will revert on cancel.
    provider.notifyListeners();
  }

  void _revertPhoneNumbers() {
    final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    provider.customerDetailsForExistingCustomer?['CUSTOMER_PHONE_NUMBERS'] = _originalPhoneNumbers;
    provider.notifyListeners();
  }

  Widget _buildPhoneField(int index) {
    bool isPrimary = index == 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const SizedBox(width: 16),
            Text_Widget(text: isPrimary ? 'Primary Phone Number' : 'Phone Number ${index + 1}', fontSize: font13, color: isPrimary ? grey9B9B : grey5454, fontweight: isPrimary ? wt600 : wt400),
            if (isPrimary) ...[
              sizedBoxWT5,
              const Icon(Icons.lock, size: 12, color: grey9B9B),
            ]
          ],
        ),
        const SizedBox(height: 2),
        Container(
          height: MediaQuery.of(context).size.height / 15,
          width: MediaQuery.of(context).size.width / 1.1,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14), 
            color: isPrimary ? Colors.white24 : whiteFFFF,
            border: isPrimary ? Border.all(color: grey.withOpacity(0.5)) : null,
          ),
          child: Row(
            children: [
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
                    LengthLimitingTextInputFormatter(10), 
                    FilteringTextInputFormatter.digitsOnly
                  ],
                  decoration: InputDecoration(
                    hintText: isPrimary ? 'First number cannot be changed' : 'Enter phone number ${index + 1}',
                    hintStyle: GoogleFonts.poppins(
                      textStyle: TextStyle(color: grey9B9B, fontSize: font12, fontWeight: wt400),
                    ),
                    border: const OutlineInputBorder(borderSide: BorderSide.none),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 15),
                  ),
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value == null || value.isEmpty) return null; // Optional fields (2,3,4) can be empty
                    if (value.length < 10) return 'Must be 10 digits';
                    
                    // Check if this number is already entered in another field
                    int occurrences = _phoneControllers.where((c) => c.text.trim() == value.trim()).length;
                    if (occurrences > 1) {
                      return 'Duplicate number';
                    }
                    
                    return null;
                  },
                  onChanged: (_) => _updatePhoneNumbers(),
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

  Widget _buildFormField(BuildContext context, String label, TextEditingController Function(CustomerCareWebMainProvider) controllerGetter,
      {String? Function(String?)? validator}) {
    final value = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final controller = controllerGetter(value);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const SizedBox(width: 16),
            Text_Widget(text: label, fontSize: font13, color: grey5454, fontweight: wt400),
          ],
        ),
        const SizedBox(height: 2),
        Container(
          height: MediaQuery.of(context).size.height / 15,
          width: MediaQuery.of(context).size.width / 1.1,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), color: whiteFFFF),
          child: TextFormField(
            controller: controller,
            keyboardType: TextInputType.name,
            decoration: InputDecoration(
              hintText: label,
              hintStyle: GoogleFonts.poppins(
                textStyle: TextStyle(color: grey9B9B, fontSize: font12, fontWeight: wt400),
              ),
              labelStyle: GoogleFonts.poppins(textStyle: TextStyle(fontSize: font14, color: black0000)),
              floatingLabelBehavior: FloatingLabelBehavior.always,
              border: const OutlineInputBorder(borderSide: BorderSide.none),
            ),
            validator: validator,
          ),
        ),
        sizedBoxHT10,
      ],
    );
  }

  @override
  void dispose() {
    for (var controller in _phoneControllers) controller.dispose();
    for (var focusNode in _phoneFocusNodes) focusNode.dispose();
    super.dispose();
  }
}
