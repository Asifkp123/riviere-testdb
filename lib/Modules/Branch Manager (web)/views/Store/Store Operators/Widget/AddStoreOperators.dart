import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Manager/views/Store%20Operators/store_operators.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/TextFormField_Widget.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../Branch Manager (web)/views/Store/Store Operators/Widget/AddStoreOperatorsAppBar.dart';
import '../../../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'TextFromField.dart';



class AddStoreOperatorsBranch extends StatelessWidget {

  AddStoreOperatorsBranch({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Add_StoreOperators_Appbar_WidgetBranch(
        title: 'Add Store Operator',
        height: height / 13,
        showBackButton: true,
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
                          Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(23),
                            ),
                            child: const Icon(
                              Icons.person,
                              color: greyEAED,
                              size: 45,
                            ),
                          ),
                          const SizedBox(height: 2),
                          InkWell(
                            onTap: () {

                            },
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(23),
                                color: Colors.white,
                              ),
                              child: Text_Widget(
                                text: 'Upload Photo',
                                fontSize: font12,
                                color:Color(0xFF2C3F9D).withOpacity(1),
                                fontweight: FontWeight.w400,
                              ),
                            ),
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
                        items: ["1030", "1031", "1032", "1033"],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Add_Operators_TextFormField_WidgetBranch(
                      title: "Staff Name",
                      titleColor: grey5454,
                      validator: (value) {

                      },
                    ),
                    const SizedBox(height: 10),
                    Add_Operators_TextFormField_WidgetBranch(
                      titleColor: grey5454,
                      title: "Staff Phone Number",
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      validator: (value) {

                      },
                    ),
                    Add_Operators_TextFormField_WidgetBranch(
                      titleColor: grey5454,
                      title: "Staff WhatsApp Number",
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      validator: (value) {

                      },
                    ),
                    const SizedBox(height: 10),
                    Add_Operators_TextFormField_WidgetBranch(
                      title: "Emirates ID",
                      titleColor: grey5454,
                      validator: (value) {
                      },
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
                    child: SecondaryButton_Widget_Branch(
                      text: 'Cancel',
                      fontSize: font14,
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: PrimaryButton_Widget_Branch(
                      text: 'Send Request',
                      fontSize: font14,
                      onPressed: () {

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

class SecondaryButton_Widget_Branch extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? textColor;


  double? width;
  double? height;
  double? fontSize;


  SecondaryButton_Widget_Branch({super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.width,
    this.height,
    this.fontSize,
    this.borderColor,
    this.textColor

  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,

      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor??whiteFFFF,
        side:BorderSide(width: 1,
          color:borderColor ?? blue3F9D,),
        shape:  RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25), // Rounded corners
        ),
        fixedSize: Size(width??177,height??41),
      ),
      child:
      Text(text,style: GoogleFonts.poppins(
        textStyle: TextStyle(
            color:textColor??blue3F9D,
            fontWeight: wt600,
            fontSize: fontSize??14),)
      ),
    );
  }
}

class PrimaryButton_Widget_Branch extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final OutlinedBorder? shapeBorder;
  final FontWeight? fontweight;
  final Color? textColor;



  double? width;
  double? height;
  double? fontSize;



  PrimaryButton_Widget_Branch({super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.shapeBorder,
    this.fontweight,
    this.textColor,
    this.width,
    this.height,
    this.fontSize,

  });

  @override
  Widget build(BuildContext context) {
    return


      Consumer<CustomerCareWebMainProvider>(
        builder: (context,value1,child) {
          return
            value1.vacationBool?

                CircularProgressIndicator():

            ElevatedButton(
          onPressed:
          onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor??blue3F9D,
            fixedSize: Size(width??177,height??41),
            shape:shapeBorder,
          ),
          child:
          Text(text,style: GoogleFonts.poppins(
            textStyle: TextStyle(
                color: textColor??whiteFFFF,
                fontWeight: fontweight??wt600,
                fontSize: fontSize??14),)
          ),
              );
        }
      );
  }
}
