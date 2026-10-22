import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../Customer Controller/CustomerApp Controller.dart';
import '../../../widget/containerWidget.dart';
import '../PreviousComplaints/PreviousComplaintPage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'other_brand_cooler_service_request.dart';

class ServiceRequestForCustomer extends StatelessWidget {
  ServiceRequestForCustomer({
    super.key, required this.customerData,
  });

  final CustomerDetailsModel customerData;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    final serviceProvider =
        Provider.of<Servicerequestcontrollers>(context, listen: false);

    final custPro = Provider.of<CustomerProvider>(context);
    var inHandData = custPro.inHandProductData;
    bool hasRequiredProduct = false;

    if (inHandData['products'] != null && inHandData['products'] is Map) {
      Map products = inHandData['products'];
      hasRequiredProduct = products.values.any((item) =>
          item is Map &&
          (item['name'] ?? '') == "Fresh Hot & Cool Dispenser" &&
          ((item['totalCount'] ?? 0.0).toDouble() > 0));
    }

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () {
            back(context);
          },
          icon: Icon(
            Icons.arrow_back_ios,
            size: 18,
          ),
        ),
        centerTitle: true,
        title: Text(
          'Service Request',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: wt500,
            fontSize: width / 22.83,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Image.asset(
                  // "assets/gif/complaintReg.gif",
                  "assets/gif/complaintReg-ezgif.com-gif-to-webp-converter.webp",
                  scale: 7,
                ),
              ),
              sizedBoxHT10,
              Row(
                children: [
                  Consumer<CustomerProvider>(builder: (context23, custPro, child) {
                    return InkWell(
                      onTap: () async {
                        if (custPro.isServiceRequestLoading) {
                          return;
                        }
                        SharedPreferences prefs =
                            await SharedPreferences.getInstance();
                        String? custId = prefs.getString("customerId");
                        custPro.fetchServiceRequestsByCustomer(custId!);
                        callNext(PreviousComplaintPage(), context);
                      },
                      child: Container(
                        height: height / 16,
                        width: width / 2.2,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: whiteFFFF),
                          boxShadow: [
                            const BoxShadow(
                              color: whiteEBEB,
                              blurRadius: 6,
                              spreadRadius: -0.25,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Text_Widget(
                            text: "Previous Complaints",
                            fontSize: 12,
                            fontweight: FontWeight.w600,
                            color: blue3F9D,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    );
                  }),
                  sizedBoxWT5,
                  InkWell(
                    onTap: () {
                      callNext(
                        OtherBrandCoolerServiceRequestPage(
                          customerData: customerData,
                        ),
                        context,
                      );
                    },
                    child: Container(
                      height: height / 16,
                      width: width / 2.2,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: whiteFFFF),
                        boxShadow: [
                          const BoxShadow(
                            color: whiteEBEB,
                            blurRadius: 6,
                            spreadRadius: -0.25,
                            offset: Offset(0, 1),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text_Widget(
                          text: "Other brand Cooler",
                          fontSize: 12,
                          fontweight: FontWeight.w600,
                          color: blue3F9D,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              sizedBoxHT10,
              Container(
                height: height / 15,
                width: width,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: whiteFFFF),
                  boxShadow: [
                    const BoxShadow(
                      color: whiteEBEB,
                      blurRadius: 6,
                      spreadRadius: -0.25,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text_Widget(
                    text:
                        "Click on Previous History to view previously \nregistered complaints.",
                    fontSize: 12,
                    fontweight: FontWeight.w400,
                    color: black1111,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              sizedBoxHT10,
              GestureDetector(
                onTap: hasRequiredProduct
                    ? null
                    : () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                                'You do not have the Fresh Hot & Cool Dispenser product.'),
                            backgroundColor: Colors.red,
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                child: AbsorbPointer(
                  absorbing: !hasRequiredProduct,
                  child: Opacity(
                    opacity: hasRequiredProduct ? 1.0 : 0.5,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Consumer<Servicerequestcontrollers>(
                          builder: (context, pro, child) {
                            return InkWell(
                              onTap: () {
                                showPhotoBottomSheet(
                                  context,
                                  'ServiceRequest',
                                  customerData.customerId,
                                  pro,
                                );
                              },
                              child: Container(
                                height: height / 7,
                                width: 120,
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: whiteEBEB,
                                      blurRadius: 6,
                                      spreadRadius: -0.25,
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: pro.serviceRequestPhotoFile != null
                                    ? ClipRRect(
                                        borderRadius: BorderRadius.circular(20),
                                        child: Image.file(
                                          pro.serviceRequestPhotoFile!,
                                          fit: BoxFit.cover,
                                          width: 120,
                                          height: height / 7,
                                          errorBuilder: (_, __, ___) {
                                            return const Center(
                                              child: Text('Error loading image'),
                                            );
                                          },
                                        ),
                                      )
                                    : Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/images/add_photo_alternate.png",
                                            scale: 4,
                                          ),
                                          const Text_Widget(
                                            text: "Upload Photo",
                                            fontSize: 14,
                                            fontweight: FontWeight.w400,
                                            color: black1111,
                                          ),
                                        ],
                                      ),
                              ),
                            );
                          },
                        ),
                        sizedBoxHT20,

                        /// COMPLAINT TITLE
                        Row(
                          children: [
                            const SizedBox(width: 16),
                            Text_Widget(
                              text: 'Complaint',
                              fontSize: font11,
                              color: grey5454,
                              fontweight: wt400,
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Consumer<Servicerequestcontrollers>(
                          builder: (context, pro, child) {
                            return Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: whiteFFFF,
                              ),
                              child: DropDownButton_Widget(
                                initialValue: pro.complaintTitleController.text,
                                label: 'Select Complaint',
                                items: const ['Overheating', 'Leakage'],
                                onChanged: (value) {
                                  pro.complaintTitleController.text =
                                      value ?? '';
                                  pro.notifyListeners();
                                },
                              ),
                            );
                          },
                        ),

                        sizedBoxHT10,

                        /// REMARKS
                        Row(
                          children: [
                            const SizedBox(width: 16),
                            Text_Widget(
                              text: 'Brief the Complaint',
                              fontSize: font13,
                              color: grey5454,
                              fontweight: wt400,
                            ),
                          ],
                        ),

                        const SizedBox(height: 2),

                        Consumer<Servicerequestcontrollers>(
                          builder: (context, pro, child) {
                            return Container(
                              height: height / 15,
                              width: width / 1.1,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: whiteFFFF,
                              ),
                              child: TextFormField(
                                controller: pro.complaintDetailsController,
                                keyboardType: TextInputType.name,
                                decoration: const InputDecoration(
                                  hintText: 'Remarks',
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter Remarks';
                                  }
                                  return null;
                                },
                              ),
                            );
                          },
                        ),

                        sizedBoxHT20,

                        /// ACTION BUTTONS
                        Row(
                          children: [
                            Expanded(
                              child: SecondaryButton_Widget(
                                text: 'Cancel',
                                fontSize: font12,
                                onPressed: () => Navigator.pop(context),
                              ),
                            ),
                            const SizedBox(width: 5),
                            Consumer<Servicerequestcontrollers>(
                              builder: (context, pro, child) {
                                return Expanded(
                                  child: pro.isSubmittingRequest
                                      ? const Center(
                                          child: CircularProgressIndicator(),
                                        )
                                      : PrimaryButton_Widget(
                                          text: 'Submit',
                                          onPressed: () async {
                                            if (_formKey.currentState!
                                                .validate()) {
                                              if (pro.serviceRequestPhotoFile !=
                                                  null) {
                                                pro.setSubmittingRequest(true);

                                                String key = DateTime.now()
                                                    .microsecondsSinceEpoch
                                                    .toString();

                                                await pro
                                                    .addServiceRequestCustomer(
                                                  context,
                                                  customerData.customerId,
                                                  customerData.customerName,
                                                  customerData.customerPhone,
                                                  customerData.classification,
                                                  customerData.route,
                                                  key,
                                                  customerData,
                                                );
                                              } else {
                                                showSnackbar(
                                                  context,
                                                  'Please upload a photo',
                                                );
                                              }
                                            }
                                          },
                                        ),
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void showPhotoBottomSheet(
    BuildContext context,
    String from,
    String id,
    Servicerequestcontrollers customer,
    ) {
  showModalBottomSheet(
      elevation: 10,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10.0),
            topRight: Radius.circular(10.0),
          )
      ),
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                  leading: const Icon(
                    Icons.camera_enhance_sharp,
                  ),
                  title: const Text(
                    'Camera',
                  ),
                  onTap: () => {
                    customer.imageFromCamera(from, id, context),
                    Navigator.pop(context)
                  }
              ),
              ListTile(
                  leading:  const Icon(
                    Icons.photo,
                  ),
                  title: const Text(
                    'Gallery',
                  ),
                  onTap: () => {
                    customer.imageFromGallery(from, id, context),
                    Navigator.pop(context),
                  }
              ),
            ],
          ),
        );
      }
  );
}

class CustomTextFormField_Widget extends StatelessWidget {
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? title;
  final String? hintText;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;

  const CustomTextFormField_Widget({
    super.key,
    this.controller,
    this.keyboardType,
    this.title,
    this.inputFormatters,
    this.onChanged,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: whiteF5F5),
        boxShadow: const [
          BoxShadow(
            color: whiteF5F5,
            blurRadius: 6,
            spreadRadius: -0.25,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType ?? TextInputType.name,
        maxLines: null,
        minLines: 1,
        decoration: InputDecoration(
          label: title != null
              ? Text_Widget(
            text: title!,
            textAlign: TextAlign.center,
            fontSize: font18,
            color: const Color(0xff545454),
          )
              : null,
          hintText: hintText ?? '',
          hintStyle:GoogleFonts.poppins(
            textStyle:  TextStyle(
              fontSize: font14,
              fontWeight: wt400,
              color: const Color(0xff545454),
            ),
          ),
          labelStyle: GoogleFonts.poppins(
            textStyle: TextStyle(
              fontSize: font16,
              color: black0000,
            ),
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          border: const OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
        ),
        inputFormatters: inputFormatters,
        onChanged: onChanged,
      ),
    );
  }
}




