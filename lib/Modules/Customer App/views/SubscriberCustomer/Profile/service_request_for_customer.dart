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
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Controller/CustomerApp Controller.dart';
import '../../../widget/containerWidget.dart';
import '../PreviousComplaints/PreviousComplaintPage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ServiceRequestForCustomer extends StatelessWidget {
   ServiceRequestForCustomer({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    final serviceProvider = Provider.of<CustomerProvider>(context);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: whiteFFFF,

        body: SafeArea(
          child: Column(
            children: [
              AppBar(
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
                backgroundColor:Colors.grey.withOpacity(0.10),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      children: [
                        sizedBoxHT20,
                        Center(
                          child: Image.asset(
                            "assets/gif/complaintReg.gif",
                            scale: 7,
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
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
                                BoxShadow(
                                  color: whiteEBEB,
                                  blurRadius: 6,
                                  spreadRadius: -0.25,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                            child: Center(
                              child: Text_Widget(
                                text: "Previous Complaints",
                                fontSize: 12,
                                fontweight: FontWeight.w600,
                                color: blue3F9D,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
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
                              BoxShadow(
                                color: whiteEBEB,
                                blurRadius: 6,
                                spreadRadius: -0.25,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Center(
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
                        sizedBoxHT16,
                        InkWell(
                          onTap: () async {
                            SharedPreferences prefs = await SharedPreferences.getInstance();
                           String? custId =  prefs.getString("customerId");
                            showBottomSheet(context, 'ServiceRequest', custId!,serviceProvider);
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
                            child:  serviceProvider.isUploading
                                ? const Center(
                              child: CircularProgressIndicator(
                                color: Colors.blue,
                                strokeWidth: 3,
                              ),
                            )
                                :serviceProvider.serviceRequestPhotoFile != null
                                ? ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.file(
                                serviceProvider.serviceRequestPhotoFile!,
                                fit: BoxFit.cover,
                                width: 120,
                                height: height / 7,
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
                                )
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT35,
                        CustomTextFormField_Widget(
                          hintText: 'Overheating',
                          keyboardType: TextInputType.name,
                          controller: serviceProvider.complaintTitleController,

                        ),
                        // RadioButton(),
                        sizedBoxHT20,
                         CustomTextFormField_Widget(
                          hintText: 'Brief the Complaint',
                          keyboardType: TextInputType.name,
                           controller: serviceProvider.complaintDetailsController,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          color: whiteFFFF,
          elevation: 8,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Cancel Button
                Expanded(
                  child: RoundedWhiteButton(
                    width: MediaQuery.of(context).size.width / 2.4,
                    text: "Cancel",
                    onPressed: () {
                      back(context);
                    },
                  ),
                ),
                SizedBox(width: 10), // Add space between buttons
                // Submit Button
        Expanded(
          child: serviceProvider.serviceRequestLoad
              ? const Center(child: CircularProgressIndicator()) // Show loading indicator when submitting
              : RoundedBlueButton(
            width: MediaQuery.of(context).size.width / 2.1,
            text: "Submit",
            onPressed: () async {
              SharedPreferences prefs = await SharedPreferences.getInstance();
              String? custId =  prefs.getString("customerId");
              serviceProvider.addServiceRequest(context,custId!);
            },
          ),)
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showBottomSheet(
      BuildContext context,
      String from,
      String id,
      CustomerProvider customer,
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




