import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../Widgets/MultiselectDropdown.dart';
import '../../../Widgets/custom_autocomplete_search.dart';

// class CreateRoute extends StatelessWidget {
//   CreateRoute({super.key});
//
//   final ValueNotifier<bool> showAdditionalFields = ValueNotifier<bool>(false);
//
//   List<String> generateRoutes() {
//     return List.generate(
//       55,
//       (index) => 'Route-${101 + index}',
//     );
//   }
//   List<String> salesExecutive = [
//     'Ahsan Abdullah',
//     'Abu bacar',
//     'Sharook',
//     'Salman',
//   ];
//   List<String> salesMan1 = [
//     'Rahman Ali',
//     'Samad',
//     'Sharook',
//     'Salman',
//   ];
//   List<String> salesMan2 = [
//     'Rahman Ali',
//     'Rashid',
//     'Sharook',
//     'Salman',
//   ];
//   List<String> driver = [
//     'Rahman Ali',
//     'Rashid',
//     'Rasheed',
//     'Salman',
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//
//
//     return Scaffold(
//       backgroundColor: whiteF4F4,
//       appBar: const Appbar_Widget(
//         title: 'Create Route',
//         fontSize: 16,
//         fontWeight: FontWeight.w600,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               CustomAutocomplete(
//                 title: "Select Route",
//                 hintText: "Select Routes",
//                 options: generateRoutes(),
//                 onSelected: (String selection) {},
//                 borderRadius: 14,
//               ),
//               sizedBoxHT10,
//               DropDownButton_Widget(
//                 items: const [
//                   'Monday',
//                   'Tuesday',
//                   'Wednesday',
//                   'Thursday',
//                   'Friday',
//                   'Saturday',
//                   'Sunday'
//                 ],
//                 title: 'Select Day',
//                 fontSize: 12,
//                 fontWeight: wt400,
//                 textColor: grey9B9B,
//               ),
//               sizedBoxHT10,
//               const MultiSelectDropdown(
//                 title: 'Select Buildings',
//                 items: [
//                   '3040',
//                   '3041',
//                   '3042',
//                   '3043',
//                   '3044',
//                   '3045',
//                   '3046',
//                   '3047',
//                   '3048',
//                   '3049'
//                 ],
//                 isSecondRoute: false,
//               ),
//               sizedBoxHT10,
//               ValueListenableBuilder<bool>(
//                 valueListenable: showAdditionalFields,
//                 builder: (context, value, child) {
//                   if (!value) {
//                     return const SizedBox.shrink();
//                   }
//                   return Column(
//                     children: [
//                       sizedBoxHT20,
//                       CustomAutocomplete(
//                         title: "Select Route 2",
//                         hintText: "Select Routes",
//                         options: generateRoutes(),
//                         onSelected: (String selection) {},
//                         borderRadius: 14,
//                       ),
//                       sizedBoxHT10,
//                       DropDownButton_Widget(
//                         items: const [
//                           'Monday',
//                           'Tuesday',
//                           'Wednesday',
//                           'Thursday',
//                           'Friday',
//                           'Saturday',
//                           'Sunday'
//                         ],
//                         title: 'Select Day',
//                         fontSize: 12,
//                         fontWeight: wt400,
//                         textColor: grey9B9B,
//                       ),
//                       sizedBoxHT10,
//                       const MultiSelectDropdown(
//                         title: 'Select Buildings',
//                         items: [
//                           '3050',
//                           '3051',
//                           '3052',
//                           '3053',
//                           '3054',
//                           '3055',
//                           '3056',
//                           '3057',
//                           '3058',
//                           '3059'
//                         ],
//                         isSecondRoute: true,
//                       ),
//                     ],
//                   );
//                 },
//               ),
//               sizedBoxHT20,
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       showAdditionalFields.value = true;
//                     },
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 10, vertical: 10),
//                       decoration: BoxDecoration(
//                         color: blueF3FF,
//                         borderRadius: BorderRadius.circular(30),
//                       ),
//                       child: Row(
//                         children: [
//                           const Icon(
//                             Icons.add,
//                             color: blue3F9D,
//                             size: 15,
//                           ),
//                           sizedBoxWT5,
//                           Center(
//                               child: Text_Widget(
//                             text: 'Add Route',
//                             fontSize: 10,
//                             fontweight: wt500,
//                             color: blue3F9D,
//                           ))
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               sizedBoxHT20,
//               CustomAutocomplete(
//                 title: "Select Sales Executive",
//                 hintText: "",
//                 options: salesExecutive,
//                 onSelected: (String selection) {},
//                 borderRadius: 14,
//               ),
//               sizedBoxHT10,
//               CustomAutocomplete(
//                 title: "Select Salesmen 1",
//                 hintText: "",
//                 options: salesMan1,
//                 onSelected: (String selection) {},
//                 borderRadius: 14,
//               ),
//               sizedBoxHT10,
//
//               CustomAutocomplete(
//                 title: "Select Salesmen 2",
//                 hintText: "",
//                 options: salesMan2,
//                 onSelected: (String selection) {},
//                 borderRadius: 14,
//               ),
//               sizedBoxHT10,
//               CustomAutocomplete(
//                 title: "Driver",
//                 hintText: "",
//                 options: driver,
//                 onSelected: (String selection) {},
//                 borderRadius: 14,
//               ),
//               sizedBoxHT152,
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//         child: Row(
//           children: [
//             Expanded(
//               child: SecondaryButton_Widget(text: 'Cancel', onPressed: () {
//                 back(context);
//               }),
//             ),
//             sizedBoxWT10,
//             Expanded(
//               child: PrimaryButton_Widget(
//                   text: 'Send Request',
//                   onPressed: () {
//                     back(context);
//                   }),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
class CreateRoute extends StatelessWidget {
  CreateRoute({super.key});

  final ValueNotifier<bool> showAdditionalFields = ValueNotifier<bool>(false);

  List<String> generateRoutes() {
    return List.generate(
      55,
          (index) => 'Route-${101 + index}',
    );
  }
  List<String> salesExecutive = [
    'Ahsan Abdullah',
    'Abu bacar',
    'Sharook',
    'Salman',
  ];
  List<String> salesMan1 = [
    'Rahman Ali',
    'Samad',
    'Sharook',
    'Salman',
  ];
  List<String> salesMan2 = [
    'Rahman Ali',
    'Rashid',
    'Sharook',
    'Salman',
  ];
  List<String> driver = [
    'Rahman Ali',
    'Rashid',
    'Rasheed',
    'Salman',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: 'Create Route',
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomAutocomplete(
                title: "Select Route",
                hintText: "Select Routes",
                options: generateRoutes(),
                onSelected: (String selection) {},
                borderRadius: 14,
              ),
              sizedBoxHT10,
              DropDownButton_Widget(
                items: const [
                  'Monday',
                  'Tuesday',
                  'Wednesday',
                  'Thursday',
                  'Friday',
                  'Saturday',
                  'Sunday'
                ],
                title: 'Select Day',
                fontSize: 12,
                fontWeight: wt400,
                textColor: grey9B9B,
              ),
              sizedBoxHT10,
              const MultiSelectDropdown(
                title: 'Select Buildings',
                items: [
                  '3040',
                  '3041',
                  '3042',
                  '3043',
                  '3044',
                  '3045',
                  '3046',
                  '3047',
                  '3048',
                  '3049'
                ],
                isSecondRoute: false,
              ),
              sizedBoxHT10,
              ValueListenableBuilder<bool>(
                valueListenable: showAdditionalFields,
                builder: (context, value, child) {
                  if (!value) {
                    return const SizedBox.shrink();
                  }
                  return Column(
                    children: [
                      sizedBoxHT20,
                      CustomAutocomplete(
                        title: "Select Route 2",
                        hintText: "Select Routes",
                        options: generateRoutes(),
                        onSelected: (String selection) {},
                        borderRadius: 14,
                      ),
                      sizedBoxHT10,
                      DropDownButton_Widget(
                        items: const [
                          'Monday',
                          'Tuesday',
                          'Wednesday',
                          'Thursday',
                          'Friday',
                          'Saturday',
                          'Sunday'
                        ],
                        title: 'Select Day',
                        fontSize: 12,
                        fontWeight: wt400,
                        textColor: grey9B9B,
                      ),
                      sizedBoxHT10,
                      const MultiSelectDropdown(
                        title: 'Select Buildings',
                        items: [
                          '3050',
                          '3051',
                          '3052',
                          '3053',
                          '3054',
                          '3055',
                          '3056',
                          '3057',
                          '3058',
                          '3059'
                        ],
                        isSecondRoute: true,
                      ),
                    ],
                  );
                },
              ),
              sizedBoxHT20,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      showAdditionalFields.value = true;
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.add,
                            color: blue3F9D,
                            size: 15,
                          ),
                          sizedBoxWT5,
                          Center(
                              child: Text_Widget(
                                text: 'Add Route',
                                fontSize: 14 ,
                                fontweight: wt500,
                                color: blue3F9D,
                              ))
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              sizedBoxHT20,
              CustomAutocomplete(
                title: "Select Sales Executive",
                hintText: "",
                options: salesExecutive,
                onSelected: (String selection) {},
                borderRadius: 14,
              ),
              sizedBoxHT10,
              CustomAutocomplete(
                title: "Select Salesmen 1",
                hintText: "",
                options: salesMan1,
                onSelected: (String selection) {},
                borderRadius: 14,
              ),
              sizedBoxHT10,
              CustomAutocomplete(
                title: "Select Salesmen 2",
                hintText: "",
                options: salesMan2,
                onSelected: (String selection) {},
                borderRadius: 14,
              ),
              sizedBoxHT10,
              CustomAutocomplete(
                title: "Driver",
                hintText: "",
                options: driver,
                onSelected: (String selection) {},
                borderRadius: 14,
              ),

              SizedBox(
                height: MediaQuery.of(context).size.height * 0.2,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Row(
          children: [
            Expanded(
              child: SecondaryButton_Widget(text: 'Cancel', onPressed: () {
                back(context);
              }),
            ),
            sizedBoxWT10,
            Expanded(
              child: PrimaryButton_Widget(
                  text: 'Send Request',
                  onPressed: () {
                    back(context);
                  }),
            ),
          ],
        ),
      ),
    );
  }
}