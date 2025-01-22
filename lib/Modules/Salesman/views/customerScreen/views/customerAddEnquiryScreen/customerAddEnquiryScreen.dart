

///new code
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/addCorparateEnquiryDetailScreen.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/addCustomerDetailScreen.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/addShopEnquiryDetailScreen.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/addWhatchmanEnquiryDetailScreen.dart';

import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';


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
                child: Consumer<MainProvider>(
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
                  },
                ),
              ),
              Consumer<MainProvider>(
                builder: (context, value, child) {
                  return value.currentIndex == 0
                      ? Addcustomerdetailscreen()
                      : value.currentIndex == 1
                      ?  Addwhatchmanenquirydetailscreen()
                      : value.currentIndex == 2
                      ? const Addcorparateenquirydetailscreen()
                      : const Addshopenquirydetailscreen();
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

///old code
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontSize.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/addCorparateEnquiryDetailScreen.dart';
// import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/addCustomerDetailScreen.dart';
// import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/addShopEnquiryDetailScreen.dart';
// import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/addWhatchmanEnquiryDetailScreen.dart';
//
// import '../../../../../../Widgets/textWidget/texts_Widget.dart';
// class CustomerAddEnquiryScreen extends StatefulWidget {
//   CustomerAddEnquiryScreen({super.key});
//
//   @override
//   _CustomerAddEnquiryScreenState createState() =>
//       _CustomerAddEnquiryScreenState();
// }
//
// class _CustomerAddEnquiryScreenState extends State<CustomerAddEnquiryScreen> {
//   List<String> buttonName = [
//     " Residence Customer",
//     " Watchman",
//     " Corporate Customer",
//     " Shop",
//   ];
//
//   final List<String> demoImage = [
//     'assets/icons/person.png',
//     'assets/icons/watchman.png',
//     'assets/icons/corporate.png',
//     'assets/icons/shop.png',
//   ];
//
//   int _selectedIndex = 0; // Track the selected index
//
//   void _onButtonPressed(int index) {
//     setState(() {
//       _selectedIndex = index; // Update the selected index
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: whiteF7F7,
//       appBar: AppBar(
//         scrolledUnderElevation: 0,
//         leading: IconButton(
//             onPressed: () {
//               Navigator.pop(context);
//             },
//             icon: Icon(Icons.keyboard_arrow_left)),
//         centerTitle: true,
//         backgroundColor: whiteFFFF,
//         title: Text_Widget(
//           text: "Add Enquiry",
//           fontSize: 15,
//           fontweight: FontWeight.w500,
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(15.0),
//         child: ListView(
//           children: [
//             Row(
//               children: [
//                 const SizedBox(
//                   width: 10,
//                 ),
//                 Text_Widget(
//                   text: 'Select Customer Category',
//                   fontSize: font12,
//                   color: grey9B9B,
//                 ),
//               ],
//             ),
//             sizedBoxHT10,
//             SizedBox(
//               height: 90,
//               child: GridView.builder(
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   mainAxisSpacing: 15,
//                   crossAxisSpacing: 15,
//                   mainAxisExtent: 36,
//                 ),
//                 itemCount: buttonName.length,
//                 itemBuilder: (context, index) {
//                   return GestureDetector(
//                     onTap: () => _onButtonPressed(index), // Handle button press
//                     child: ButtonContainer(
//                       IconColor: _selectedIndex == index
//                           ? whiteFFFF // Change color when selected
//                           : grey5454,
//                       TextColor: _selectedIndex == index
//                           ? whiteFFFF // Change color when selected
//                           : grey5454,
//                       IconImage: demoImage[index],
//                       buttonName: buttonName[index],
//                       backgroundColor: _selectedIndex == index
//                           ? blue8ED0 // Change color when selected
//                           : whiteFFFF, // Default color
//                     ),
//                   );
//                 },
//               ),
//             ),
//             getContentForSelectedCategory(_selectedIndex),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget getContentForSelectedCategory(int index) {
//     switch (index) {
//       case 0:
//         return Addcustomerdetailscreen();
//       case 1:
//         return Addwhatchmanenquirydetailscreen();
//       case 2:
//         return Addcorparateenquirydetailscreen();
//       case 3:
//         return Addshopenquirydetailscreen();
//       default:
//         return Addcustomerdetailscreen();
//     }
//   }
// }
//
// class ButtonContainer extends StatelessWidget {
//   const ButtonContainer({
//     super.key,
//     required this.IconImage,
//     required this.buttonName,
//     required this.backgroundColor,
//     required this.IconColor,
//     required this.TextColor, // Add background color parameter
//   });
//
//   final String IconImage;
//   final String buttonName;
//   final Color backgroundColor; // Background color variable
//   final Color IconColor; // Background color variable
//   final Color TextColor; // Background color variable
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 34,
//       decoration: BoxDecoration(
//         color: backgroundColor, // Use the passed background color
//         borderRadius: BorderRadius.circular(15),
//       ),
//       child: Center(
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Image.asset(
//               IconImage,
//               scale: 2,
//               color: IconColor,
//             ),
//             sizedBoxWT5,
//             Text_Widget(
//               color: TextColor,
//               text: buttonName,
//               fontSize: 13,
//               fontweight: FontWeight.w400,
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
