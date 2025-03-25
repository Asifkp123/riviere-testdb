import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class Information_TransparentContainer extends StatelessWidget {
  const Information_TransparentContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: black1111.withOpacity(.2),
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
                  Icon(
                    Icons.info,
                    color: whiteFFFF,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: "Information",
                    fontSize: font16,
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
                  backgroundColor: grey5454.withOpacity(.5),
                  radius: 15,
                  child: Icon(
                    Icons.close,
                    color: whiteFFFF,
                    size: 12,
                  ),
                ),
              )
            ],
          ),
          sizedBoxHT20,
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
                  sizedBoxHT20,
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
                  sizedBoxHT20,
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
              sizedBoxWT10,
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
                  sizedBoxHT20,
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
                  sizedBoxHT20,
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
          Consumer<CustomerCareWebMainProvider>(
            builder: (context,value,child) {
              return Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: height / 18,
                    width: width / 5.8,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Center(
                        child: Text_Widget(
                      text: "Load More",
                      fontSize: font11,
                      fontweight: wt600,
                      color: blue3F9D,
                    )),
                  ),
                  SizedBox(width: 10,),
                  Container(
                    height: height / 18,
                    width: width / 5.8,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            String title = "";
                            String subtitle = "";

                            return AlertDialog(
                              title: Text("Add Information"),
                              content: Container(
                                height: height / 4,
                                child: Column(
                                  children: [
                                    TextFormField(
                                      controller: value.titleController,
                                      decoration: InputDecoration(
                                        labelText: "Title",
                                        border: OutlineInputBorder(),
                                      ),
                                      onChanged: (value) {
                                        title = value;
                                      },
                                    ),
                                    SizedBox(height: 15),
                                    TextFormField(
                                      controller: value.subtitleController,
                                      decoration: InputDecoration(
                                        labelText: "Subtitle Description",
                                        border: OutlineInputBorder(),
                                      ),
                                      maxLines: 3,
                                      onChanged: (value) {
                                        subtitle = value;
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: Text("Cancel", style: TextStyle(color: Colors.red)),
                                ),
                                TextButton(
                                  onPressed: () {

                                    // Save logic here
                                    // You can use the title and subtitle variables
                                    value.addInformation();
                                    Navigator.of(context).pop();
                                  },
                                  child: Text("Save", style: TextStyle(color: blue3F9D)),
                                ),
                              ],
                            );
                          },
                        );
                      },
                      child: Center(
                        child: Text_Widget(
                          text: "Add Information",
                          fontSize: font11,
                          fontweight: wt600,
                          color: blue3F9D,
                        ),
                      ),
                    ),
                  )
                  // Container(
                  //   height: height / 18,
                  //   width: width / 5.8,
                  //   decoration: BoxDecoration(
                  //     color: whiteFFFF,
                  //     borderRadius: BorderRadius.circular(25),
                  //   ),
                  //   child: Center(
                  //       child: Text_Widget(
                  //     text: "Add Information",
                  //     fontSize: font11,
                  //     fontweight: wt600,
                  //     color: blue3F9D,
                  //   )),
                  // ),
                ],
              );
            }
          ),
        ],
      ),
    );
  }
}
