import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/TextFormField_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
import '../../../../Widgets/customerCardWidget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class NotificationPendingForExecutive extends StatelessWidget {
  const NotificationPendingForExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.only(left: 12, top: 2),
                height: height / 17.5,
                width: width / 2.4,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: CalendarTextfield_Widget(
                  label: 'From Date',
                  iconColor: black0000,
                ),
              ),
              Container(
                padding: const EdgeInsets.only(left: 12, top: 2),
                height: height / 17.5,
                width: width / 2.4,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: CalendarDateTextFieldWidget(
                  label: 'To Date',
                  iconColor: black0000, onPressed: () {  },
                ),
              ),
            ],
          ),
        ),
        ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            itemCount: 3,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  showServicedDialog(context);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  margin: EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: whiteFFFF,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            //  constraints: BoxConstraints(maxWidth: width/1.8,),
                            decoration: BoxDecoration(
                              color: blueF3FF,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 3),
                                  child: Icon(
                                    CupertinoIcons.person,
                                    color: blue3F9D,
                                    size: 13,
                                  ),
                                ),
                                Padding(
                                  padding:
                                  const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                                  child: Text_Widget(
                                    text: 'Residence Customer',
                                    fontSize: font11,
                                    color: blue3F9D,
                                  ),
                                ),
                              ],
                            ),
                          ),


                          // SizedBox(
                          //   height: 24,
                          //   width: 43,
                          //   child: ContainerButton_Widget(
                          //     label: 'Edit',
                          //     backgroundColor: blue3F9D,
                          //     fontSize: font10,

                          //     onPressed: onPressed ?? () {},
                          //     // width: width/5.5,
                          //   ),
                          // )
                          // height: height/100,)
                        ],
                      ),
                      // sizedBoxHT8,
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   children: [
                      //     Container(
                      //       padding:
                      //           const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      //       decoration: BoxDecoration(
                      //         borderRadius: BorderRadius.circular(18),
                      //         color: greyF3F3,
                      //       ),
                      //       child: Row(
                      //         children: [
                      //           Text_Widget(text: 'Enquiry: ', fontSize: font10),
                      //           Text_Widget(text: "05-07-2024", fontSize: font10)
                      //         ],
                      //       ),
                      //     ),
                      //     Container(
                      //       padding:
                      //           const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      //       decoration: BoxDecoration(
                      //         borderRadius: BorderRadius.circular(18),
                      //         color: greyF3F3,
                      //       ),
                      //       child: Row(
                      //         children: [
                      //           Text_Widget(text: 'Follow Up: ', fontSize: font10),
                      //           Text_Widget(text: "05-07-2024", fontSize: font10)
                      //         ],
                      //       ),
                      //     )
                      //   ],
                      // ),
                      sizedBoxHT8,
                      Row(
                        children: [
                          const Icon(
                            Icons.corporate_fare_outlined,
                            color: black0000,
                            size: 24,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Text_Widget(
                              text: 'Demo Building Name',
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                          )
                        ],
                      ),
                      sizedBoxHT15,
                      CustomerCardWidget(showContactButtons: true,)
                    ],
                  ),
                ),
              );
            }),

      ],
    );

  }
}
void showServicedDialog(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 15),
        backgroundColor: whiteF7F7,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        title: Center(
            child: Text_Widget(
              text: 'Cancelled DSR',
              fontSize: font14,
              fontweight: wt600,
            )),
        content: Container(
          width: double.infinity,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField_Widget(
                title: "Type Customer Response here",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter Remarks';
                  }
                  return null;
                },
              ),
              sizedBoxHT20,
              Row(
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                      text: 'Cancel',
                      fontSize: font14,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      width: width / 3,
                    ),
                  ),
                  sizedBoxWT5,
                  Expanded(
                    child: PrimaryButton_Widget(
                      text: 'Submit',
                      fontSize: font14,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      width: width / 3,
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      );
    },
  );
}

