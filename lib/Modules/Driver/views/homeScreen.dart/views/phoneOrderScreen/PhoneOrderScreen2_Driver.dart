import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/salesDetailsScreen_salesman.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomerdDetailCard.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';

class PhoneOrderScreen2_Driver extends StatefulWidget {
  PhoneOrderScreen2_Driver({super.key});

  @override
  State<PhoneOrderScreen2_Driver> createState() => _PhoneOrderScreen2_DriverState();
}

class _PhoneOrderScreen2_DriverState extends State<PhoneOrderScreen2_Driver> {
  int saleCount = 0;

  void incrementSale() {
    setState(() {
      saleCount++;
    });
  }

  void decrementSale() {
    if (saleCount > 0) {
      setState(() {
        saleCount--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        height: 66,
        onBackPressed: () {
          Navigator.pop(context);
        },
        title: "Phone Orders",
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) => SalesManCustomerDetailCard(),
                separatorBuilder: (context, index) => SizedBox(
                      height: 14,
                    ),
                itemCount: 1),

            Row(
              children: [
                Expanded(
                  child: SelectDateTimeContainer(
                      text: 'Select Date',
                      icon: Icon(
                        Icons.calendar_month_outlined,
                        size: 18,
                      )),
                ),
                SizedBox(
                  width: 6,
                ),
                Expanded(
                  child: SelectDateTimeContainer(
                      text: 'Delivery Time',
                      icon: Icon(
                        Icons.lock_clock,
                        size: 18,
                      )),
                )
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 24),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Five Gallon Bottle',
                        fontSize: font16,
                        fontweight: wt500,
                        color: blue3F9D,
                      ),
                      Text_Widget(
                        text: '50 AED / Bottle',
                        fontSize: font16,
                        fontweight: FontWeight.w500,
                        color: blue3F9D,
                      ),
                    ],
                  ),
                  sizedBoxHT20,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Icon(
                              CupertinoIcons.tag,
                              size: 24,
                              color: black0000,
                            ),
                            sizedBoxWT20,
                            Text_Widget(
                              text: 'Sales',
                              fontSize: font16,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 107,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: decrementSale,
                              child: const CircleAvatar(
                                radius: 15,
                                backgroundColor: blueF3FF,
                                child: Icon(
                                  CupertinoIcons.minus,
                                  color: blue3F9D,
                                  size: 18,
                                ),
                              ),
                            ),
                            Text_Widget(
                              text: '$saleCount',
                              fontSize: font22,
                              fontweight: wt500,
                            ),
                            InkWell(
                              onTap: incrementSale,
                              child: const CircleAvatar(
                                radius: 15,
                                backgroundColor: blueF3FF,
                                child: Icon(
                                  CupertinoIcons.plus,
                                  color: blue3F9D,
                                  size: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 6,
            ),
            TextFormField_Widget(
              title: "Remarks",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Remark';
                }
                return null;
              },
            ),
            sizedBoxHT87,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5.8),
              child: Row(
                children: [
                  Container(
                    width: width/2.25,
                    height: height/20,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(23),
                      border: Border.all( // Add this for the border
                        color: blue3F9D, // Set your desired border color
                        width: 1, // Border width
                      ),
                    ),
                    child: Center(child: Text_Widget(text: "Cancel", fontSize: font14,color: blue3F9D,fontweight: wt600,)),
                  ),
                  sizedBoxWT5,
                  InkWell(
                    onTap: () {
                      showConfirmationDialog(context);
                    },
                    child: Container(
                      width: width/2.25,
                      height: height/20,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(23),
                          color: blue3F9D
                      ),
                      child: Center(child: Text_Widget(text: "Submit", fontSize: font14,color: whiteFFFF,fontweight: wt600,)),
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

  void showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible:
          false, // Prevents closing the dialog by tapping outside
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Container(
            width: 400,
            padding: EdgeInsets.symmetric(vertical: 1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  "assets/images/Comfirm_Successfull.gif",
                  scale: 7,
                ),
                Text(
                  'Confirmation',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                SizedBox(height: 10),
                Text_Widget(
                  text: 'Please Confirm Your Phone Order',
                  fontSize: 11,
                  fontweight: FontWeight.w400,
                  color: grey5454,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 7),
                PrimaryButton_Widget(
                  text: "Confirm",
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class SelectDateTimeContainer extends StatelessWidget {
  const SelectDateTimeContainer({
    super.key,
    required this.text,
    required this.icon,
  });
  final String text;
  final Icon icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        children: [
          Text_Widget(
            text: text,
            color: grey5454,
            fontSize: 13,
            fontweight: FontWeight.w400,
          ),
          Spacer(),
          icon
        ],
      ),
    );
  }
}
