import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/menuScreen/customerAddEnquiryScreenForSalesManager/addCorparateEnquiryDetailScreen.dart';
import 'package:riviere/Modules/SalesManager/views/menuScreen/customerAddEnquiryScreenForSalesManager/addCustomerDetailScreen.dart';
import 'package:riviere/Modules/SalesManager/views/menuScreen/customerAddEnquiryScreenForSalesManager/addShopEnquiryDetailScreen.dart';
import 'package:riviere/Modules/SalesManager/views/menuScreen/customerAddEnquiryScreenForSalesManager/addWhatchmanEnquiryDetailScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CustomerAddEnquiryScreenForSalesManager extends StatefulWidget {
  CustomerAddEnquiryScreenForSalesManager({super.key});

  @override
  _CustomerAddEnquiryScreenForSalesManagerState createState() =>
      _CustomerAddEnquiryScreenForSalesManagerState();
}

class _CustomerAddEnquiryScreenForSalesManagerState
    extends State<CustomerAddEnquiryScreenForSalesManager> {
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

  int _selectedIndex = 0; // Track the selected index

  void _onButtonPressed(int index) {
    setState(() {
      _selectedIndex = index; // Update the selected index
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.keyboard_arrow_left)),
        centerTitle: true,
        backgroundColor: whiteFFFF,
        title: Text_Widget(
          text: "Add Customer",
          fontSize: 15,
          fontweight: FontWeight.w500,
        ),
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 15.0, right: 15, left: 15),
            child: Column(
              children: [
                Row(
                  children: [
                    const SizedBox(
                      width: 10,
                    ),
                    Text_Widget(
                      text: 'Select Customer Category',
                      fontSize: font12,
                      color: grey9B9B,
                    ),
                  ],
                ),

                sizedBoxHT10,
                SizedBox(
                  height: 90,
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 15,
                      crossAxisSpacing: 15,
                      mainAxisExtent: 36,
                    ),
                    itemCount: buttonName.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () =>
                            _onButtonPressed(index), // Handle button press
                        child: ButtonContainer(
                          IconColor: _selectedIndex == index
                              ? whiteFFFF // Change color when selected
                              : grey5454,
                          TextColor: _selectedIndex == index
                              ? whiteFFFF // Change color when selected
                              : grey5454,
                          IconImage: demoImage[index],
                          buttonName: buttonName[index],
                          backgroundColor: _selectedIndex == index
                              ? blue8ED0 // Change color when selected
                              : whiteFFFF, // Default color
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          getContentForSelectedCategory(_selectedIndex),
        ],
      ),
    );
  }

  Widget getContentForSelectedCategory(int index) {
    switch (index) {
      case 0:
        return Addcustomerdetailscreen();
      case 1:
        return Addwhatchmanenquirydetailscreen();
      case 2:
        return Addcorparateenquirydetailscreen();
      case 3:
        return Addshopenquirydetailscreen();
      default:
        return Addcustomerdetailscreen();
    }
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
