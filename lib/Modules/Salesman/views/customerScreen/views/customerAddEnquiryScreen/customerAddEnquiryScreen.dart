///new code
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/addCorparateEnquiryDetailScreen.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/addCustomerDetailScreen.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/addShopEnquiryDetailScreen.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/addWhatchmanEnquiryDetailScreen.dart';

import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../controllers/customerDetailScreenController.dart';
import '../../../../widgets/AddEnquiry Lists.dart';

class CustomerAddEnquiryScreen extends StatefulWidget {
  CustomerAddEnquiryScreen({super.key});

  @override
  State<CustomerAddEnquiryScreen> createState() => _CustomerAddEnquiryScreen();
}

class _CustomerAddEnquiryScreen extends State<CustomerAddEnquiryScreen> {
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                padding:
                    const EdgeInsets.only(), // Ensure no extra padding here
                child: Consumer<CustomerdetailscreenProvider>(
                  builder: (context, value, child) {
                    return GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        childAspectRatio: 1,
                        mainAxisExtent:
                            40, // Consider adjusting this if the space is too large or small
                        crossAxisSpacing: 8,
                        crossAxisCount:
                            2, // This defines how many columns you want
                        mainAxisSpacing: 8,
                      ),
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero, // No extra padding for the grid
                      itemCount: 4,
                      shrinkWrap:
                          true, // Ensures grid only takes the space it needs
                      itemBuilder: (BuildContext context, int index) {
                        bool isSelected = value.currentIndexEnqu == index;
                        return GestureDetector(
                          onTap: () => value.updateIndexCustomerEnqu(
                              index), // Handle button press
                          child: ButtonContainerSalesMenEnquiries(
                            IconColor: value.currentIndexEnqu == index
                                ? whiteFFFF // Change color when selected
                                : grey5454,
                            TextColor: value.currentIndexEnqu == index
                                ? whiteFFFF // Change color when selected
                                : grey5454,
                            IconImage: demoImage[index],
                            buttonName: buttonName[index],
                            backgroundColor: value.currentIndexEnqu == index
                                ? blue8ED0 // Change color when selected
                                : whiteFFFF, // Default color
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              Consumer<CustomerdetailscreenProvider>(
                builder: (context, value, child) {
                  return value.currentIndexEnqu == 0
                      ? EditEnquiryResidence_Screen_SalseMen()
                      : value.currentIndexEnqu == 1
                          ? EditEnquiryWatchman_Screen_SalseMen()
                          : value.currentIndexEnqu == 2
                              ? EditEnquiryCorporate_Screen_SalseMen()
                              : EditEnquiryShop_Screen_SalseMen();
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

class ButtonContainerSalesMenEnquiries extends StatelessWidget {
  const ButtonContainerSalesMenEnquiries({
    super.key,
    required this.IconImage,
    required this.buttonName,
    required this.backgroundColor,
    required this.IconColor,
    required this.TextColor,
  });

  final String IconImage;
  final String buttonName;
  final Color backgroundColor;
  final Color IconColor;
  final Color TextColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 43,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.17),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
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
