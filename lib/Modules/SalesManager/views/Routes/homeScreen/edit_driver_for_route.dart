import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/TextFormField_Widget.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/driver_controller_for_salesmanager.dart';

class EditDriverForRoute extends StatelessWidget {
  const EditDriverForRoute({super.key});

  @override
  Widget build(BuildContext context) {
    final imageProvider = Provider.of<DriverProviderForSalesManager>(context);
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: 'Edit Driver',
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    Center(
                      child: Column(
                        children: [
                          InkWell(
                            onTap: () async {
                              // await imageProvider.pickImage();
                            },
                            child: Container(
                              height: 100,
                              width: 100,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(24),
                                image: imageProvider.selectedImage != null
                                    ? DecorationImage(
                                        image: FileImage(
                                            imageProvider.selectedImage!),
                                        fit: BoxFit.cover,
                                      )
                                    : null,
                              ),
                              child: imageProvider.selectedImage == null
                                  ? const Icon(
                                      Icons.person,
                                      color: Colors.grey,
                                      size: 55,
                                    )
                                  : null,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text_Widget(
                            text: 'Add Photo',
                            fontSize: font12,
                            color: grey5454,
                            fontweight: FontWeight.w400,
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: const Alignment(-0.88, 0),
                      child: Text_Widget(
                        text: 'Employee ID',
                        fontSize: font12,
                        color: grey5454,
                        fontweight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: const DropDownButton_Widget(
                        borderColor: grey9B9B,
                        items: ["1030", "1031", "1032", "1033"],
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextFormField_Widget(
                      title: "Driver Name ",
                      titleColor: grey5454,
                      validator: (value) {

                      },
                    ),
                    const SizedBox(height: 10),
                    TextFormField_Widget(
                      titleColor: grey5454,
                      title: "Mobile Number",
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      validator: (value) {},
                    ),
                    Consumer<MainProvider>(
                      builder: (context, value, child) {
                        return Row(
                          children: [
                            const SizedBox(width: 15),
                            Transform.scale(
                              scale: 0.9,
                              child: Radio(
                                value: true,
                                fillColor: WidgetStateProperty.resolveWith(
                                  (states) {
                                    if (states.contains(WidgetState.selected)) {
                                      return blue3F9D;
                                    }
                                    return grey9F9F;
                                  },
                                ),
                                groupValue: value.isSameAsMobile,
                                onChanged: (bool? value1) {
                                  value.toggleSameAsMobile(value1!);
                                },
                              ),
                            ),
                            Text(
                              'Same As a WhatsApp Number',
                              style: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                  color: black0000,
                                  fontWeight: wt500,
                                  fontSize: font10,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    TextFormField_Widget(
                      titleColor: grey5454,
                      title: "WhatsApp Number",
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      validator: (value) {},
                    ),
                    const SizedBox(height: 10),
                    TextFormField_Widget(
                      titleColor: grey5454,
                      title: "Personal Number",
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      validator: (value) {},
                    ),
                    const SizedBox(height: 10),
                    TextFormField_Widget(
                      title: "Emirates ID",
                      titleColor: grey5454,
                      validator: (value) {},
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                      text: 'Cancel',
                      fontSize: font14,
                      onPressed: () {
                        back(context);
                      },
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: PrimaryButton_Widget(
                      text: 'Save',
                      fontSize: font14,
                      onPressed: () {
                        back(context);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
