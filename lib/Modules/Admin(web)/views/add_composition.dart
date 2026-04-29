import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/report_section_widgets.dart';
import '../widgets/alertBox/confirmDeleteBox.dart';
import '../widgets/custom_dropdown_widget.dart';


// Add buildings
class AddComposition extends StatelessWidget {

  String from;
  String? docId;
  AddComposition(
      {required this.from,
        this.docId,
        super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(builder: (context2, adminPro, child) {
      FocusScope.of(context).requestFocus(adminPro.focusEnglish);
      return Scaffold(
        backgroundColor: whiteFFFF,
        body: Center(
          child: Container(
            width: 781,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1), // Shadow color
                  spreadRadius: 2, // Spread radius
                  blurRadius: 5, // Blur radius
                  offset:
                  const Offset(0, 1), // Changes the position of the shadow
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Appbar_Widget(
                  title:from=="Add"? 'Add Composition':"Edit Composition",
                  fontSize: 22,
                  fontWeight: wt600,
                ),
                sizedBoxHT5,
                Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Row(
                        children: [
                          Text_Widget(
                            text: '   Composition',
                            fontSize: 12,
                            fontweight: wt400,
                          ),
                          const Text(
                            ' *',
                            style: TextStyle(color: Colors.red),
                          )
                        ],
                      ),
                    ),
                    sizedBoxHT5,
                    Container(
                      child: TextField(
                        onSubmitted: (_) {
                          FocusScope.of(context).requestFocus(adminPro.focusValue);
                        },
                        focusNode: adminPro.focusEnglish,
                        textInputAction: TextInputAction.next,
                        controller: adminPro.compositionNameEnglishController,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: greyEBEB,
                          border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(8)),
                          hintText: 'Enter Composition',
                        ),
                      ),
                    ),
                  ],
                ),
                sizedBoxHT10,
                Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Row(
                        children: [
                          Text_Widget(
                            text: '   (Approx.) in mg/L',
                            fontSize: 12,
                            fontweight: wt400,
                          ),
                          const Text(
                            ' *',
                            style: TextStyle(color: Colors.red),
                          )
                        ],
                      ),
                    ),
                    sizedBoxHT5,
                    Container(
                      child: TextField(
                        onSubmitted: (_) {
                          FocusScope.of(context).requestFocus(adminPro.focusArabic);
                        },
                        focusNode: adminPro.focusValue,
                        textInputAction: TextInputAction.next,
                        controller: adminPro.compositionValueController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'[0-9.\-<>~]'),
                          ),
                        ],
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: greyEBEB,
                          border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(8)),
                          hintText: 'Enter value (Approx.) in mg/L',
                        ),
                      ),
                    ),
                  ],
                ),
                sizedBoxHT10,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [

                        const Text(
                          ' *',
                          style: TextStyle(color: Colors.red),
                        ),
                        Text_Widget(
                          text: '   التركيب',
                          fontSize: 12,
                          fontweight: wt400,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Container(
                      child: Directionality(
                        textDirection: TextDirection.rtl,
                        child: TextField(
                          onSubmitted: (_) {
                            if (adminPro.addCompositionLoader) {
                              return;
                            }
                            if (adminPro
                                .compositionNameArabicController.text.isEmpty ||
                                adminPro.compositionNameEnglishController.text
                                    .isEmpty ||
                                adminPro
                                    .compositionValueController.text.isEmpty ) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Please fill all fields'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            } else {
                              if(from=="Add") {
                                adminPro.addOrUpdateComposition(docId: null,context: context2);
                              }else{
                                adminPro.addOrUpdateComposition(docId: docId,context: context2);
                              }
                            }
                          },
                          focusNode: adminPro.focusArabic,
                          textInputAction: TextInputAction.done,
                          controller: adminPro.compositionNameArabicController,
                          textAlign: TextAlign.right,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: greyEBEB,
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            hintText: 'أدخل القيمة (تقريباً) بوحدة mg/L',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                sizedBoxHT20,
                 Row(
                  children: [
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: from=="Add"?'Add':"Save",
                        onPressed: () {
                          if (adminPro.addCompositionLoader) {
                            return;
                          }
                          if (adminPro
                              .compositionNameArabicController.text.isEmpty ||
                              adminPro.compositionNameEnglishController.text
                                  .isEmpty ||
                              adminPro
                                  .compositionValueController.text.isEmpty ) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please fill all fields'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          } else {
                            if(from=="Add") {
                              adminPro.addOrUpdateComposition(docId: null,context: context2);
                            }else{
                              adminPro.addOrUpdateComposition(docId: docId,context: context2);
                            }
                          }
                        },
                        child: adminPro.addCompositionLoader
                            ? const SizedBox(
                          width: 25,
                          height: 25,
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            valueColor:
                            AlwaysStoppedAnimation<Color>(
                                Colors.white),
                          ),
                        )
                            : null,
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      );
    });
  }
}
