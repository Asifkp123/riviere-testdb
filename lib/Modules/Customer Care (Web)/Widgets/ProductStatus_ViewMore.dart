import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ProductStatus_ViewMore extends StatefulWidget {
  const ProductStatus_ViewMore({super.key});

  @override
  State<ProductStatus_ViewMore> createState() => _ProductStatus_ViewMoreState();
}

class _ProductStatus_ViewMoreState extends State<ProductStatus_ViewMore> {
  bool _isDropdownVisible = false;

  void _toggleDropdown() {
    setState(() {
      _isDropdownVisible = !_isDropdownVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 10),
      child: Column(
        children: [
          _isDropdownVisible
              ?
              //  sizedBoxHT25,
              // if (_isDropdownVisible)

              Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: "Product Status",
                          fontSize: font14,
                          fontweight: wt600,
                          color: black1111,
                        ),
                        InkWell(
                          onTap: _toggleDropdown,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _isDropdownVisible
                                  ? Row(
                                      children: [
                                        Text_Widget(
                                          text: "View Less",
                                          fontSize: font11,
                                          fontweight: wt500,
                                          color: blue3F9D,
                                        ),
                                        Icon(
                                          Icons.keyboard_arrow_up,
                                          color: blue3F9D,
                                          size: 12,
                                        ),
                                      ],
                                    )
                                  : Row(
                                      children: [
                                        Text_Widget(
                                          text: "View More",
                                          fontSize: font11,
                                          fontweight: wt500,
                                          color: blue3F9D,
                                        ),
                                        Icon(
                                          Icons.keyboard_arrow_down,
                                          color: blue3F9D,
                                          size: 12,
                                        ),
                                      ],
                                    ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    //1st Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Stack(
                          children: [
                            Container(
                              height: height / 9,
                              width: width / 4.5,
                              decoration: BoxDecoration(
                                  color: whiteF4F4,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 5),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 15),
                                      child: CircleAvatar(
                                        backgroundColor: whiteFFFF,
                                        radius: 23,
                                        child: Image.asset(
                                          "assets/Bottle.png",
                                          scale: 6,
                                        ),
                                      ),
                                    ),
                                    Column(
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 20),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  sizedBoxWT40,
                                                  Text_Widget(
                                                    text: "Issued",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: "Return",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: "Net",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  )
                                                ],
                                              ),
                                              sizedBoxHT3,
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                    text: "Deposit",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT5,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "5",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "5",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT3,
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                    text: "Facility",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT8,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "5",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "5",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        sizedBoxHT20,
                                        Text_Widget(
                                          text: "Total",
                                          fontSize: font9,
                                          color: grey5454,
                                          fontweight: wt500,
                                        ),
                                        sizedBoxHT5,
                                        Text_Widget(
                                          text: "32.5\nAED",
                                          fontSize: font10,
                                          color: blue3F9D,
                                          fontweight: wt600,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              left: width / 72,
                              top: width / 350,
                              child: Container(
                                height: height / 55,
                                width: width / 10,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(15)),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Five Gallon Bottle",
                                    fontSize: font10,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Stack(
                          children: [
                            Container(
                              height: height / 9,
                              width: width / 4.5,
                              decoration: BoxDecoration(
                                  color: whiteF4F4,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 5),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 15),
                                      child: CircleAvatar(
                                        backgroundColor: whiteFFFF,
                                        radius: 23,
                                        child: Image.asset(
                                          "assets/Bottle.png",
                                          scale: 6,
                                        ),
                                      ),
                                    ),
                                    Column(
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 20),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  sizedBoxWT40,
                                                  Text_Widget(
                                                    text: "Issued",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: "Return",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: "Net",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  )
                                                ],
                                              ),
                                              sizedBoxHT3,
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                    text: "facility",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT8,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT3,
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                    text: "Sale",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT20,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "1",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        sizedBoxHT20,
                                        Text_Widget(
                                          text: "Total",
                                          fontSize: font9,
                                          color: grey5454,
                                          fontweight: wt500,
                                        ),
                                        sizedBoxHT5,
                                        Text_Widget(
                                          text: " 30\nAED",
                                          fontSize: font10,
                                          color: blue3F9D,
                                          fontweight: wt600,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              left: width / 72,
                              top: width / 350,
                              child: Container(
                                height: height / 55,
                                width: width / 10,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(15)),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Mini Water Dispenser",
                                    fontSize: font10,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    sizedBoxHT20,
                    //2nd Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Stack(
                          children: [
                            Container(
                              height: height / 9,
                              width: width / 4.5,
                              decoration: BoxDecoration(
                                  color: whiteF4F4,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 5),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 15),
                                      child: CircleAvatar(
                                        backgroundColor: whiteFFFF,
                                        radius: 23,
                                        child: Image.asset(
                                          "assets/Bottle.png",
                                          scale: 6,
                                        ),
                                      ),
                                    ),
                                    Column(
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 20),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  sizedBoxWT40,
                                                  Text_Widget(
                                                    text: "Issued",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: "Return",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: "Net",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  )
                                                ],
                                              ),
                                              sizedBoxHT3,
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                    text: "facility",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT8,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT3,
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                    text: "Sale",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT20,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        sizedBoxHT20,
                                        Text_Widget(
                                          text: "Total",
                                          fontSize: font9,
                                          color: grey5454,
                                          fontweight: wt500,
                                        ),
                                        sizedBoxHT5,
                                        Text_Widget(
                                          text: "000\nAED",
                                          fontSize: font10,
                                          color: blue3F9D,
                                          fontweight: wt600,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              left: width / 72,
                              top: width / 350,
                              child: Container(
                                height: height / 55,
                                width: width / 10,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(15)),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Hot & cool Dispenser",
                                    fontSize: font10,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Stack(
                          children: [
                            Container(
                              height: height / 9,
                              width: width / 4.5,
                              decoration: BoxDecoration(
                                  color: whiteF4F4,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 5),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 15),
                                      child: CircleAvatar(
                                        backgroundColor: whiteFFFF,
                                        radius: 23,
                                        child: Image.asset(
                                          "assets/manual pump.png",
                                          scale: 4,
                                        ),
                                      ),
                                    ),
                                    Column(
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 20),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  sizedBoxWT40,
                                                  Text_Widget(
                                                    text: "Issued",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: "Return",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: "Net",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  )
                                                ],
                                              ),
                                              sizedBoxHT3,
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                    text: "facility",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT8,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT3,
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                    text: "Sale",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT20,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        sizedBoxHT20,
                                        Text_Widget(
                                          text: "Total",
                                          fontSize: font9,
                                          color: grey5454,
                                          fontweight: wt500,
                                        ),
                                        sizedBoxHT5,
                                        Text_Widget(
                                          text: " 000\nAED",
                                          fontSize: font10,
                                          color: blue3F9D,
                                          fontweight: wt600,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              left: width / 72,
                              top: width / 350,
                              child: Container(
                                height: height / 55,
                                width: width / 10,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(15)),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Manual Pump",
                                    fontSize: font10,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    //2nd Row

                    //3rd row
                    sizedBoxHT20,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Stack(
                          children: [
                            Container(
                              height: height / 9,
                              width: width / 4.5,
                              decoration: BoxDecoration(
                                  color: whiteF4F4,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 5),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 15),
                                      child: CircleAvatar(
                                        backgroundColor: whiteFFFF,
                                        radius: 23,
                                        child: Image.asset(
                                          "assets/bottleRak.png",
                                          scale: 4,
                                        ),
                                      ),
                                    ),
                                    Column(
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 20),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  sizedBoxWT40,
                                                  Text_Widget(
                                                    text: "Issued",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: "Return",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: "Net",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  )
                                                ],
                                              ),
                                              sizedBoxHT3,
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                    text: "facility",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT8,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT3,
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                    text: "Sale",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT20,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        sizedBoxHT20,
                                        Text_Widget(
                                          text: "Total",
                                          fontSize: font9,
                                          color: grey5454,
                                          fontweight: wt500,
                                        ),
                                        sizedBoxHT5,
                                        Text_Widget(
                                          text: "000\nAED",
                                          fontSize: font10,
                                          color: blue3F9D,
                                          fontweight: wt600,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              left: width / 72,
                              top: width / 350,
                              child: Container(
                                height: height / 55,
                                width: width / 25,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(15)),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Rak",
                                    fontSize: font10,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Stack(
                          children: [
                            Container(
                              height: height / 9,
                              width: width / 4.5,
                              decoration: BoxDecoration(
                                  color: whiteF4F4,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 5),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 15),
                                      child: CircleAvatar(
                                        backgroundColor: whiteFFFF,
                                        radius: 23,
                                        // child: Image.asset(
                                        //   "",
                                        //   scale: 4,
                                        // ),
                                      ),
                                    ),
                                    Column(
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 20),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  sizedBoxWT40,
                                                  Text_Widget(
                                                    text: "Issued",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: "Return",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: "Net",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  )
                                                ],
                                              ),
                                              sizedBoxHT3,
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                    text: "facility",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT8,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT3,
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                    text: "Sale",
                                                    fontSize: font9,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                  sizedBoxWT20,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT15,
                                                  Container(
                                                    width: width / 52,
                                                    decoration: BoxDecoration(
                                                        color: whiteFFFF),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "0",
                                                        fontSize: font9,
                                                        color: grey5454,
                                                        fontweight: wt500,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        sizedBoxHT20,
                                        Text_Widget(
                                          text: "Total",
                                          fontSize: font9,
                                          color: grey5454,
                                          fontweight: wt500,
                                        ),
                                        sizedBoxHT5,
                                        Text_Widget(
                                          text: " 000\nAED",
                                          fontSize: font10,
                                          color: blue3F9D,
                                          fontweight: wt600,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              left: width / 72,
                              top: width / 350,
                              child: Container(
                                height: height / 55,
                                width: width / 20,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(15)),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Other",
                                    fontSize: font10,
                                    fontweight: wt500,
                                    color: black1111,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                )
              : Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: "Product Status",
                          fontSize: font14,
                          fontweight: wt600,
                          color: black1111,
                        ),
                        InkWell(
                          onTap: _toggleDropdown,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _isDropdownVisible
                                  ? Row(
                                      children: [
                                        Text_Widget(
                                          text: "View Less",
                                          fontSize: font11,
                                          fontweight: wt500,
                                          color: blue3F9D,
                                        ),
                                        Icon(
                                          Icons.keyboard_arrow_up,
                                          color: blue3F9D,
                                          size: 12,
                                        ),
                                      ],
                                    )
                                  : Row(
                                      children: [
                                        Text_Widget(
                                          text: "View More",
                                          fontSize: font11,
                                          fontweight: wt500,
                                          color: blue3F9D,
                                        ),
                                        Icon(
                                          Icons.keyboard_arrow_down,
                                          color: blue3F9D,
                                          size: 12,
                                        ),
                                      ],
                                    ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                    "assets/bottle_Img.png",
                                    scale: 3,
                                  ),
                                  Text_Widget(
                                    text: "05",
                                    fontSize: font18,
                                    color: black1111,
                                    fontweight: wt600,
                                  )
                                ],
                              ),
                              Text_Widget(
                                text: "Five Gallon",
                                fontSize: font9,
                                color: black1111,
                                fontweight: wt400,
                              )
                            ],
                          ),
                          Column(
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                    "assets/dispenser_Img.png",
                                    scale: 3,
                                  ),
                                  Text_Widget(
                                    text: "02",
                                    fontSize: font18,
                                    color: black1111,
                                    fontweight: wt600,
                                  )
                                ],
                              ),
                              Text_Widget(
                                text: "Mini Water Dispenser",
                                fontSize: font9,
                                color: black1111,
                                fontweight: wt400,
                              )
                            ],
                          ),
                          Column(
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                    "assets/hot&Cool Dispenser.png",
                                    scale: 5,
                                  ),
                                  Text_Widget(
                                    text: "03",
                                    fontSize: font18,
                                    color: black1111,
                                    fontweight: wt600,
                                  )
                                ],
                              ),
                              Text_Widget(
                                text: "Hot & Cool Dispenser ",
                                fontSize: font9,
                                color: black1111,
                                fontweight: wt400,
                              )
                            ],
                          ),
                          Column(
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                    "assets/manual pump.png",
                                    scale: 5,
                                  ),
                                  sizedBoxWT5,
                                  Text_Widget(
                                    text: "00",
                                    fontSize: font18,
                                    color: black1111,
                                    fontweight: wt600,
                                  )
                                ],
                              ),
                              Text_Widget(
                                text: "Manual Pump",
                                fontSize: font9,
                                color: black1111,
                                fontweight: wt400,
                              )
                            ],
                          ),
                          Column(
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                    "assets/bottleRak.png",
                                    scale: 5,
                                  ),
                                  Text_Widget(
                                    text: "01",
                                    fontSize: font18,
                                    color: black1111,
                                    fontweight: wt600,
                                  )
                                ],
                              ),
                              Text_Widget(
                                text: "Bottle Rak",
                                fontSize: font9,
                                color: black1111,
                                fontweight: wt400,
                              )
                            ],
                          ),
                          Column(
                            children: [
                              Text_Widget(
                                text: "00",
                                fontSize: font18,
                                color: black1111,
                                fontweight: wt600,
                              ),
                              Text_Widget(
                                text: "Other",
                                fontSize: font9,
                                color: black1111,
                                fontweight: wt400,
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                )
        ],
      ),
    );
  }
}
