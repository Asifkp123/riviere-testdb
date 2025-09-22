import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class ServiceTechnicianTabBarScreen extends StatefulWidget {
  final Function(String) onCategorySelected;
  final int ServiceTechAll;
  final int SerivceTechPickedUp;
  final int ServiceTechAwaitingApproval;
  final int ServiceTechPending;
  final int ServiceTechInProgress;
  final int ServiceTechPostPoned;
  final int ServiceTechServiced;
  final int ServiceTechReturn;
  final int ServiceTechCompleted;
  late  String  selectedCategory;
  bool isSale;

   ServiceTechnicianTabBarScreen(
      {super.key,
        required this.onCategorySelected,
        required this.ServiceTechAll,
        required this.SerivceTechPickedUp,
        required this.ServiceTechAwaitingApproval,
        required this.ServiceTechPending,
        required this.ServiceTechInProgress,
        required this.ServiceTechPostPoned,
        required this.ServiceTechServiced,
        required this.ServiceTechReturn,
        required this.ServiceTechCompleted,
        required this.selectedCategory,
        required this.isSale,
      });

  @override
  State<ServiceTechnicianTabBarScreen> createState() => _ServiceTechnicianTabBarScreenState();
}

class _ServiceTechnicianTabBarScreenState extends State<ServiceTechnicianTabBarScreen> {
  // String selectedCategory = "All";
  //
  void selectCategory(String category) {
    setState(() {
      widget.selectedCategory = category;
      print(widget.selectedCategory+"tedtxtddttd");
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
              onTap: () => selectCategory("All"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: widget.selectedCategory == "All"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "All",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: widget.selectedCategory == "All"
                              ? Colors.white
                              : Colors.black,
                        ),
                        Visibility(
                          visible:
                          widget.selectedCategory == "All" && widget.ServiceTechAll > 0,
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
                                    text: widget.ServiceTechAll.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: widget.selectedCategory == "All"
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
              onTap: () => selectCategory("Picked Up"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: widget.selectedCategory == "Picked Up"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "Picked Up",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: widget.selectedCategory == "Picked Up"
                              ? Colors
                              .white // Change to your desired selected text color
                              : Colors.black,
                        ),
                        Visibility(
                          visible: widget.selectedCategory == "Picked Up" &&
                              widget.SerivceTechPickedUp > 0,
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
                                    text: widget.SerivceTechPickedUp.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: widget.selectedCategory == "Picked Up"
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
          
            widget.isSale?
            InkWell(
              onTap: () => selectCategory("Awaiting Approval"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: widget.selectedCategory == "Awaiting Approval"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "Awaiting Approval",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: widget.selectedCategory == "Awaiting Approval"
                              ? Colors
                              .white // Change to your desired selected text color
                              : Colors.black,
                        ),
                        Visibility(
                          visible: widget.selectedCategory == "Awaiting Approval" &&
                              widget.ServiceTechAwaitingApproval > 0,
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
                                    text: widget.ServiceTechAwaitingApproval.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: widget.selectedCategory == "Awaiting Approval"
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
            ):SizedBox.shrink(),
            InkWell(
              onTap: () => selectCategory("Pending"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: widget.selectedCategory == "Pending"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "Pending",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: widget.selectedCategory == "Pending"
                              ? Colors
                              .white // Change to your desired selected text color
                              : Colors.black,
                        ),
                        Visibility(
                          visible: widget.selectedCategory == "Pending" &&
                              widget.ServiceTechPending > 0,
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
                                    text: widget.ServiceTechPending.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: widget.selectedCategory == "Pending"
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
              onTap: () => selectCategory("In Progress"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: widget.selectedCategory == "In Progress"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "In Progress",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: widget.selectedCategory == "In Progress"
                              ? Colors
                              .white // Change to your desired selected text color
                              : Colors.black,
                        ),
                        Visibility(
                          visible:
                          widget.selectedCategory == "In Progress" && widget.ServiceTechInProgress > 0,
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
                                    text: widget.ServiceTechInProgress.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: widget.selectedCategory == "In Progress"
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
              onTap: () => selectCategory("Postponed"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: widget.selectedCategory == "Postponed" ? blue3F9D : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "Postponed",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: widget.selectedCategory == "Postponed"
                              ? Colors.white
                              : Colors.black,
                        ),
                        Visibility(
                          visible: widget.selectedCategory == "Postponed" &&
                              widget.ServiceTechPostPoned > 0,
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
                                    text: widget.ServiceTechPostPoned.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: widget.selectedCategory == "Postponed"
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
              onTap: () => selectCategory("Serviced"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: widget.selectedCategory == "Serviced" ? blue3F9D : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "Serviced",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: widget.selectedCategory == "Serviced"
                              ? Colors.white
                              : Colors.black,
                        ),
                        Visibility(
                          visible: widget.selectedCategory == "Serviced" &&
                              widget.ServiceTechServiced > 0,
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
                                    text: widget.ServiceTechServiced.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: widget.selectedCategory == "Serviced"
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
                height: 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: widget.selectedCategory == "Return" ? blue3F9D : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "Return",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: widget.selectedCategory == "Return"
                              ? Colors.white
                              : Colors.black,
                        ),
                        Visibility(
                          visible: widget.selectedCategory == "Return" &&
                              widget.ServiceTechReturn > 0,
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
                                    text: widget.ServiceTechReturn.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: widget.selectedCategory == "Return"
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

            // sizedBoxWT10,
            // InkWell(
            //   onTap: () => selectCategory("Completed"),
            //   child: Container(
            //     padding: const EdgeInsets.symmetric(horizontal: 15),
            //     height: 27,
            //     decoration: BoxDecoration(
            //       borderRadius: BorderRadius.circular(7),
            //       color: widget.selectedCategory == "Completed" ? blue3F9D : greyF3F3,
            //     ),
            //     child: Center(
            //         child: Row(
            //           children: [
            //             Text_Widget(
            //               text: "Completed",
            //               fontSize: 12,
            //               fontweight: FontWeight.w400,
            //               color: widget.selectedCategory == "Completed"
            //                   ? Colors.white
            //                   : Colors.black,
            //             ),
            //             Visibility(
            //               visible: widget.selectedCategory == "Completed" &&
            //                   widget.ServiceTechCompleted > 0,
            //               child: Row(
            //                 children: [
            //                   sizedBoxWT10,
            //                   Container(
            //                     height: 20,
            //                     padding: const EdgeInsets.symmetric(
            //                       horizontal: 10,
            //                     ),
            //                     decoration: BoxDecoration(
            //                         color: const Color.fromARGB(29, 255, 255, 255),
            //                         borderRadius: BorderRadius.circular(10)),
            //                     child: Center(
            //                       child: Text_Widget(
            //                         text: widget.ServiceTechCompleted.toString(),
            //                         fontSize: 12,
            //                         fontweight: FontWeight.w400,
            //                         color: widget.selectedCategory == "Completed"
            //                             ? Colors
            //                             .white // Change to your desired selected text color
            //                             : Colors.black,
            //                       ),
            //                     ),
            //                   ),
            //                 ],
            //               ),
            //             ),
            //           ],
            //         )),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}

// class ServiceTechTabBar2 extends StatelessWidget {
//   final List<String> categories;
//   final String selectedCategory;
//   final Function(String) onCategorySelected;
//   final Color selectedColor;
//   final Color unselectedColor;
//   final double borderRadius;
//   final double tabPadding;
//   final TextStyle? selectedTextStyle;
//   final TextStyle? unselectedTextStyle;
//
//   const ServiceTechTabBar2({
//     super.key,
//     required this.categories,
//     required this.selectedCategory,
//     required this.onCategorySelected,
//     this.selectedColor =   blue3F9D,
//     this.unselectedColor = whiteFFFF,
//     this.borderRadius = 8.0,
//     this.tabPadding = 12.0,
//     this.selectedTextStyle,
//     this.unselectedTextStyle,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: categories.map((category) {
//           final bool isSelected = selectedCategory == category;
//
//           return Flexible(
//             child: GestureDetector(
//               onTap: () => onCategorySelected(category),
//               child: Container(
//                 padding: EdgeInsets.symmetric(vertical: tabPadding),
//                 decoration: BoxDecoration(
//                   color: isSelected ? selectedColor : unselectedColor,
//                   borderRadius: BorderRadius.circular(borderRadius),
//                 ),
//                 child: Center(
//                   child: Text(
//                     category,
//                     style: isSelected
//                         ? selectedTextStyle ??
//                         const TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                         )
//                         : unselectedTextStyle ??
//                         const TextStyle(
//                           color: Colors.black,
//                           fontWeight: FontWeight.normal,
//                         ),
//                   ),
//                 ),
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }
// }

class ServiceTechTabBar2 extends StatelessWidget {
  final String firstCategory;
  final String secondCategory;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final Color selectedColor;
  final Color unselectedColor;
  final double borderRadius;
  final double tabPadding;

  final TextStyle? selectedTextStyle;
  final TextStyle? unselectedTextStyle;


  const ServiceTechTabBar2({
    super.key,
    required this.firstCategory,
    required this.secondCategory,
    required this.selectedCategory,
    required this.onCategorySelected,
    this.selectedColor = blue3F9D,
    this.unselectedColor = whiteFFFF,
    this.borderRadius = 13.0,
    this.tabPadding = 12.0,
    this.selectedTextStyle,
    this.unselectedTextStyle,


  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // First Button
        Flexible(
          child: GestureDetector(
            onTap: () => onCategorySelected(firstCategory),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: tabPadding),
              decoration: BoxDecoration(
                color: selectedCategory == firstCategory ? selectedColor : unselectedColor,
                borderRadius: BorderRadius.circular(borderRadius),
              ),
              child: Center(
                child: Text(
                  firstCategory,
                  style: selectedCategory == firstCategory
                      ? selectedTextStyle ??
                       GoogleFonts.poppins(
                         fontSize: 13,
                        color: Colors.white,
                        fontWeight: FontWeight.w400
                      )
                      : unselectedTextStyle ??
                      GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: blue3F9D,
                      ),
                ),
              ),
            ),
          ),
        ),

        // Add space between buttons
        SizedBox(width: 6,),

        // Second Button
        Flexible(
          child: GestureDetector(
            onTap: () => onCategorySelected(secondCategory),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: tabPadding),
              decoration: BoxDecoration(
                color: selectedCategory == secondCategory ? selectedColor : unselectedColor,
                borderRadius: BorderRadius.circular(borderRadius),
              ),
              child: Center(
                child: Text(
                  secondCategory,
                  style: selectedCategory == secondCategory
                      ? selectedTextStyle ??
                      const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      )
                      : unselectedTextStyle ??
                      const TextStyle(
                        color: Colors.black,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

