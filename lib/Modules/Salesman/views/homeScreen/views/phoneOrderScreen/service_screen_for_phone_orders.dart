import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/pick_up_screen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/replace_screen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/standby_for_product.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/standby_screen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../sales_details_screen.dart';

class ServiceScreenForPhoneOrders extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   ServiceScreenForPhoneOrders({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: IssueListScreen(),
    );
  }
}

class IssueListScreen extends StatelessWidget {
  late String addedById;
  late String addedByName;
  late String addedByPhone;

  final List<Map<String, dynamic>> issues = [
    {
      'status': 'Pending',
      'title': 'Overheating',
      'subtitle': 'Mini Water Dispenser',
      'image': "assets/images/avg_pace.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: "Service",
        fontSize: 16,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ListView.builder(
                scrollDirection: Axis.vertical,
                physics: ScrollPhysics(),
                shrinkWrap: true,
                itemCount: issues.length,
                itemBuilder: (context, index) {
                  final issue = issues[index];
                  return Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                    child: IssueCard(
                      status: issue['status'],
                      title: issue['title'],
                      subtitle: issue['subtitle'],
                      image: issue['image'],
                      addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,

                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}

class IssueCard extends StatelessWidget {
  final String status;
  final String title;
  final String subtitle;
  final String image;
  String addedById;
  String addedByName;
  String addedByPhone;

  IssueCard({
    required this.status,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.addedById,required this.addedByName,required this.addedByPhone
  });
  List<String> gridname = ["Serviced", "Pick up", "Stand by"];
  List<String> grindsecond = [
    "Serviced",
    "Pick up",
    "Stand by",
  ];

  @override
  Widget build(BuildContext context) {
    // List<Widget> screens = [
    //   SalesDetailsScreen(),
    //   SalesDetailsScreen(),
    //   SalesDetailsScreen(),
    //   SalesDetailsScreen()
    // ];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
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
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.corporate_fare_outlined,
                      color: black0000,
                      size: 24,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Text_Widget(
                        text: 'Demo Building Name',
                        fontSize: font14,
                        fontweight: wt500,
                      ),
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
                          Text_Widget(
                            text: status == "Returned" ? "4 AED" : "",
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
              padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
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
                          Text_Widget(
                            text: 'J14602',
                            fontweight: wt400,
                            fontSize: font10,
                            color: grey5A5A,
                          ),
                        ],
                      ),
                      Expanded(
                        child: Consumer<SalesmenHomescreenProvider>(
                            builder: (context1, value1, child) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              InkWell(
                                onTap: () {
                                  value1.launchGoogleMaps();
                                  print('map Button clicked');
                                },
                                child: Image.asset(
                                  'assets/mapButton.png',
                                  scale: 2.9,
                                ),
                              ),
                              sizedBoxWT10,
                              InkWell(
                                onTap: () {
                                  value1.launchWhatsApp();
                                  print('whatapp Button clicked');
                                },
                                child: Image.asset(
                                  'assets/whatsAppButton.png',
                                  scale: 2.9,
                                ),
                              ),
                              sizedBoxWT10,
                              InkWell(
                                onTap: () {
                                  value1.launchPhoneDialer();
                                  print('call Button clicked');
                                },
                                child: Image.asset(
                                  'assets/callButton.png',
                                  scale: 2.67,
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            sizedBoxHT8,
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(42),
                    color: greyF4F5,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.corporate_fare_outlined,
                        color: black0000,
                        size: 14,
                      ),
                      const SizedBox(
                        width: 2,
                      ),
                      Text_Widget(
                        text: '1025',
                        fontSize: font14,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
                sizedBoxWT8,
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(42),
                    color: greyF4F5,
                  ),
                  child: Row(
                    children: [
                      const ImageIcon(
                        AssetImage('assets/icons/stackIcon.png'),
                        color: black0000,
                        size: 14,
                      ),
                      const SizedBox(
                        width: 2,
                      ),
                      Text_Widget(
                        text: '5',
                        fontSize: font14,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
                sizedBoxWT8,
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(42),
                    color: greyF4F5,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.bed_outlined,
                        color: black0000,
                        size: 16,
                      ),
                      const SizedBox(
                        width: 2,
                      ),
                      Text_Widget(
                        text: '200',
                        fontSize: font14,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            sizedBoxHT8,
            Text_Widget(
              text: "Riviere Product",
              fontSize: 12.73,
              color: Colors.black,
              fontweight: FontWeight.w500,
            ),
            sizedBoxHT12,
            GridView.builder(
              shrinkWrap: true,
              itemCount: gridname.length,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 15,
                childAspectRatio: 4,
              ),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    index == 0
                        ? showServicedDialog(context,addedById,addedByName,addedByPhone)
                        : index == 1
                            ? callNextReplacement( PickUpScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,), context)
                            : index == 2
                                ? callNextReplacement(
                                     ReplaceScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,), context)
                                : index == 3
                                    ? callNextReplacement(
                                         StandbyForProduct(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,), context)
                                    : null;
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: whiteF4F4,
                      border: Border.all(color: blue3F9D),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Center(
                      child: Text_Widget(
                        color: blue3F9D,
                        text: gridname[index],
                        fontSize: 14,
                        fontweight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              },
            ),
            sizedBoxHT17,
            Text_Widget(
              text: "Outside Brand Product",
              fontSize: 12.73,
              color: Colors.black,
              fontweight: FontWeight.w500,
            ),
            sizedBoxHT12,
            GridView.builder(
              shrinkWrap: true,
              itemCount: grindsecond.length,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 15,
                childAspectRatio: 4,
              ),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    index == 0 ? showServicedDialog(context,addedById,addedByName,addedByPhone) : null;
                    index == 1
                        ? showPickUpDialog(context)
                        : index == 2
                            ? showPickUpDialogForStadBuy(context)
                            : null;
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: whiteF4F4,
                      border: Border.all(
                        color: blue3F9D,
                      ),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Center(
                      child: Text_Widget(
                        color: blue3F9D,
                        text: grindsecond[index],
                        fontSize: 14,
                        fontweight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void showServicedDialog(BuildContext context,String addedById,String addedByName,String addedByPhone) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF7F7,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          title: Center(
              child: Text_Widget(
            text: 'Serviced',
            fontSize: font14,
            fontweight: wt600,
          )),
          content: Container(
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField_Widget(
                  hintText: 'Remarks',
                  title: "Remarks",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Remarks';
                    }
                    return null;
                  },
                ),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                        text: 'Cancel',
                        fontSize: font14,
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        width: width / 3,
                      ),
                    ),
                    sizedBoxWT5,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: 'Serviced',
                        fontSize: font14,
                        onPressed: () {
                          // callNext(const PhoneOrderScreen(), context);
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                       PhoneOrderScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, userRouteNumber: '', fromWhere: '', userDesignation: '',)));
                        },
                        width: width / 3,
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  void showPickUpDialog(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF7F7,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          title: Center(
              child: Text_Widget(
            text: 'Ensure Product has been collected',
            fontSize: font14,
            fontweight: wt600,
          )),
          content: Container(
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField_Widget(
                  hintText: 'Brand Name',
                  title: "Brand Name",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Brand Name';
                    }
                    return null;
                  },
                ),
                sizedBoxHT10,
                TextFormField_Widget(
                  hintText: 'Serial Number',
                  title: "Serial Number",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Serial Number';
                    }
                    return null;
                  },
                ),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                        text: 'Cancel',
                        fontSize: font14,
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        width: width / 3,
                      ),
                    ),
                    sizedBoxWT5,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: 'Confirm',
                        fontSize: font14,
                        onPressed: () {
                          // callNextReplacement(const PhoneOrderScreen(), context);
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                       PhoneOrderScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, userRouteNumber: '', fromWhere: '', userDesignation: '',)));
                        },
                        width: width / 3,
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  void showPickUpDialogForStadBuy(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF7F7,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          title: Center(
              child: Text_Widget(
            text: 'Ensure Product has been collected',
            fontSize: font14,
            fontweight: wt600,
          )),
          content: Container(
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField_Widget(
                  hintText: 'Brand Name',
                  title: "Brand Name",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Brand Name';
                    }
                    return null;
                  },
                ),
                sizedBoxHT10,
                TextFormField_Widget(
                  hintText: 'Serial Number',
                  title: "Serial Number",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Serial Number';
                    }
                    return null;
                  },
                ),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                        text: 'Cancel',
                        fontSize: font14,
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        width: width / 3,
                      ),
                    ),
                    sizedBoxWT5,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: 'Continue',
                        fontSize: font14,
                        onPressed: () {
                          callNext( StandbyScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,), context);
                        },
                        width: width / 3,
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
