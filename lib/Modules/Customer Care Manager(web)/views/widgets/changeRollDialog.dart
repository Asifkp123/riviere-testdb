import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ChangeRollDialog extends StatefulWidget {
  final String staffDocId;
  final String currentRole;

  const ChangeRollDialog({
    super.key,
    required this.staffDocId,
    required this.currentRole,
  });

  @override
  State<ChangeRollDialog> createState() => _ChangeRollDialogState();
}

class _ChangeRollDialogState extends State<ChangeRollDialog> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<HomeScreenProvider>(context, listen: false);
      String initialSelection = "";
      if (widget.currentRole.toLowerCase() == "wati") {
        initialSelection = "Wati";
      } else if (widget.currentRole.toLowerCase() == "telephone") {
        initialSelection = "Telephone";
      } else if (widget.currentRole.toLowerCase() == "both") {
        initialSelection = "Both";
      }
      provider.selectRole(initialSelection);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: whiteF7F7,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Container(
        width: 450,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(30.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Text_Widget(
              //   text: "Change Roll",
              //   fontSize: 14,
              //   fontweight: wt600,
              // ),
              // sizedBoxHT20,
              // _buildTextField(
              //     showAddButton: false,
              //     label: "Current Role",
              //     initialValue: "Telephone Support"),
              // sizedBoxHT40,
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Select Roll",
                  style: TextStyle(
                    color: Colors.grey, // Label color
                    fontSize: 14, // Label font size
                  ),
                ),
              ),
              sizedBoxHT10,
              Row(
                children: [
                  Expanded(
                    child: _buildOption(
                      context,
                      "Wati",
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: _buildOption(
                      context,
                      "Telephone",
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: _buildOption(
                      context,
                      "Both",
                    ),
                  ),
                ],
              ),
              sizedBoxHT20,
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
                    width: 18,
                  ),
                  Expanded(
                      child: PrimaryButton_Widget(
                          text: "Save",
                          onPressed: () async {
                            final provider = Provider.of<HomeScreenProvider>(context, listen: false);
                            if (provider.selectedRole.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Please select a role"),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                              return;
                            }
                            await provider.updateCustomerCareType(
                              widget.staffDocId,
                              provider.selectedRole,
                            );
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Role updated successfully!"),
                                  backgroundColor: Colors.green,
                                  duration: Duration(seconds: 2),
                                ),
                              );
                              back(context);
                            }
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

  Widget _buildOption(BuildContext context, String role) {
    final provider = Provider.of<HomeScreenProvider>(context);
    bool isSelected = provider.selectedRole == role;

    // Define the icons based on the role
    List<Widget> icons = [];

    if (role == 'Both') {
      // Show both WhatsApp and Call icons
      icons.add(FaIcon(
        size: 16,
        FontAwesomeIcons.whatsapp,
        color: isSelected ? Colors.white : grey5454,
      ));
      icons.add(SizedBox(width: 5)); // Add spacing
      icons.add(Icon(
        size: 16,
        Icons.call,
        color: isSelected ? Colors.white : grey5454,
      ));
    } else if (role == 'Wati') {
      // Show only WhatsApp icon
      icons.add(FaIcon(
        size: 16,
        FontAwesomeIcons.whatsapp,
        color: isSelected ? Colors.white : grey5454,
      ));
    } else if (role == 'Telephone') {
      // Show only Call icon
      icons.add(Icon(
        size: 16,
        Icons.call,
        color: isSelected ? Colors.white : grey5454,
      ));
    }

    return GestureDetector(
      onTap: () {
        provider.selectRole(role);
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ...icons,
            SizedBox(width: 5),
            Text(
              role,
              style: TextStyle(
                color: isSelected ? Colors.white : grey5454,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
