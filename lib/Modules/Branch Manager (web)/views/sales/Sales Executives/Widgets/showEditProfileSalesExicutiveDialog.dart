import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../General Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';

class ShowEditStoreOperatorsDialog extends StatelessWidget {

  ShowEditStoreOperatorsDialog({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Add_StoreOperators_Appbar_Widget(
        title: 'Edit Sales Executive',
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
                                text: 'Edit Photo',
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
