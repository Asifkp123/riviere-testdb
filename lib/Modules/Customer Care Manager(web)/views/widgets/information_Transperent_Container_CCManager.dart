import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class Information_TransparentContainerCCManager extends StatelessWidget {
  const Information_TransparentContainerCCManager({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: grey5454.withOpacity(.7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.info,
                    color: whiteFFFF,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: "Information",
                    fontSize: font24,
                    fontweight: wt600,
                    color: whiteFFFF,
                  )
                ],
              ),
              InkWell(
                onTap: () {
                  back(context);
                },
                child: CircleAvatar(
                  backgroundColor: grey.withOpacity(.2),
                  radius: 17,
                  child: Icon(
                    Icons.close,
                    color: whiteFFFF,
                    size: 17,
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: 29,
          ),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "Emergency Repairs",
                              fontSize: font12,
                              fontweight: wt700,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "Power outages affecting water systems",
                              fontSize: font11,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "06-07-2024  04:37 PM",
                              fontSize: font9,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 29,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "Water Quality Assurance",
                              fontSize: font12,
                              fontweight: wt700,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text:
                                  "Flushing systems and maintaining treatment facilities \nto ensure safe drinking water.",
                              fontSize: font11,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "06-07-2024  04:37 PM",
                              fontSize: font9,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 29,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "System Upgrades",
                              fontSize: font12,
                              fontweight: wt700,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text:
                                  "Enhancing our network with newer technology and expanded capacity.",
                              fontSize: font11,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "06-07-2024  04:37 PM",
                              fontSize: font9,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 29,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "System Upgrades",
                              fontSize: font12,
                              fontweight: wt700,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text:
                                  "Enhancing our network with newer technology and expanded capacity.",
                              fontSize: font11,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "06-07-2024  04:37 PM",
                              fontSize: font9,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              sizedBoxWT40,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "Emergency Repairs",
                              fontSize: font12,
                              fontweight: wt700,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "Power outages affecting water systems",
                              fontSize: font11,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "06-07-2024  04:37 PM",
                              fontSize: font9,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 29,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "Water Quality Assurance",
                              fontSize: font12,
                              fontweight: wt700,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text:
                                  "Flushing systems and maintaining treatment facilities \nto ensure safe drinking water.",
                              fontSize: font11,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "06-07-2024  04:37 PM",
                              fontSize: font9,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 29,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "System Upgrades",
                              fontSize: font12,
                              fontweight: wt700,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text:
                                  "Enhancing our network with newer technology and expanded capacity.",
                              fontSize: font11,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "06-07-2024  04:37 PM",
                              fontSize: font9,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 29,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "System Upgrades",
                              fontSize: font12,
                              fontweight: wt700,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text:
                                  "Enhancing our network with newer technology and expanded capacity.",
                              fontSize: font11,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "06-07-2024  04:37 PM",
                              fontSize: font9,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          sizedBoxHT27,
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AddInformationDialog();
                      },
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    decoration: BoxDecoration(
                      color: blue3F9D,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Center(
                        child: Text_Widget(
                      text: "Add New Information +",
                      fontSize: font14,
                      fontweight: wt600,
                      color: whiteFFFF,
                    )),
                  ),
                ),
              ),
              SizedBox(
                width: 10,
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Center(
                      child: Row(
                    children: [
                      // SwitchDemo(),
                      Text_Widget(
                        text: "View More",
                        fontSize: font14,
                        fontweight: wt600,
                        color: blue3F9D,
                      ),
                    ],
                  )),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class AddInformationDialog extends StatelessWidget {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final List<String> notificationOptions = ["Customers", "Employees", "All"];
  String selectedNotification = "Customers";

  AddInformationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: SizedBox(
          width: 300,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  Text(
                    "Add New Information",
                    style: TextStyle(
                      fontSize: 22.0,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.0),

              // Dropdown for Notification To
              Text(
                "Notification to",
                style: TextStyle(fontSize: 12, fontWeight: wt400, color: grey),
              ),
              SizedBox(height: 8.0),
              DropdownButtonFormField<String>(
                value: selectedNotification,
                items: notificationOptions.map((String option) {
                  return DropdownMenuItem<String>(
                    value: option,
                    child: Text(option),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    selectedNotification = newValue;
                  }
                },
                decoration: InputDecoration(
                  filled: true, // Enable filling
                  fillColor: whiteEBEB,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide.none),
                ),
              ),
              SizedBox(height: 16.0),

              // Title Field
              Text(
                "Title",
                style: TextStyle(fontSize: 12, fontWeight: wt400, color: grey),
              ),
              SizedBox(height: 8.0),
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  hintText: "Offer",
                  hintStyle: TextStyle(
                      fontSize: 14, fontWeight: wt400, color: black1111),
                  filled: true, // Enable filling
                  fillColor: whiteEBEB,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide.none),
                ),
              ),
              SizedBox(height: 16.0),

              // Description Field
              Text(
                "Description",
                style: TextStyle(fontSize: 12, fontWeight: wt400, color: grey),
              ),
              SizedBox(height: 8.0),
              TextField(
                controller: descriptionController,
                maxLines: 2,
                decoration: InputDecoration(
                  hintText: "Demo Description",
                  hintStyle: TextStyle(
                      fontSize: 14, fontWeight: wt400, color: black1111),

                  filled: true, // Enable filling
                  fillColor: whiteEBEB,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide.none),
                ),
              ),
              SizedBox(height: 24.0),

              // Save Button
              Container(
                padding: EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: blue3F9D,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                    child: Text_Widget(
                  text: "Save",
                  fontSize: font19,
                  fontweight: wt500,
                  color: whiteFFFF,
                )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
