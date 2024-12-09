import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../Constants/fontWeights.dart';
// class CreateRoute extends StatelessWidget {
//   const CreateRoute({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final dropdownState = Provider.of<RouteProvider>(context);
//
//     return Scaffold(
//       backgroundColor: whiteF4F4,
//       appBar: const Appbar_Widget(title: 'Create Route',fontSize: 16,fontWeight: FontWeight.w600,),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//         child: Column(
//           children: [
//             DropDownButton_Widget(items: const ['101','102','103','104','105'],title: 'Select Route 1',fontSize: 12,fontWeight: wt400,textColor: grey9B9B,),
//             sizedBoxHT10,
//             DropDownButton_Widget(items: const ['Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday'],title: 'Select Day',fontSize: 12,fontWeight: wt400,textColor: grey9B9B,),
//             sizedBoxHT10,
//             MultiSelectDropdown(
//               title: 'Select Multiple Routes',
//               items: const ['101', '102', '103', '104', '105'],
//               onSelectionChanged: (selectedRoutes) {
//                 // Add logic to handle multiple route selection
//                 dropdownState.updateSelectedMultiRoutes(selectedRoutes);
//               },
//               fontSize: 12,
//               fontWeight: wt400,
//               textColor: grey9B9B,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import '../../../Widgets/MultiselectDropdown.dart';


class CreateRoute extends StatelessWidget {
   CreateRoute({super.key});

  final ValueNotifier<bool> showAdditionalFields = ValueNotifier<bool>(false);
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
          
              DropDownButton_Widget(
                items: const ['101', '102', '103', '104', '105'],
                title: 'Select Route 1',
                fontSize: 12,
                fontWeight: wt400,
                textColor: grey9B9B,
              ),
              sizedBoxHT10,
          
              DropDownButton_Widget(
                items: const ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'],
                title: 'Select Day',
                fontSize: 12,
                fontWeight: wt400,
                textColor: grey9B9B,
              ),
              sizedBoxHT10,
          
              const MultiSelectDropdown(
                title: 'Select Buildings',
                items: ['3040', '3041', '3042', '3043','3044','3045','3046','3047','3048','3049'],
                isSecondRoute: false,
              ),
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Row(
                  children: [
                    Image.asset("assets/images/corporate_fare.png",
                      scale: 4,color: blue3F9D,),
                    const SizedBox(width: 5),
                    const Text(
                      '4',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: blue3F9D,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Image.asset('assets/icons/user-group.png', scale: 4,color: blue3F9D,),
                    const SizedBox(width: 5),
                    Text(
                      '13',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: wt500,
                        color: blue3F9D,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Image.asset('assets/images/emptyBottle.png',
                      scale: 4,color: blue3F9D,),
                    const SizedBox(width: 5),
                    Text(
                      '18',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: wt500,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                ),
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
                      DropDownButton_Widget(
                        items: const ['201', '202', '203', '204', '205'],
                        title: 'Select Route 2',
                        fontSize: 12,
                        fontWeight: wt400,
                        textColor: grey9B9B,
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
                      sizedBoxHT10,
                    ],
                  );
                },
              ),
              sizedBoxHT20,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: (){
                      showAdditionalFields.value = true;
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                      decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.add,color: blue3F9D,size: 15,),
                          sizedBoxWT5,
                          Center(child: Text_Widget(text: 'Add Route', fontSize: 10,fontweight: wt500,color: blue3F9D,))
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              sizedBoxHT20,
              DropDownButton_Widget(
                items: const ['Ahsan Abdullah', 'Abu bacar', 'Sharook', 'Salman',],
                title: 'Select Sales Executive',
                fontSize: 12,
                fontWeight: wt400,
                textColor: grey9B9B,
              ),
              sizedBoxHT10,
              DropDownButton_Widget(
                items: const ['Rahman Ali', 'Samad', 'Sharook', 'Salman',],
                title: 'Select Salesmen 1',
                fontSize: 12,
                fontWeight: wt400,
                textColor: grey9B9B,
              ),
              sizedBoxHT10,
              DropDownButton_Widget(
                items: const ['Rahman Ali', 'Rashid', 'Sharook', 'Salman',],
                title: 'Select Salesmen 2',
                fontSize: 12,
                fontWeight: wt400,
                textColor: grey9B9B,
              ),
              sizedBoxHT10,
              DropDownButton_Widget(
                items: const ['Rahman Ali', 'Rashid', 'Rasheed', 'Salman',],
                title: 'Driver',
                fontSize: 12,
                fontWeight: wt400,
                textColor: grey9B9B,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SecondaryButton_Widget(text: 'Cancel', onPressed: (){

            }),

            PrimaryButton_Widget(text: 'Send Request', onPressed: (){

            }),

          ],
        ),
      ),
    );
  }
}