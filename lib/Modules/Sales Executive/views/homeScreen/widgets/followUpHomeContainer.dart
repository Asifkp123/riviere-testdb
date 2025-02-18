import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveHomeScreenProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/phoneOrder2_Screen.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'dart:math';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/buttonWidgets/containerButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../roomClipper.dart';
import '../../../models/EnquiryModel.dart';

class FollowUpHomeContainer_Widget extends StatelessWidget {
  final VoidCallback? onPressed;
  EnquiryModel? data;

   FollowUpHomeContainer_Widget(
      {super.key, this.onPressed, this.data});

  @override
  Widget build(BuildContext context) {
    final dateProvider = Provider.of<SalesExecutiveHomeScreenProvider>(context);
    TextEditingController _dateController =
        TextEditingController(text: dateProvider.formattedDate);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      margin: const EdgeInsets.only(left: 16, right: 16, top: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child:
          Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: data!.customerCategory == 'Residence Customer'
                            ? const ImageIcon(
                                AssetImage('assets/icons/person.png'),
                                color: blue3F9D,
                                size: 13,
                              )
                            : data!.customerCategory == 'Corporate Customer'
                                ? const ImageIcon(
                                    AssetImage('assets/icons/corporate.png'),
                                    color: blue3F9D,
                                    size: 13,
                                  )
                                : data!.customerCategory == 'Shop'
                                    ? const ImageIcon(
                                        AssetImage('assets/icons/shop.png'),
                                        color: blue3F9D,
                                        size: 13,
                                      )
                                    : const ImageIcon(
                                        AssetImage('assets/icons/watchman.png'),
                                        color: blue3F9D,
                                        size: 13,
                                      ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                        child: Text_Widget(
                          text: data!.customerCategory,
                          fontSize: font11,
                          color: blue3F9D,
                        ),
                      ),
                    ],
                  ),
                ),
                dateProvider.showEditButton == false &&
                    data!.customerCategory == 'Residence Customer'
                    ? InkWell(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return UpdateFollowUpDate();
                            },
                          );
                        },
                        child: Container(
                          height: 30,
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                              color: blue8ED0,
                              borderRadius: BorderRadius.circular(11)),
                          child: Center(
                            child: Text_Widget(
                              text: 'Update Next Follow Up',
                              color: whiteFFFF,
                              fontSize: 11,
                              fontweight: wt400,
                            ),
                          ),
                        ),
                      )
                    : Row(
                      children: [
                        const Icon(Icons.calendar_month_outlined),
                        sizedBoxWT3,
                        Text(dateProvider.formattedDate),
                        sizedBoxWT3,
                        SizedBox(
                          height: 24,
                          width: 43,
                          child: ContainerButton_Widget(
                            label: 'Edit',
                            backgroundColor: blue3F9D,
                            fontSize: font10,

                            onPressed: onPressed ??
                                () {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return UpdateFollowUpDate();
                                    },
                                  );
                                },
                            // width: width/5.5,
                          ),
                        )
                        // height: height/100,)
                      ],
                    )
              ],
            ),
            sizedBoxHT8,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: greyF3F3,
                  ),
                  child: Row(
                    children: [
                      Text_Widget(text: 'Enquiry: ', fontSize: font10),
                      Consumer<SalesExecutiveProvider>(
                        builder: (context45,provider,child) {
                          return Text_Widget(text: provider.outputDateFormat.format(data!.enquiryDate), fontSize: font10);
                        }
                      )
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: greyF3F3,
                  ),
                  child: Row(
                    children: [
                      Text_Widget(text: 'Follow Up: ', fontSize: font10),
                      Consumer<SalesExecutiveProvider>(
                          builder: (context45,provider,child) {
                            return Text_Widget(text: provider.outputDateFormat.format(data!.followUpDate), fontSize: font10);
                          }
                      )
                    ],
                  ),
                )
              ],
            ),
            sizedBoxHT8,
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
            CustomerCardWidget(
              items: data,
                // showCustomerId: false, roomNumber: '501'
            )
          ],
        ),
      ]),
    );
  }
}

class UpdateFollowUpDate extends StatelessWidget {
  const UpdateFollowUpDate({super.key});

  @override
  Widget build(BuildContext context) {
    final dateProvider = Provider.of<SalesExecutiveHomeScreenProvider>(context);
    TextEditingController _dateController =
        TextEditingController(text: dateProvider.formattedDate);
    return AlertDialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 15),
      backgroundColor: whiteF4F4,

      //title: Text("Update Next Follow-Up"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.center,
            child: Text_Widget(
              text: " Update Next Follow-Up",
              fontSize: font15,
              fontweight: wt600,
            ),
          ),
          sizedBoxHT15,
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text_Widget(
              text: "Next Follow Up Date",
              color: grey5454,
              fontSize: font14,
              fontweight: wt400,
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                readOnly: true,
                onTap: () => dateProvider.pickDate(context),
                controller: _dateController, //
                style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
                decoration: InputDecoration(
                  fillColor: whiteFFFF,
                  filled: true,
                  hintText: 'Select Date',
                  suffixIcon: InkWell(
                    onTap: () => dateProvider.pickDate(context),
                    child: Icon(
                      Icons.calendar_month_outlined,
                      color: Colors.black,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ],
          ),
          sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text_Widget(
              text: "Remark",
              color: grey5454,
              fontSize: font14,
              fontweight: wt400,
            ),
          ),
          TextField(
            //controller: remarkController,
            decoration: InputDecoration(
              fillColor: whiteFFFF,
              filled: true,
              hintStyle:
                  TextStyle(color: grey5454, fontSize: 14, fontWeight: wt400),
              hintText: 'Demo Remark',
              border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(14)),
            ),
          ),
          sizedBoxHT10,
          Row(
            children: [
              Expanded(
                  child: SecondaryButton_Widget(
                      text: 'Cancel',
                      onPressed: () {
                        back(context);
                      })),
              sizedBoxWT10,
              Expanded(
                  child: PrimaryButton_Widget(
                      text: 'Update',
                      onPressed: () {
                        dateProvider.updateShowEditButton();
                        back(context);
                      }))
            ],
          )
        ],
      ),
    );
  }
}
