import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/service_agremen_screen.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/homeScreenController.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/enquiryButtonTab_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/serviceAgreementScreen2.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottumNavigation_Widget.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/currentStatusScreen.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/widgets/customAlertDialog1.dart';

import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/TextLine_widget.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

class salesDetailsScreen extends StatelessWidget {
  salesDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final countProvider =
        Provider.of<SalesExecutiveHomeScreenController>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Sales Details',
        onBackPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => BottomNavigation()));
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  sizedBoxHT10,
                  Row(
                    children: [
                      Text_Widget(
                        text: 'Five Gallon Bottle  ',
                        fontSize: font16,
                        fontweight: wt500,
                        color: blue3F9D,
                      )
                    ],
                  ),
                  sizedBoxHT20,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: width / 3.7,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Icon(
                              CupertinoIcons.tag,
                              size: 24,
                              color: black0000,
                            ),
                            Text_Widget(
                              text: 'Deposit',
                              fontSize: font16,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: width / 3.4,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: () {
                                countProvider.decrementDeposit();
                              },
                              child: CircleAvatar(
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
                              text: countProvider.depositCount.toString(),
                              fontSize: font22,
                              fontweight: wt500,
                            ),
                            InkWell(
                              onTap: () {
                                countProvider.incrementDeposit();
                              },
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
                  sizedBoxHT20,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: width / 3.7,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Icon(
                              CupertinoIcons.tag,
                              size: 24,
                              color: black0000,
                            ),
                            Text_Widget(
                              text: 'Facility',
                              fontSize: font16,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: width / 3.4,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: () {
                                countProvider.decrementFacility();
                              },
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
                              text: countProvider.facilityCount.toString(),
                              fontSize: font22,
                              fontweight: wt500,
                            ),
                            InkWell(
                              onTap: () {
                                countProvider.incrementFacility();
                              },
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
                  sizedBoxHT20,
                  const Divider(
                    color: grey9B9B,
                    thickness: 1,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Total Prize',
                        fontSize: font14,
                        fontweight: wt600,
                      ),
                      Text_Widget(
                        text: '112.5 AED',
                        fontSize: font16,
                        fontweight: wt600,
                        color: blue3F9D,
                      ),
                    ],
                  )
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Water Dispenser',
                        fontSize: font16,
                        fontweight: wt500,
                        color: blue3F9D,
                      ),
                      Text_Widget(
                        text: '50 AED',
                        fontSize: font16,
                        fontweight: wt500,
                        color: blue3F9D,
                      ),
                    ],
                  ),
                  sizedBoxHT20,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: width / 3.7,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Icon(
                              CupertinoIcons.tag,
                              size: 24,
                              color: black0000,
                            ),
                            Text_Widget(
                              text: 'Sales',
                              fontSize: font16,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: width / 3.4,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: () {
                                countProvider.decrementSale();
                              },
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
                              text: countProvider.saleCount.toString(),
                              fontSize: font22,
                              fontweight: wt500,
                            ),
                            InkWell(
                              onTap: () {
                                countProvider.incrementSale();
                              },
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
                  sizedBoxHT20,
                  const Divider(
                    color: grey9B9B,
                    thickness: 1,
                  ),
                  Consumer<MainProvider>(builder: (context, value, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: <Widget>[
                        Transform.scale(
                          scale: 1.3,
                          child: Radio<String>(
                            value: 'Sale',
                            activeColor: blue3F9D,
                            groupValue: value.selectedValue,
                            onChanged: value.setSelectedValue,
                          ),
                        ),
                        Text_Widget(
                          text: 'Sale',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        Transform.scale(
                          scale: 1.3,
                          child: Radio<String>(
                            value: 'Facility',
                            activeColor: blue3F9D,
                            groupValue: value.selectedValue,
                            onChanged: value.setSelectedValue,
                          ),
                        ),
                        Text_Widget(
                          text: 'Facility',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        Transform.scale(
                          scale: 1.3,
                          child: Radio<String>(
                            value: 'Deposit',
                            activeColor: blue3F9D,
                            groupValue: value.selectedValue,
                            onChanged: value.setSelectedValue,
                          ),
                        ),
                        Text_Widget(
                          text: 'Deposit',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
              child: PrimaryButton_Widget(
                  text: 'Add other product  +',
                  backgroundColor: blueF3FF,
                  textColor: blue3F9D,
                  width: width / 1.1,
                  fontweight: wt400,
                  onPressed: () {
                    addProductDialog(context);
                  }),
            ),
            Container(
              margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text_Widget(
                        text: 'Coupons ',
                        fontSize: font16,
                        fontweight: wt500,
                        color: blue3F9D,
                      )
                    ],
                  ),
                  GridView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: 4,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 0,
                      crossAxisSpacing: 0,
                    ),
                    itemBuilder: (context, index) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 8),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(26),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: const [
                              BoxShadow(
                                color: grey0D0D,
                                blurRadius: 1,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                height: height / 13,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  image: const DecorationImage(
                                    image: AssetImage('assets/coupen_Img.png'),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              sizedBoxHT3,
                              Row(
                                children: [
                                  Text_Widget(
                                      text: '60 bottle + Cooler',
                                      fontSize: font12),
                                ],
                              ),
                              sizedBoxHT3,
                              Row(
                                children: [
                                  Text_Widget(
                                    text: '420 AED',
                                    fontSize: font12,
                                    fontweight: wt500,
                                  ),
                                  sizedBoxWT5,
                                  TextLine_Widget(
                                      text: '425 AED', fontSize: font12)
                                ],
                              ),
                              sizedBoxHT3,
                              Row(
                                children: [
                                  Text_Widget(
                                    text: '10 Gallon Free',
                                    fontSize: font10,
                                    color: greenC759,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  sizedBoxHT3,
                  Row(
                    children: [
                      Text_Widget(
                        text: 'Order Summery ',
                        fontSize: font14,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                  sizedBoxHT5,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Five Gallon Bottle ( 4 Item)',
                        fontSize: font14,
                      ),
                      Text_Widget(
                        text: '112.5 AED',
                        fontSize: font14,
                      ),
                    ],
                  ),
                  sizedBoxHT5,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Free of Cost ( 1 Item )',
                        fontSize: font14,
                      ),
                      Text_Widget(
                        text: '0 AED',
                        fontSize: font14,
                      ),
                    ],
                  ),
                  sizedBoxHT5,
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(26)),
                        child: Text_Widget(
                          text: 'Other Items',
                          fontSize: font10,
                          color: blue3F9D,
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT5,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'water Dispenser',
                        fontSize: font14,
                      ),
                      Text_Widget(
                        text: '50 AED',
                        fontSize: font14,
                      ),
                    ],
                  ),
                  sizedBoxHT5,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: '60 bottle + Cooler Coupon',
                        fontSize: font14,
                      ),
                      Text_Widget(
                        text: '420 AED',
                        fontSize: font14,
                      ),
                    ],
                  ),
                  sizedBoxHT5,
                  const Divider(
                    color: grey9B9B,
                    thickness: 1,
                  ),
                  sizedBoxHT3,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Total ',
                        fontSize: font14,
                        fontweight: wt600,
                      ),
                      Text_Widget(
                        text: '496 AED',
                        fontSize: font14,
                        fontweight: wt600,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text_Widget(
                        text: 'Payment Type',
                        fontSize: font16,
                        fontweight: wt500,
                        color: blue3F9D,
                      ),
                    ],
                  ),
                  sizedBoxHT20,
                  Consumer<MainProvider>(builder: (context, value, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: <Widget>[
                        Transform.scale(
                          scale: 1.3,
                          child: Radio<String>(
                            value: 'Cash',
                            activeColor: blue8ED0,
                            groupValue: value.selectedValue,
                            onChanged: value.setSelectedValue,
                          ),
                        ),
                        Text_Widget(
                          text: 'Cash',
                          fontSize: font14,
                          fontweight: wt600,
                          color: grey5454,
                        ),
                        sizedBoxWT50,
                        Transform.scale(
                          scale: 1.3,
                          child: Radio<String>(
                            value: 'Card',
                            activeColor: blue8ED0,
                            groupValue: value.selectedValue,
                            onChanged: value.setSelectedValue,
                          ),
                        ),
                        Text_Widget(
                          text: 'Card',
                          fontSize: font14,
                          fontweight: wt600,
                          color: grey5454,
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
            sizedBoxHT20,
            Padding(
              padding: const EdgeInsets.all(16),
              child: PrimaryButton_Widget(
                  text: 'Submit',
                  width: width / 1.1,
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Serviceagreementscreen2(),
                        ));
                    //showConfirmationDialog(context);
                  }),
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
            color: whiteF7F7,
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
                  'Order Successfull',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                SizedBox(height: 10),
                Text_Widget(
                  text: '05 July 2024 at 05:58 PM',
                  fontSize: 11,
                  fontweight: FontWeight.w400,
                  color: grey5454,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Text(
                  '469 AED',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 32,
                  ),
                ),
                SizedBox(height: 7),
                SecondaryButton_Widget(
                  text: "Share Invoice",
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

  void addProductDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: greyF3F3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: CustomAlertDialog_AddProduct(),
        );
      },
    );
  }
}

class CustomAlertDialog_AddProduct extends StatefulWidget {
  @override
  _CustomAlertDialog_AddProductState createState() =>
      _CustomAlertDialog_AddProductState();
}

class _CustomAlertDialog_AddProductState
    extends State<CustomAlertDialog_AddProduct> {
  String _selectedOption = 'Shortage';
  final TextEditingController _fiveGallonController = TextEditingController();
  final TextEditingController _accessoryController = TextEditingController();
  final TextEditingController _petBottleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Text("Pet Bottles"),
            ),
            SizedBox(height: 10),
            OrderStatusCard(
                text: "350 Ml",
                iconName: 'assets/icons/smalBottle.png',
                amount: 0),
            SizedBox(height: 10),
            OrderStatusCard(
                text: "500 Ml",
                iconName: 'assets/icons/mediumBottle.png',
                amount: 0),
            SizedBox(height: 10),
            OrderStatusCard(
                text: "1L", iconName: 'assets/icons/1lbottle.png', amount: 0),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Text("Accessories"),
            ),
            SizedBox(height: 10),
            OrderStatusCard(
                text: "Hot & Coll Dispenser",
                iconName: 'assets/hot&Cool Dispenser.png',
                amount: 0),
            SizedBox(height: 10),
            OrderStatusCard(
                text: "Bottle Rak",
                iconName: "assets/images/bottle rak.png",
                amount: 0),
            SizedBox(height: 10),
            OrderStatusCard(
                text: "Mini Water Dispenser",
                iconName: "assets/miniwaterdispenser.png",
                amount: 0),
            SizedBox(height: 10),
            OrderStatusCard(
                text: "Manual Pump",
                iconName: "assets/manual pump.png",
                amount: 0),
          ],
        ),
      ),
    );
  }
}

class OrderStatusCard extends StatelessWidget {
  const OrderStatusCard(
      {super.key,
      required this.text,
      required this.iconName,
      required this.amount});
  final String text;
  final String iconName;
  final double amount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
          color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
      child: Row(
        children: [
          Container(
            height: 37,
            width: 37,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(9),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromARGB(255, 155, 150, 150),
                  spreadRadius: 0.05,
                  offset: Offset(.05, 0.05),
                ),
              ],
            ),
            child: Center(
              child: Image.asset(iconName),
            ),
          ),
          SizedBox(
            width: 8,
          ),
          Text_Widget(
            text: text,
            color: black0000,
            fontSize: 13,
            fontweight: FontWeight.w400,
          ),
          Spacer(),
          Text_Widget(
            color: black0000,
            text: "${amount.toString()} AED",
            fontSize: 14,
            fontweight: FontWeight.w400,
          ),
        ],
      ),
    );
  }
}
