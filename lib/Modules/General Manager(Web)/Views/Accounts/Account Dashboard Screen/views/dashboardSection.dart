import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/fontSize.dart';
import '../widgets/statsGrids.dart';

class DashboardScreenForAccInGM extends StatelessWidget {
  const DashboardScreenForAccInGM({super.key});

  @override
  Widget build(BuildContext context) {
    final dateProvider = Provider.of<DashboardScreenProviderForGM>(context);
    return Scaffold(
      body: Container(
        height: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: whiteFFFF,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 2,
              offset: Offset(0, 3), // changes position of shadow
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: Consumer<MainProvider>(builder: (context, value, child) {
            return Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AccountTabButton(),
                        sizedBoxWT8,
                        InkWell(
                          onTap: () async {
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: dateProvider.selectedDate,
                              firstDate: DateTime(2000),
                              lastDate: DateTime.now(),
                            );
                            if (pickedDate != null) {
                              dateProvider.updateDate(pickedDate);
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 15, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Colors.grey, width: 1),
                              color: Colors.white,
                            ),
                            child: Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    dateProvider.selectedDate == DateTime.now()
                                        ? "Today"
                                        : "${dateProvider.selectedDate.toLocal()}"
                                            .split(' ')[0],
                                    style: TextStyle(fontSize: 16),
                                  ),
                                  SizedBox(width: 4),
                                  Container(
                                    height: 20,
                                    width: 2,
                                    color: grey,
                                  ),
                                  SizedBox(width: 4),
                                  Icon(
                                    Icons.calendar_month,
                                    size: 18,
                                    color: Colors.black,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT20,
                    value.currentAccountTab == 'All'
                        ? SizedBox(
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text_Widget(
                                    text: '  Sale Amount',
                                    fontSize: 18,
                                    fontweight: wt600,
                                  ),
                                ),
                                sizedBoxHT16,
                                Row(
                                  children: [
                                    Expanded(
                                      child: PriceBox(
                                          amount: 'AED 20,000',
                                          regionName: 'Abu Dhabi'),
                                    ),
                                    sizedBoxWT16,
                                    Expanded(
                                      child: PriceBox(
                                          amount: 'AED 20,000',
                                          regionName: 'Dubai'),
                                    ),
                                    sizedBoxWT16,
                                    Expanded(
                                      child: PriceBox(
                                          amount: 'AED 20,000',
                                          regionName: 'Sharjah'),
                                    ),
                                    sizedBoxWT16,
                                    Expanded(
                                      child: PriceBox(
                                          amount: 'AED 20,000',
                                          regionName: 'Ajman'),
                                    ),
                                    sizedBoxWT16,
                                    Expanded(
                                      child: PriceBox(
                                          amount: 'AED 20,000',
                                          regionName: 'Al Ain'),
                                    ),
                                    sizedBoxWT16,
                                  ],
                                )
                              ],
                            ),
                          )
                        : sizedBoxWT8,
                  ],
                ),
                // SizedBox(height: 16),
                //
                // // Sale Amount Cards
                //SaleAmountCards(),

                SizedBox(height: 16),

                // Grid of Stat Cards
                StatsGridGM(),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: grey5454,
                      ),
                    ),
                    Text_Widget(
                      text: '  Allocated Coupon Book  ',
                      fontSize: 13,
                      fontweight: wt600,
                    ),
                    Expanded(
                      child: const Divider(
                        height: 1,
                        color: grey5454,
                      ),
                    )
                  ],
                ),
                SizedBox(height: 16),
                CouponCardSectionGM()
              ],
            );
          }),
        ),
      ),
    );
  }
}

class CouponCardGM extends StatelessWidget {
  const CouponCardGM(
      {super.key, required this.couponCode, required this.count});
  final String couponCode;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        image: DecorationImage(
            image: AssetImage(
              'assets/icons/FrameBg1.png',
            ),
            fit: BoxFit.cover),
        color: Color(0xFFFDf8FE),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 1,
            blurRadius: 7,
            offset: Offset(0, 1), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Coupon $couponCode AED",
              style: TextStyle(
                  fontSize: 14, color: black0000, fontWeight: FontWeight.w600)),
          sizedBoxHT10,
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                child: Center(
                  child: Image.asset(
                    'assets/icons/coupan.png',
                    scale: 4,
                    color: Color(0xFF9913A2),
                  ),
                ),
              ),
              Text(count,
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9913A2))),
            ],
          ),
        ],
      ),
    );
  }
}

class CouponCardSectionGM extends StatelessWidget {
  const CouponCardSectionGM({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, mainAxisExtent: 100, crossAxisSpacing: 16),
      children: [
        CouponCardGM(couponCode: '375', count: '180'),
        CouponCardGM(couponCode: '380', count: '180'),
        CouponCardGM(couponCode: '385', count: '180'),
        CouponCardGM(couponCode: '390', count: '180'),
      ],
    );
  }
}

class AccountTabButton extends StatelessWidget {
  AccountTabButton({
    Key? key,
  }) : super(key: key);

  final List<String> TabName = [
    'All',
    'Abu Dhabi',
    'Dubai',
    'Sharjah',
    'Ajman',
    'Al Ain'
  ];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Consumer<MainProvider>(
      builder: (context, value, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center, // Centered alignment
          children: TabName.map((category) {
            final isSelected = value.currentAccountTab == category;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: GestureDetector(
                onTap: () {
                  value.updateAccountTab(category); // Dynamically update tab
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 42, vertical: 11),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: Color.fromRGBO(155, 155, 155, 1),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                    color: isSelected ? blue3F9D : Colors.white,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: category,
                      fontSize: 14,
                      fontweight: wt600,
                      color: isSelected ? whiteFFFF : black0000,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class PriceBox extends StatelessWidget {
  final String regionName;
  final String amount;

  PriceBox({super.key, required this.amount, required this.regionName});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(0, 81, 194, 1),
            offset: Offset(0, 4),
            blurRadius: 38.7,
            spreadRadius: -24,
          ),
        ],
      ),
      child: Column(
        children: [
          Text_Widget(
            text: regionName,
            fontSize: font18,
            color: grey5454,
          ),
          sizedBoxHT10,
          Text_Widget(
            text: amount,
            fontSize: font20,
            fontweight: wt600,
          ),
        ],
      ),
    );
  }
}
