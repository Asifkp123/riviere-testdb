import 'dart:core';
import 'dart:core';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class ServiceScreenTabbar extends StatefulWidget {
  final Function(String) onCategorySelected;
  final int ServiceNew;
  final int SerivceExtra;
  final int ServiceReturn;
  final int ServiceLost;
  final int ServiceCancel;
  final String? currentSelectedCategory;

  const ServiceScreenTabbar(
      {super.key,
      required this.onCategorySelected,
      required this.ServiceNew,
      required this.SerivceExtra,
      required this.ServiceReturn,
      required this.ServiceLost,
      required this.ServiceCancel,
        this.currentSelectedCategory, });

  @override
  State<ServiceScreenTabbar> createState() => _ServiceScreenTabbarState();
}

class _ServiceScreenTabbarState extends State<ServiceScreenTabbar> {
  String selectedCategory = "New";
  @override
  void initState() {
    super.initState();
    // Use provider value if available, otherwise default to "New"
    selectedCategory = widget.currentSelectedCategory ?? "New";
  }
  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
    widget.onCategorySelected(category);
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
      // height: 45,
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            InkWell(
              onTap: () => selectCategory("New"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: width > 600 ? 40 : 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "New"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                  children: [
                    Text_Widget(
                      text: "New",
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: selectedCategory == "New"
                          ? Colors.white
                          : Colors.black,
                    ),
                    Visibility(
                      visible:
                          selectedCategory == "New" && widget.ServiceNew > 0,
                      child: Row(
                        children: [
                          sizedBoxWT10,
                          Container(
                            height: 20,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(29, 255, 255, 255),
                                borderRadius: BorderRadius.circular(10)),
                            child: Center(
                              child: Text_Widget(
                                text: widget.ServiceNew.toString(),
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: selectedCategory == "New"
                                    ? Colors
                                        .white // Change to your desired selected text color
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )),
              ),
            ),
            sizedBoxWT10,
            InkWell(
              onTap: () => selectCategory("Extra"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: width > 600 ? 40 : 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Extra"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                  children: [
                    Text_Widget(
                      text: "Extra",
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: selectedCategory == "Extra"
                          ? Colors
                              .white // Change to your desired selected text color
                          : Colors.black,
                    ),
                    Visibility(
                      visible: selectedCategory == "Extra" &&
                          widget.SerivceExtra > 0,
                      child: Row(
                        children: [
                          sizedBoxWT10,
                          Container(
                            height: 20,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(29, 255, 255, 255),
                                borderRadius: BorderRadius.circular(10)),
                            child: Center(
                              child: Text_Widget(
                                text: widget.SerivceExtra.toString(),
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: selectedCategory == "Extra"
                                    ? Colors
                                        .white // Change to your desired selected text color
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )),
              ),
            ),
            sizedBoxWT10,
            InkWell(
              onTap: () => selectCategory("Return"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: width > 600 ? 40 : 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Return"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                  children: [
                    Text_Widget(
                      text: "Return",
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: selectedCategory == "Return"
                          ? Colors
                              .white // Change to your desired selected text color
                          : Colors.black,
                    ),
                    Visibility(
                      visible: selectedCategory == "Return" &&
                          widget.ServiceReturn > 0,
                      child: Row(
                        children: [
                          sizedBoxWT10,
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(29, 255, 255, 255),
                                borderRadius: BorderRadius.circular(10)),
                            child: Center(
                              child: Text_Widget(
                                text: widget.ServiceReturn.toString(),
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: selectedCategory == "Return"
                                    ? Colors
                                        .white
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )),
              ),
            ),
            sizedBoxWT10,
            InkWell(
              onTap: () => selectCategory("Lost"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height:width > 600 ? 40 : 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Lost"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                  children: [
                    Text_Widget(
                      text: "Lost",
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: selectedCategory == "Lost"
                          ? Colors
                              .white // Change to your desired selected text color
                          : Colors.black,
                    ),
                    Visibility(
                      visible:
                          selectedCategory == "Lost" && widget.ServiceLost > 0,
                      child: Row(
                        children: [
                          sizedBoxWT10,
                          Container(
                            height: 20,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(29, 255, 255, 255),
                                borderRadius: BorderRadius.circular(10)),
                            child: Center(
                              child: Text_Widget(
                                text: widget.ServiceLost.toString(),
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: selectedCategory == "Lost"
                                    ? Colors
                                        .white // Change to your desired selected text color
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )),
              ),
            ),
            sizedBoxWT10,
            InkWell(
              onTap: () => selectCategory("Cancel"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: width > 600 ? 40 : 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Cancel" ? blue3F9D : greyF3F3,
                ),
                child: Center(
                    child: Row(
                  children: [
                    Text_Widget(
                      text: "Cancel",
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: selectedCategory == "Cancel"
                          ? Colors.white
                          : Colors.black,
                    ),
                    Visibility(
                      visible: selectedCategory == "Cancel" &&
                          widget.ServiceCancel > 0,
                      child: Row(
                        children: [
                          sizedBoxWT10,
                          Container(
                            height: 20,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(29, 255, 255, 255),
                                borderRadius: BorderRadius.circular(10)),
                            child: Center(
                              child: Text_Widget(
                                text: widget.ServiceCancel.toString(),
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: selectedCategory == "Cancel"
                                    ? Colors
                                        .white // Change to your desired selected text color
                                    : Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}



/// driver


class ServiceScreenTabbarDriver extends StatefulWidget {
  final Function(String) onCategorySelected;
  final int ServiceNew;
  final int SerivceExtra;
  final int ServiceReturn;
  final int ServiceLost;
  final int ServiceCancel;

  const ServiceScreenTabbarDriver(
      {super.key,
        required this.onCategorySelected,
        required this.ServiceNew,
        required this.SerivceExtra,
        required this.ServiceReturn,
        required this.ServiceLost,
        required this.ServiceCancel});

  @override
  State<ServiceScreenTabbarDriver> createState() => _ServiceScreenTabbarStateDriver();
}

class _ServiceScreenTabbarStateDriver extends State<ServiceScreenTabbarDriver> {
  String selectedCategory = "New";

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
    widget.onCategorySelected(category);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final isWeb=width>600;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      height: isWeb?65:45,
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            InkWell(
              onTap: () => selectCategory("New"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: isWeb?40:27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "New"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "New",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: selectedCategory == "New"
                              ? Colors.white
                              : Colors.black,
                        ),
                        Visibility(
                          visible:
                          selectedCategory == "New" && widget.ServiceNew > 0,
                          child: Row(
                            children: [
                              sizedBoxWT10,
                              Container(
                                height: 20,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                    color: const Color.fromARGB(29, 255, 255, 255),
                                    borderRadius: BorderRadius.circular(10)),
                                child: Center(
                                  child: Text_Widget(
                                    text: widget.ServiceNew.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: selectedCategory == "New"
                                        ? Colors
                                        .white // Change to your desired selected text color
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
              ),
            ),
            sizedBoxWT20,
            InkWell(
              onTap: () => selectCategory("Extra"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: isWeb?40:27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Extra"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "Extra",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: selectedCategory == "Extra"
                              ? Colors
                              .white // Change to your desired selected text color
                              : Colors.black,
                        ),
                        Visibility(
                          visible: selectedCategory == "Extra" &&
                              widget.SerivceExtra > 0,
                          child: Row(
                            children: [
                              sizedBoxWT10,
                              Container(
                                height: 20,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                    color: const Color.fromARGB(29, 255, 255, 255),
                                    borderRadius: BorderRadius.circular(10)),
                                child: Center(
                                  child: Text_Widget(
                                    text: widget.SerivceExtra.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: selectedCategory == "Extra"
                                        ? Colors
                                        .white // Change to your desired selected text color
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
              ),
            ),
            sizedBoxWT20,
            InkWell(
              onTap: () => selectCategory("Return"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: isWeb?40:27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Return"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "Return",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: selectedCategory == "Return"
                              ? Colors
                              .white // Change to your desired selected text color
                              : Colors.black,
                        ),
                        Visibility(
                          visible: selectedCategory == "Return" &&
                              widget.ServiceReturn > 0,
                          child: Row(
                            children: [
                              sizedBoxWT10,
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                    color: const Color.fromARGB(29, 255, 255, 255),
                                    borderRadius: BorderRadius.circular(10)),
                                child: Center(
                                  child: Text_Widget(
                                    text: widget.ServiceReturn.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: selectedCategory == "Return"
                                        ? Colors
                                        .white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
              ),
            ),
            sizedBoxWT20,
            InkWell(
              onTap: () => selectCategory("Lost"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: isWeb?40:27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Lost"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "Lost",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: selectedCategory == "Lost"
                              ? Colors
                              .white // Change to your desired selected text color
                              : Colors.black,
                        ),
                        Visibility(
                          visible:
                          selectedCategory == "Lost" && widget.ServiceLost > 0,
                          child: Row(
                            children: [
                              sizedBoxWT10,
                              Container(
                                height: 20,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                    color: const Color.fromARGB(29, 255, 255, 255),
                                    borderRadius: BorderRadius.circular(10)),
                                child: Center(
                                  child: Text_Widget(
                                    text: widget.ServiceLost.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: selectedCategory == "Lost"
                                        ? Colors
                                        .white // Change to your desired selected text color
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
              ),
            ),
            sizedBoxWT20,
            InkWell(
              onTap: () => selectCategory("Cancel"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: isWeb?40:27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Cancel" ? blue3F9D : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "Cancel",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: selectedCategory == "Cancel"
                              ? Colors.white
                              : Colors.black,
                        ),
                        Visibility(
                          visible: selectedCategory == "Cancel" &&
                              widget.ServiceCancel > 0,
                          child: Row(
                            children: [
                              sizedBoxWT10,
                              Container(
                                height: 20,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                    color: const Color.fromARGB(29, 255, 255, 255),
                                    borderRadius: BorderRadius.circular(10)),
                                child: Center(
                                  child: Text_Widget(
                                    text: widget.ServiceCancel.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: selectedCategory == "Cancel"
                                        ? Colors
                                        .white // Change to your desired selected text color
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


/// execytive


class ServiceScreenTabbarExecutive extends StatefulWidget {
  final Function(String) onCategorySelected;
  final int ServiceNew;
  final int SerivceExtra;
  final int ServiceReturn;
  final int ServiceLost;
  final int ServiceCancel;

  const ServiceScreenTabbarExecutive(
      {super.key,
        required this.onCategorySelected,
        required this.ServiceNew,
        required this.SerivceExtra,
        required this.ServiceReturn,
        required this.ServiceLost,
        required this.ServiceCancel});

  @override
  State<ServiceScreenTabbarExecutive> createState() => _ServiceScreenTabbarStateExecutive();
}

class _ServiceScreenTabbarStateExecutive extends State<ServiceScreenTabbarExecutive> {
  String selectedCategory = "New";

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
    widget.onCategorySelected(category);
  }
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final isWeb=width>600;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      height: isWeb?65:45,
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      width: double.infinity,
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: () => selectCategory("New"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: isWeb?40:27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "New"
                      ? blue3F9D
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text_Widget(
                          text: "New",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: selectedCategory == "New"
                              ? Colors.white
                              : Colors.black,
                        ),
                        Visibility(
                          visible:
                          selectedCategory == "New" && widget.ServiceNew > 0,
                          child: Row(
                            children: [
                              sizedBoxWT10,
                              Container(
                                height: 20,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                    color: const Color.fromARGB(29, 255, 255, 255),
                                    borderRadius: BorderRadius.circular(10)),
                                child: Center(
                                  child: Text_Widget(
                                    text: widget.ServiceNew.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: selectedCategory == "New"
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
              ),
            ),
          ),
          sizedBoxWT20,
          Expanded(
            child: InkWell(
              onTap: () => selectCategory("Extra"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: isWeb?40:27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Extra"
                      ? blue3F9D
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text_Widget(
                          text: "Extra",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: selectedCategory == "Extra"
                              ? Colors.white
                              : Colors.black,
                        ),
                        Visibility(
                          visible: selectedCategory == "Extra" &&
                              widget.SerivceExtra > 0,
                          child: Row(
                            children: [
                              sizedBoxWT10,
                              Container(
                                height: 20,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                    color: const Color.fromARGB(29, 255, 255, 255),
                                    borderRadius: BorderRadius.circular(10)),
                                child: Center(
                                  child: Text_Widget(
                                    text: widget.SerivceExtra.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: selectedCategory == "Extra"
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
              ),
            ),
          ),
          sizedBoxWT20,
          Expanded(
            child: InkWell(
              onTap: () => selectCategory("Return"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: isWeb?40:27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Return"
                      ? blue3F9D
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text_Widget(
                          text: "Return",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: selectedCategory == "Return"
                              ? Colors.white
                              : Colors.black,
                        ),
                        Visibility(
                          visible: selectedCategory == "Return" &&
                              widget.ServiceReturn > 0,
                          child: Row(
                            children: [
                              sizedBoxWT10,
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                    color: const Color.fromARGB(29, 255, 255, 255),
                                    borderRadius: BorderRadius.circular(10)),
                                child: Center(
                                  child: Text_Widget(
                                    text: widget.ServiceReturn.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: selectedCategory == "Return"
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
              ),
            ),
          ),
        ],
      ),
    );
  }}