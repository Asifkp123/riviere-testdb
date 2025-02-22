import 'package:flutter/material.dart';

class ExpandableContainer extends StatefulWidget {
  const ExpandableContainer({super.key});

  @override
  _ExpandableContainerState createState() => _ExpandableContainerState();
}

class _ExpandableContainerState extends State<ExpandableContainer> {
  // State to track if the container is expanded or collapsed
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // The container with an animated height
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3), // changes position of shadow
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Always visible content
                  const Text(
                    'Building Name: Shadiya Building - 101 A',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text('Room Number: 306'),
                  const SizedBox(height: 8),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '80 AED',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Text('Cheque'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text('12-08-2024   12:40 PM'),

                  // Expanded content - visible only if isExpanded is true
                  if (isExpanded)
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 8),
                        Text('Invoice ID: 042023001'),
                        SizedBox(height: 8),
                        Text('Company Name: RP Group Corporate Office'),
                        SizedBox(height: 8),
                        Text('Mobile Number: 055 748 3347'),
                        SizedBox(height: 8),
                        Text('Floor Number: 5'),
                        SizedBox(height: 8),
                        Text('Bottle Count: 20'),
                      ],
                    ),
                ],
              ),
            ),

            // "Show More" or "Show Less" button
            InkWell(
              onTap: () {
                setState(() {
                  isExpanded = !isExpanded; // Toggle the expanded state
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                width: double.infinity,
                alignment: Alignment.center,
                color: isExpanded
                    ? Colors.blue.withOpacity(0.1)
                    : Colors.blue.withOpacity(0.1),
                child: Text(
                  isExpanded ? 'Show Less' : 'Show More',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


//
// void showDeactivateCustomersDialog(BuildContext context) {
//   var height =MediaQuery.of(context).size.height;
//   var width = MediaQuery.of(context).size.width;
//   showDialog(
//     context: context,
//     builder: (BuildContext context) {
//
//       return AlertDialog(
//         backgroundColor: whiteF7F7,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(20.0),
//         ),
//
//         title: Center(
//             child:
//             Text_Widget(text: 'Deactivate Customer',
//               fontSize: font14,
//               fontweight: wt600,
//               color: redB0004,)
//
//         ),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text_Widget(text:
//             'Are You Sure You Want To Deactivate The Customer? If Deactivated, The Customer Will Not Receive Water Supply',
//               fontSize: font12,
//               fontweight: wt500,
//             ),
//             sizedBoxHT20,
//
//             Row(
//               children: [
//                 const SizedBox(width: 31,),
//                 Text_Widget(text: 'Cancellation Reason',
//                   fontSize: font12,
//                   color: grey9B9B,),
//               ],
//             ),
//             const SizedBox(height: 2,),
//
//             Container(
//               height:height/18.7,
//               width: width,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(14),
//                 color:whiteFFFF,
//               ),
//               child: const DropDownButton_Widget(
//                 items: ['Another Brand','No Service Area',
//                   'Price','Quality','Service Issue','Shifted',
//                   'Taste','Vacated','Other Reasons'],
//                 // hint:'Building Name' ,
//               ),
//             ),
//             sizedBoxHT10,
//             TextFormField_Widget(
//               title: "Remarks",
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Please enter your Route';
//                 }
//                 return null;
//               },),
//           ],
//         ),
//         actions: [
//           SecondaryButton_Widget(
//             text: 'Cancel',
//             onPressed: (){},
//             width: width/3,
//           ),
//           PrimaryButton_Widget(
//             text: 'Deactivation request',
//             fontSize: font10,
//             backgroundColor: redB0004,
//             width: width/3,
//             onPressed: (){},
//           )
//         ],
//       );
//     },
//   );
// }
//
