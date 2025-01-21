import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
// Import the provider
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/service_agreement_cancel.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/service_agreement_extra.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/service_agreement_lost.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/service_agreement_return.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/service_agreements_new.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/widget/service_screen_tabbar.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';

class TabBarServiceAgreementDriver extends StatelessWidget {
  const TabBarServiceAgreementDriver({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Consumer<DriverProvider>(
          builder: (context, categoryProvider, child) {
            return Column(
              children: [
                ServiceScreenTabbarDriver(
                  onCategorySelected: (category) {
                    categoryProvider.setSelectedCategory(category);
                  },
                  ServiceNew: 1,
                  SerivceExtra: 6,
                  ServiceReturn: 5,
                  ServiceLost: 2,
                  ServiceCancel: 3,
                ),
                sizedBoxHT10,
                Expanded(
                  child: getContentForSelectedCategoryDriver(
                      categoryProvider.selectedCategory),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget getContentForSelectedCategoryDriver(String category) {
    switch (category) {
      case "New":
        return ServiceAgrementsNew(); // Replace with your actual widget for Pending orders
      case "Extra":
        return ServiceAgrementExtra(); // Replace with your actual widget for Completed orders
      case "Return":
        return ServiceAgrementReturn();
      case "Lost":
        return ServiceAgrementLost();
      case "Cancel":
        return ServiceAgrementCancel(); // Replace with your actual widget for Cancelled orders
      default:
        return ServiceAgrementsNew(); // Fallback content
    }
  }
}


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
  State<ServiceScreenTabbarDriver> createState() => _ServiceScreenTabbarDriverState();
}

class _ServiceScreenTabbarDriverState extends State<ServiceScreenTabbarDriver> {
  String selectedCategory = "New";

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
    widget.onCategorySelected(category);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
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
            InkWell(
              onTap: () => selectCategory("New"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 27,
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
                height: 27,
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
              onTap: () => selectCategory("Return"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 27,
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
                height: 27,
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
                height: 27,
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
