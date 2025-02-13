import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/serviceAgreements_TabBar_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../Customer Controller/CustomerApp Controller.dart';

class serviceAgreementSub extends StatelessWidget {
  const serviceAgreementSub({super.key});

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<CustomerProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final categoryProvider = Provider.of<MainProvider>(context);

    return Scaffold(
        backgroundColor: whiteF7F7,

        body: SafeArea(
          child: Column(
            children: [
              AppBar(
                scrolledUnderElevation: 0,
                leading: IconButton(
                  onPressed: () {
                    back(context);
                  },
                  icon: Icon(
                    Icons.arrow_back_ios,
                    size: 18,
                  ),
                ),
                centerTitle: true,
                title: Text(
                  'Service Agreements',
                  style: GoogleFonts.poppins(
                    color: Colors.black,
                    fontWeight: wt500,
                    fontSize: width / 22.83,
                  ),
                ),
                backgroundColor:Colors.grey.withOpacity(0.10),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      SalesManagerServiceAgreementScreenTabBar(
                        onCategorySelected: (category) {
                          categoryProvider.setSalesManagerCategory(category);
                        },
                        ServiceNew: 1,
                        SerivceExtra: 6,
                        ServiceReturn: 5,
                        ServiceLost: 2,
                        ServiceCancel: 3,
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      Expanded(
                        child: getContentForSelectedCategoryForSalesManager(
                            categoryProvider.selectedSalesManagerCategory, context),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  Widget getContentForSelectedCategoryForSalesManager(
      String category, BuildContext context) {
    switch (category) {
      case "New":
        return CustomerAppNewServiceAgreement(context);
      case "Extra":
        return CustomerAppNewServiceAgreement2(context);
      case "Return":
        return CustomerAppNewServiceAgreement3(context);
      case "Lost":
        return CustomerAppNewServiceAgreement4(context);
      case "Cancel":
        return CustomerAppNewServiceAgreement5(context);
      default:
        return CustomerAppNewServiceAgreement6(context);
    }
  }
}

List<String> Services = [
  "Deposit",
  "Facility",
];

Widget CustomerAppNewServiceAgreement(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<CustomerProvider>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: 1,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              // provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: 'Deposit',
                          fontSize: font14,
                          fontweight: wt600,
                          color: black1111),
                      Row(
                        children: [
                          Text_Widget(
                              text: '3',
                              fontSize: font14,
                              fontweight: wt600,
                              color: black1111),
                          const SizedBox(width: 10),
                          const Text(" | ",
                              style: TextStyle(color: Colors.grey)),
                          const SizedBox(width: 5),
                          Text_Widget(
                              text: '40 AED',
                              fontSize: font14,
                              fontweight: wt600,
                              color: Colors.black),
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT3,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: 'Facility',
                          fontSize: font14,
                          fontweight: wt600,
                          color: black1111),
                      Row(
                        children: [
                          Text_Widget(
                              text: '2',
                              fontSize: font14,
                              fontweight: wt600,
                              color: black1111),
                          const SizedBox(width: 10),
                          const Text(" | ",
                              style: TextStyle(color: Colors.grey)),
                          const SizedBox(width: 5),
                          Text_Widget(
                              text: '   0 AED',
                              fontSize: font14,
                              fontweight: wt600,
                              color: Colors.black),
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            "assets/images/user.png",
                            scale: 4,
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Text_Widget(
                            text: "Rahman Ali",
                            fontSize: font12,
                            color: Colors.black,
                          )
                        ],
                      ),
                      Text_Widget(
                        text: '08/06/2024',
                        fontSize: font12,
                        fontweight: wt500,
                        color: grey5454,
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.black, width: 0.5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/export.png",
                          scale: 3,
                        ),
                        SizedBox(
                          width: 7,
                        ),
                        Text_Widget(
                          text: "Agrement PDF",
                          fontSize: 13,
                          fontweight: wt500,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget CustomerAppNewServiceAgreement2(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<CustomerProvider>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Services.length,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              // provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: Services[index],
                          fontSize: font14,
                          fontweight: wt600,
                          color: Colors.black),
                      Row(
                        children: [
                          Text_Widget(
                              text: '1',
                              fontSize: font14,
                              fontweight: wt600,
                              color: Colors.black),
                          const SizedBox(width: 10),
                          const Text(" | ",
                              style: TextStyle(color: Colors.grey)),
                          const SizedBox(width: 5),
                          Text_Widget(
                              text: '20 AED',
                              fontSize: font14,
                              fontweight: wt600,
                              color: Colors.black),
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            "assets/images/user.png",
                            scale: 4,
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Text_Widget(
                            text: "Rahman Ali",
                            fontSize: font12,
                            color: Colors.black,
                          )
                        ],
                      ),
                      Text_Widget(
                        text: '08/06/2024',
                        fontSize: font12,
                        fontweight: wt500,
                        color: grey5454,
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.black, width: 0.5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/export.png",
                          scale: 3,
                        ),
                        SizedBox(
                          width: 7,
                        ),
                        Text_Widget(
                          text: "Agrement PDF",
                          fontSize: 13,
                          fontweight: wt500,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget CustomerAppNewServiceAgreement3(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<CustomerProvider>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: 1,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              // provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Return",
                          fontSize: font14,
                          fontweight: wt600,
                          color: Colors.black),
                      Row(
                        children: [
                          Text_Widget(
                              text: '1',
                              fontSize: font14,
                              fontweight: wt600,
                              color: Colors.black),
                          const SizedBox(width: 10),
                          const Text(" | ",
                              style: TextStyle(color: Colors.grey)),
                          const SizedBox(width: 5),
                          Text_Widget(
                              text: '0 AED',
                              fontSize: font14,
                              fontweight: wt600,
                              color: Colors.black),
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            "assets/images/user.png",
                            scale: 4,
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Text_Widget(
                            text: "Rahman Ali",
                            fontSize: font12,
                            color: Colors.black,
                          )
                        ],
                      ),
                      Text_Widget(
                        text: '08/06/2024',
                        fontSize: font12,
                        fontweight: wt500,
                        color: grey5454,
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.black, width: 0.5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/export.png",
                          scale: 3,
                        ),
                        SizedBox(
                          width: 7,
                        ),
                        Text_Widget(
                          text: "Agrement PDF",
                          fontSize: 13,
                          fontweight: wt500,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget CustomerAppNewServiceAgreement4(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<CustomerProvider>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: 1,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              // provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Lost",
                          fontSize: font14,
                          fontweight: wt600,
                          color: Colors.black),
                      Row(
                        children: [
                          Text_Widget(
                              text: '1',
                              fontSize: font14,
                              fontweight: wt600,
                              color: Colors.black),
                          const SizedBox(width: 10),
                          const Text(" | ",
                              style: TextStyle(color: Colors.grey)),
                          const SizedBox(width: 5),
                          Text_Widget(
                              text: '-20 AED',
                              fontSize: font14,
                              fontweight: wt600,
                              color: Colors.red),
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            "assets/images/user.png",
                            scale: 4,
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Text_Widget(
                            text: "Rahman Ali",
                            fontSize: font12,
                            color: Colors.black,
                          )
                        ],
                      ),
                      Text_Widget(
                        text: '08/06/2024',
                        fontSize: font12,
                        fontweight: wt500,
                        color: grey5454,
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.black, width: 0.5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/export.png",
                          scale: 3,
                        ),
                        SizedBox(
                          width: 7,
                        ),
                        Text_Widget(
                          text: "Agrement PDF",
                          fontSize: 13,
                          fontweight: wt500,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget CustomerAppNewServiceAgreement5(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<CustomerProvider>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: 1,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              // provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Cancel",
                          fontSize: font14,
                          fontweight: wt600,
                          color: Colors.black),
                      Row(
                        children: [
                          Text_Widget(
                              text: '5',
                              fontSize: font14,
                              fontweight: wt600,
                              color: Colors.black),
                          const SizedBox(width: 10),
                          const Text(" | ",
                              style: TextStyle(color: Colors.grey)),
                          const SizedBox(width: 5),
                          Text_Widget(
                              text: '60 AED',
                              fontSize: font14,
                              fontweight: wt600,
                              color: Colors.black),
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            "assets/images/user.png",
                            scale: 4,
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Text_Widget(
                            text: "Rahman Ali",
                            fontSize: font12,
                            color: Colors.black,
                          )
                        ],
                      ),
                      Text_Widget(
                        text: '08/06/2024',
                        fontSize: font12,
                        fontweight: wt500,
                        color: grey5454,
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.black, width: 0.5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/export.png",
                          scale: 3,
                        ),
                        SizedBox(
                          width: 7,
                        ),
                        Text_Widget(
                          text: "Agrement PDF",
                          fontSize: 13,
                          fontweight: wt500,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget CustomerAppNewServiceAgreement6(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<CustomerProvider>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: 1,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              // provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: 'Deposit',
                          fontSize: font14,
                          fontweight: wt600,
                          color: black1111),
                      Row(
                        children: [
                          Text_Widget(
                              text: '3',
                              fontSize: font14,
                              fontweight: wt600,
                              color: black1111),
                          const SizedBox(width: 10),
                          const Text(" | ",
                              style: TextStyle(color: Colors.grey)),
                          const SizedBox(width: 5),
                          Text_Widget(
                              text: '40 AED',
                              fontSize: font14,
                              fontweight: wt600,
                              color: Colors.black),
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT3,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: 'Facility',
                          fontSize: font14,
                          fontweight: wt600,
                          color: black1111),
                      Row(
                        children: [
                          Text_Widget(
                              text: '2',
                              fontSize: font14,
                              fontweight: wt600,
                              color: black1111),
                          const SizedBox(width: 10),
                          const Text(" | ",
                              style: TextStyle(color: Colors.grey)),
                          const SizedBox(width: 5),
                          Text_Widget(
                              text: '   0 AED',
                              fontSize: font14,
                              fontweight: wt600,
                              color: Colors.black),
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            "assets/images/user.png",
                            scale: 4,
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Text_Widget(
                            text: "Rahman Ali",
                            fontSize: font12,
                            color: Colors.black,
                          )
                        ],
                      ),
                      Text_Widget(
                        text: '08/06/2024',
                        fontSize: font12,
                        fontweight: wt500,
                        color: grey5454,
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.black, width: 0.5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/export.png",
                          scale: 3,
                        ),
                        SizedBox(
                          width: 7,
                        ),
                        Text_Widget(
                          text: "Agrement PDF",
                          fontSize: 13,
                          fontweight: wt500,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
