import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer Care Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class EditProfileDialog extends StatefulWidget {
  final StaffData? staff;

  const EditProfileDialog({
    super.key,
    this.staff,
  });

  @override
  State<EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<EditProfileDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _whatsappController;
  late final TextEditingController _usernameController;
  late final TextEditingController _emiratesIdController;
  late final TextEditingController _employeeIdController;
  late String? _selectedJobRole;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.staff?.name ?? "");
    _phoneController = TextEditingController(text: widget.staff?.mobileNumber ?? "");
    _whatsappController = TextEditingController(text: widget.staff?.whatsappNumber ?? "");
    _usernameController = TextEditingController(text: widget.staff?.username ?? "");
    _emiratesIdController = TextEditingController(text: widget.staff?.emiratesId ?? "");
    _employeeIdController = TextEditingController(text: widget.staff?.employeeId ?? "");

    String? roleVal;
    final String? dbRole = widget.staff?.customerCareType;
    if (dbRole?.toLowerCase() == "wati") {
      roleVal = "Wati";
    } else if (dbRole?.toLowerCase() == "telephone") {
      roleVal = "Telephone";
    } else if (dbRole?.toLowerCase() == "both") {
      roleVal = "Both";
    }
    _selectedJobRole = roleVal;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _whatsappController.dispose();
    _usernameController.dispose();
    _emiratesIdController.dispose();
    _employeeIdController.dispose();
    super.dispose();
  }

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
                        image: AssetImage("assets/web/images/image 36.png"),
                        fit: BoxFit.cover)),
                //  child: Image.asset("assets/web/images/image 36.png"),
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
                        initialValue: "",
                        controller: _employeeIdController,
                        readOnly: false),
                  ),
                  SizedBox(
                    width: 30,
                  ),
                  Expanded(
                    child: _buildDropdownField(
                        label: "Job Role",
                        currentValue: _selectedJobRole,
                        items: const ["Wati", "Telephone", "Both"],
                        onChanged: (val) {
                          if (val != null) {
                            setState(() {
                              _selectedJobRole = val;
                            });
                          }
                        }),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                        showAddButton: false,
                        label: "Staff Name",
                        initialValue: "",
                        controller: _nameController),
                  ),
                  // SizedBox(
                  //   width: 30,
                  // ),
                  // Expanded(
                  //   child: Row(
                  //     children: [
                  //       Expanded(
                  //         child: _buildTextField(
                  //             showAddButton: false,
                  //             label: "Duty Start Time",
                  //             initialValue: "9:30 AM"),
                  //       ),
                  //       SizedBox(width: 16),
                  //       Expanded(
                  //         child: _buildTextField(
                  //             showAddButton: false,
                  //             label: "Duty Finish Time",
                  //             initialValue: "4:30 PM"),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                        showAddButton: false,
                        label: "Staff Phone Number",
                        initialValue: "",
                        controller: _phoneController),
                  ),
                  SizedBox(
                    width: 30,
                  ),
                  Expanded(
                    child: _buildTextField(
                        showAddButton: false,
                        label: "Username",
                        initialValue: "",
                        controller: _usernameController),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                        showAddButton: false,
                        label: "Staff WhatsApp Number",
                        initialValue: "",
                        controller: _whatsappController),
                  ),
                  SizedBox(
                    width: 30,
                  ),
                   Expanded(
                    child: _buildTextField(
                        showAddButton: false,
                        label: "Emirates ID",
                        initialValue: "",
                        controller: _emiratesIdController),
                  ),
                 
                ],
              ),
              // Row(
              //   children: [
                  // Expanded(
                  //   child: _buildTextField(
                  //       showAddButton: false,
                  //       label: "Password",
                  //       initialValue: "10252"),
                  // ),
                  // SizedBox(
                  //   width: 30,
                  // ),
                  // Expanded(
                  //   child: _buildTextField(
                  //       showAddButton: true,
                  //       label: "",
                  //       initialValue: "Mark Leave"),
                  // ),
              //   ],
              // ),
              // Row(
              //   children: [
              //     Expanded(
              //       child: _buildTextField(
              //           showAddButton: false,
              //           label: "Work Location",
              //           initialValue: "Dubai"),
              //     ),
                  // SizedBox(
                  //   width: 30,
                  // ),
                  // Expanded(
                  //   child: _buildTextField(
                  //       showAddButton: true,
                  //       label: "",
                  //       initialValue: "Mark Vacation"),
                  // ),
              //   ],
              // ),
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
                          onPressed: () async {
                            if (widget.staff?.docId != null) {
                              if (_employeeIdController.text.trim().isEmpty ||
                                  _selectedJobRole == null ||
                                  _nameController.text.trim().isEmpty ||
                                  _phoneController.text.trim().isEmpty ||
                                  _usernameController.text.trim().isEmpty ||
                                  _whatsappController.text.trim().isEmpty ||
                                  _emiratesIdController.text.trim().isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("All fields are mandatory. Please fill in all fields."),
                                    backgroundColor: Colors.red,
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                                return;
                              }

                              final provider = Provider.of<HomeScreenProvider>(context, listen: false);
                              await provider.updateStaffProfile(
                                docId: widget.staff!.docId,
                                name: _nameController.text.trim(),
                                phoneNumber: _phoneController.text.trim(),
                                username: _usernameController.text.trim(),
                                whatsappNumber: _whatsappController.text.trim(),
                                emiratesId: _emiratesIdController.text.trim(),
                                employeeId: _employeeIdController.text.trim(),
                                customerCareType: _selectedJobRole!,
                              );
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Profile updated successfully!"),
                                    backgroundColor: Colors.green,
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                                back(context);
                              }
                            } else {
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
      required bool showAddButton,
      bool readOnly = false,
      TextEditingController? controller}) {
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
            controller: controller,
            initialValue: controller == null ? initialValue : null,
            readOnly: readOnly,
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
              fillColor: readOnly ? Colors.grey[200] : Colors.white,
              hoverColor: readOnly ? Colors.grey[200] : whiteFFFF,
              focusColor: readOnly ? Colors.grey[200] : whiteFFFF,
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
              color: readOnly ? Colors.grey[600] : Colors.black, // Input text color
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String? currentValue,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey, // Label color
              fontSize: 14, // Label font size
            ),
          ),
          const SizedBox(height: 5), // Space between label and dropdown
          DropdownButtonFormField<String>(
            value: items.contains(currentValue) ? currentValue : null,
            items: items.map((item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(item),
              );
            }).toList(),
            onChanged: onChanged,
            decoration: InputDecoration(
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              filled: true,
              fillColor: Colors.white,
              hoverColor: whiteFFFF,
              focusColor: whiteFFFF,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12), // Rounded corners
                borderSide: BorderSide.none, // No border outline
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12), // Rounded corners
                borderSide: BorderSide.none, // No border outline
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12), // Rounded corners
                borderSide: BorderSide.none, // No border outline
              ),
            ),
            style:  TextStyle(
              fontSize: 14,
              fontWeight: wt400,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
