import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class EditProfileDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: whiteF7F7,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Container(
        width: 900,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(30.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text_Widget(
                text: "Edit Profile",
                fontSize: 14,
                fontweight: wt600,
              ),
              sizedBoxHT20,
              Container(
                height: 120, width: 120,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    image: DecorationImage(
                        image: AssetImage("assets/images/image 36.png"),
                        fit: BoxFit.cover)),
                //  child: Image.asset("assets/images/image 36.png"),
              ),
              SizedBox(height: 8),
              Container(
                width: 120,
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(8)),
                child: Center(
                  child: TextButton(
                    onPressed: () {
                      // Add photo edit logic
                    },
                    child: Text("Edit Photo",
                        style: TextStyle(
                            color: blue3F9D, fontSize: 14, fontWeight: wt500)),
                  ),
                ),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                        showAddButton: false,
                        label: "Staff Employee ID",
                        initialValue: "10252"),
                  ),
                  SizedBox(
                    width: 30,
                  ),
                  Expanded(
                    child: _buildTextField(
                        showAddButton: false,
                        label: "Job Role",
                        initialValue: "Telephone Support"),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                        showAddButton: false,
                        label: "Staff Name",
                        initialValue: "Salman Faris"),
                  ),
                  SizedBox(
                    width: 30,
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildTextField(
                              showAddButton: false,
                              label: "Duty Start Time",
                              initialValue: "9:30 AM"),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: _buildTextField(
                              showAddButton: false,
                              label: "Duty Finish Time",
                              initialValue: "4:30 PM"),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                        showAddButton: false,
                        label: "Staff Phone Number",
                        initialValue: "+0548392361"),
                  ),
                  SizedBox(
                    width: 30,
                  ),
                  Expanded(
                    child: _buildTextField(
                        showAddButton: false,
                        label: "Username",
                        initialValue: "Salman Faris"),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                        showAddButton: false,
                        label: "Staff WhatsApp Number",
                        initialValue: "+0548392361"),
                  ),
                  SizedBox(
                    width: 30,
                  ),
                  Expanded(
                    child: _buildTextField(
                        showAddButton: false,
                        label: "Password",
                        initialValue: "10252"),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                        showAddButton: false,
                        label: "Emirates ID",
                        initialValue: "9865426"),
                  ),
                  SizedBox(
                    width: 30,
                  ),
                  Expanded(
                    child: _buildTextField(
                        showAddButton: true,
                        label: "",
                        initialValue: "Mark Leave"),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                        showAddButton: false,
                        label: "Work Location",
                        initialValue: "Dubai"),
                  ),
                  SizedBox(
                    width: 30,
                  ),
                  Expanded(
                    child: _buildTextField(
                        showAddButton: true,
                        label: "",
                        initialValue: "Mark Vacation"),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                      child: SecondaryButton_Widget(
                          text: "Cancel",
                          onPressed: () {
                            back(context);
                          })),
                  SizedBox(
                    width: 30,
                  ),
                  Expanded(
                      child: PrimaryButton_Widget(
                          text: "Save",
                          onPressed: () {
                            back(context);
                          }))
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      {required String label,
      required String initialValue,
      required bool showAddButton}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.grey, // Label color
              fontSize: 14, // Label font size
            ),
          ),
          SizedBox(height: 5), // Space between label and text field
          TextFormField(
            initialValue: initialValue,
            decoration: InputDecoration(
              suffix: showAddButton == true
                  ? Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                      decoration: BoxDecoration(
                        color: blue3F9D,
                        borderRadius: BorderRadius.circular(27),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            //   padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(color: whiteFFFF, width: 2)),
                            child: Center(
                              child: Icon(
                                Icons.add,
                                size: 12,
                                color: whiteFFFF,
                              ),
                            ),
                          ),
                          sizedBoxWT3,
                          Text_Widget(
                            text: 'Add',
                            fontSize: 12,
                            fontweight: FontWeight.w500,
                            color: whiteFFFF,
                          )
                        ],
                      ),
                    )
                  : null,
              contentPadding:
                  EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              filled: true,
              fillColor: Colors.white, hoverColor: whiteFFFF,
              focusColor: whiteFFFF,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12), // Rounded corners
                borderSide: BorderSide.none, // No border outline
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12), // Rounded corners
                borderSide: BorderSide.none, // No border outline
              ),
              // Light gray background
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12), // Rounded corners
                borderSide: BorderSide.none, // No border outline
              ),
            ),
            style: TextStyle(
              fontSize: 14, fontWeight: wt400, // Text size for input
              color: Colors.black, // Input text color
            ),
          ),
        ],
      ),
    );
  }
}
