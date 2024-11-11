import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CancelAgreementScreen extends StatefulWidget {
  const CancelAgreementScreen({super.key});

  @override
  State<CancelAgreementScreen> createState() => _CancelAgreementScreenState();
}

class _CancelAgreementScreenState extends State<CancelAgreementScreen> {
  int saleCount = 0;

  get depositQuantity => null;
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
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: Appbar_Widget(title: "Cancel Agreement", height: 66),
      body: ListView(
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
                            text: '$depositQuantity',
                            fontSize: font22,
                            fontweight: wt500,
                          ),
                          InkWell(
                            onTap: decrementSale,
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
                ),
                sizedBoxHT20,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
