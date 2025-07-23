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
  List<String> _phoneNumbers = [];

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    _loadInitialPhoneNumbers(provider);
  }

  void _loadInitialPhoneNumbers(CustomerCareWebMainProvider provider) {
    final phones = provider.customerDetailsForExistingCustomer?['CUSTOMER_PHONE_NUMBERS'] ?? [];
    _phoneNumbers = List<String>.from(phones.take(4)); // Limit to 4 numbers
    for (int i = 0; i < _phoneNumbers.length && i < 4; i++) {
      _phoneControllers[i].text = _phoneNumbers[i];
    }
  }

  void _updatePhoneNumbers() {
    _phoneNumbers = _phoneControllers.where((controller) => controller.text.isNotEmpty).map((controller) => controller.text.trim()).toList();
    final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    provider.customerDetailsForExistingCustomer?['CUSTOMER_PHONE_NUMBERS'] = _phoneNumbers;
    provider.notifyListeners();
  }

  Widget _buildPhoneField(int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const SizedBox(width: 16),
            Text_Widget(text: 'Phone Number ${index + 1}', fontSize: font13, color: grey5454, fontweight: wt400),
          ],
        ),
        const SizedBox(height: 2),
        Container(
          height: MediaQuery.of(context).size.height / 15,
          width: MediaQuery.of(context).size.width / 1.1,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), color: whiteFFFF),
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _phoneControllers[index],
                  focusNode: _phoneFocusNodes[index],
                  keyboardType: TextInputType.phone,
                  inputFormatters: [

                    LengthLimitingTextInputFormatter(10), FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    hintText: 'Enter phone number ${index + 1}',
                    hintStyle: GoogleFonts.poppins(
                      textStyle: TextStyle(color: grey9B9B, fontSize: font12, fontWeight: wt400),
                    ),
                    border: const OutlineInputBorder(borderSide: BorderSide.none),
                  ),
                  validator: (value) => value?.isEmpty ?? true ? 'Please enter phone number' : null,
                  onChanged: (_) => _updatePhoneNumbers(),
                ),
              ),
              // if (index < 3) // Add button only for first 3 fields
              //   IconButton(
              //     icon: const Icon(Icons.add, color: Colors.black),
              //     onPressed: () {
              //       if (_phoneControllers.where((c) => c.text.isNotEmpty).length < 4) {
              //         setState(() {});
              //         _updatePhoneNumbers();
              //       }
              //     },
              //   ),
            ],
          ),
        ),
        sizedBoxHT10,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 10),
      backgroundColor: whiteF7F7,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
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

              // Other fields
              _buildFormField(context, 'Whatsapp Number', (value) => value.whatsAppNumberController,
                  validator: (value) => value?.isEmpty ?? true ? 'Please enter whatsapp number' : null),
              _buildFormField(context, 'Email', (value) => value.emailController,
                  validator: (value) => value?.isEmpty ?? true ? 'Please enter email' : null),
              _buildFormField(context, 'Floor', (value) => value.floorController,
                  validator: (value) => value?.isEmpty ?? true ? 'Please enter floor' : null),
              _buildFormField(context, 'Room Number', (value) => value.roomController,
                  validator: (value) => value?.isEmpty ?? true ? 'Please enter room' : null),

              sizedBoxHT20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                      text: 'Cancel',
                      fontSize: font12,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Consumer<CustomerCareWebMainProvider>(
                      builder: (context, value, child) => value.editBool
                          ? const Center(child: CircularProgressIndicator(color: blue3F9D))
                          : PrimaryButton_Widget(
                        onPressed: () => value.submitAfterEditCustomerDetails(context, widget.cusID),
                        text: 'Submit',
                      ),
                    ),
                  ),                ],
              ),
            ],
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