import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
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

class EnquiryButtonTabScreen extends StatefulWidget {
  EnquiryButtonTabScreen({super.key});

  @override
  State<EnquiryButtonTabScreen> createState() => _EnquiryButtonTabScreenState();
}

class _EnquiryButtonTabScreenState extends State<EnquiryButtonTabScreen> {
  Future<void> _refreshData() async {
    MainProvider mainProvider =
    Provider.of<MainProvider>(context, listen: false);
    mainProvider.setLoading(true); // Set loading state to true

    // Simulate a network call or data refresh
    await Future.delayed(Duration(seconds: 1));

    mainProvider.setLoading(false); // Reset loading state to false
  }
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
  Widget build(
    BuildContext context,
  ) {
    // final mainProvider = Provider.of<MainProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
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
          padding: const EdgeInsets.all(12),
          child: Column(mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: 'Select Route',
                fontSize: font13,
                color: grey5454,
              ),
              SizedBox(height: 7),
              Container(
                height: height / 19.5,
                color:
                whiteF7F7,
                child: Consumer<MainProvider>(builder: (context, value, child) {
                  return ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: 5,
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (BuildContext context, int index) {
                      // Check if the current index is the selected index
                      bool isSelected = value.selectedIndexOfExNav == index;
                      return GestureDetector(
                        onTap: () {
                          // Update the selected index when tapped
                          value.selectIndex(index);
                          _refreshData();
                        },
                        child: Container(
                          width: width/4.5,
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: grey0D0D,
                                blurRadius: 1,
                                spreadRadius: 1,
                              ),
                            ],
                            borderRadius: BorderRadius.circular(16),
                            color: isSelected
                                ? blue8ED0
                                : Colors.white, // Change color based on selection
                          ),
                          child: Center(
                            child: Text(
                              (109 + index)
                                  .toString(), // Replace with your Text_Widget
                              style: TextStyle(
                                  color: isSelected ? whiteFFFF : black0000,
                                  fontSize: 14), // Replace with your font14
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
              const SizedBox(
                height: 15,
              ),
              Row(
                children: [
                  Text_Widget(
                    text: 'Select Customer Category',
                    fontSize: font13,
                    color: grey5454,
                  ),
                ],
              ),
              SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.only(), // Ensure no extra padding here
                child: Consumer<MainProvider>(
                  builder: (context, value, child) {
                    return GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        childAspectRatio: 1,
                        mainAxisExtent: 40, // Consider adjusting this if the space is too large or small
                        crossAxisSpacing: 8,
                        crossAxisCount: 2, // This defines how many columns you want
                        mainAxisSpacing: 8,
                      ),
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero, // No extra padding for the grid
                      itemCount: 4,
                      shrinkWrap: true, // Ensures grid only takes the space it needs
                      itemBuilder: (BuildContext context, int index) {
                        bool isSelected = value.currentIndex == index;
                        return GestureDetector(
                          onTap: () => value.updateIndex(index), // Handle button press
                          child: ButtonContainer(
                            IconColor: value.currentIndex == index
                                ? whiteFFFF // Change color when selected
                                : grey5454,
                            TextColor: value.currentIndex == index
                                ? whiteFFFF // Change color when selected
                                : grey5454,
                            IconImage: demoImage[index],
                            buttonName: buttonName[index],
                            backgroundColor: value.currentIndex == index
                                ? blue8ED0 // Change color when selected
                                : whiteFFFF, // Default color
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              Consumer<MainProvider>(
                builder: (context, value, child) {
                  return value.currentIndex == 0
                      ? AddEnquiryResidence_Screen()
                      : value.currentIndex == 1
                      ? const AddEnquiryWatchman_Screen()
                      : value.currentIndex == 2
                      ? const AddEnquiryCorporate_Screen()
                      : const AddEnquiryShop_Screen();
                },
              ),
              // Custom TabBar not in AppBar
            ],
          ),
        ),
      ),
    );
  }
}

class ButtonContainer extends StatelessWidget {
  const ButtonContainer({
    super.key,
    required this.IconImage,
    required this.buttonName,
    required this.backgroundColor,
    required this.IconColor,
    required this.TextColor, // Add background color parameter
  });

  final String IconImage;
  final String buttonName;
  final Color backgroundColor; // Background color variable
  final Color IconColor; // Background color variable
  final Color TextColor; // Background color variable

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              IconImage,
              scale: 2,
              color: IconColor,
            ),
            sizedBoxWT5,
            Text_Widget(
              color: TextColor,
              text: buttonName,
              fontSize: 12,
              fontweight: FontWeight.w400,
            )
          ],
        ),
      ),
    );
  }
}
