import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomerdDetailCard.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';
// import 'provider/phone_order_provider.dart';

class PhoneOrderScreen2 extends StatelessWidget {
  const PhoneOrderScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    final phoneOrderProvider =
        Provider.of<Salesmanhomescreencontroller>(context);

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
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) => SalesManCustomerDetailCard(),
              separatorBuilder: (context, index) => const SizedBox(
                height: 14,
              ),
              itemCount: 1,
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: SelectDateTimeContainer(
                    text: 'Select Date',
                    icon: const Icon(
                      Icons.calendar_month_outlined,
                      size: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: SelectDateTimeContainer(
                    text: 'Delivery Time',
                    icon: const Icon(
                      Icons.keyboard_arrow_down,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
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
                      Row(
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
                      SizedBox(
                        width: 107,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: phoneOrderProvider.decrementSale,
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
                              text: '${phoneOrderProvider.saleCount}',
                              fontSize: font22,
                              fontweight: wt500,
                            ),
                            InkWell(
                              onTap: phoneOrderProvider.incrementSale,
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
            const SizedBox(height: 6),
            TextFormField_Widget(
              title: "Remarks",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Remark';
                }
                return null;
              },
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: SecondaryButton_Widget(
                    text: 'Cancel',
                    onPressed: () {},
                  ),
                ),
                sizedBoxWT10,
                Expanded(
                  child: PrimaryButton_Widget(
                    text: "Create Order",
                    onPressed: () {
                      showConfirmationDialog(context);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/images/Comfirm_Successfull.gif",
                scale: 7,
              ),
              const Text(
                'Confirmation',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 10),
              Text_Widget(
                text: 'Please Confirm Your Phone Order',
                fontSize: 11,
                fontweight: FontWeight.w400,
                color: grey5454,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 7),
              PrimaryButton_Widget(
                text: "Confirm",
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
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
