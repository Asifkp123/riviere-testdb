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
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../Customer Controller/CustomerApp Controller.dart';
import 'service_request_for_customer.dart';

class OtherBrandCoolerServiceRequestPage extends StatelessWidget {
  OtherBrandCoolerServiceRequestPage({
    super.key, required this.customerData,
  });

  final CustomerDetailsModel customerData;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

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
          'Other Brand Cooler',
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
              Consumer<Servicerequestcontrollers>(
                builder: (context1, pro, child) {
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
                              mainAxisAlignment: MainAxisAlignment.center,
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
                                  if (_formKey.currentState!.validate()) {
                                      pro.setSubmittingRequest(true);
                                      pro.complaintTitleController.text = "Other Brand Cooler";

                                      String key = DateTime.now()
                                          .microsecondsSinceEpoch
                                          .toString();

                                      await pro.addServiceRequestCustomer(
                                        context,
                                        customerData.customerId,
                                        customerData.customerName,
                                        customerData.customerPhone,
                                        customerData.classification,
                                        customerData.route,
                                        key,
                                        customerData,
                                      );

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
    );
  }
}
