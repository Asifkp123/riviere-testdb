///
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class ServiceStatus extends StatelessWidget {
  const ServiceStatus({super.key});

  @override
  Widget build(BuildContext context) {


    List<String> categoryname=["Picked Up","Serviced", "Pending","Returned","In Progress", "Completed","Postponed","Completed","Completed"];

    Color getCategoryContainerColor(String category) {
      switch (category) {
        case 'Picked Up':
        case 'Pending':
        case 'In Progress':
        case 'Postponed':
          // return const Color(0xffff0000 ); // Light Yellow
          return const Color(0xFFFFF8E1); // Light Yellow
        case 'Serviced':
        case 'Returned':
        case 'Completed':
          return const Color(0xFFE8F5E9); // Light Green
        default:
          return Colors.white; // Default color
      }
    }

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
          return Colors.black; // Default color
      }
    }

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
          return "assets/icons/power-service-report.png";
        case 'Returned':
          return "assets/images/truck-return.png";
        case 'Completed':
          return "assets/images/tick.png";
        default:
          return "assets/icons/default.png"; // Default icon
      }
    }

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [

            Row(
              children: [
                Expanded(
                  child: Container(
                  height: 45,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                      color: blue8ED0 ,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: whiteEBEB),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset: const Offset(0, 4), // Changes position of shadow
                        ),
                      ]
                  ),
                  child:
                      Center(
                        child: Text(
                          "All",
                          style: TextStyle(
                            color: Colors.white,

                          ),

                                          ),
                      ),
                            ),
                ),
                Expanded(
                  child: Container(
                  height: 45,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                      color: whiteFFFF ,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: whiteEBEB),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset: const Offset(0, 4), // Changes position of shadow
                        ),
                      ]
                  ),
                  child:
                      Center(
                        child: Text_Widget(text: "Picked Up",fontSize: 14,fontweight: FontWeight.w600, ),
                      ),
                            ),
                ),
                Expanded(
                  child: Container(
                    height: 45,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                        color: whiteFFFF ,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: whiteEBEB),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(0, 4), // Changes position of shadow
                          ),
                        ]
                    ),
                    child:
                    Center(
                      child: Text_Widget(text: "Pending",fontSize: 14,fontweight: FontWeight.w600, ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 45,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                        color: whiteFFFF ,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: whiteEBEB),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(0, 4), // Changes position of shadow
                          ),
                        ]
                    ),
                    child:
                    Center(
                      child: Text_Widget(text: "In Progress",fontSize: 14,fontweight: FontWeight.w600, ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 45,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                        color: whiteFFFF ,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: whiteEBEB),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(0, 4), // Changes position of shadow
                          ),
                        ]
                    ),
                    child:
                    Center(
                      child: Text_Widget(text: "Postponed",fontSize: 14,fontweight: FontWeight.w600, ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 45,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                        color: whiteFFFF ,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: whiteEBEB),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(0, 4), // Changes position of shadow
                          ),
                        ]
                    ),
                    child:
                    Center(
                      child: Text_Widget(text: "Serviced",fontSize: 14,fontweight: FontWeight.w600, ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 45,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                        color: whiteFFFF ,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: whiteEBEB),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(0, 4), // Changes position of shadow
                          ),
                        ]
                    ),
                    child:
                    Center(
                      child: Text_Widget(text: "Return",fontSize: 14,fontweight: FontWeight.w600, ),
                    ),
                  ),
                ),

              ],
            ),

              sizedBoxHT10,
              MasonryGridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 18,
                crossAxisSpacing: 25,
                itemCount: 6,
                itemBuilder: (context, index) {
                  return Container(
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
                                    color: getCategoryContainerColor(categoryname[index]), // Dynamic color
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Center(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          getCategoryIcon(categoryname[index]), // Dynamic icon
                                          height: 16,
                                          color: getCategoryTextColor(categoryname[index]),
                                        ),
                                        const SizedBox(width: 5),
                                        Text_Widget(
                                          text: categoryname[index], // Dynamic text
                                          fontSize: font12,
                                          fontweight: wt500,
                                          color: getCategoryTextColor(categoryname[index]), // Dynamic text color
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
                                        style: TextStyle(
                                            color: Colors.grey, fontSize: 12),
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
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromARGB(125, 244, 244, 245),
                          ),
                          padding:
                          const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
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
                                                  "assets/icons/1Person.png",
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
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

