import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_status_storeweb.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class TransferPreviewStoreweb extends StatelessWidget {
  TransferPreviewStoreweb({super.key});

  final List<Map<String, dynamic>> petBottlesData = [
    {
      "image": 'assets/petBottles/petBottle.png',
      "text": '330 ml',
      "count": '80'
    },
    {
      "image": 'assets/petBottles/petBottle.png',
      "text": '500 ml',
      "count": '60'
    },
    {
      "image": 'assets/petBottles/petBottle.png',
      "text": '1.5 Ltr',
      "count": '40'
    },
  ];

  final List<Map<String, dynamic>> accessoriesData = [
    {
      "image": 'assets/hot&Cool Dispenser.png',
      "text": 'Hot & Cool Dispenser',
      "count": '350'
    },
    {"image": 'assets/bottleRak.png', "text": 'Bottle Rak', "count": '20'},
    {
      "image": 'assets/icons/miniwaterdispenser.png',
      "text": 'Mini Water Dispenser',
      "count": '30'
    },
    {"image": 'assets/manual pump.png', "text": 'Manual Pump', "count": '15'},
    {
      "image": 'assets/Tissue.png',
      "text": 'Tissue 1*5 150 double ply',
      "count": '9'
    },
  ];

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenControllerForStoreManager>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                    color: whiteFFFF,
                    border: Border.all(color: greyEBEB),
                    borderRadius: BorderRadius.circular(12)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        provider.backToTransferStatusScreen();
                      },
                      child: Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: whiteFFFF,
                            boxShadow: const [
                              BoxShadow(
                                color: Color(
                                    0x14000000), // Equivalent to #00000014 (8% opacity)
                                offset: Offset(0, 0), // No offset
                                blurRadius: 16, // Blur radius
                                spreadRadius: 0, // Spread radius
                              ),
                            ],
                            border: Border.all(color: greyEBEB)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.chevron_left,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      width: width / 50,
                    ),
                    Text_Widget(
                      text: "Transfer Preview",
                      fontSize: 18,
                      fontweight: FontWeight.w500,
                      color: black1111,
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: whiteFFFF,
                    border: Border.all(color: greyEBEB),
                    borderRadius: BorderRadius.circular(12)),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const StockTransferContainer_web(
                        title: 'Loaded',
                        filledCount: 10,
                        emptyCount: 20,
                        backgroundColor: greenFFBA,
                        items: [
                          {'label': 'Hot & Cool Dispenser', 'count': '3'},
                          {'label': 'Mini Water Dispenser', 'count': '4'},
                          {'label': 'Bottle Rak', 'count': '4'},
                          {'label': '330 ml Bottle', 'count': '100'},
                        ],
                        icon: CupertinoIcons.arrow_down_circle_fill,
                      ),
                      sizedBoxHT15,
                      Container(
                        decoration: BoxDecoration(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(5),
                              child: Text_Widget(
                                text: 'Pet Bottles',
                                color: black1111,
                                fontweight: FontWeight.w600,
                                fontSize: font14,
                              ),
                            ),
                            ListView.builder(
                                itemCount: petBottlesData.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (BuildContext context, int index) {
                                  final petBottleItems = petBottlesData[index];

                                  return Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10, horizontal: 10),
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 5),
                                      width: width,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: whiteFFFF,
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            height: height / 19,
                                            width: 50,
                                            margin: const EdgeInsets.only(
                                                right: 10),
                                            padding: const EdgeInsets.all(6),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: grey0D0D,
                                                  blurRadius: 1,
                                                  spreadRadius: 1,
                                                ),
                                              ],
                                              color: whiteFFFF,
                                            ),
                                            child: Image.asset(
                                                petBottleItems['image']),
                                          ),
                                          Text_Widget(
                                            text: petBottleItems['text'],
                                            fontSize: font14,
                                          ),
                                          const Spacer(),
                                          Text_Widget(
                                            text: petBottleItems['count'],
                                            fontSize: font16,
                                            fontweight: wt600,
                                          )
                                        ],
                                      ));
                                }),
                          ],
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(5),
                              child: Text_Widget(
                                text: 'Accessories',
                                color: black1111,
                                fontweight: FontWeight.w600,
                                fontSize: font14,
                              ),
                            ),
                            ListView.builder(
                                itemCount: accessoriesData.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (BuildContext context, int index) {
                                  final accessoriesItems =
                                      accessoriesData[index];
                                  return Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10, horizontal: 10),
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 5),
                                      width: width,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: whiteFFFF,
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                              height: height / 19,
                                              width: 50,
                                              margin: const EdgeInsets.only(
                                                  right: 10),
                                              padding: const EdgeInsets.all(6),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                boxShadow: const [
                                                  BoxShadow(
                                                    color: grey0D0D,
                                                    blurRadius: 1,
                                                    spreadRadius: 1,
                                                  ),
                                                ],
                                                color: whiteFFFF,
                                              ),
                                              child: Image.asset(
                                                accessoriesItems['image'],
                                                fit: BoxFit.contain,
                                              )),
                                          Text_Widget(
                                            text: accessoriesItems['text'],
                                            fontSize: font14,
                                          ),
                                          const Spacer(),
                                          Text_Widget(
                                            text: accessoriesItems['count'],
                                            fontSize: font16,
                                            fontweight: wt600,
                                          )
                                        ],
                                      ));
                                }),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxHT15,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                        text: 'Back',
                        height: height / 16,
                        onPressed: () {
                          provider.backToTransferStatusScreen();
                        }),
                  ),
                  sizedBoxWT20,
                  Expanded(
                    child: PrimaryButton_Widget(
                        text: 'Submit',
                        height: height / 16,
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertBox_ProcessCompletedForStoreManager(
                                stockTransferScreenForDriver: false,
                                fromStoreManagerInventory: false,
                                fromStoreManagerStockTransfer: false,
                                stockTransfer3ForStoreOperator: false,
                                stockTransferScreenForSalesExecutive: false,
                                stockTransferScreenForStoreManagerWeb: true,
                                // stockInventoryTransferScreenForStoreManagerWeb: false,
                              );
                            },
                          );
                        }),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AlertBox_ProcessCompletedForStoreManager extends StatelessWidget {
  bool fromStoreManagerInventory;
  bool fromStoreManagerStockTransfer;
  bool stockTransfer3ForStoreOperator;
  bool stockTransferScreenForDriver;
  bool stockTransferScreenForSalesExecutive;
  bool stockTransferScreenForStoreManagerWeb;
  AlertBox_ProcessCompletedForStoreManager(
      {super.key,
      required this.fromStoreManagerInventory,
      required this.fromStoreManagerStockTransfer,
      required this.stockTransfer3ForStoreOperator,
      required this.stockTransferScreenForDriver,
      required this.stockTransferScreenForSalesExecutive,
      required this.stockTransferScreenForStoreManagerWeb});

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenControllerForStoreManager>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteFFFF,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: 'Process Completed',
                fontSize: font16,
                fontweight: wt500,
              ),
              Text_Widget(
                text:
                    'Process successfully completed. Confirm to update inventory records.',
                fontSize: font12,
                fontweight: wt400,
              ),
            ],
          ),
          sizedBoxHT25,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Cancel Button
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  height: height / 23,
                  width: width / 5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: greyF4F4,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "Cancel",
                      fontSize: font14,
                      fontweight: wt600,
                      color: black1111,
                    ),
                  ),
                ),
              ),
              sizedBoxWT10,
              InkWell(
                onTap: () {
                  back(context);
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (BuildContext context) {
                      Future.delayed(Duration(seconds: 1), () {
                        back(context);
                        provider.backToTransferStatusScreen();
                        provider.backToPreviousScreen();
                      });

                      return AlertDialog(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        content: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: Colors.white,
                              size: 38,
                            ),
                            sizedBoxHT8,
                            Text_Widget(
                              text: 'Process Completed',
                              fontSize: font16,
                              fontweight: wt600,
                              color: whiteFFFF,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
                child: Container(
                  height: height / 23,
                  width: width / 5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: blue3F9D,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "Confirm",
                      fontSize: font14,
                      fontweight: wt600,
                      color: whiteFFFF,
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class AlertBox_SuccessfullyAssigned extends StatelessWidget {
  AlertBox_SuccessfullyAssigned({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteFFFF,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                        image: AssetImage('assets/images/Right gif.gif'))),
              ),
              sizedBoxHT10,
              Text_Widget(
                text: 'Successfully Assigned',
                fontSize: font16,
                fontweight: wt500,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
