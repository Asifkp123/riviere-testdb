
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/buttonWidgets/containerButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../General Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../controllers/ServiceRequestControllers.dart';
import '../views/homeScreen/views/phoneOrderScreen/service_screen_for_phone_orders.dart';

void showDeactivateCustomersForSMDialog(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 15),
        backgroundColor: whiteF7F7,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Container(
          width: 400,
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text_Widget(
                text: 'Deactivate Customer',
                fontSize: font14,
                fontweight: wt600,
                color: redB0004,
              ),
              sizedBoxHT20,
              Text_Widget(
                text:
                'Are You Sure You Want To Deactivate The Customer? If Deactivated, The Customer Will Not Receive Water Supply',
                fontSize: font11,
                fontweight: wt500,
                textAlign: TextAlign.justify,
              ),
              sizedBoxHT20,
              Row(
                children: [
                  const SizedBox(
                    width: 16,
                  ),
                  Text_Widget(
                    text: 'Cancellation Reason',
                    fontSize: font12,
                    color: grey9B9B,
                  ),
                ],
              ),
              const SizedBox(
                height: 2,
              ),
              Container(

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: const DropDownButton_Widget(
                  items: [
                    'Another Brand',
                    'No Service Area',
                    'Price',
                    'Quality',
                    'Service Issue',
                    'Shifted',
                    'Taste',
                    'Vacated',
                    'Other Reasons'
                  ],
                  // hint:'Building Name' ,
                ),
              ),
              sizedBoxHT10,
              Container(
                height: height / 15,
                width: width / 1.1,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: TextFormField(
                  keyboardType: TextInputType.name,
                  decoration: InputDecoration(
                    hintText: 'Remarks',
                    hintStyle: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: grey9B9B,
                            fontSize: font12,
                            fontWeight: wt400)),
                    labelStyle: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: font14,
                        color: black0000,
                      ),
                    ),
                    floatingLabelBehavior: FloatingLabelBehavior.always,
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
              ),
              sizedBoxHT20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                      text: 'Cancel',
                      fontSize: font12,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Expanded(
                    child: ContainerButton_Widget(
                      label: 'Deactivation Request',
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      );
    },
  );
}

void showServiceRequestForSMDialog(
    BuildContext context, String customerId, String customerName, String customerPhone,
    String customerType,String customerRoute,String salesmanName,CustomerDetailsModel customerData) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  final _formKey = GlobalKey<FormState>();
  final serviceProvider = Provider.of<Servicerequestcontrollers>(context, listen: false);

  showDialog(
    context: context,
    builder: (BuildContext context85) {
      return Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 10),
        backgroundColor: whiteF7F7,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Container(
          width: 400,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text_Widget(
                    text: 'Service',
                    fontSize: font13,
                    fontweight: wt600,
                    color: black1111,
                  ),
                  sizedBoxHT10,
                  Consumer<Servicerequestcontrollers>(
                    builder: (context, pro, child) {
                      return InkWell(
                        onTap: () {
                          showBottomSheet(context, 'ServiceRequest', customerId, pro);
                        },
                        child: Container(
                          height: height / 7,
                          width: 120,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: whiteFFFF),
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
                              errorBuilder: (context, error, stackTrace) {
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
                          initialValue: pro.complaintTitleController.text  ,
                          label: 'Select Complaint',
                          items: const ['Overheating', 'Leakage'],
                          onChanged: (value) {
                            pro.complaintTitleController.text = value ?? '';
                            pro. notifyListeners();
                          },
                        ),
                      );
                    },
                  ),
                  sizedBoxHT10,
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
                          decoration: InputDecoration(
                            hintText: 'Remarks',
                            hintStyle: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                color: grey9B9B,
                                fontSize: font12,
                                fontWeight: wt400,
                              ),
                            ),
                            labelStyle: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                fontSize: font14,
                                color: black0000,
                              ),
                            ),
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            border: const OutlineInputBorder(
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
                  Consumer<Servicerequestcontrollers>(
                    builder: (context, pro, child) {
                      return Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Transform.scale(
                            scale: 0.9,
                            child: Checkbox(
                              value: pro.isOutsideCooler,
                              onChanged: (bool? value) {
                                pro.toggleOutsideCooler(value!);
                              },
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4.0),
                              ),
                              activeColor: blue3F9D,
                              checkColor: Colors.white,
                              side: const BorderSide(color: grey9F9F),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              pro.toggleOutsideCooler(!pro.isOutsideCooler);
                            },
                            child: Text(
                              'Outside Cooler',
                              style: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                  color: black0000,
                                  fontWeight: wt500,
                                  fontSize: font12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  sizedBoxHT20,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: SecondaryButton_Widget(
                          text: 'Cancel',
                          fontSize: font12,
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                      ),
                      const SizedBox(width: 5),
                      Consumer<Servicerequestcontrollers>(
                        builder: (context8, pro, child) {
                          return Expanded(
                            child: pro.isSubmittingRequest
                                ? const Center(child: CircularProgressIndicator())
                                : PrimaryButton_Widget(
                              onPressed: () async {
                                print('✅ Button Pressed!');

                                if (_formKey.currentState!.validate()) {
                                  if (pro.serviceRequestPhotoFile != null) {
                                    print('📸 Photo found, submitting...');
                                    pro.setSubmittingRequest(true);
                                    String key = DateTime.now().microsecondsSinceEpoch.toString();
                                    // await pro.addServiceRequestSalesman(
                                    //     context,
                                    //     customerId,
                                    //     customerName,
                                    //     customerPhone,
                                    //     customerType,
                                    //     customerRoute,
                                    //     salesmanName,
                                    //     key,
                                    //     customerData
                                    // );
                                    if (pro.isOutsideCooler) {
                                      print(' Submitting as Outside Cooler request');
                                      await pro.addServiceRequestSalesmanOutSideCooler(
                                          context, customerId, customerName,
                                          customerPhone, customerType, customerRoute,
                                          salesmanName, key, customerData
                                      );
                                    } else {
                                      print(' Submitting as regular Service request');
                                      await pro.addServiceRequestSalesman(
                                          context, customerId, customerName,
                                          customerPhone, customerType, customerRoute,
                                          salesmanName, key, customerData
                                      );
                                    }
                                    print('✅ Request submitted successfully!');
                                  } else {
                                    print('❌ No photo selected');
                                    showSnackbar(context, 'Please upload a photo');
                                  }
                                } else {
                                  print('❌ Form validation failed');
                                }
                              },
                              text: 'Submit',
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
      );
    },
  );
}
void showBottomSheet(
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
                  leading:  Icon(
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
