import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Constants/my_functions.dart';
import 'ServiceStatus_Facility_CustomerDetails.dart';
class Facility_InProgress extends StatelessWidget {
  const Facility_InProgress({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> categoryname = [
      "Picked Up", "Picked Up", "Serviced", "Pending", "Returned", "In Progress", "Completed", "Postponed",
    ];

    // Filter category name to show only "Returned"
    List<String> filteredCategory = categoryname.where((category) => category == "In Progress").toList();

    // Get category container color based on the category name
    Color getCategoryContainerColor(String category) {
      switch (category) {
        case 'Picked Up':
        case 'Pending':
        case 'In Progress':
        case 'Postponed':
          return const Color(0xFFFFF8E1); // Light Yellow
        case 'Serviced':
        case 'Returned':
        case 'Completed':
          return const Color(0xFFE8F5E9); // Light Green
        default:
          return Colors.white;
      }
    }

    // Get category text color based on the category name
    Color getCategoryTextColor(String category) {
      switch (category) {
        case 'Picked Up':
        case 'Pending':
        case 'In Progress':
        case 'Postponed':
          return const Color(0xFFF39500); // Yellow
        case 'Serviced':
        case 'Returned':
        case 'Completed':
          return Colors.green; // Green
        default:
          return Colors.black;
      }
    }

    // Get category icon based on the category name
    String getCategoryIcon(String category) {
      switch (category) {
        case 'Picked Up':
          return "assets/images/pickupVan.png";
        case 'Pending':
          return "assets/icons/pending.png";
        case 'In Progress':
          return "assets/icons/loading.png";
        case 'Postponed':
          return "assets/images/postponedTime.png";
        case 'Serviced':
          return "assets/web/icons/power-service-green.png";
        case 'Returned':
          return "assets/images/truck-return.png";
        case 'Completed':
          return "assets/images/tick.png";
        default:
          return "assets/icons/default.png"; // Default icon
      }
    }

    return Scaffold(backgroundColor: whiteFFFF,
      body: Column(
        children: [
          MasonryGridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 18,
            crossAxisSpacing: 25,
            itemCount: filteredCategory.length,
            itemBuilder: (context, index) {
              String category = filteredCategory[index]; // Corrected here
              return InkWell(
                onTap: () {
                  callNext(
                      ServiceStatusFacilityCustomerDetails(
                        categoryName: category,
                        categoryColor: getCategoryContainerColor(category),
                        categoryIcon: getCategoryIcon(category),
                        categoryNameTextColor: getCategoryTextColor(category),
                      ),
                      context
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: whiteEBEB),
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'RD20012304',
                            fontSize: font16,
                            fontweight: wt500,
                            color: violet3F9D,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                width: 100,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: getCategoryContainerColor(category), // Dynamic color
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        getCategoryIcon(category), // Dynamic icon
                                        height: 16,
                                        color: getCategoryTextColor(category),
                                      ),
                                      const SizedBox(width: 5),
                                      Text_Widget(
                                        text: category, // Dynamic text
                                        fontSize: font12,
                                        fontweight: wt500,
                                        color: getCategoryTextColor(category), // Dynamic text color
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Text_Widget(
                                text: '12-08-2024 12:40 PM',
                                fontSize: font10,
                                fontweight: wt500,
                                color: grey8585,
                              ),
                            ],
                          ),
                        ],
                      ),
                      sizedBoxHT8,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(19),
                              image: const DecorationImage(
                                image: AssetImage('assets/images/water.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: "Overheating",
                                  color: blue8ED0,
                                  fontweight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                                Text_Widget(
                                  text: "Mini Water Dispenser",
                                  color: Colors.black,
                                  fontweight: FontWeight.w500,
                                  fontSize: 10,
                                ),
                                const SizedBox(height: 4),
                                Text_Widget(
                                  text:
                                  "I Received A Water Gallon That Is Leaking, Causing Inconvenience.",
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '12-08-2024   12:40 PM',
                                      style: TextStyle(color: Colors.grey, fontSize: 12),
                                    ),
                                    Text_Widget(
                                      text: "",
                                      fontSize: 15,
                                      fontweight: wt600,
                                      color: blue3F9D,
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT8,
                      if (category == "In Progress") ...[
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                          width: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: blueDBF3,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.calendar_month_outlined,
                                      color: black1111,
                                      size: 20,
                                    ),
                                    Text_Widget(
                                      text: "04-11-2024",
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/pendingTime.png",
                                      scale: 3.5,
                                      color: black1111,
                                    ),
                                    const SizedBox(width: 3),
                                    const Text_Widget(
                                      text: "12:30 PM",
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      sizedBoxHT10,
                      if (category == "Postponed") ...[
                        Container(
                          width: 400,
                          decoration: BoxDecoration(
                            color: whiteF4F5,
                            borderRadius: BorderRadius.circular(42),
                          ),
                          child: const Align(
                            alignment: Alignment.centerLeft,
                            child: Text_Widget(
                              text: 'Awaiting required spare parts or materials.',
                              fontSize: 12,
                              fontweight: FontWeight.w400,
                              color: yellowF395,
                            ),
                          ),
                        ),
                        sizedBoxHT5,
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                          width: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: blueDBF3,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.calendar_month_outlined,
                                      color: black1111,
                                      size: 20,
                                    ),
                                    Text_Widget(
                                      text: "04-11-2024",
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/pendingTime.png",
                                      scale: 3.5,
                                      color: black1111,
                                    ),
                                    const SizedBox(width: 3),
                                    const Text_Widget(
                                      text: "12:30 PM",
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        sizedBoxHT5,
                      ],
                      if (categoryname[index] == "In Progress") ...[

                        // Second container for "Postponed" status
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                          width: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: blueDBF3,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.calendar_month_outlined,
                                      color: black1111,
                                      size: 20,
                                    ),
                                    Text_Widget(
                                      text: "04-11-2024",
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/pendingTime.png",
                                      scale: 3.5,
                                      color: black1111,
                                    ),
                                    const SizedBox(width: 3),
                                    const Text_Widget(
                                      text: "12:30 PM",
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    )
                                  ],
                                ),
                              ),

                            ],
                          ),
                        ),

                      ],
                      sizedBoxHT5,
                      if (categoryname[index] == "Postponed") ...[
                        // First container for "Postponed" status
                        Container(
                          width: 400,
                          // margin: const EdgeInsets.symmetric(horizontal: 13),
                          // padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 6),
                          decoration: BoxDecoration(
                            color: whiteF4F5,
                            borderRadius: BorderRadius.circular(42),
                          ),
                          child: const Align(
                            alignment: Alignment.centerLeft,
                            child: Text_Widget(
                              text: 'Awaiting required spare parts or materials.',
                              fontSize: 12,
                              fontweight: FontWeight.w400,
                              color: yellowF395,
                            ),
                          ),
                        ),
                        sizedBoxHT5,
                        // Second container for "Postponed" status
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                          width: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: blueDBF3,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.calendar_month_outlined,
                                      color: black1111,
                                      size: 20,
                                    ),
                                    Text_Widget(
                                      text: "04-11-2024",
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/pendingTime.png",
                                      scale: 3.5,
                                      color: black1111,
                                    ),
                                    const SizedBox(width: 3),
                                    const Text_Widget(
                                      text: "12:30 PM",
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    )
                                  ],
                                ),
                              ),

                            ],
                          ),
                        ),
                        sizedBoxHT5,
                      ],
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: const Color.fromARGB(125, 244, 244, 245),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                                text: 'Muhammed Faris kk',
                                color: black0000,
                                fontweight: wt400,
                                fontSize: font10),
                            sizedBoxHT3,
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: '055 7483347 ',
                                      fontweight: wt400,
                                      fontSize: font10,
                                      color: grey5A5A,
                                    ),
                                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: 'J14602',
                                          fontweight: wt400,
                                          fontSize: font10,
                                          color: grey5A5A,
                                        ),
                                        sizedBoxWT20,
                                        Row(
                                          children: [
                                            Image.asset("assets/images/location.png",color: black5454,scale: 5,),
                                            sizedBoxWT5,
                                            Text_Widget(
                                              text: 'Ajman',
                                              fontweight: wt400,
                                              fontSize: font13,
                                              color: grey5A5A,
                                            ),
                                          ],
                                        ),
                                        sizedBoxWT20,
                                        Row(
                                          children: [
                                            Image.asset(
                                                "assets/images/Frame 15893.png",
                                                color: black5454,scale: 5
                                            ),
                                            sizedBoxWT5,
                                            Text_Widget(
                                              text: '109',
                                              fontweight: wt400,
                                              fontSize: font13,
                                              color: grey5A5A,
                                            ),
                                          ],
                                        ),
                                        sizedBoxWT20,
                                        Row(
                                          children: [
                                            Image.asset(
                                                "assets/web/icons/1Person.png",
                                                color: black5454,scale: 4
                                            ),
                                            sizedBoxWT5,
                                            Text_Widget(
                                              text: 'Rahman Ali',
                                              fontweight: wt400,
                                              fontSize: font13,
                                              color: grey5A5A,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
//
// class FacilityInProgress extends StatelessWidget {
//   final List<String> facilityNameList = [
//     "Facility 1",
//     "Facility 2",
//     "Facility 3",
//     "Facility 4",
//   ];
//
//   final List<String> categoryName = [
//     "In Progress",
//     "Postponed",
//     "In Progress",
//     "In Progress",
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     List<int> filteredCategory = List.generate(categoryName.length, (index) => index)
//         .where((index) => categoryName[index] == "In Progress")
//         .toList();
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Facilities In Progress"),
//         backgroundColor: Colors.blue,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: MasonryGridView.count(
//           crossAxisCount: 2,
//           mainAxisSpacing: 16,
//           crossAxisSpacing: 16,
//           itemCount: filteredCategory.length,
//           itemBuilder: (context, index) {
//             final facilityIndex = filteredCategory[index];
//             return GestureDetector(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => ServiceStatusFacilityCustomerDetails(
//                       facilityName: facilityNameList[facilityIndex],
//                       category: categoryName[facilityIndex],
//                     ),
//                   ),
//                 );
//               },
//               child: FacilityCard(
//                 facilityName: facilityNameList[facilityIndex],
//                 category: categoryName[facilityIndex],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
//
// class FacilityCard extends StatelessWidget {
//   final String facilityName;
//   final String category;
//
//   const FacilityCard({
//     required this.facilityName,
//     required this.category,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(8),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.2),
//             blurRadius: 4,
//             spreadRadius: 2,
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Text(
//               facilityName,
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           categoryContainer(category),
//         ],
//       ),
//     );
//   }
//
//   Widget categoryContainer(String category) {
//     final Color containerColor = category == "In Progress"
//         ? Colors.green.withOpacity(0.2)
//         : Colors.red.withOpacity(0.2);
//     final Color textColor = category == "In Progress" ? Colors.green : Colors.red;
//
//     return Container(
//       margin: const EdgeInsets.all(8.0),
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//       decoration: BoxDecoration(
//         color: containerColor,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             category == "In Progress" ? Icons.check_circle : Icons.error,
//             color: textColor,
//             size: 16,
//           ),
//           const SizedBox(width: 8),
//           Text(
//             category,
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w500,
//               color: textColor,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class ServiceStatusFacilityCustomerDetails extends StatelessWidget {
//   final String facilityName;
//   final String category;
//
//   const ServiceStatusFacilityCustomerDetails({
//     required this.facilityName,
//     required this.category,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(facilityName),
//         backgroundColor: Colors.blue,
//       ),
//       body: Center(
//         child: Text(
//           'Facility: $facilityName\nCategory: $category',
//           textAlign: TextAlign.center,
//           style: const TextStyle(fontSize: 18),
//         ),
//       ),
//     );
//   }
// }
