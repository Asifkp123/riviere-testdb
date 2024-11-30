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
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class EnquiryButtonTabScreen extends StatelessWidget {
  EnquiryButtonTabScreen({super.key});
  final ValueNotifier<int> currentIndexNotifier = ValueNotifier<int>(0);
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
                    return ValueListenableBuilder<int>(
                      valueListenable: currentIndexNotifier,
                      builder: (context, currentIndex, child) {
                        return Column(
                          children: [
                            // First Row
                            Row(
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                    flex: 5,
                                    child:
                                        _buildIconTextButton(0, currentIndex)),
                                sizedBoxWT10,
                                Expanded(
                                    flex: 4,
                                    child:
                                        _buildIconTextButton(1, currentIndex)),
                              ],
                            ),
                            SizedBox(height: 8), // Add spacing between rows
                            // Second Row
                            Row(
                              //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                    flex: 5,
                                    child:
                                        _buildIconTextButton(2, currentIndex)),
                                sizedBoxWT10,
                                Expanded(
                                    flex: 4,
                                    child:
                                        _buildIconTextButton(3, currentIndex)),
                              ],
                            ),
                          ],
                        );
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

  Widget _buildIconTextButton(int index, int currentIndex) {
    bool isSelected = currentIndex == index;
    return IconTextButton_Widget(
      isSelected: isSelected,
      image: demoImage[index],
      iconColor: isSelected ? Colors.white : Colors.grey,
      labelColor: isSelected ? Colors.white : Colors.grey,
      backgroundColor: isSelected ? Colors.blue : Colors.white,
      label: buttonName[index],
      onPressed: () {
        currentIndexNotifier.value = index; // Update the current index
      },
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

// class EnquiryButtonTabScreen extends StatelessWidget {
//  @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Grid with Different Width Containers")),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: StaggeredGrid.count(
//           crossAxisCount: 4, // Number of columns in the grid
//           mainAxisSpacing: 8, // Vertical spacing
//           crossAxisSpacing: 8, // Horizontal spacing
//           children: [
//             // Containers with varying width spans
//             StaggeredGridTile.count(
//               crossAxisCellCount: 2, // Width spans 2 columns
//               mainAxisCellCount: 1, // Height spans 1 row
//               child: Container(
//                 color: Colors.red,
//                 child: Center(
//                   child: Text("2x1", style: TextStyle(color: Colors.white)),
//                 ),
//               ),
//             ),
//             StaggeredGridTile.count(
//               crossAxisCellCount: 1, // Width spans 1 column
//               mainAxisCellCount: 1, // Height spans 1 row
//               child: Container(
//                 color: Colors.blue,
//                 child: Center(
//                   child: Text("1x1", style: TextStyle(color: Colors.white)),
//                 ),
//               ),
//             ),
//             StaggeredGridTile.count(
//               crossAxisCellCount: 3, // Width spans 3 columns
//               mainAxisCellCount: 1, // Height spans 1 row
//               child: Container(
//                 color: Colors.green,
//                 child: Center(
//                   child: Text("3x1", style: TextStyle(color: Colors.white)),
//                 ),
//               ),
//             ),
//             StaggeredGridTile.count(
//               crossAxisCellCount: 2, // Width spans 2 columns
//               mainAxisCellCount: 2, // Height spans 2 rows
//               child: Container(
//                 color: Colors.orange,
//                 child: Center(
//                   child: Text("2x2", style: TextStyle(color: Colors.white)),
//                 ),
//               ),
//             ),
//             StaggeredGridTile.count(
//               crossAxisCellCount: 1, // Width spans 1 column
//               mainAxisCellCount: 2, // Height spans 2 rows
//               child: Container(
//                 color: Colors.purple,
//                 child: Center(
//                   child: Text("1x2", style: TextStyle(color: Colors.white)),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }