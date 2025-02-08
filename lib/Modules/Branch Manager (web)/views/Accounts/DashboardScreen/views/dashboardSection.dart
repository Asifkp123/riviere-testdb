import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/widgets/statsGrids.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class DashboardScreenForAccInBM extends StatelessWidget {
  const DashboardScreenForAccInBM({super.key});

  @override
  Widget build(BuildContext context) {
    final dateProvider = Provider.of<DashboardScreenProviderForBM>(context);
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
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // FilterButtons(),
                  Text_Widget(
                    text: '  Sale Amount',
                    fontSize: 18,
                    fontweight: wt600,
                  ),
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
                      padding:
                          EdgeInsets.symmetric(horizontal: 15, vertical: 8),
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
              // SizedBox(height: 16),
              //
              // // Sale Amount Cards
              //SaleAmountCards(),

              SizedBox(height: 16),

              // Grid of Stat Cards
              StatsGrid(),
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
              CouponCardSection()
            ],
          ),
        ),
      ),
    );
  }
}

class CouponCard extends StatelessWidget {
  const CouponCard({super.key, required this.couponCode, required this.count});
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

class CouponCardSection extends StatelessWidget {
  const CouponCardSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, mainAxisExtent: 100, crossAxisSpacing: 16),
      children: [
        CouponCard(couponCode: '375', count: '180'),
        CouponCard(couponCode: '380', count: '180'),
        CouponCard(couponCode: '385', count: '180'),
        CouponCard(couponCode: '390', count: '180'),
      ],
    );
  }
}

class FilterButtons extends StatelessWidget {
  FilterButtons({
    Key? key,
  }) : super(key: key);

  final List<String> cities = [
    'All',
    'Abu Dhabi',
    'Dubai',
    'Sharjah',
    'Ajman',
    'Al Ain'
  ];

  @override
  Widget build(BuildContext context) {
    final filterProvider = Provider.of<DashboardScreenProviderForBM>(context);
    return Row(
      children: cities.map((city) {
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () {
              filterProvider.setSelectedCity(city);
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                    color: filterProvider.selectedCity == city
                        ? blue3F9D
                        : Colors.grey,
                    width: 1),
                color: filterProvider.selectedCity == city
                    ? blue3F9D
                    : Colors.white,
              ),
              child: Center(
                child: Text(
                  city,
                  style: TextStyle(
                    color: filterProvider.selectedCity == city
                        ? Colors.white
                        : Colors.black,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
