import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/TransferPreviewScreen.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/containerWidgets/fileed_emptyGallonBottles_Widget.dart';
import 'package:riviere/Widgets/containerWidgets/petbottlesDropdownContainerTransfer.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';



// class Transfer extends StatelessWidget {
//   const Transfer({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
//     final List<ValueNotifier<int>> counters = List.generate(4, (_) => ValueNotifier<int>(0));
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//
//     final ValueNotifier<String?> selectedRoute = ValueNotifier<String?>(null);
//
//     List<String> generateRoutes() {
//       return List.generate(
//         55,
//             (index) => 'Route-${101 + index}',
//       );
//     }
//
//     return GestureDetector(
//       onTap:() => FocusScope.of(context).unfocus(),
//       child: Scaffold(
//         backgroundColor: const Color(0xFFF7F7F7),
//         appBar: Appbar_Widget(
//           title: 'Transfer',
//           onBackPressed: () {
//             Navigator.pop(context);
//           },
//           height: height / 12.7,
//         ),
//         body: SingleChildScrollView(
//           child: Column(
//             children: [
//               const SizedBox(height: 15),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 15),
//                 child: Container(
//                   color: Colors.white,
//                   child: Autocomplete<String>(
//                     optionsBuilder: (TextEditingValue textEditingValue) {
//                       return generateRoutes()
//                           .where((String route) => route
//                           .toLowerCase()
//                           .contains(textEditingValue.text.toLowerCase()))
//                           .toList();
//                     },
//                     displayStringForOption: (String option) => option,
//                     fieldViewBuilder: (BuildContext context,
//                         TextEditingController fieldTextEditingController,
//                         FocusNode fieldFocusNode,
//                         VoidCallback onFieldSubmitted) {
//                       return TextField(
//                         textAlign: TextAlign.left,
//                         focusNode: fieldFocusNode,
//                         controller: fieldTextEditingController,
//                         decoration: InputDecoration(
//                           contentPadding: const EdgeInsets.symmetric(
//                               horizontal: 20, vertical: 12),
//                           border: const OutlineInputBorder(
//                             borderRadius: BorderRadius.all(Radius.circular(8)),
//                             borderSide: BorderSide(
//                                 width: 0.5, color: Color(0xFF545454)),
//                           ),
//                           focusedBorder: const OutlineInputBorder(
//                             borderRadius: BorderRadius.all(Radius.circular(8)),
//                             borderSide: BorderSide(
//                                 width: 0.5, color: Color(0xFF545454)),
//                           ),
//                           enabledBorder: const OutlineInputBorder(
//                             borderRadius: BorderRadius.all(Radius.circular(8)),
//                             borderSide: BorderSide(
//                                 width: 0.5, color: Color(0xFF545454)),
//                           ),
//                           hintText: "Select Routes",
//                           hintStyle: const TextStyle(
//                             color: Color(0xFF545454),
//                             fontSize: 14,
//                             fontWeight: FontWeight.w500,
//                           ),
//                           suffixIcon: GestureDetector(
//                             onTap: () {
//                               fieldFocusNode.requestFocus();
//                             },
//                             child: const Icon(Icons.keyboard_arrow_down,
//                                 color: Color(0xFF545454)),
//                           ),
//                         ),
//                         style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
//                       );
//                     },
//                     onSelected: (String selection) {
//                       selectedRoute.value = selection;
//                       print("Selected route: $selection");
//                     },
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 18),
//               ValueListenableBuilder<String?>(
//                 valueListenable: selectedRoute,
//                 builder: (context, value, child) {
//                   if (value == null) {
//                     return const SizedBox(); // Display nothing until a route is selected
//                   }
//
//                   // Display the rest of the UI once an option is selected
//                   return Column(
//                     children: [
//                       sizedBoxHT18,
//                       Row(
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.only(left: 15, bottom: 15),
//                             child: Text_Widget(
//                               text: 'Transfer To : $value',
//                               fontSize: font22,
//                               fontweight: wt500,
//                               color: black1111,
//                             ),
//                           ),
//                         ],
//                       ),
//                       sizedBoxHT3,
//                       FileedEmptyGallonBottlesWidget_TO(
//                         backgroundColor: greenFFBA,
//                         data2: 'assets/icons/filledGallonBottleNew.png',
//                         text: 'Filled Five Gallon Bottle',
//                         counterNotifier: counters[0],
//                         onIncrement: () => counters[0].value++,
//                         onDecrement: () {
//                           if (counters[0].value > 0) counters[0].value--;
//                         },
//                       ),
//                       sizedBoxHT10,
//                       FileedEmptyGallonBottlesWidget_TO(
//                         backgroundColor: greenFFBA,
//                         data2: 'assets/icons/emptyGallonBottleNew.png',
//                         text: 'Empty Five Gallon Bottle',
//                         counterNotifier: counters[1],
//                         onIncrement: () => counters[1].value++,
//                         onDecrement: () {
//                           if (counters[1].value > 0) counters[1].value--;
//                         },
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.only(right: 20, left: 20, top: 10),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: "Pet Bottles",
//                               fontSize: font16,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             InkWell(
//                               onTap: storeManagerProvider.toggleDropdown,
//                               child: CircleAvatar(
//                                 backgroundColor: whiteFFFF,
//                                 radius: 15,
//                                 child: Center(
//                                   child: Icon(
//                                     storeManagerProvider.isDropdownVisible
//                                         ? Icons.keyboard_arrow_up
//                                         : Icons.keyboard_arrow_down,
//                                     color: black1111,
//                                     weight: 2,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       if (storeManagerProvider.isDropdownVisible)
//                         petbottlesDropdownContainerTransfer_To(
//                           data1: '2',
//                           imageicon_1: 'package-sent.png',
//                         ),
//                       sizedBoxHT25,
//                       Row(
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.only(left: 15, bottom: 15),
//                             child: Text_Widget(
//                               text: 'Transfer From : Route 102',
//                               fontSize: font22,
//                               fontweight: wt500,
//                               color: black1111,
//                             ),
//                           ),
//                         ],
//                       ),
//                       FileedEmptyGallonBottlesWidget_TO(
//                         backgroundColor: redE4E0,
//                         data2: 'assets/icons/filledGallonBottleNew.png',
//                         text: 'Filled Five Gallon Bottle',
//                         counterNotifier: counters[2],
//                         onIncrement: () => counters[2].value++,
//                         onDecrement: () {
//                           if (counters[2].value > 0) counters[2].value--;
//                         },
//                       ),
//                       sizedBoxHT10,
//                       FileedEmptyGallonBottlesWidget_TO(
//                         backgroundColor: redE4E0,
//                         data2: 'assets/icons/emptyGallonBottleNew.png',
//                         text: 'Empty Five Gallon Bottle',
//                         counterNotifier: counters[3],
//                         onIncrement: () => counters[3].value++,
//                         onDecrement: () {
//                           if (counters[3].value > 0) counters[3].value--;
//                         },
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.all(20),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: "Pet Bottles",
//                               fontSize: font16,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             InkWell(
//                               onTap: storeManagerProvider.toggleDropdown2,
//                               child: CircleAvatar(
//                                 backgroundColor: whiteFFFF,
//                                 radius: 15,
//                                 child: Center(
//                                   child: Icon(
//                                     storeManagerProvider.isDropdownVisible2
//                                         ? Icons.keyboard_arrow_up
//                                         : Icons.keyboard_arrow_down,
//                                     color: black1111,
//                                     weight: 2,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       if (storeManagerProvider.isDropdownVisible2)
//                         petbottlesDropdownContainerTransfer_To(
//                             data1: '2', imageicon_1: 'package-sent.png'),
//                       sizedBoxHT10,
//                       ///continue
//
//                       SizedBox(
//                         height: height / 15,
//                         width: width / 1.1,
//                         child: ElevatedButton(
//                           onPressed: () {
//                             Navigator.pushReplacement(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => TransferPreviewScreen(),
//                               ),
//                             );
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: blue3F9D,
//                             minimumSize: const Size(double.infinity, 50),
//                           ),
//                           child: Text_Widget(
//                             text: "Continue",
//                             fontSize: font14,
//                             fontweight: wt600,
//                             color: whiteFFFF,
//                           ),
//                         ),
//                       ),
//                       sizedBoxHT10
//                     ],
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
class Transfer extends StatelessWidget {
  const Transfer({super.key});

  @override
  Widget build(BuildContext context) {
    final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
    final List<ValueNotifier<int>> counters = List.generate(4, (_) => ValueNotifier<int>(0));
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    List<String> generateRoutes() {
      return List.generate(
        55,
            (index) => 'Route-${101 + index}',
      );
    }

    return GestureDetector(
      onTap:() => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F7F7),
        appBar: Appbar_Widget(
          title: 'Transfer',
          onBackPressed: () {
            Navigator.pop(context);
          },
          height: height / 12.7,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Container(
                  color: Colors.white,
                  child: Autocomplete<String>(
                    optionsBuilder: (TextEditingValue textEditingValue) {
                      return generateRoutes()
                          .where((String route) => route
                          .toLowerCase()
                          .contains(textEditingValue.text.toLowerCase()))
                          .toList();
                    },
                    displayStringForOption: (String option) => option,
                    fieldViewBuilder: (BuildContext context,
                        TextEditingController fieldTextEditingController,
                        FocusNode fieldFocusNode,
                        VoidCallback onFieldSubmitted) {
                      return TextField(
                        textAlign: TextAlign.left,
                        focusNode: fieldFocusNode,
                        controller: fieldTextEditingController,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 12),
                          border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                            borderSide: BorderSide(
                                width: 0.5, color: Color(0xFF545454)),
                          ),
                          focusedBorder: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                            borderSide: BorderSide(
                                width: 0.5, color: Color(0xFF545454)),
                          ),
                          enabledBorder: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                            borderSide: BorderSide(
                                width: 0.5, color: Color(0xFF545454)),
                          ),
                          hintText: "Select Routes",
                          hintStyle: const TextStyle(
                            color: Color(0xFF545454),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          suffixIcon: GestureDetector(
                            onTap: () {
                              fieldFocusNode.requestFocus();
                            },
                            child: const Icon(Icons.keyboard_arrow_down,
                                color: Color(0xFF545454)),
                          ),
                        ),
                        style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
                      );
                    },
                    onSelected: (String selection) {
                      storeManagerProvider.selectRouteForTransfer(selection);
                      print("Selected route: $selection");
                    },
                  ),
                ),
              ),
              const SizedBox(height: 18),
              ValueListenableBuilder<String?>(
                valueListenable: ValueNotifier(storeManagerProvider.selectedRouteForTransfer),
                builder: (context, value, child) {
                  if (value == null) {
                    return const SizedBox(); // Display nothing until a route is selected
                  }

                  return Column(
                    children: [
                      sizedBoxHT18,
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 15, bottom: 15),
                            child: Text_Widget(
                              text: 'Transfer To : $value',
                              fontSize: font22,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT3,
                      FileedEmptyGallonBottlesWidget_TO(
                        backgroundColor: greenFFBA,
                        data2: 'assets/icons/filledGallonBottleNew.png',
                        text: 'Filled Five Gallon Bottle',
                        counterNotifier: counters[0],
                        onIncrement: () => counters[0].value++,
                        onDecrement: () {
                          if (counters[0].value > 0) counters[0].value--;
                        },
                      ),
                      sizedBoxHT10,
                      FileedEmptyGallonBottlesWidget_TO(
                        backgroundColor: greenFFBA,
                        data2: 'assets/icons/emptyGallonBottleNew.png',
                        text: 'Empty Five Gallon Bottle',
                        counterNotifier: counters[1],
                        onIncrement: () => counters[1].value++,
                        onDecrement: () {
                          if (counters[1].value > 0) counters[1].value--;
                        },
                      ),
                      sizedBoxHT15,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20,),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: "Pet Bottles",
                              fontSize: font16,
                              fontweight: wt400,
                              color: black1111,
                            ),
                            InkWell(
                              onTap: storeManagerProvider.toggleDropdown,
                              child: CircleAvatar(
                                backgroundColor: whiteFFFF,
                                radius: 15,
                                child: Center(
                                  child: Icon(
                                    storeManagerProvider.isDropdownVisible
                                        ? Icons.keyboard_arrow_up
                                        : Icons.keyboard_arrow_down,
                                    color: black1111,
                                    weight: 2,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (storeManagerProvider.isDropdownVisible)
                        petbottlesDropdownContainerTransfer_To(
                          data1: '2',
                          imageicon_1: 'package-sent.png',
                        ),
                      // sizedBoxHT25,
                      ///divider
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 13),
                        child: Divider(),
                      ),
                      ///transfer from
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 15, bottom: 15),
                            child: Text_Widget(
                              text: 'Transfer From : $value',
                              fontSize: font22,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ),
                        ],
                      ),
                      FileedEmptyGallonBottlesWidget_TO(
                        backgroundColor: redE4E0,
                        data2: 'assets/icons/filledGallonBottleNew.png',
                        text: 'Filled Five Gallon Bottle',
                        counterNotifier: counters[2],
                        onIncrement: () => counters[2].value++,
                        onDecrement: () {
                          if (counters[2].value > 0) counters[2].value--;
                        },
                      ),
                      sizedBoxHT10,
                      FileedEmptyGallonBottlesWidget_TO(
                        backgroundColor: redE4E0,
                        data2: 'assets/icons/emptyGallonBottleNew.png',
                        text: 'Empty Five Gallon Bottle',
                        counterNotifier: counters[3],
                        onIncrement: () => counters[3].value++,
                        onDecrement: () {
                          if (counters[3].value > 0) counters[3].value--;
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: "Pet Bottles",
                              fontSize: font16,
                              fontweight: wt400,
                              color: black1111,
                            ),
                            InkWell(
                              onTap: storeManagerProvider.toggleDropdown2,
                              child: CircleAvatar(
                                backgroundColor: whiteFFFF,
                                radius: 15,
                                child: Center(
                                  child: Icon(
                                    storeManagerProvider.isDropdownVisible2
                                        ? Icons.keyboard_arrow_up
                                        : Icons.keyboard_arrow_down,
                                    color: black1111,
                                    weight: 2,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (storeManagerProvider.isDropdownVisible2)
                        petbottlesDropdownContainerTransfer_To(
                            data1: '2', imageicon_1: 'package-sent.png'),
                      sizedBoxHT10,
                      ///continuec

                      SizedBox(
                        height: height / 15,
                        width: width / 1.1,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TransferPreviewScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: blue3F9D,
                            minimumSize: const Size(double.infinity, 50),
                          ),
                          child: Text_Widget(
                            text: "Continue",
                            fontSize: font14,
                            fontweight: wt600,
                            color: whiteFFFF,
                          ),
                        ),
                      ),
                      sizedBoxHT10
                    ],
                  );
                },
              ),
              // Other widgets...
            ],
          ),
        ),
      ),
    );
  }
}



///-------------------------------current-----------------------------
// class Transfer extends StatelessWidget {
//   const Transfer({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
//     final List<ValueNotifier<int>> counters = List.generate(4, (_) => ValueNotifier<int>(0));
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     List<String> generateRoutes() {
//       return List.generate(
//         55,
//         (index) => 'Route-${101 + index}',
//       );
//     }
//
//     return Scaffold(
//       backgroundColor: whiteF7F7,
//       appBar: Appbar_Widget(
//         title: 'Transfer',
//         onBackPressed: () {
//           Navigator.pop(context);
//         },
//         height: height / 12.7,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             sizedBoxHT15,
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 15),
//               child: Container(
//                 color: whiteFFFF,
//                 child: Autocomplete<String>(
//                   optionsBuilder: (TextEditingValue textEditingValue) {
//                     return generateRoutes()
//                         .where((String route) => route
//                             .toLowerCase()
//                             .contains(textEditingValue.text.toLowerCase()))
//                         .toList();
//                   },
//                   displayStringForOption: (String option) => option,
//                   fieldViewBuilder: (BuildContext context,
//                       TextEditingController fieldTextEditingController,
//                       FocusNode fieldFocusNode,
//                       VoidCallback onFieldSubmitted) {
//                     return TextField(
//                       textAlign: TextAlign.left,
//                       focusNode: fieldFocusNode,
//                       controller: fieldTextEditingController,
//                       decoration: InputDecoration(
//                         contentPadding: const EdgeInsets.symmetric(
//                             horizontal: 20, vertical: 12),
//                         border: const OutlineInputBorder(
//                           borderRadius: BorderRadius.all(Radius.circular(8)),
//                           borderSide: BorderSide(
//                               width: 0.5, color: Color(0xFF545454)), // grey5454
//                         ),
//                         focusedBorder: const OutlineInputBorder(
//                           borderRadius: BorderRadius.all(Radius.circular(8)),
//                           borderSide: BorderSide(
//                               width: 0.5, color: Color(0xFF545454)), // grey5454
//                         ),
//                         enabledBorder: const OutlineInputBorder(
//                           borderRadius: BorderRadius.all(Radius.circular(8)),
//                           borderSide: BorderSide(
//                               width: 0.5, color: Color(0xFF545454)), // grey5454
//                         ),
//                         hintText: "Select Routes",
//                         hintStyle: TextStyle(
//                           color: grey5454,
//                           fontSize: 14,
//                           fontFamily: 'Poppins',
//                           fontWeight: wt500,
//                           height: 0,
//                         ),
//                         suffixIcon: GestureDetector(
//                           onTap: () {
//                             fieldFocusNode.requestFocus();
//                           },
//                           child: const Icon(Icons.keyboard_arrow_down,
//                               color: grey5454),
//                         ),
//                       ),
//                       style: TextStyle(fontWeight: wt400, fontSize: 14),
//                     );
//                   },
//                   onSelected: (String selection) {
//                     print("Selected route: $selection");
//                   },
//                   optionsViewBuilder: (BuildContext context,
//                       AutocompleteOnSelected<String> onSelected,
//                       Iterable<String> options) {
//                     return Align(
//                       alignment: Alignment.topLeft,
//                       child: Material(
//                         child: Container(
//                           width: width - 30,
//                           height: 200,
//                           color: Colors.white,
//                           child: ListView.builder(
//                             padding: const EdgeInsets.all(10.0),
//                             itemCount: options.length,
//                             itemBuilder: (BuildContext context, int index) {
//                               final String option = options.elementAt(index);
//
//                               return GestureDetector(
//                                 onTap: () {
//                                   onSelected(option);
//                                 },
//                                 child: Container(
//                                   color: Colors.white,
//                                   height: 50,
//                                   width: width - 30,
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Text(option,
//                                           style: TextStyle(
//                                               fontWeight: wt500,
//                                               color: grey5454)),
//                                       const SizedBox(height: 10),
//                                     ],
//                                   ),
//                                 ),
//                               );
//                             },
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ),
//             sizedBoxHT18,
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(left: 15, bottom: 15),
//                   child: Text_Widget(
//                     text: 'Transfer To : Route 102',
//                     fontSize: font22,
//                     fontweight: wt500,
//                     color: black1111,
//                   ),
//                 ),
//               ],
//             ),
//             sizedBoxHT3,
//             FileedEmptyGallonBottlesWidget_TO(
//               backgroundColor: greenFFBA,
//               data2: 'assets/icons/filledGallonBottleNew.png',
//               text: 'Filled Five Gallon Bottle',
//               counterNotifier: counters[0],
//               onIncrement: () => counters[0].value++,
//               onDecrement: () {
//                 if (counters[0].value > 0) counters[0].value--;
//               },
//             ),
//             sizedBoxHT10,
//             FileedEmptyGallonBottlesWidget_TO(
//               backgroundColor: greenFFBA,
//               data2: 'assets/icons/emptyGallonBottleNew.png',
//               text: 'Empty Five Gallon Bottle',
//               counterNotifier: counters[1],
//               onIncrement: () => counters[1].value++,
//               onDecrement: () {
//                 if (counters[1].value > 0) counters[1].value--;
//               },
//             ),
//             Padding(
//               padding: const EdgeInsets.only(right: 20, left: 20, top: 10),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text_Widget(
//                     text: "Pet Bottles",
//                     fontSize: font16,
//                     fontweight: wt400,
//                     color: black1111,
//                   ),
//                   InkWell(
//                     onTap: storeManagerProvider.toggleDropdown,
//                     child: CircleAvatar(
//                       backgroundColor: whiteFFFF,
//                       radius: 15,
//                       child: Center(
//                         child: Icon(
//                           storeManagerProvider.isDropdownVisible
//                               ? Icons.keyboard_arrow_up
//                               : Icons.keyboard_arrow_down,
//                           color: black1111,
//                           weight: 2,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             if (storeManagerProvider.isDropdownVisible)
//               petbottlesDropdownContainerTransfer_To(
//                 data1: '2',
//                 imageicon_1: 'package-sent.png',
//               ),
//             sizedBoxHT25,
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(left: 15, bottom: 15),
//                   child: Text_Widget(
//                     text: 'Transfer From : Route 102',
//                     fontSize: font22,
//                     fontweight: wt500,
//                     color: black1111,
//                   ),
//                 ),
//               ],
//             ),
//             FileedEmptyGallonBottlesWidget_TO(
//               backgroundColor: redE4E0,
//               data2: 'assets/icons/filledGallonBottleNew.png',
//               text: 'Filled Five Gallon Bottle',
//               counterNotifier: counters[2],
//               onIncrement: () => counters[2].value++,
//               onDecrement: () {
//                 if (counters[2].value > 0) counters[2].value--;
//               },
//             ),
//             sizedBoxHT10,
//             FileedEmptyGallonBottlesWidget_TO(
//               backgroundColor: redE4E0,
//               data2: 'assets/icons/emptyGallonBottleNew.png',
//               text: 'Empty Five Gallon Bottle',
//               counterNotifier: counters[3],
//               onIncrement: () => counters[3].value++,
//               onDecrement: () {
//                 if (counters[3].value > 0) counters[3].value--;
//               },
//             ),
//             Padding(
//               padding: const EdgeInsets.all(20),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text_Widget(
//                     text: "Pet Bottles",
//                     fontSize: font16,
//                     fontweight: wt400,
//                     color: black1111,
//                   ),
//                   InkWell(
//                     onTap: storeManagerProvider.toggleDropdown2,
//                     child: CircleAvatar(
//                       backgroundColor: whiteFFFF,
//                       radius: 15,
//                       child: Center(
//                         child: Icon(
//                           storeManagerProvider.isDropdownVisible2
//                               ? Icons.keyboard_arrow_up
//                               : Icons.keyboard_arrow_down,
//                           color: black1111,
//                           weight: 2,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             if (storeManagerProvider.isDropdownVisible2)
//               petbottlesDropdownContainerTransfer_To(
//                   data1: '2', imageicon_1: 'package-sent.png'),
//             sizedBoxHT10,
//             ///continue
//
//             SizedBox(
//               height: height / 15,
//               width: width / 1.1,
//               child: ElevatedButton(
//                 onPressed: () {
//                   Navigator.pushReplacement(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => TransferPreviewScreen(),
//                     ),
//                   );
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: blue3F9D,
//                   minimumSize: const Size(double.infinity, 50),
//                 ),
//                 child: Text_Widget(
//                   text: "Continue",
//                   fontSize: font14,
//                   fontweight: wt600,
//                   color: whiteFFFF,
//                 ),
//               ),
//             ),
//            sizedBoxHT10
//           ],
//         ),
//       ),
//     );
//   }
// }
///-------------------------------------old------------------
// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontSize.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
// import 'package:riviere/Modules/Driver/TransferPreviewScreen.dart';
// import 'package:riviere/Providers/storeManagerProvider.dart';
// import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
// import 'package:riviere/Widgets/containerWidgets/fileed_emptyGallonBottles_Widget.dart';
// import 'package:riviere/Widgets/containerWidgets/petbottlesDropdownContainerTransfer.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

// class Transfer extends StatefulWidget {
//   const Transfer({super.key});

//   @override
//   State<Transfer> createState() => _TransferState();
// }

// class _TransferState extends State<Transfer> {
//   List<String> generateRoutes() {
//     return List.generate(55, (index) => 'Route-${101 + index}');
//   }

//   List<dynamic> generateWarehouse = [
//     "Dubai",
//     "Abu Dhabi",
//     "Al Ain",
//     "Sharjah",
//     "Ajman",
//   ];
//   //warehouse selection
//   String? selectedWarehouse;
//   //route selection
//   dynamic? selectedRoute;

//   @override
//   Widget build(BuildContext context) {
//     final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;

//     return DefaultTabController(
//       length: 2, // Number of tabs
//       child: Scaffold(
//         backgroundColor: whiteF7F7,
//         appBar: Appbar_Widget(
//           title: 'Transfer',
//           onBackPressed: () {
//             Navigator.pop(context);
//           },
//           height: height / 12.7,
//         ),
//         body: Column(
//           children: [
//             sizedBoxHT10,
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(left: 15, bottom: 5),
//                   child: Text_Widget(
//                     text: 'Transfer to',
//                     fontSize: font12,
//                     fontweight: wt400,
//                     color: grey5454,
//                   ),
//                 ),
//               ],
//             ),
//             // Tab Section
//             TabBar(
//               dividerColor: whiteFFFF,
//               indicator: BoxDecoration(
//                 borderRadius:
//                     BorderRadius.circular(20), // Rounded edges for the tabs
//                 color: blue8ED0, // Background color for selected tab
//               ),
//               labelColor: whiteFFFF,
//               // Text color for selected tab
//               unselectedLabelColor: grey5454,
//               // Text color for unselected tabs
//               tabs: [
//                 Tab(
//                   child: Padding(
//                     padding: const EdgeInsets.only(left: 15),
//                     child: Row(
//                       // Center-align icon and text
//                       children: [
//                         Image.asset(
//                           "assets/icons/route-03.png",
//                           // color: Colors.transparent, // Icon color
//                           height: 20,
//                         ),
//                         const SizedBox(width: 8), // Space between icon and text
//                         Text(
//                           'Route',
//                           style: GoogleFonts.poppins(
//                             fontSize: font14,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 Tab(
//                   child: Padding(
//                     padding: const EdgeInsets.only(left: 15),
//                     child: Row(
//                       // Center-align icon and text
//                       children: [
//                         Image.asset(
//                           "assets/icons/warehouse.png",
//                           // color: Colors.transparent,
//                           height: 20,
//                         ),
//                         const SizedBox(width: 8), // Space between icon and text
//                         Text(
//                           'Warehouse',
//                           style: GoogleFonts.poppins(
//                             fontSize: font14,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),

//             // Tab Content
//             Expanded(
//               child: TabBarView(
//                 children: [
//                   // Tab 1 Content
//                   SingleChildScrollView(
//                     child: Column(
//                       children: [
//                         sizedBoxHT18,
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 15),
//                           child: Container(
//                             color: whiteFFFF,
//                             child: Autocomplete<String>(
//                               optionsBuilder:
//                                   (TextEditingValue textEditingValue) {
//                                 return generateRoutes()
//                                     .where((String route) => route
//                                         .toLowerCase()
//                                         .contains(textEditingValue.text
//                                             .toLowerCase()))
//                                     .toList();
//                               },
//                               displayStringForOption: (String option) => option,
//                               fieldViewBuilder: (BuildContext context,
//                                   TextEditingController
//                                       fieldTextEditingController,
//                                   FocusNode fieldFocusNode,
//                                   VoidCallback onFieldSubmitted) {
//                                 return TextField(
//                                   textAlign: TextAlign.left,
//                                   focusNode: fieldFocusNode,
//                                   controller: fieldTextEditingController,
//                                   decoration: InputDecoration(
//                                     contentPadding: const EdgeInsets.symmetric(
//                                         horizontal: 20, vertical: 12),
//                                     border: const OutlineInputBorder(
//                                       borderRadius:
//                                           BorderRadius.all(Radius.circular(8)),
//                                       borderSide: BorderSide(
//                                           width: 0.5,
//                                           color: Color(0xFF545454)), // grey5454
//                                     ),
//                                     focusedBorder: const OutlineInputBorder(
//                                       borderRadius:
//                                           BorderRadius.all(Radius.circular(8)),
//                                       borderSide: BorderSide(
//                                           width: 0.5,
//                                           color: Color(0xFF545454)), // grey5454
//                                     ),
//                                     enabledBorder: const OutlineInputBorder(
//                                       borderRadius:
//                                           BorderRadius.all(Radius.circular(8)),
//                                       borderSide: BorderSide(
//                                           width: 0.5,
//                                           color: Color(0xFF545454)), // grey5454
//                                     ),
//                                     hintText: "Select Routes",
//                                     hintStyle: TextStyle(
//                                       color: grey5454,
//                                       fontSize: 14,
//                                       fontFamily: 'Poppins',
//                                       fontWeight: wt500,
//                                       height: 0,
//                                     ),
//                                     suffixIcon: GestureDetector(
//                                       onTap: () {
//                                         fieldFocusNode.requestFocus();
//                                       },
//                                       child: const Icon(
//                                           Icons.keyboard_arrow_down,
//                                           color: grey5454),
//                                     ),
//                                   ),
//                                   style: TextStyle(
//                                       fontWeight: wt400, fontSize: 14),
//                                 );
//                               },
//                               onSelected: (String selection) {
//                                 setState(() {
//                                   selectedRoute =
//                                       selection; // Update the selected Route
//                                 });
//                                 print("Selected Warehouse: $selection");
//                               },
//                               optionsViewBuilder: (BuildContext context,
//                                   AutocompleteOnSelected<String> onSelected,
//                                   Iterable<String> options) {
//                                 return Align(
//                                   alignment: Alignment.topLeft,
//                                   child: Material(
//                                     child: Container(
//                                       width: width - 30,
//                                       height: 200,
//                                       color: Colors.white,
//                                       child: ListView.builder(
//                                         padding: const EdgeInsets.all(10.0),
//                                         itemCount: options.length,
//                                         itemBuilder:
//                                             (BuildContext context, int index) {
//                                           final String option =
//                                               options.elementAt(index);

//                                           return GestureDetector(
//                                             onTap: () {
//                                               onSelected(option);
//                                             },
//                                             child: Container(
//                                               color: Colors.white,
//                                               height: 50,
//                                               width: width - 30,
//                                               child: Column(
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.start,
//                                                 children: [
//                                                   Text(option,
//                                                       style: TextStyle(
//                                                           fontWeight: wt500,
//                                                           color: grey5454)),
//                                                   const SizedBox(height: 10),
//                                                 ],
//                                               ),
//                                             ),
//                                           );
//                                         },
//                                       ),
//                                     ),
//                                   ),
//                                 );
//                               },
//                             ),
//                           ),
//                         ),
//                         sizedBoxHT18,
//                         Row(
//                           children: [
//                             Padding(
//                               padding:
//                                   const EdgeInsets.only(left: 15, bottom: 15),
//                               child: Text_Widget(
//                                 text:
//                                     'Transfer To : ${selectedRoute ?? "Not Selected"}',
//                                 fontSize: font22,
//                                 fontweight: wt500,
//                                 color: black1111,
//                               ),
//                             ),
//                           ],
//                         ),
//                         sizedBoxHT3,
//                         fileed_emptyGallonBottles_Widget(
//                           backgroundColor: greenFFBA,
//                           data1: '20',
//                           data2: 'filledGallonBottle.png',
//                         ),
//                         sizedBoxHT10,
//                         fileed_emptyGallonBottles_Widget(
//                             backgroundColor: greenFFBA,
//                             data1: '0',
//                             data2: 'emptyGallonBottle.png'),
//                         Padding(
//                           padding: const EdgeInsets.only(
//                               right: 20, left: 20, top: 10),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text_Widget(
//                                 text: "Pet Bottles",
//                                 fontSize: font16,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               InkWell(
//                                 onTap: storeManagerProvider.toggleDropdown,
//                                 child: CircleAvatar(
//                                   backgroundColor: whiteFFFF,
//                                   radius: 15,
//                                   child: Center(
//                                     child: Icon(
//                                       storeManagerProvider.isDropdownVisible
//                                           ? Icons.keyboard_arrow_up
//                                           : Icons.keyboard_arrow_down,
//                                       color: black1111,
//                                       weight: 2,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         if (storeManagerProvider.isDropdownVisible)
//                           petbottlesDropdownContainerTransfer(
//                             data1: '2',
//                             imageicon_1: 'package-sent.png',
//                           ),
//                         sizedBoxHT25,
//                         Row(
//                           children: [
//                             Padding(
//                               padding:
//                                   const EdgeInsets.only(left: 15, bottom: 15),
//                               child: Text_Widget(
//                                 text: 'Transfer From : Route 102',
//                                 fontSize: font22,
//                                 fontweight: wt500,
//                                 color: black1111,
//                               ),
//                             ),
//                           ],
//                         ),
//                         fileed_emptyGallonBottles_Widget(
//                           backgroundColor: redD0CA,
//                           data1: '0',
//                           data2: 'filledGallonBottle.png',
//                         ),
//                         sizedBoxHT10,
//                         fileed_emptyGallonBottles_Widget(
//                             backgroundColor: redD0CA,
//                             data1: '20',
//                             data2: 'emptyGallonBottle.png'),
//                         Padding(
//                           padding: const EdgeInsets.all(20),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text_Widget(
//                                 text: "Pet Bottles",
//                                 fontSize: font16,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               InkWell(
//                                 onTap: storeManagerProvider.toggleDropdown2,
//                                 child: CircleAvatar(
//                                   backgroundColor: whiteFFFF,
//                                   radius: 15,
//                                   child: Center(
//                                     child: Icon(
//                                       storeManagerProvider.isDropdownVisible2
//                                           ? Icons.keyboard_arrow_up
//                                           : Icons.keyboard_arrow_down,
//                                       color: black1111,
//                                       weight: 2,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         if (storeManagerProvider.isDropdownVisible2)
//                           petbottlesDropdownContainerTransfer(
//                               data1: '2', imageicon_1: 'package-sent.png'),
//                         sizedBoxHT10,
//                         SizedBox(
//                           height: height / 15,
//                           width: width / 1.1,
//                           child: ElevatedButton(
//                             onPressed: () {
//                               Navigator.pushReplacement(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => TransferPreviewScreen(),
//                                 ),
//                               );
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: blue3F9D,
//                               minimumSize: const Size(double.infinity, 50),
//                             ),
//                             child: Text_Widget(
//                               text: "Continue",
//                               fontSize: font14,
//                               fontweight: wt600,
//                               color: whiteFFFF,
//                             ),
//                           ),
//                         ),
//                         sizedBoxHT110,
//                       ],
//                     ),
//                   ),
//                   // Tab 2 Content
//                   SingleChildScrollView(
//                     child: Column(
//                       children: [
//                         sizedBoxHT18,
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 15),
//                           child: Container(
//                             color: whiteFFFF,
//                             child: Autocomplete<String>(
//                               optionsBuilder:
//                                   (TextEditingValue textEditingValue) {
//                                 return generateWarehouse
//                                     .where((dynamic warehouse) => warehouse
//                                         .toString()
//                                         .toLowerCase()
//                                         .contains(textEditingValue.text
//                                             .toLowerCase()))
//                                     .cast<String>()
//                                     .toList();
//                               },
//                               displayStringForOption: (String option) => option,
//                               fieldViewBuilder: (BuildContext context,
//                                   TextEditingController
//                                       fieldTextEditingController,
//                                   FocusNode fieldFocusNode,
//                                   VoidCallback onFieldSubmitted) {
//                                 return TextField(
//                                   textAlign: TextAlign.left,
//                                   focusNode: fieldFocusNode,
//                                   controller: fieldTextEditingController,
//                                   decoration: InputDecoration(
//                                     contentPadding: const EdgeInsets.symmetric(
//                                         horizontal: 20, vertical: 12),
//                                     border: const OutlineInputBorder(
//                                       borderRadius:
//                                           BorderRadius.all(Radius.circular(8)),
//                                       borderSide: BorderSide(
//                                           width: 0.5,
//                                           color: Color(0xFF545454)), // grey5454
//                                     ),
//                                     focusedBorder: const OutlineInputBorder(
//                                       borderRadius:
//                                           BorderRadius.all(Radius.circular(8)),
//                                       borderSide: BorderSide(
//                                           width: 0.5,
//                                           color: Color(0xFF545454)), // grey5454
//                                     ),
//                                     enabledBorder: const OutlineInputBorder(
//                                       borderRadius:
//                                           BorderRadius.all(Radius.circular(8)),
//                                       borderSide: BorderSide(
//                                           width: 0.5,
//                                           color: Color(0xFF545454)), // grey5454
//                                     ),
//                                     hintText: "Select Warehouse",
//                                     hintStyle: TextStyle(
//                                       color: grey5454,
//                                       fontSize: 14,
//                                       fontFamily: 'Poppins',
//                                       fontWeight: wt500,
//                                       height: 0,
//                                     ),
//                                     suffixIcon: GestureDetector(
//                                       onTap: () {
//                                         fieldFocusNode.requestFocus();
//                                       },
//                                       child: const Icon(
//                                           Icons.keyboard_arrow_down,
//                                           color: grey5454),
//                                     ),
//                                   ),
//                                   style: TextStyle(
//                                       fontWeight: wt400, fontSize: 14),
//                                 );
//                               },
//                               onSelected: (String selection) {
//                                 setState(() {
//                                   selectedWarehouse =
//                                       selection; // Update the selected warehouse
//                                 });
//                                 print("Selected Warehouse: $selection");
//                               },
//                               optionsViewBuilder: (BuildContext context,
//                                   AutocompleteOnSelected<String> onSelected,
//                                   Iterable<String> options) {
//                                 return Align(
//                                   alignment: Alignment.topLeft,
//                                   child: Material(
//                                     child: Container(
//                                       width: MediaQuery.of(context).size.width -
//                                           30,
//                                       height: 200,
//                                       color: Colors.white,
//                                       child: ListView.builder(
//                                         padding: const EdgeInsets.all(10.0),
//                                         itemCount: options.length,
//                                         itemBuilder:
//                                             (BuildContext context, int index) {
//                                           final String option =
//                                               options.elementAt(index);

//                                           return GestureDetector(
//                                             onTap: () {
//                                               onSelected(option);
//                                             },
//                                             child: Container(
//                                               color: Colors.white,
//                                               height: 50,
//                                               width: MediaQuery.of(context)
//                                                       .size
//                                                       .width -
//                                                   30,
//                                               child: Column(
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.start,
//                                                 children: [
//                                                   Text(option,
//                                                       style: TextStyle(
//                                                           fontWeight: wt500,
//                                                           color: grey5454)),
//                                                   const SizedBox(height: 10),
//                                                 ],
//                                               ),
//                                             ),
//                                           );
//                                         },
//                                       ),
//                                     ),
//                                   ),
//                                 );
//                               },
//                             ),
//                           ),
//                         ),
//                         sizedBoxHT18,
//                         Row(
//                           children: [
//                             Padding(
//                               padding:
//                                   const EdgeInsets.only(left: 15, bottom: 15),
//                               child: Text_Widget(
//                                 text:
//                                     'Transfer To :  ${selectedWarehouse ?? "Not Selected"}',
//                                 fontSize: font22,
//                                 fontweight: wt500,
//                                 color: black1111,
//                               ),
//                             ),
//                           ],
//                         ),
//                         sizedBoxHT3,
//                         fileed_emptyGallonBottles_Widget(
//                           backgroundColor: greenFFBA,
//                           data1: '20',
//                           data2: 'filledGallonBottle.png',
//                         ),
//                         sizedBoxHT10,
//                         fileed_emptyGallonBottles_Widget(
//                             backgroundColor: greenFFBA,
//                             data1: '0',
//                             data2: 'emptyGallonBottle.png'),
//                         Padding(
//                           padding: const EdgeInsets.only(
//                               right: 20, left: 20, top: 10),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text_Widget(
//                                 text: "Pet Bottles",
//                                 fontSize: font16,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               InkWell(
//                                 onTap: storeManagerProvider.toggleDropdown,
//                                 child: CircleAvatar(
//                                   backgroundColor: whiteFFFF,
//                                   radius: 15,
//                                   child: Center(
//                                     child: Icon(
//                                       storeManagerProvider.isDropdownVisible
//                                           ? Icons.keyboard_arrow_up
//                                           : Icons.keyboard_arrow_down,
//                                       color: black1111,
//                                       weight: 2,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         if (storeManagerProvider.isDropdownVisible)
//                           petbottlesDropdownContainerTransfer(
//                             data1: '2',
//                             imageicon_1: 'package-sent.png',
//                           ),
//                         sizedBoxHT25,
//                         Row(
//                           children: [
//                             Padding(
//                               padding:
//                                   const EdgeInsets.only(left: 15, bottom: 15),
//                               child: Text_Widget(
//                                 text: 'Transfer From : ',
//                                 fontSize: font22,
//                                 fontweight: wt500,
//                                 color: black1111,
//                               ),
//                             ),
//                           ],
//                         ),
//                         fileed_emptyGallonBottles_Widget(
//                           backgroundColor: redD0CA,
//                           data1: '0',
//                           data2: 'filledGallonBottle.png',
//                         ),
//                         sizedBoxHT10,
//                         fileed_emptyGallonBottles_Widget(
//                             backgroundColor: redD0CA,
//                             data1: '20',
//                             data2: 'emptyGallonBottle.png'),
//                         Padding(
//                           padding: const EdgeInsets.all(20),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text_Widget(
//                                 text: "Pet Bottles",
//                                 fontSize: font16,
//                                 fontweight: wt400,
//                                 color: black1111,
//                               ),
//                               InkWell(
//                                 onTap: storeManagerProvider.toggleDropdown2,
//                                 child: CircleAvatar(
//                                   backgroundColor: whiteFFFF,
//                                   radius: 15,
//                                   child: Center(
//                                     child: Icon(
//                                       storeManagerProvider.isDropdownVisible2
//                                           ? Icons.keyboard_arrow_up
//                                           : Icons.keyboard_arrow_down,
//                                       color: black1111,
//                                       weight: 2,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         if (storeManagerProvider.isDropdownVisible2)
//                           petbottlesDropdownContainerTransfer(
//                               data1: '2', imageicon_1: 'package-sent.png'),
//                         sizedBoxHT10,
//                         SizedBox(
//                           height: height / 15,
//                           width: width / 1.1,
//                           child: ElevatedButton(
//                             onPressed: () {
//                               Navigator.pushReplacement(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => TransferPreviewScreen(),
//                                 ),
//                               );
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: blue3F9D,
//                               minimumSize: const Size(double.infinity, 50),
//                             ),
//                             child: Text_Widget(
//                               text: "Continue",
//                               fontSize: font14,
//                               fontweight: wt600,
//                               color: whiteFFFF,
//                             ),
//                           ),
//                         ),
//                         sizedBoxHT110,
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
