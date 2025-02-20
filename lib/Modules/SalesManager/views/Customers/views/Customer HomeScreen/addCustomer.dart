import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/addEnqCorporate_Screen.dart';
import '../../../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/addEnquiryResidence_Screen.dart';
import '../../../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/addEnquiryShop_Screen.dart';
import '../../../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/addEnquiryWatchman_Screen.dart';

// ignore: must_be_immutable
class AddCustomer extends StatelessWidget {
  String from;
  AddCustomer({super.key, required this.from});

  List<String> buttonName = [
    " Residence Customer",
    " Watchman",
    " Corporate Customer",
    " Shop",
  ];
  final formKey = GlobalKey<FormState>();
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
                    width: 10,
                  ),
                  Text_Widget(
                    text: 'Select Customer Category',
                    fontSize: font13,
                    color: grey5454,
                  ),
                ],
              ),
              SizedBox(height: 10),

              Container(
                  padding: const EdgeInsets.only(bottom: 24),
                  child:
                      Consumer<MainProvider>(builder: (context, value, child) {
                    return GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              childAspectRatio: 1,
                              mainAxisExtent: 40,
                              crossAxisSpacing: 8,
                              crossAxisCount: 2,
                              mainAxisSpacing: 8),
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemCount: 4,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        bool isSelected = value.currentIndex == index;
                        return GestureDetector(
                          onTap: () =>
                              value.updateIndex(index), // Handle button press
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
                  })),

              Consumer<MainProvider>(builder: (context155, value, child) {
                return value.currentIndex == 0
                    ? AddEnquiryResidence_Screen(formKey: formKey, userId: '', userName: '', userPhone: '', region: '', regionId: '',)
                    : value.currentIndex == 1
                        ?  AddEnquiryWatchman_Screen(formKey: formKey,userId: '', userName: '', userPhone: '', region: '', regionId: '')
                        : value.currentIndex == 2
                            ?  AddEnquiryCorporate_Screen(formKey: formKey,userId: '', userName: '', userPhone: '', region: '', regionId: '')
                            : AddEnquiryShop_Screen(formKey: formKey,userId: '', userName: '', userPhone: '', region: '', regionId: '');
              }),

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
        color: backgroundColor, // Use the passed background color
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
              fontSize: 13,
              fontweight: FontWeight.w400,
            )
          ],
        ),
      ),
    );
  }
}
