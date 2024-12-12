import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Service%20Technician/controllers/serviceTech_Provider.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceTechnician_TabBar_Screen.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/views/Customers/widgets/CustomCustomersTabBar.dart';

class ServiceTechTabBodyScreen extends StatelessWidget {
  const ServiceTechTabBodyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return
      Scaffold(
            body:
            SingleChildScrollView(
              child: Consumer<ServiceTechProvider>(
                  builder: (context,value,_) {
                    String selectedCategory = value.selectedCategoryForServiceTech;
                    return Column(
                      children: [
                         SizedBox(height: 10,),
                        ServiceTechTabBar2(
                          categories: ["Facility","Sale"],
                          selectedCategory: selectedCategory,
                          onCategorySelected: (category) {
                            value.setCategoryForServiceTechCategory(category);
                          },

                        ),
              
                        SizedBox(height: 16,),
                        _getContentForSelectedCategoryForServiceTech(selectedCategory,context),
              
                      ],
                    );
                  }
              ),
            ),

        // IssueListScreen()
            );
  }
}

Widget _getContentForSelectedCategoryForServiceTech(String category,BuildContext context) {
  switch (category) {
    case "Facility":
      return IssueListScreen();
    case "Sale":
      return IssueListScreenPickedUp();
    default:
      return const Center(child: Text("No Data Available"));
  }
}

class IssueListScreen extends StatelessWidget {
  final List<Map<String, dynamic>> issues = [
    {'status': 'Picked Up', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/pickupVan.png"},
    {'status': 'Pending', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/avg_pace.png"},
    {'status': 'In Progress', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/loading.png"},
    {'status': 'Postponed', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/postponedTime.png"},
    {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
    {'status': 'Returned', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/truck-return.png"},
    {'status': 'Completed', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/tick.png"},

  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        scrollDirection: Axis.vertical,
        physics: ScrollPhysics(),
        shrinkWrap: true,
        itemCount: issues.length,
        itemBuilder: (context, index) {
          final issue = issues[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4,vertical: 8),
            child: IssueCard(
              status: issue['status'],
              title: issue['title'],
              subtitle: issue['subtitle'],
              image: issue['image'],
            ),
          );
        },
      );

  }
}

class IssueCard extends StatelessWidget {
  final String status;
  final String title;
  final String subtitle;
  final String image;

  const IssueCard({
    required this.status,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    var height= MediaQuery.of(context).size.height;
    var width= MediaQuery.of(context).size.width;
    return status=="Completed"?Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                spreadRadius: 2,
                blurRadius: 5,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: 'RD20012304',
                      fontSize: font16,
                      color: blue2C3F,
                      fontweight: wt600,
                    ),
                    Column(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 13, vertical: 6),
                          decoration: BoxDecoration(
                            color: greenFCE6,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: status,
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: greenA140,
                              ),
                              sizedBoxWT3,
                              Image.asset(
                                image,
                                scale: 3.5,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 4,),
                        Text(
                          '12-08-2024   12:40 PM',
                          style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(19),
                        image: DecorationImage(
                          image: AssetImage('assets/images/water.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: title,
                            color: blue8ED0,
                            fontweight: FontWeight.w600,
                            fontSize: 16,
                          ),
                          Text_Widget(
                            text: subtitle,
                            color: Colors.black,
                            fontweight: FontWeight.w500,
                            fontSize: 10,
                          ),
                          const SizedBox(height: 4),
                          Text_Widget(
                            text:
                            "I Received A Water Dispenser That Is Leaking, Causing Inconvenience.",
                            fontSize: 12,
                            fontweight: wt400,
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '12-08-2024   12:40 PM',
                                style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 36,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(42),
                    color: const Color.fromARGB(125, 244, 244, 245),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                  text: 'Muhammed Faris kk',
                                  color: black0000,
                                  fontweight: wt400,
                                  fontSize: font10),
                              sizedBoxHT3,
                              Text_Widget(
                                text: '055 7483347 ',
                                fontweight: wt400,
                                fontSize: font10,
                                color: grey5A5A,
                              ),
                            ],
                          ),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                InkWell(
                                  onTap: () {
                                    print('WhatsApp Button clicked');
                                  },
                                  child: Image.asset(
                                    'assets/whatsAppButton.png',
                                    scale: 3,
                                  ),
                                ),
                                sizedBoxWT10,
                                InkWell(
                                  onTap: () {
                                    print('Call Button clicked');
                                  },
                                  child: Image.asset(
                                    'assets/callButton.png',
                                    scale: 3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: width / 5,
                            child: Text_Widget(
                              text: 'J14602',
                              fontweight: wt400,
                              fontSize: font10,
                              color: grey5A5A,
                            ),
                          ),
                          SizedBox(
                            width: width / 2,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/location.png",
                                      scale: 4.5,
                                      color: grey5454,
                                    ),
                                    SizedBox(width: 2),
                                    Text_Widget(
                                      text: 'Ajman',
                                      fontweight: wt400,
                                      fontSize: font10,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/routeimg.png",
                                      scale: 4.5,
                                      color: grey5454,
                                    ),
                                    SizedBox(width: 2),
                                    Text_Widget(
                                      text: '109',
                                      fontweight: wt400,
                                      fontSize: font10,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/userIcon.png",
                                      scale: 4.5,
                                      color: grey5454,
                                    ),
                                    SizedBox(width: 2),
                                    Text_Widget(
                                      text: 'Rahman Ali',
                                      fontweight: wt400,
                                      fontSize: font10,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxHT10,
            ],
          ),
        ),
        Positioned(
          bottom: 80,
          right: 7,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              elevation: 5,
              backgroundColor: blue008E,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              print("Service Report Button clicked");
            },
            child: Container(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset("assets/images/report.png",scale: 5,),
                  SizedBox(width: 5,),
                  Text(
                    "Service Report",
                    style: GoogleFonts.poppins(
                        fontSize: 14, color: Colors.white
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

      ],
    ):Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: 'RD20012304',
                  fontSize: font16,
                  color: blue2C3F,
                  fontweight: wt600,),
                Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 13,vertical: 6),
                      decoration: BoxDecoration(
                        color:
                        status =="Pending"?redDE6E6:
                        status =="Picked Up"?redDE6E6:
                        status =="In Progress"?redDE6E6:
                        status =="Postponed"?redDE6E6
                            :greenFCE6,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(text: status, fontSize: 12,fontweight: FontWeight.w400,
                              color: status == 'Pending'
                                  ? orange8000:
                              status == 'Picked Up'
                                  ? yellowFFCC00:
                              status == 'In Progress'
                                  ? yellowF395:
                              status == 'Postponed'
                                  ? yellowF395:
                              greenA140),
                          sizedBoxWT3,
                          Image.asset(image,scale: 3.5,)
                        ],
                      ),
                    ),
                    SizedBox(height: 4,),
                    Text(
                      '12-08-2024  12:40 PM',
                      style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
                    ),
                  ],
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(19),
                    image: DecorationImage(
                      image: AssetImage('assets/images/water.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(text: title, color: blue8ED0,fontweight: FontWeight.w600,
                        fontSize: 16,),
                      Text_Widget(text: subtitle, color: Colors.black,fontweight: FontWeight.w500, fontSize: 10,),
                      const SizedBox(height: 4),
                      Text_Widget(text: "I Received A Water Dispenser That Is Leaking, Causing Inconvenience.", fontSize: 12,fontweight: wt400,),
                      SizedBox(height: 4),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '12-08-2024   12:40 PM',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          status == 'Pending'?Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8,vertical: 5),
              width: width/1.5,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: blueDBF3,
              ),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset("assets/images/pendingTime.png",scale: 3.5,),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 9,vertical: 4),
                    decoration: BoxDecoration(
                        color: blue2C3F,
                        borderRadius: BorderRadius.circular(12)
                    ),
                    child: Text_Widget(
                      text: 'Update Service Date & Time',
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: whiteFFFF,
                    ),
                  )
                ],
              ),
            ),
          ):SizedBox(),
          status == "In Progress"?Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8,vertical: 5),
              width: width/1.5,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: blueDBF3,
              ),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(child: Row(
                    children: [
                      Icon(Icons.calendar_month_outlined,color: black1111,size: 20,),
                      Text_Widget(text: "04-11-2024", fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
                    ],
                  )),
                  SizedBox(child: Row(
                    children: [
                      Image.asset("assets/images/pendingTime.png",scale: 3.5,color: black1111,),
                      SizedBox(width: 3,),
                      Text_Widget(text: "12:30 PM", fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
                    ],
                  )),
                  Container(
                  padding: EdgeInsets.symmetric(horizontal: 12,vertical: 5),
                    decoration: BoxDecoration(
                      color: blue2C3F,
                      borderRadius: BorderRadius.circular(12),
                    ),
                      child:Center(child: Text_Widget(text: "Edit", fontSize: 10,fontweight: FontWeight.w400,color: whiteFFFF,))
                  )

                ],
              ),
            ),
          ):SizedBox(),
          status == "Postponed"?Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: width,
                margin: EdgeInsets.symmetric(horizontal: 13),
                padding: EdgeInsets.symmetric(vertical: 5,horizontal: 6),
                decoration: BoxDecoration(
                  color: whiteF4F5,
                  borderRadius: BorderRadius.circular(42)
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text_Widget(
                    text: 'Awaiting required spare parts or materials.',
                    fontSize: 12,
                    fontweight: FontWeight.w400,
                    color: yellowF395,
                  ),
                ),
              ),
              SizedBox(height: 10,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8,vertical: 5),
                width: width/1.5,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: blueDBF3,
                ),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(child: Row(
                      children: [
                        Icon(Icons.calendar_month_outlined,color: black1111,size: 20,),
                        Text_Widget(text: "04-11-2024", fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
                      ],
                    )),
                    SizedBox(child: Row(
                      children: [
                        Image.asset("assets/images/pendingTime.png",scale: 3.5,color: black1111,),
                        SizedBox(width: 3,),
                        Text_Widget(text: "12:30 PM", fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
                      ],
                    )),
                    Container(
                        padding: EdgeInsets.symmetric(horizontal: 12,vertical: 5),
                        decoration: BoxDecoration(
                          color: blue2C3F,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child:Center(child: Text_Widget(text: "Edit", fontSize: 10,fontweight: FontWeight.w400,color: whiteFFFF,))
                    )

                  ],
                ),
              ),
              SizedBox(height: 3,),
            ],
          ):SizedBox(),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(42),
                color: const Color.fromARGB(125, 244, 244, 245),
              ),
              padding:
              const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
              child: Column(
                children: [
                  Row(
                    children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                          text: 'Muhammed Faris kk',
                          color: black0000,
                          fontweight: wt400,
                          fontSize: font10),
                      sizedBoxHT3,

                          Text_Widget(
                            text: '055 7483347 ',
                            fontweight: wt400,
                            fontSize: font10,
                            color: grey5A5A,
                          ),
                        ],
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: () {
                                print('whatapp Button clicked');
                              },
                              child: Image.asset(
                                'assets/whatsAppButton.png',
                                scale: 3,
                              ),
                            ),
                            sizedBoxWT10,
                            InkWell(
                              onTap: () {
                                print('call Button clicked');
                              },
                              child: Image.asset(
                                'assets/callButton.png',
                                scale: 3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width:width/5,
                        child: Text_Widget(
                          text: 'J14602',
                          fontweight: wt400,
                          fontSize: font10,
                          color: grey5A5A,
                        ),
                      ),
                      SizedBox(
                        width:width/2,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: 'Ajman',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),

                            Row(
                              children: [
                                Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: '109',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),
                            Row(
                              children: [
                                Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: 'Rahman Ali',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),

                          ],
                        ),
                      ),

                    ],
                  ),
                ],
              ),
            ),
          ),

          sizedBoxHT10,
        ],
      ),
    );
  }
}

class ServiceTechTabBodyScreenPickedUp extends StatelessWidget {
  const ServiceTechTabBodyScreenPickedUp({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  Scaffold(
      body: IssueListScreenPickedUp(),
    );
  }
}
class IssueListScreenPickedUp extends StatelessWidget {
  final List<Map<String, dynamic>> issues = [
    {'status': 'Picked Up', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/pickupVan.png"},
    {'status': 'Picked Up', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/pickupVan.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      physics: ScrollPhysics(),
      shrinkWrap: true,
      itemCount: issues.length,
      itemBuilder: (context, index) {
        final issue = issues[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: IssueCardPickedUp(
            status: issue['status'], // Correct key
            title: issue['title'],   // Correct key
            subtitle: issue['subtitle'], // Correct key
            image: issue['image'],   // Correct key
          ),
        );
      },
    );


  }
}

class IssueCardPickedUp extends StatelessWidget {
  final String status;
  final String title;
  final String subtitle;
  final String image;

  const IssueCardPickedUp({
    required this.status,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    var height= MediaQuery.of(context).size.height;
    var width= MediaQuery.of(context).size.width;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: 'RD20012304',
                  fontSize: font16,
                  color: blue2C3F,
                  fontweight: wt600,),
                Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 13,vertical: 6),
                      decoration: BoxDecoration(
                        color:redDE6E6,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(text: status, fontSize: 12,fontweight: FontWeight.w400,
                              color: yellowFFCC00),
                          sizedBoxWT3,
                          Image.asset(image,scale: 3.5,)
                        ],
                      ),
                    ),
                    SizedBox(height: 4,),
                    Text(
                      '12-08-2024  12:40 PM',
                      style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
                    ),
                  ],
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(19),
                    image: DecorationImage(
                      image: AssetImage('assets/images/water.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(text: title, color: blue8ED0,fontweight: FontWeight.w600,
                        fontSize: 16,),
                      Text_Widget(text: subtitle, color: Colors.black,fontweight: FontWeight.w500, fontSize: 10,),
                      const SizedBox(height: 4),
                      Text_Widget(text: "I Received A Water Dispenser That Is Leaking, Causing Inconvenience.", fontSize: 12,fontweight: wt400,),
                      SizedBox(height: 4),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '12-08-2024   12:40 PM',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(42),
                color: const Color.fromARGB(125, 244, 244, 245),
              ),
              padding:
              const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
              child: Column(
                children: [
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                              text: 'Muhammed Faris kk',
                              color: black0000,
                              fontweight: wt400,
                              fontSize: font10),
                          sizedBoxHT3,

                          Text_Widget(
                            text: '055 7483347 ',
                            fontweight: wt400,
                            fontSize: font10,
                            color: grey5A5A,
                          ),
                        ],
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: () {
                                print('whatapp Button clicked');
                              },
                              child: Image.asset(
                                'assets/whatsAppButton.png',
                                scale: 3,
                              ),
                            ),
                            sizedBoxWT10,
                            InkWell(
                              onTap: () {
                                print('call Button clicked');
                              },
                              child: Image.asset(
                                'assets/callButton.png',
                                scale: 3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width:width/5,
                        child: Text_Widget(
                          text: 'J14602',
                          fontweight: wt400,
                          fontSize: font10,
                          color: grey5A5A,
                        ),
                      ),
                      SizedBox(
                        width:width/2,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: 'Ajman',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),

                            Row(
                              children: [
                                Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: '109',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),
                            Row(
                              children: [
                                Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: 'Rahman Ali',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),

                          ],
                        ),
                      ),

                    ],
                  ),
                ],
              ),
            ),
          ),

          sizedBoxHT10,
        ],
      ),
    );
  }
}

class ServiceTechTabBodyScreenPending extends StatelessWidget {
  const ServiceTechTabBodyScreenPending({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  Scaffold(
      body: IssueListScreenPending(),
    );
  }
}
class IssueListScreenPending extends StatelessWidget {
  final List<Map<String, dynamic>> issues = [
    {'status': 'Pending', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/avg_pace.png"},
    {'status': 'Pending', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/avg_pace.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      physics: ScrollPhysics(),
      shrinkWrap: true,
      itemCount: issues.length,
      itemBuilder: (context, index) {
        final issue = issues[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: IssueCardPending(
            status: issue['status'], // Correct key
            title: issue['title'],   // Correct key
            subtitle: issue['subtitle'], // Correct key
            image: issue['image'],   // Correct key
          ),
        );
      },
    );


  }
}

class IssueCardPending extends StatelessWidget {
  final String status;
  final String title;
  final String subtitle;
  final String image;

  const IssueCardPending({
    required this.status,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    var height= MediaQuery.of(context).size.height;
    var width= MediaQuery.of(context).size.width;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: 'RD20012304',
                  fontSize: font16,
                  color: blue2C3F,
                  fontweight: wt600,),
                Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 13,vertical: 6),
                      decoration: BoxDecoration(
                        color:redDE6E6,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(text: status, fontSize: 12,fontweight: FontWeight.w400,
                              color: orange8000),
                          sizedBoxWT3,
                          Image.asset(image,scale: 3.5,)
                        ],
                      ),
                    ),
                    SizedBox(height: 4,),
                    Text(
                      '12-08-2024  12:40 PM',
                      style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
                    ),
                  ],
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(19),
                    image: DecorationImage(
                      image: AssetImage('assets/images/water.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(text: title, color: blue8ED0,fontweight: FontWeight.w600,
                        fontSize: 16,),
                      Text_Widget(text: subtitle, color: Colors.black,fontweight: FontWeight.w500, fontSize: 10,),
                      const SizedBox(height: 4),
                      Text_Widget(text: "I Received A Water Dispenser That Is Leaking, Causing Inconvenience.", fontSize: 12,fontweight: wt400,),
                      SizedBox(height: 4),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '12-08-2024   12:40 PM',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8,vertical: 5),
              width: width/1.5,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: blueDBF3,
              ),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset("assets/images/pendingTime.png",scale: 3.5,),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 9,vertical: 4),
                    decoration: BoxDecoration(
                        color: blue2C3F,
                        borderRadius: BorderRadius.circular(12)
                    ),
                    child: Text_Widget(
                      text: 'Update Service Date & Time',
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: whiteFFFF,
                    ),
                  )
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(42),
                color: const Color.fromARGB(125, 244, 244, 245),
              ),
              padding:
              const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
              child: Column(
                children: [
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                              text: 'Muhammed Faris kk',
                              color: black0000,
                              fontweight: wt400,
                              fontSize: font10),
                          sizedBoxHT3,

                          Text_Widget(
                            text: '055 7483347 ',
                            fontweight: wt400,
                            fontSize: font10,
                            color: grey5A5A,
                          ),
                        ],
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: () {
                                print('whatapp Button clicked');
                              },
                              child: Image.asset(
                                'assets/whatsAppButton.png',
                                scale: 3,
                              ),
                            ),
                            sizedBoxWT10,
                            InkWell(
                              onTap: () {
                                print('call Button clicked');
                              },
                              child: Image.asset(
                                'assets/callButton.png',
                                scale: 3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width:width/5,
                        child: Text_Widget(
                          text: 'J14602',
                          fontweight: wt400,
                          fontSize: font10,
                          color: grey5A5A,
                        ),
                      ),
                      SizedBox(
                        width:width/2,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: 'Ajman',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),

                            Row(
                              children: [
                                Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: '109',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),
                            Row(
                              children: [
                                Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: 'Rahman Ali',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),

                          ],
                        ),
                      ),

                    ],
                  ),
                ],
              ),
            ),
          ),

          sizedBoxHT10,
        ],
      ),
    );
  }
}

class ServiceTechTabBodyScreenInProgress extends StatelessWidget {
  const ServiceTechTabBodyScreenInProgress({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  Scaffold(
      body: IssueListScreenInProgress(),
    );
  }
}
class IssueListScreenInProgress extends StatelessWidget {
  final List<Map<String, dynamic>> issues = [
    {'status': 'In Progress', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/loading.png"},
    {'status': 'In Progress', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/loading.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      physics: ScrollPhysics(),
      shrinkWrap: true,
      itemCount: issues.length,
      itemBuilder: (context, index) {
        final issue = issues[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: IssueCardPending(
            status: issue['status'], // Correct key
            title: issue['title'],   // Correct key
            subtitle: issue['subtitle'], // Correct key
            image: issue['image'],   // Correct key
          ),
        );
      },
    );


  }
}

class IssueCardInProgress extends StatelessWidget {
  final String status;
  final String title;
  final String subtitle;
  final String image;

  const IssueCardInProgress({
    required this.status,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    var height= MediaQuery.of(context).size.height;
    var width= MediaQuery.of(context).size.width;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: 'RD20012304',
                  fontSize: font16,
                  color: blue2C3F,
                  fontweight: wt600,),
                Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 13,vertical: 6),
                      decoration: BoxDecoration(
                        color:redDE6E6,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(text: status, fontSize: 12,fontweight: FontWeight.w400,
                              color: yellowF395),
                          sizedBoxWT3,
                          Image.asset(image,scale: 3.5,)
                        ],
                      ),
                    ),
                    SizedBox(height: 4,),
                    Text(
                      '12-08-2024  12:40 PM',
                      style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
                    ),
                  ],
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(19),
                    image: DecorationImage(
                      image: AssetImage('assets/images/water.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(text: title, color: blue8ED0,fontweight: FontWeight.w600,
                        fontSize: 16,),
                      Text_Widget(text: subtitle, color: Colors.black,fontweight: FontWeight.w500, fontSize: 10,),
                      const SizedBox(height: 4),
                      Text_Widget(text: "I Received A Water Dispenser That Is Leaking, Causing Inconvenience.", fontSize: 12,fontweight: wt400,),
                      SizedBox(height: 4),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '12-08-2024   12:40 PM',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8,vertical: 5),
              width: width/1.5,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: blueDBF3,
              ),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(child: Row(
                    children: [
                      Icon(Icons.calendar_month_outlined,color: black1111,size: 20,),
                      Text_Widget(text: "04-11-2024", fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
                    ],
                  )),
                  SizedBox(child: Row(
                    children: [
                      Image.asset("assets/images/pendingTime.png",scale: 3.5,color: black1111,),
                      SizedBox(width: 3,),
                      Text_Widget(text: "12:30 PM", fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
                    ],
                  )),
                  Container(
                      padding: EdgeInsets.symmetric(horizontal: 12,vertical: 5),
                      decoration: BoxDecoration(
                        color: blue2C3F,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child:Center(child: Text_Widget(text: "Edit", fontSize: 10,fontweight: FontWeight.w400,color: whiteFFFF,))
                  )

                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(42),
                color: const Color.fromARGB(125, 244, 244, 245),
              ),
              padding:
              const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
              child: Column(
                children: [
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                              text: 'Muhammed Faris kk',
                              color: black0000,
                              fontweight: wt400,
                              fontSize: font10),
                          sizedBoxHT3,

                          Text_Widget(
                            text: '055 7483347 ',
                            fontweight: wt400,
                            fontSize: font10,
                            color: grey5A5A,
                          ),
                        ],
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: () {
                                print('whatapp Button clicked');
                              },
                              child: Image.asset(
                                'assets/whatsAppButton.png',
                                scale: 3,
                              ),
                            ),
                            sizedBoxWT10,
                            InkWell(
                              onTap: () {
                                print('call Button clicked');
                              },
                              child: Image.asset(
                                'assets/callButton.png',
                                scale: 3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width:width/5,
                        child: Text_Widget(
                          text: 'J14602',
                          fontweight: wt400,
                          fontSize: font10,
                          color: grey5A5A,
                        ),
                      ),
                      SizedBox(
                        width:width/2,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: 'Ajman',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),

                            Row(
                              children: [
                                Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: '109',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),
                            Row(
                              children: [
                                Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: 'Rahman Ali',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),

                          ],
                        ),
                      ),

                    ],
                  ),
                ],
              ),
            ),
          ),

          sizedBoxHT10,
        ],
      ),
    );
  }
}

class ServiceTechTabBodyScreenInPostponed extends StatelessWidget {
  const ServiceTechTabBodyScreenInPostponed({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  Scaffold(
      body: IssueListScreenInPostponed(),
    );
  }
}
class IssueListScreenInPostponed extends StatelessWidget {
  final List<Map<String, dynamic>> issues = [
    {'status': 'Postponed', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/postponedTime.png"},
    {'status': 'Postponed', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/postponedTime.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      physics: ScrollPhysics(),
      shrinkWrap: true,
      itemCount: issues.length,
      itemBuilder: (context, index) {
        final issue = issues[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: IssueCardInPostponed(
            status: issue['status'], // Correct key
            title: issue['title'],   // Correct key
            subtitle: issue['subtitle'], // Correct key
            image: issue['image'],   // Correct key
          ),
        );
      },
    );


  }
}

class IssueCardInPostponed extends StatelessWidget {
  final String status;
  final String title;
  final String subtitle;
  final String image;

  const IssueCardInPostponed({
    required this.status,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    var height= MediaQuery.of(context).size.height;
    var width= MediaQuery.of(context).size.width;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: 'RD20012304',
                  fontSize: font16,
                  color: blue2C3F,
                  fontweight: wt600,),
                Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 13,vertical: 6),
                      decoration: BoxDecoration(
                        color:redDE6E6,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(text: status, fontSize: 12,fontweight: FontWeight.w400,
                              color: yellowF395),
                          sizedBoxWT3,
                          Image.asset(image,scale: 3.5,)
                        ],
                      ),
                    ),
                    SizedBox(height: 4,),
                    Text(
                      '12-08-2024  12:40 PM',
                      style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
                    ),
                  ],
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(19),
                    image: DecorationImage(
                      image: AssetImage('assets/images/water.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(text: title, color: blue8ED0,fontweight: FontWeight.w600,
                        fontSize: 16,),
                      Text_Widget(text: subtitle, color: Colors.black,fontweight: FontWeight.w500, fontSize: 10,),
                      const SizedBox(height: 4),
                      Text_Widget(text: "I Received A Water Dispenser That Is Leaking, Causing Inconvenience.", fontSize: 12,fontweight: wt400,),
                      SizedBox(height: 4),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '12-08-2024   12:40 PM',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: width,
                margin: EdgeInsets.symmetric(horizontal: 13),
                padding: EdgeInsets.symmetric(vertical: 5,horizontal: 6),
                decoration: BoxDecoration(
                    color: whiteF4F5,
                    borderRadius: BorderRadius.circular(42)
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text_Widget(
                    text: 'Awaiting required spare parts or materials.',
                    fontSize: 12,
                    fontweight: FontWeight.w400,
                    color: yellowF395,
                  ),
                ),
              ),
              SizedBox(height: 10,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8,vertical: 5),
                width: width/1.5,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: blueDBF3,
                ),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(child: Row(
                      children: [
                        Icon(Icons.calendar_month_outlined,color: black1111,size: 20,),
                        Text_Widget(text: "04-11-2024", fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
                      ],
                    )),
                    SizedBox(child: Row(
                      children: [
                        Image.asset("assets/images/pendingTime.png",scale: 3.5,color: black1111,),
                        SizedBox(width: 3,),
                        Text_Widget(text: "12:30 PM", fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
                      ],
                    )),
                    Container(
                        padding: EdgeInsets.symmetric(horizontal: 12,vertical: 5),
                        decoration: BoxDecoration(
                          color: blue2C3F,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child:Center(child: Text_Widget(text: "Edit", fontSize: 10,fontweight: FontWeight.w400,color: whiteFFFF,))
                    )

                  ],
                ),
              ),
              SizedBox(height: 3,),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(42),
                color: const Color.fromARGB(125, 244, 244, 245),
              ),
              padding:
              const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
              child: Column(
                children: [
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                              text: 'Muhammed Faris kk',
                              color: black0000,
                              fontweight: wt400,
                              fontSize: font10),
                          sizedBoxHT3,

                          Text_Widget(
                            text: '055 7483347 ',
                            fontweight: wt400,
                            fontSize: font10,
                            color: grey5A5A,
                          ),
                        ],
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: () {
                                print('whatapp Button clicked');
                              },
                              child: Image.asset(
                                'assets/whatsAppButton.png',
                                scale: 3,
                              ),
                            ),
                            sizedBoxWT10,
                            InkWell(
                              onTap: () {
                                print('call Button clicked');
                              },
                              child: Image.asset(
                                'assets/callButton.png',
                                scale: 3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width:width/5,
                        child: Text_Widget(
                          text: 'J14602',
                          fontweight: wt400,
                          fontSize: font10,
                          color: grey5A5A,
                        ),
                      ),
                      SizedBox(
                        width:width/2,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: 'Ajman',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),

                            Row(
                              children: [
                                Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: '109',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),
                            Row(
                              children: [
                                Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: 'Rahman Ali',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),

                          ],
                        ),
                      ),

                    ],
                  ),
                ],
              ),
            ),
          ),

          sizedBoxHT10,
        ],
      ),
    );
  }
}

class ServiceTechTabBodyScreenInServiced extends StatelessWidget {
  const ServiceTechTabBodyScreenInServiced({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  Scaffold(
      body: IssueListScreenInServiced(),
    );
  }
}
class IssueListScreenInServiced extends StatelessWidget {
  final List<Map<String, dynamic>> issues = [
    {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
    {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      physics: ScrollPhysics(),
      shrinkWrap: true,
      itemCount: issues.length,
      itemBuilder: (context, index) {
        final issue = issues[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: IssueCardInServiced(
            status: issue['status'], // Correct key
            title: issue['title'],   // Correct key
            subtitle: issue['subtitle'], // Correct key
            image: issue['image'],   // Correct key
          ),
        );
      },
    );


  }
}

class IssueCardInServiced extends StatelessWidget {
  final String status;
  final String title;
  final String subtitle;
  final String image;

  const IssueCardInServiced({
    required this.status,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    var height= MediaQuery.of(context).size.height;
    var width= MediaQuery.of(context).size.width;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: 'RD20012304',
                  fontSize: font16,
                  color: blue2C3F,
                  fontweight: wt600,),
                Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 13,vertical: 6),
                      decoration: BoxDecoration(
                        color:greenFCE6,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(text: status, fontSize: 12,fontweight: FontWeight.w400,
                              color: greenA140),
                          sizedBoxWT3,
                          Image.asset(image,scale: 3.5,)
                        ],
                      ),
                    ),
                    SizedBox(height: 4,),
                    Text(
                      '12-08-2024  12:40 PM',
                      style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
                    ),
                  ],
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(19),
                    image: DecorationImage(
                      image: AssetImage('assets/images/water.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(text: title, color: blue8ED0,fontweight: FontWeight.w600,
                        fontSize: 16,),
                      Text_Widget(text: subtitle, color: Colors.black,fontweight: FontWeight.w500, fontSize: 10,),
                      const SizedBox(height: 4),
                      Text_Widget(text: "I Received A Water Dispenser That Is Leaking, Causing Inconvenience.", fontSize: 12,fontweight: wt400,),
                      SizedBox(height: 4),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '12-08-2024   12:40 PM',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(42),
                color: const Color.fromARGB(125, 244, 244, 245),
              ),
              padding:
              const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
              child: Column(
                children: [
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                              text: 'Muhammed Faris kk',
                              color: black0000,
                              fontweight: wt400,
                              fontSize: font10),
                          sizedBoxHT3,

                          Text_Widget(
                            text: '055 7483347 ',
                            fontweight: wt400,
                            fontSize: font10,
                            color: grey5A5A,
                          ),
                        ],
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: () {
                                print('whatapp Button clicked');
                              },
                              child: Image.asset(
                                'assets/whatsAppButton.png',
                                scale: 3,
                              ),
                            ),
                            sizedBoxWT10,
                            InkWell(
                              onTap: () {
                                print('call Button clicked');
                              },
                              child: Image.asset(
                                'assets/callButton.png',
                                scale: 3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width:width/5,
                        child: Text_Widget(
                          text: 'J14602',
                          fontweight: wt400,
                          fontSize: font10,
                          color: grey5A5A,
                        ),
                      ),
                      SizedBox(
                        width:width/2,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: 'Ajman',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),

                            Row(
                              children: [
                                Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: '109',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),
                            Row(
                              children: [
                                Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: 'Rahman Ali',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),

                          ],
                        ),
                      ),

                    ],
                  ),
                ],
              ),
            ),
          ),

          sizedBoxHT10,
        ],
      ),
    );
  }
}

class ServiceTechTabBodyScreenInReturned extends StatelessWidget {
  const ServiceTechTabBodyScreenInReturned({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  Scaffold(
      body: IssueListScreenInReturned(),
    );
  }
}
class IssueListScreenInReturned extends StatelessWidget {
  final List<Map<String, dynamic>> issues = [
    {'status': 'Returned', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/truck-return.png"},
    {'status': 'Returned', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/truck-return.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      physics: ScrollPhysics(),
      shrinkWrap: true,
      itemCount: issues.length,
      itemBuilder: (context, index) {
        final issue = issues[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: IssueCardInReturned(
            status: issue['status'], // Correct key
            title: issue['title'],   // Correct key
            subtitle: issue['subtitle'], // Correct key
            image: issue['image'],   // Correct key
          ),
        );
      },
    );


  }
}

class IssueCardInReturned extends StatelessWidget {
  final String status;
  final String title;
  final String subtitle;
  final String image;

  const IssueCardInReturned({
    required this.status,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    var height= MediaQuery.of(context).size.height;
    var width= MediaQuery.of(context).size.width;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: 'RD20012304',
                  fontSize: font16,
                  color: blue2C3F,
                  fontweight: wt600,),
                Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 13,vertical: 6),
                      decoration: BoxDecoration(
                        color:greenFCE6,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(text: status, fontSize: 12,fontweight: FontWeight.w400,
                              color: greenA140),
                          sizedBoxWT3,
                          Image.asset(image,scale: 3.5,)
                        ],
                      ),
                    ),
                    SizedBox(height: 4,),
                    Text(
                      '12-08-2024  12:40 PM',
                      style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
                    ),
                  ],
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(19),
                    image: DecorationImage(
                      image: AssetImage('assets/images/water.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(text: title, color: blue8ED0,fontweight: FontWeight.w600,
                        fontSize: 16,),
                      Text_Widget(text: subtitle, color: Colors.black,fontweight: FontWeight.w500, fontSize: 10,),
                      const SizedBox(height: 4),
                      Text_Widget(text: "I Received A Water Dispenser That Is Leaking, Causing Inconvenience.", fontSize: 12,fontweight: wt400,),
                      SizedBox(height: 4),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '12-08-2024   12:40 PM',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(42),
                color: const Color.fromARGB(125, 244, 244, 245),
              ),
              padding:
              const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
              child: Column(
                children: [
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                              text: 'Muhammed Faris kk',
                              color: black0000,
                              fontweight: wt400,
                              fontSize: font10),
                          sizedBoxHT3,

                          Text_Widget(
                            text: '055 7483347 ',
                            fontweight: wt400,
                            fontSize: font10,
                            color: grey5A5A,
                          ),
                        ],
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: () {
                                print('whatapp Button clicked');
                              },
                              child: Image.asset(
                                'assets/whatsAppButton.png',
                                scale: 3,
                              ),
                            ),
                            sizedBoxWT10,
                            InkWell(
                              onTap: () {
                                print('call Button clicked');
                              },
                              child: Image.asset(
                                'assets/callButton.png',
                                scale: 3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width:width/5,
                        child: Text_Widget(
                          text: 'J14602',
                          fontweight: wt400,
                          fontSize: font10,
                          color: grey5A5A,
                        ),
                      ),
                      SizedBox(
                        width:width/2,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: 'Ajman',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),

                            Row(
                              children: [
                                Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: '109',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),
                            Row(
                              children: [
                                Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
                                SizedBox(width: 2,),
                                Text_Widget(
                                  text: 'Rahman Ali',
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),

                              ],
                            ),

                          ],
                        ),
                      ),

                    ],
                  ),
                ],
              ),
            ),
          ),

          sizedBoxHT10,
        ],
      ),
    );
  }
}

class ServiceTechTabBodyScreenInCompleted extends StatelessWidget {
  const ServiceTechTabBodyScreenInCompleted({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  Scaffold(
      body: IssueListScreenInCompleted(),
    );
  }
}
class IssueListScreenInCompleted extends StatelessWidget {
  final List<Map<String, dynamic>> issues = [
    {'status': 'Completed', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/tick.png"},
    {'status': 'Completed', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/tick.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      physics: ScrollPhysics(),
      shrinkWrap: true,
      itemCount: issues.length,
      itemBuilder: (context, index) {
        final issue = issues[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: IssueCardInCompleted(
            status: issue['status'], // Correct key
            title: issue['title'],   // Correct key
            subtitle: issue['subtitle'], // Correct key
            image: issue['image'],   // Correct key
          ),
        );
      },
    );


  }
}

class IssueCardInCompleted extends StatelessWidget {
  final String status;
  final String title;
  final String subtitle;
  final String image;

  const IssueCardInCompleted({
    required this.status,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    var height= MediaQuery.of(context).size.height;
    var width= MediaQuery.of(context).size.width;
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                spreadRadius: 2,
                blurRadius: 5,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: 'RD20012304',
                      fontSize: font16,
                      color: blue2C3F,
                      fontweight: wt600,
                    ),
                    Column(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 13, vertical: 6),
                          decoration: BoxDecoration(
                            color: greenFCE6,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: status,
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: greenA140,
                              ),
                              sizedBoxWT3,
                              Image.asset(
                                image,
                                scale: 3.5,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 4,),
                        Text(
                          '12-08-2024  12:40 PM',
                          style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(19),
                        image: DecorationImage(
                          image: AssetImage('assets/images/water.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: title,
                            color: blue8ED0,
                            fontweight: FontWeight.w600,
                            fontSize: 16,
                          ),
                          Text_Widget(
                            text: subtitle,
                            color: Colors.black,
                            fontweight: FontWeight.w500,
                            fontSize: 10,
                          ),
                          const SizedBox(height: 4),
                          Text_Widget(
                            text:
                            "I Received A Water Dispenser That Is Leaking, Causing Inconvenience.",
                            fontSize: 12,
                            fontweight: wt400,
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '12-08-2024   12:40 PM',
                                style: TextStyle(color: Colors.grey, fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 36,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(42),
                    color: const Color.fromARGB(125, 244, 244, 245),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                  text: 'Muhammed Faris kk',
                                  color: black0000,
                                  fontweight: wt400,
                                  fontSize: font10),
                              sizedBoxHT3,
                              Text_Widget(
                                text: '055 7483347 ',
                                fontweight: wt400,
                                fontSize: font10,
                                color: grey5A5A,
                              ),
                            ],
                          ),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                InkWell(
                                  onTap: () {
                                    print('WhatsApp Button clicked');
                                  },
                                  child: Image.asset(
                                    'assets/whatsAppButton.png',
                                    scale: 3,
                                  ),
                                ),
                                sizedBoxWT10,
                                InkWell(
                                  onTap: () {
                                    print('Call Button clicked');
                                  },
                                  child: Image.asset(
                                    'assets/callButton.png',
                                    scale: 3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: width / 5,
                            child: Text_Widget(
                              text: 'J14602',
                              fontweight: wt400,
                              fontSize: font10,
                              color: grey5A5A,
                            ),
                          ),
                          SizedBox(
                            width: width / 2,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/location.png",
                                      scale: 4.5,
                                      color: grey5454,
                                    ),
                                    SizedBox(width: 2),
                                    Text_Widget(
                                      text: 'Ajman',
                                      fontweight: wt400,
                                      fontSize: font10,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/routeimg.png",
                                      scale: 4.5,
                                      color: grey5454,
                                    ),
                                    SizedBox(width: 2),
                                    Text_Widget(
                                      text: '109',
                                      fontweight: wt400,
                                      fontSize: font10,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/userIcon.png",
                                      scale: 4.5,
                                      color: grey5454,
                                    ),
                                    SizedBox(width: 2),
                                    Text_Widget(
                                      text: 'Rahman Ali',
                                      fontweight: wt400,
                                      fontSize: font10,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxHT10,
            ],
          ),
        ),
        Positioned(
          bottom: 80,
          right: 7,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              elevation: 5,
              backgroundColor: blue008E,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              print("Service Report Button clicked");
            },
            child: Container(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset("assets/images/report.png",scale: 5,),
                  SizedBox(width: 5,),
                  Text(
                    "Service Report",
                    style: GoogleFonts.poppins(
                        fontSize: 14, color: Colors.white
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

      ],
    );

  }
}

