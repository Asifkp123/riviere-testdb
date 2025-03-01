import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/compactModeCompletedDeliveryCard.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/compactModeDeliveryCardList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/complactModeCancelledDEliveryCard.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/customTabBar.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/expandedModeCancelDeliveryList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/expandedModeCompletedDeliveryList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/expandedModePendingDeliveryList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/modeSection.dart';
import 'package:riviere/Widgets/PhoneOrdersHeaderSection_Widgets.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class HomeScreen extends StatelessWidget {
  String userName,route;
   HomeScreen({super.key,required this.userName,required this.route});

  Future<void> _selectDate(BuildContext context) async {
    final dateProvider =
        Provider.of<SalesmenHomescreenProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(9999),
    );
    if (picked != null && picked != dateProvider.selectedDate) {
      dateProvider.updateDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<SalesmenHomescreenProvider>(context);
    int phoneOrderCount = 1;
    bool showPhoneOrderCount = phoneOrderCount == 0 ? false : true;

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  padding: const EdgeInsets.only(top: 5, right: 5),
                  child: Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () => _selectDate(context),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(DateFormat('dd/MM/yyyy')
                                    .format(homeProvider.selectedDate)),
                                const SizedBox(width: 8),
                                const Icon(
                                  Icons.calendar_month,
                                  color: grey5454,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: InkWell(
                          onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => PhoneOrderScreen())),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: blue8ED0,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/icons/order.png',
                                  scale: 1.5,
                                ),
                                SizedBox(width: 8),
                                Text_Widget(
                                  text: "Phone Orders",
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: whiteFFFF,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                showPhoneOrderCount == true
                    ? Positioned(
                        right: 1,
                        top: 1,
                        child: CircleAvatar(
                          backgroundColor:
                              const Color.fromARGB(255, 250, 78, 78),
                          radius: 9,
                          child: Text(
                            phoneOrderCount.toString(),
                            style:
                                const TextStyle(color: whiteFFFF, fontSize: 10),
                          ),
                        ),
                      )
                    : SizedBox(),
              ],
            ),
            sizedBoxHT10,
            CustomTabBar(onCategorySelected: homeProvider.selectCategory),
            Expanded(
              child: ListView(
                shrinkWrap: true,
                children: [
                  sizedBoxHT10,
                  SizedBox(
                    height: 43,
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              hintText: "Search Customer",
                              contentPadding: EdgeInsets.only(top: 5),
                              hintStyle: TextStyle(
                                  color: grey5454, fontWeight: FontWeight.w400),
                              fillColor: whiteFFFF,
                              filled: true,
                              prefixIcon: const Icon(Icons.search),
                            ),
                          ),
                        ),
                        sizedBoxWT10,
                        Modesection(),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: PhoneordersheadersectionWidgets(),
                  ),
                  getContentForSelectedCategory(homeProvider),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(SalesmenHomescreenProvider provider) {
    switch (provider.selectedCategory) {
      case "Pending":
        if (provider.selectedMode == "Compact") {
          return const CompactModePendingDeliveryCardList();
        }
        return ExpandedModePendingDeliveryList();

      case "Completed":
        if (provider.selectedMode == "Compact") {
          return const CompactModeCompletedDeliveryCardList();
        }
        return ExpandedModeCompletedDeliveryList();

      case "Cancelled":
        if (provider.selectedMode == "Compact") {
          return const CompactModeCancelledDeliveryCardList();
        }
        return ExpandedModeCancelDeliveryList();

      default:
        if (provider.selectedMode == "Compact") {
          return const CompactModePendingDeliveryCardList();
        }
        return ExpandedModePendingDeliveryList();
    }
  }
}
