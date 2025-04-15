

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';


class ShowAddStoreOperatorsDialog extends StatelessWidget {

  ShowAddStoreOperatorsDialog({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Add_StoreOperators_Appbar_Widget(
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
                    Add_Operators_TextFormField_Widget(
                      title: "Staff Name",
                      titleColor: grey5454,
                      validator: (value) {

                      },
                    ),
                    const SizedBox(height: 10),
                    Add_Operators_TextFormField_Widget(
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
                    Add_Operators_TextFormField_Widget(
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
                    Add_Operators_TextFormField_Widget(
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
                    child: SecondaryButton_Widget(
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

class SecondaryButton_Widget extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? textColor;


  double? width;
  double? height;
  double? fontSize;


  SecondaryButton_Widget({super.key,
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
      Text(text,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            height: 0.8,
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
    return ElevatedButton(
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
}


class Add_StoreOperators_Appbar_Widget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final double? height;
  final double? fontSize;
  final FontWeight? fontWeight;

  const Add_StoreOperators_Appbar_Widget({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.height,
    this.onBackPressed,
    this.fontSize,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0,
      backgroundColor: whiteFFFF,
      toolbarHeight: height ?? 66.0,
      automaticallyImplyLeading: false, // Changed to false to remove back button
      centerTitle: true,
      title: Text_Widget(
        text: title,
        fontSize: fontSize ?? font14,
        fontweight: fontWeight ?? wt500,
        color: black0000,
      ),
      actions: [
        IconButton(
          onPressed: onBackPressed ??
                  () {
                Navigator.of(context).pop();
              },
          icon: const Icon(
            Icons.close,
            size: 24,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height ?? 66.0);
}

class Add_Operators_TextFormField_Widget extends StatefulWidget {
  final TextEditingController? controller;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;
  final double? length;
  final String? title;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final Color? titleColor;
  final InputDecoration? decoration;
  final Color? borderColor;
  final double? fieldHeight;

  const Add_Operators_TextFormField_Widget({
    super.key,
    this.controller,
    required this.validator,
    this.keyboardType,
    this.length,
    this.title,
    this.inputFormatters,
    this.onChanged,
    this.decoration,
    this.titleColor,
    this.borderColor,
    this.fieldHeight
  });

  @override
  _Add_Operators_TextFormField_WidgetState createState() => _Add_Operators_TextFormField_WidgetState();
}

class _Add_Operators_TextFormField_WidgetState extends State<Add_Operators_TextFormField_Widget> {
  String? _errorMessage;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              widget.title!,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  color: widget.titleColor ?? grey9B9B,
                  fontSize: font12,
                  fontWeight: wt400,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 2),
        // Container for TextFormField
        Container(
          padding: EdgeInsets.only(bottom: 10),
          height: widget.fieldHeight??height / 17.7,
          width: widget.length ?? width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: whiteFFFF,
          ),
          child: TextFormField(

            controller: widget.controller,
            keyboardType: widget.keyboardType ?? TextInputType.name,
            decoration:  widget.decoration ?? InputDecoration(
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
              errorText: null, // This will remove the internal error message
            ),
            inputFormatters: widget.inputFormatters,
            validator: (value) {
              _errorMessage = widget.validator(value);
              return _errorMessage; // Display the error message from custom validator
            },
            onChanged: widget.onChanged,
          ),
        ),

        // Display the error message below the TextFormField container
        if (_errorMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Text(
              _errorMessage!,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: font12,
                  color: Colors.red,
                  fontWeight: wt400,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
