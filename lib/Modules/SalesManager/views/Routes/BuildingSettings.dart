import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../controllers/salesManager/salesManagerMainProvider.dart';




// class BuildingSettings extends StatelessWidget {
//   BuildingSettings({super.key});
//
//   final List<String> buildingNames = [
//     "SHADIYA STC BUILDING",
//     "ALMAS TOWER",
//     "CENTRAL PLAZA",
//     "GREEN HEIGHTS",
//     "BURJ VISTA",
//     "MARINA TOWER",
//     "SUNSET RESIDENCE",
//     "OASIS HEIGHTS",
//     "PEARL RESIDENCY",
//     "SKYLINE VIEW",
//   ];
//
//   final List<String> bottleCounts = [
//     "100",
//     "150",
//     "120",
//     "80",
//     "170",
//     "250",
//     "130",
//     "160",
//     "110",
//     "200",
//   ];
//
//   // Combined building data into a single list
//   final List<Map<String, dynamic>> allBuildings = [
//     {"number": 109, "section": "A", "toSection": "B"},
//     {"number": 110, "section": "A", "toSection": "B"},
//     {"number": 111, "section": "A", "toSection": "B"},
//     {"number": 114, "section": "A", "toSection": "B"},
//     {"number": 118, "section": "A", "toSection": "B"},
//     {"number": 112, "section": "B", "toSection": "A"},
//     {"number": 113, "section": "B", "toSection": "A"},
//     {"number": 115, "section": "B", "toSection": "A"},
//     {"number": 116, "section": "B", "toSection": "A"},
//     {"number": 117, "section": "B", "toSection": "A"},
//   ];
//
//   void _showConfirmationDialog(BuildContext context, int buildingNumber, String fromSection, String toSection) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text('Confirm Transfer'),
//         content: Text('Do you want to move this building $buildingNumber from section $fromSection to section $toSection?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () {
//               // Get the provider
//               final provider = Provider.of<SalesManagerMainProvider>(context, listen: false);
//
//               // Set the new section
//               provider.setSection(buildingNumber, toSection);
//
//               Navigator.pop(context);
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text('Building moved to section $toSection')),
//               );
//             },
//             child: Text('Confirm'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => SalesManagerMainProvider(),
//       child: Scaffold(
//         backgroundColor: whiteF4F4,
//         appBar: const Appbar_Widget(
//           title: 'Build Settings',
//           fontSize: 16,
//           fontWeight: FontWeight.w600,
//         ),
//         body: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
//             child: Column(
//               children: [
//                 sizedBoxHT10,
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       children: [
//                         Container(
//                           color: blue56CF,
//                           padding: EdgeInsets.symmetric(horizontal: 30, vertical: 1.5),
//                         ),
//                         sizedBoxWT3,
//                         CircleAvatar(
//                           backgroundColor: blue56CF,
//                           radius: 2,
//                         ),
//                         sizedBoxWT3,
//                         Text_Widget(
//                           text: "Salesman - A",
//                           fontSize: font12,
//                           fontweight: wt600,
//                           color: blue56CF,
//                         )
//                       ],
//                     ),
//                     Row(
//                       children: [
//                         Text_Widget(
//                           text: "Salesman - B",
//                           fontSize: font12,
//                           fontweight: wt600,
//                           color: orange770A,
//                         ),
//                         sizedBoxWT3,
//                         CircleAvatar(
//                           backgroundColor: orange770A,
//                           radius: 2,
//                         ),
//                         sizedBoxWT3,
//                         Container(
//                           color: orange770A,
//                           padding: EdgeInsets.symmetric(horizontal: 38, vertical: 1.5),
//                         ),
//                       ],
//                     )
//                   ],
//                 ),
//                 sizedBoxHT10,
//
//                 // Single ListView.builder for all buildings
//                 ListView.builder(
//                   shrinkWrap: true,
//                   physics: NeverScrollableScrollPhysics(),
//                   itemCount: allBuildings.length,
//                   itemBuilder: (context, index) {
//                     final building = allBuildings[index];
//                     return Center(
//                       child: _buildSwipeableCard(
//                         context,
//                         number: building["number"],
//                         fromSection: building["section"],
//                         toSection: building["toSection"],
//                       ),
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSwipeableCard(
//       BuildContext context, {
//         required int number,
//         required String fromSection,
//         required String toSection,
//       }) {
//     return Consumer<SalesManagerMainProvider>(
//       builder: (context, sectionProvider, child) {
//         final currentSection = sectionProvider.getSection(number);
//
//         // Determine card color based on current section
//         Color cardColor = Colors.black; // Default black
//         if (currentSection == "A") {
//           cardColor = blue56CF; // Blue for section A
//         } else if (currentSection == "B") {
//           cardColor = orange770A; // Orange for section B
//         }
//
//         return Dismissible(
//           key: Key("building_$number"),
//           direction: DismissDirection.horizontal, // Allow both directions
//           confirmDismiss: (direction) async {
//             String targetSection;
//
//             // Determine which section based on swipe direction
//             if (direction == DismissDirection.startToEnd) {
//               targetSection = "A"; // Right swipe -> Section A (Blue)
//             } else {
//               targetSection = "B"; // Left swipe -> Section B (Orange)
//             }
//
//             _showConfirmationDialog(context, number, fromSection, targetSection);
//             return false; // Don't dismiss, wait for confirmation
//           },
//           background: Container( // Right swipe background (Section A - Blue)
//             alignment: Alignment.centerLeft,
//             color: Colors.grey.withOpacity(0.3),
//             child: Padding(
//               padding: const EdgeInsets.only(left: 20),
//               child: Icon(Icons.arrow_forward, color: blue56CF),
//             ),
//           ),
//           secondaryBackground: Container( // Left swipe background (Section B - Orange)
//             alignment: Alignment.centerRight,
//             color: Colors.grey.withOpacity(0.3),
//             child: Padding(
//               padding: const EdgeInsets.only(right: 20),
//               child: Icon(Icons.arrow_back, color: orange770A),
//             ),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(vertical: 4.0),
//             child: BuildSettingsCard(
//               number: number,
//               buildingName: getBuildingName(number),
//               bottleCount: getBottleCount(number),
//               cardColor: cardColor,
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   String getBuildingName(int number) {
//     // Map building number to a building name from your list
//     int index = (number % buildingNames.length);
//     return buildingNames[index];
//   }
//
//   String getBottleCount(int number) {
//     // Map building number to a bottle count from your list
//     int index = (number % bottleCounts.length);
//     return bottleCounts[index];
//   }
// }
//
// class BuildSettingsCard extends StatelessWidget {
//   final int number;
//   final String buildingName;
//   final String bottleCount;
//   final Color cardColor;
//   final double? cardWidth;
//
//   const BuildSettingsCard({
//     super.key,
//     required this.number,
//     required this.buildingName,
//     required this.bottleCount,
//     required this.cardColor,
//     this.cardWidth,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final width = cardWidth ?? MediaQuery.of(context).size.width / 1.2;
//
//     return Container(
//       width: width,
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(18),
//         color: whiteFFFF,
//         image: const DecorationImage(
//           image: AssetImage("assets/deliverInfoCardBgImage.png"),
//           scale: 3,
//           fit: BoxFit.fill,
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text_Widget(
//                 text: "$number ${number > 113 ? 'A' : 'B'}",
//                 fontSize: font17,
//                 fontweight: wt700,
//                 color: cardColor,
//               ),
//               Text_Widget(
//                 text: buildingName,
//                 fontSize: font17,
//                 fontweight: wt700,
//                 color: cardColor,
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Image.asset(
//                 "assets/icons/water_bottle.png",
//                 scale: 2.5,
//                 color: cardColor,
//               ),
//               sizedBoxWT8,
//               Text_Widget(
//                 text: bottleCount,
//                 fontSize: font16,
//                 fontweight: wt600,
//                 color: cardColor,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }




class BuildingSettings extends StatelessWidget {
  BuildingSettings({super.key});

  final List<String> buildingNames = [
    "SHADIYA STC BUILDING",
    "ALMAS TOWER",
    "CENTRAL PLAZA",
    "GREEN HEIGHTS",
    "BURJ VISTA",
    "MARINA TOWER",
    "SUNSET RESIDENCE",
    "OASIS HEIGHTS",
    "PEARL RESIDENCY",
    "SKYLINE VIEW",
  ];

  final List<String> bottleCounts = [
    "100",
    "150",
    "120",
    "80",
    "170",
    "250",
    "130",
    "160",
    "110",
    "200",
  ];

  // Combined building data into a single list
  final List<Map<String, dynamic>> allBuildings = [
    {"number": 109, "section": "A", "toSection": "B"},
    {"number": 110, "section": "A", "toSection": "B"},
    {"number": 111, "section": "A", "toSection": "B"},
    {"number": 114, "section": "A", "toSection": "B"},
    {"number": 118, "section": "A", "toSection": "B"},
    {"number": 112, "section": "B", "toSection": "A"},
    {"number": 113, "section": "B", "toSection": "A"},
    {"number": 115, "section": "B", "toSection": "A"},
    {"number": 116, "section": "B", "toSection": "A"},
    {"number": 117, "section": "B", "toSection": "A"},
  ];

  void _showConfirmationDialog(BuildContext context, int buildingNumber, String fromSection, String toSection) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Confirm Transfer'),
        content: Text('Do you want to move this building $buildingNumber from section $fromSection to section $toSection?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // Get the provider
              final provider = Provider.of<SalesManagerMainProvider>(context, listen: false);

              // Set the new section
              provider.setSection(buildingNumber, toSection);

              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Building moved to section $toSection')),
              );
            },
            child: Text('Confirm'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SalesManagerMainProvider(),
      child: Scaffold(
        backgroundColor: whiteF4F4,
        appBar: const Appbar_Widget(
          title: 'Build Settings',
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
            child: Column(
              children: [
                sizedBoxHT10,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          color: blue56CF,
                          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 1.5),
                        ),
                        sizedBoxWT3,
                        CircleAvatar(
                          backgroundColor: blue56CF,
                          radius: 2,
                        ),
                        sizedBoxWT3,
                        Text_Widget(
                          text: "Salesman - A",
                          fontSize: font12,
                          fontweight: wt600,
                          color: blue56CF,
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Text_Widget(
                          text: "Salesman - B",
                          fontSize: font12,
                          fontweight: wt600,
                          color: orange770A,
                        ),
                        sizedBoxWT3,
                        CircleAvatar(
                          backgroundColor: orange770A,
                          radius: 2,
                        ),
                        sizedBoxWT3,
                        Container(
                          color: orange770A,
                          padding: EdgeInsets.symmetric(horizontal: 38, vertical: 1.5),
                        ),
                      ],
                    )
                  ],
                ),
                sizedBoxHT10,

                // Single ListView.builder for all buildings
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: allBuildings.length,
                  itemBuilder: (context, index) {
                    final building = allBuildings[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: _buildPositionedCard(
                        context,
                        number: building["number"],
                        fromSection: building["section"],
                        toSection: building["toSection"],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPositionedCard(
      BuildContext context, {
        required int number,
        required String fromSection,
        required String toSection,
      }) {
    return Consumer<SalesManagerMainProvider>(
      builder: (context, sectionProvider, child) {
        final currentSection = sectionProvider.getSection(number);

        // Determine card color based on current section
        Color cardColor = Colors.black; // Default black

        // Determine alignment based on current section
        AlignmentGeometry alignment = Alignment.center; // Default center

        if (currentSection == "A") {
          cardColor = blue56CF; // Blue for section A
          alignment = Alignment.centerLeft; // Left alignment for section A
        } else if (currentSection == "B") {
          cardColor = orange770A; // Orange for section B
          alignment = Alignment.centerRight; // Right alignment for section B
        }

        return Align(
          alignment: alignment, // This positions the card based on its section
          child: Dismissible(
            key: Key("building_$number"),
            direction: DismissDirection.horizontal, // Allow both directions
            confirmDismiss: (direction) async {
              String targetSection;

              // Determine which section based on swipe direction
              if (direction == DismissDirection.startToEnd) {
                targetSection = "A"; // Right swipe -> Section A (Blue)
              } else {
                targetSection = "B"; // Left swipe -> Section B (Orange)
              }

              // Only show dialog if changing to a different section
              if (targetSection != currentSection) {
                // Use the original section from building data if no section has been assigned yet
                String fromSectionDisplay = currentSection.isEmpty ? fromSection : currentSection;
                _showConfirmationDialog(context, number, fromSectionDisplay, targetSection);
              }
              return false; // Don't dismiss, wait for confirmation
            },
            background: Container( // Right swipe background (Section A - Blue)
              alignment: Alignment.centerLeft,
              color: Colors.grey.withOpacity(0.3),
              child: Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Icon(Icons.arrow_forward, color: blue56CF),
              ),
            ),
            secondaryBackground: Container( // Left swipe background (Section B - Orange)
              alignment: Alignment.centerRight,
              color: Colors.grey.withOpacity(0.3),
              child: Padding(
                padding: const EdgeInsets.only(right: 20),
                child: Icon(Icons.arrow_back, color: orange770A),
              ),
            ),
            child: BuildSettingsCard(
              number: number,
              buildingName: getBuildingName(number),
              bottleCount: getBottleCount(number),
              cardColor: cardColor,
            ),
          ),
        );
      },
    );
  }

  String getBuildingName(int number) {
    // Map building number to a building name from your list
    int index = (number % buildingNames.length);
    return buildingNames[index];
  }

  String getBottleCount(int number) {
    // Map building number to a bottle count from your list
    int index = (number % bottleCounts.length);
    return bottleCounts[index];
  }
}

class BuildSettingsCard extends StatelessWidget {
  final int number;
  final String buildingName;
  final String bottleCount;
  final Color cardColor;
  final double? cardWidth;

  const BuildSettingsCard({
    super.key,
    required this.number,
    required this.buildingName,
    required this.bottleCount,
    required this.cardColor,
    this.cardWidth,
  });

  @override
  Widget build(BuildContext context) {
    final width = cardWidth ?? MediaQuery.of(context).size.width / 1.2;

    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: whiteFFFF,
        image: const DecorationImage(
          image: AssetImage("assets/deliverInfoCardBgImage.png"),
          scale: 3,
          fit: BoxFit.fill,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: "$number",
                fontSize: font17,
                fontweight: wt700,
                color: cardColor,
              ),
              Text_Widget(
                text: buildingName,
                fontSize: font17,
                fontweight: wt700,
                color: cardColor,
              ),
            ],
          ),
          Row(
            children: [
              Image.asset(
                "assets/icons/water_bottle.png",
                scale: 2.5,
                color: cardColor,
              ),
              sizedBoxWT8,
              Text_Widget(
                text: bottleCount,
                fontSize: font16,
                fontweight: wt600,
                color: cardColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}