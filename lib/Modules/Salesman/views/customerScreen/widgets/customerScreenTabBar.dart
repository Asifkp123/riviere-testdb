import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/buttonWidgets/basicButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CustomerScreenTabBar extends StatefulWidget {
  final Function(String) onCategorySelected; // Callback for category selection
  final int CustomerCount;
  final int EnqiriesCount;
  final int SalesCount;
  final int Follow_UpCount;
  const CustomerScreenTabBar(
      {super.key,
      required this.onCategorySelected,
      required this.CustomerCount,
      required this.EnqiriesCount,
      required this.SalesCount,
      required this.Follow_UpCount});

  @override
  _CustomerScreenTabBarState createState() => _CustomerScreenTabBarState();
}

class _CustomerScreenTabBarState extends State<CustomerScreenTabBar> {
  String selectedCategory = "Customers"; // Default selected category

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category; // Update the selected category
    });
    widget.onCategorySelected(category); // Notify parent about selection
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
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
            sizedBoxWT10,
            InkWell(
              onTap: () => selectCategory("Customers"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Customers"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                  children: [
                    Text_Widget(
                      text: "Customers",
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: selectedCategory == "Customers"
                          ? Colors
                              .white // Change to your desired selected text color
                          : Colors.black,
                    ),
                    Visibility(
                      visible: selectedCategory == "Customers" &&
                          widget.CustomerCount > 0,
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
                                text: widget.CustomerCount.toString(),
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: selectedCategory == "Customers"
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
              onTap: () => selectCategory("Enqiries"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Enqiries"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                  children: [
                    Text_Widget(
                      text: "Enqiries",
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: selectedCategory == "Enqiries"
                          ? Colors
                              .white // Change to your desired selected text color
                          : Colors.black,
                    ),
                    Visibility(
                      visible: selectedCategory == "Enqiries" &&
                          widget.EnqiriesCount > 0,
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
                                text: widget.EnqiriesCount.toString(),
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: selectedCategory == "Enqiries"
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
              onTap: () => selectCategory("Sales"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Sales"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                  children: [
                    Text_Widget(
                      text: "Sales",
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: selectedCategory == "Sales"
                          ? Colors
                              .white // Change to your desired selected text color
                          : Colors.black,
                    ),
                    Visibility(
                      visible:
                          selectedCategory == "Sales" && widget.SalesCount > 0,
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
                                text: widget.SalesCount.toString(),
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: selectedCategory == "Sales"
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
              onTap: () => selectCategory("Follow-Up"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Follow-Up"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                  children: [
                    Text_Widget(
                      text: "Follow-Up",
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: selectedCategory == "Follow-Up"
                          ? Colors
                              .white // Change to your desired selected text color
                          : Colors.black,
                    ),
                    Visibility(
                      visible: selectedCategory == "Follow-Up" &&
                          widget.Follow_UpCount > 0,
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
                                text: widget.Follow_UpCount.toString(),
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: selectedCategory == "Follow-Up"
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
          ],
        ),
      ),
    );
  }
}
