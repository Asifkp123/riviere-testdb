import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/salesDetails_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/home_Screen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/homeScreen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'addEnqCorporate_Screen.dart';
import 'addEnquiryResidence_Screen.dart';
import 'addEnquiryShop_Screen.dart';
import 'addEnquiryWatchman_Screen.dart';

class EnquiryButtonTabScreen extends StatelessWidget {
  EnquiryButtonTabScreen({super.key});

  List<String> buttonName = [
    " Residence Customer",
    " Watchman",
    " Corporate Customer",
    " Shop",
  ];

  final List<String> demoImage = [
    'assets/icons/person.png',
    'assets/icons/watchman.png',
    'assets/icons/corporate.png',
    'assets/icons/shop.png',
  ];

  @override
  Widget build(BuildContext context) {
    // final mainProvider = Provider.of<MainProvider>(context);

    var height = MediaQuery.of(context).size.height;
    // var width = MediaQuery.of(context).size.width;

    // late TabController _tabController;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Add Enquiry',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(
                height: 16,
              ),
              Row(
                children: [
                  const SizedBox(
                    width: 31,
                  ),
                  Text_Widget(
                    text: 'Select Customer Category',
                    fontSize: font12,
                    color: grey9B9B,
                  ),
                ],
              ),

              Container(
                  padding: const EdgeInsets.only(bottom: 24),
                  child:
                      Consumer<MainProvider>(builder: (context, value, child) {
                    return GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              childAspectRatio: 1,
                              mainAxisExtent: 40,
                              crossAxisSpacing: 10,
                              crossAxisCount: 2,
                              mainAxisSpacing: 10),
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemCount: 4,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        bool isSelected = value.currentIndex == index;
                        return IconTextButton_Widget(
                            isSelected: isSelected,
                            image: demoImage[index],
                            iconColor: value.currentIndex == index
                                ? whiteFFFF
                                : grey5454,
                            labelColor: value.currentIndex == index
                                ? whiteFFFF
                                : grey5454,
                            backgroundColor: value.currentIndex == index
                                ? blue8ED0
                                : whiteFFFF,
                            label: buttonName[index],
                            onPressed: () {
                              value.updateIndex(index);
                            });
                      },
                    );
                  })),

              Consumer<MainProvider>(builder: (context, value, child) {
                return value.currentIndex == 0
                    ? AddEnquiryResidence_Screen()
                    : value.currentIndex == 1
                        ? const AddEnquiryWatchman_Screen()
                        : value.currentIndex == 2
                            ? const AddEnquiryCorporate_Screen()
                            : const AddEnquiryShop_Screen();
              }),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                        text: 'Save as Enquiry',
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      HomeScreenForSalesExecutive()));
                        }),
                  ),
                  SizedBox(
                    width: 8,
                  ),
                  Expanded(
                    child: PrimaryButton_Widget(
                      text: 'Next',
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => salesDetailsScreen()));
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: height / 50,
              ),
              // Custom TabBar not in AppBar
            ],
          ),
        ),
      ),
    );
  }
}
