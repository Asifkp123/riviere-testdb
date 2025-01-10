// import 'package:flutter/material.dart';
//
// import '../../../../../Constants/myColors.dart';
// import '../../../../../Widgets/textWidget/texts_Widget.dart';
// import '../../../widget/containerWidget.dart';
// class PreviousVacationScreen extends StatelessWidget {
//   const PreviousVacationScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     List<String>fromDate=[
//       "22-11-2024",
//       "22-11-2024",
//       "22-11-2024",
//       "22-11-2024",
//     ];
//     List<String> toDate=[
//       "10-12-2024",
//       "10-12-2024",
//       "10-12-2024",
//       "10-12-2024",
//     ];
//     List<String> currentDate=[
//       "06-07-2024",
//       "06-07-2024",
//       "06-07-2024",
//       "06-07-2024",
//     ];
//     List<String>days=[
//       "19 Days",
//       "19 Days",
//       "19 Days",
//       "19 Days",
//     ];
//     List<String> time=[
//       "04:37 PM",
//       "04:37 PM",
//       "04:37 PM",
//       "04:37 PM",
//     ];
//     return Scaffold(
//       backgroundColor: whiteFFFF,
//       appBar: AppBar(
//         title: Text_Widget(
//           text: " Previous Vacations",
//           fontSize: 18,
//           fontweight: FontWeight.w500,
//           color: black1111,
//         ),
//         centerTitle: true,
//         backgroundColor: Color(0xFFF9F9F9),
//         leading: const Icon(Icons.arrow_back_ios, color: black1111, size: 18),
//         elevation: 0,
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView.builder(
//               itemCount: fromDate.length,
//               shrinkWrap: true,
//               physics: ScrollPhysics(),
//               itemBuilder: (context, index) {
//                   return Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Container(
//                       height: height/8,
//                       width: width,
//                       decoration: BoxDecoration(
//                         color: whiteFFFF,
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(color: whiteFFFF),
//                         boxShadow: [
//                           BoxShadow(
//                             color: whiteF1F1,
//                             blurRadius: 6,
//                             spreadRadius: -0.25,
//                             offset: const Offset(0, 4),
//                           ),
//                         ],
//                       ),
//                       child:Row(
//     children: [
//     Column(
//     children: [
//     Text_Widget(text: "${fromDate[index]} to ${toDate[index]}",fontSize: 14, fontweight: FontWeight.w500,color: black1111,)
//
//     ],
//     ),
//     Column(mainAxisAlignment: MainAxisAlignment.end,
//     children: [
//     Container(
//     height: height/20,
//     width: width/4.5,
//     decoration: BoxDecoration(
//     color: greyEDED,
//     borderRadius: BorderRadius.circular(5)
//     ),
//     child:Center(child: Text_Widget(text: days[index], fontSize: 12,fontweight: FontWeight.w600,color: blue8ED0,)),
//     ),
//     Text_Widget(text: "${currentDate[index]} ${time[index]}", fontSize: 12,fontweight: FontWeight.w400,color: grey5454,)
//     ],
//     ],
//     )
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//
//                 RoundedBlueButton(width: width , text: "Mark Vacation"),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../widget/containerWidget.dart';

class PreviousVacationScreen extends StatelessWidget {
  const PreviousVacationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    List<String> fromDate = [
      "22-11-2024",
      "22-11-2024",
      "22-11-2024",
      "22-11-2024",
    ];
    List<String> toDate = [
      "10-12-2024",
      "10-12-2024",
      "10-12-2024",
      "10-12-2024",
    ];
    List<String> currentDate = [
      "06-07-2024",
      "06-07-2024",
      "06-07-2024",
      "06-07-2024",
    ];
    List<String> days = [
      "19 Days",
      "19 Days",
      "19 Days",
      "19 Days",
    ];
    List<String> time = [
      "04:37 PM",
      "04:37 PM",
      "04:37 PM",
      "04:37 PM",
    ];

    return SafeArea(
      child: Scaffold(
        backgroundColor: whiteFFFF,
        appBar: AppBar(
          title: Text_Widget(
            text: " Previous Vacations",
            fontSize: 18,
            fontweight: FontWeight.w500,
            color: black1111,
          ),
          centerTitle: true,
          backgroundColor: Color(0xFFF9F9F9),
          leading: const Icon(Icons.arrow_back_ios, color: black1111, size: 18),
          elevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              ListView.builder(
                itemCount: fromDate.length,
                shrinkWrap: true,
                physics: ScrollPhysics(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Container(
                      height: height / 8,
                      width: width,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: whiteF1F1),
                        boxShadow: [
                          BoxShadow(
                            color: whiteF1F1,
                            blurRadius: 6,
                            spreadRadius: -0.25,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          // First column
                          Row(mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 10,left: 10),
                                child: Column(
                                  children: [

                                    Text_Widget(
                                      text: "${fromDate[index]} to ${toDate[index]}",
                                      fontSize: 14,
                                      fontweight: FontWeight.w500,
                                      color: black1111,
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Container(
                                      height: height / 20,
                                      width: width / 4.5,
                                      decoration: BoxDecoration(
                                        color: greyEDED,
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      child: Center(
                                        child: Text_Widget(
                                          text: days[index],
                                          fontSize: 12,
                                          fontweight: FontWeight.w600,
                                          color: blue3F9D,
                                        ),
                                      ),
                                    ),
                                    sizedBoxHT10,
                                    Text_Widget(
                                      text: "${currentDate[index]} ${time[index]}",
                                      fontSize: 12,
                                      fontweight: FontWeight.w400,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                              ),

                            ],
                          ),
                          // Second column

                        ],
                      ),
                    ),
                  );
                },
              ),

            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: RoundedBlueButton(
            width: width,
            text: "Mark Vacation",
          ),
        ),
      ),
    );
  }
}
