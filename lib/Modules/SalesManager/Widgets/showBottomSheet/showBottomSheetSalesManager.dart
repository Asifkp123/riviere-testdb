import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';

void showBuildingNameBottomSheetSalesManager(BuildContext context) {
  TextEditingController searchController = TextEditingController();
  int? _selectedIndex;
  ScrollController scrollController = ScrollController();

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height * 0.75,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 15),
              child: Column(
                children: [
                  // Header Section
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios, size: 18),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 3),
                      const Text(
                        "Select or Add Building",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Search Field
                  Consumer<SalesExecutiveProvider>(
                    builder: (context, provider, child) {
                      return TextFormField(
                        controller: searchController,
                        onChanged: (value) {
                          setState(() {}); // Refresh UI on search input change
                        },
                        decoration: InputDecoration(
                          hintText: "Select or Add Building",
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: searchController.text.isNotEmpty
                              ? IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              searchController.clear();
                              setState(() {}); // Refresh UI when clearing
                            },
                          )
                              : null,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 10),

                  // Building List
                  Expanded(
                    child: Consumer<AdminProvider>(
                      builder: (context1, admin, child) {
                        return Consumer<SalesManagerMainProvider>(
                          builder: (context, provider, child) {
                            var filteredList = admin.buldingDetailsList
                                .where((building) => building.buildingName
                                .toLowerCase()
                                .contains(searchController.text.toLowerCase()))
                                .toList();

                            return ListView.separated(
                              controller: scrollController,
                              itemCount: filteredList.length,
                              separatorBuilder: (_, index) => const Divider(height: 7),
                              itemBuilder: (_, index) {
                                bool isSelected = _selectedIndex == index;
                                var building = filteredList[index];

                                return InkWell(
                                  onTap: () {
                                    setState(() {
                                      _selectedIndex = index;
                                      provider.setBuildingName(
                                          building.buildingName, index);
                                    });
                                  },
                                  child: Container(
                                    color: isSelected ? Colors.blue[100] : Colors.transparent,
                                    padding: const EdgeInsets.all(10),
                                    child: Text(
                                      "${building.buildingName} - No:${building.buildingNumber}",
                                      style: const TextStyle(
                                          fontSize: 15, fontFamily: "Poppins"),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                  ),

                  // Buttons
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10, ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Back Button
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.white,
                              side: const BorderSide(color: Color(0xFF2C3F9D)), // Border color
                              padding: const EdgeInsets.symmetric(vertical: 14, ),
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: const Text(
                              "Back",
                              style: TextStyle(color: Color(0xFF2C3F9D), fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                         sizedBoxWT10,
                        // Continue Button
                        Consumer<SalesManagerMainProvider>(
                          builder: (context, managerProvider, child) {
                            return Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF2C3F9D), // Fill color
                                  padding: const EdgeInsets.symmetric(vertical: 14,),
                                ),
                                onPressed: () {
                                  if (managerProvider.selectedBuildingName != null &&
                                      managerProvider.selectedIndex != null) {
                                    managerProvider.setBuildingName(
                                      managerProvider.selectedBuildingName!,
                                      managerProvider.selectedIndex!,
                                    );
                                  }
                                  Navigator.pop(context);
                                },
                                child: const Text(
                                  "Continue",
                                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                ],
              ),
            ),
          );
        },
      );
    },
  );
}






// void showCurrentSupplierBottomSheetSalesManager(BuildContext context,String route,String region,String supplierController) {
//   TextEditingController searchController = TextEditingController();
//   searchController.text=supplierController;
//
//   int? selectedIndex;
//
//   showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     backgroundColor: Colors.transparent,
//     barrierColor: Colors.black54,
//     builder: (context) {
//       return StatefulBuilder(builder: (context, setState) {
//         return Container(
//           width: MediaQuery.of(context).size.width,
//           height: MediaQuery.of(context).size.height * 0.75,
//           decoration: const BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.only(
//               left: 16,
//               right: 16,
//               top: 15,
//             ),
//             child: Column(
//               children: [
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     IconButton(
//                       icon: const Icon(Icons.arrow_back_ios, size: 18),
//                       onPressed: () => Navigator.pop(context),
//                     ),
//                     const SizedBox(width: 3),
//                     const Text(
//                       "Select or Current Supplier",
//                       style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                       textAlign: TextAlign.center,
//                     ),
//                     const SizedBox(width: 48),
//                   ],
//                 ),
//                 const SizedBox(height: 10),
//                 Consumer<SalesExecutiveProvider>(
//                     builder: (context12,provider,child) {
//                       return TextFormField(
//                         controller: searchController,
//                         onChanged: (value) {
//                           setState(() {
//                             provider.filteredCurrentSupplierList =provider.currentSupplierList
//                                 .where((location) => location.supplierName.toLowerCase()
//                                 .contains(value.toLowerCase()))
//                                 .toList();
//                           });
//                         },
//                         decoration: InputDecoration(
//                           contentPadding: const EdgeInsets.symmetric(vertical: 5),
//                           hintText: "Select or Current Supplier",
//                           prefixIcon: const Icon(Icons.search),
//                           suffixIcon:  searchController.text.isNotEmpty
//                               ? IconButton(
//                             icon: Container(
//                               padding: const EdgeInsets.all(3),
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 border: Border.all(color: Colors.grey),
//                               ),
//                               child: const Icon(Icons.close, size: 17),
//                             ),
//                             onPressed: () {
//                               setState(() {
//                                 searchController.clear();
//                                 provider.enquiryCustomerCurrentSupplierCt.clear();
//                                 provider.filteredCurrentSupplierList = List.from(provider.currentSupplierList);
//                               });
//                             },
//                           )
//                               : null,
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                       );
//                     }
//                 ),
//                 const SizedBox(height: 10),
//                 Expanded(
//                   child:Consumer<SalesExecutiveProvider>(
//                       builder: (context125,provider,child) {
//                         return ListView.separated(
//                           itemCount: provider.filteredCurrentSupplierList.length,
//                           separatorBuilder: (_, index) => const Divider(height: 1),
//                           itemBuilder: (_, index) {
//                             bool isSelected = selectedIndex == index;
//                             return InkWell(
//                               onTap: () {
//                                 setState(() {
//                                   selectedIndex = index;
//                                   provider.setCurrentSupplier(provider.filteredCurrentSupplierList[index].supplierName);
//                                 });
//                                 print("Selected: ${provider.filteredCurrentSupplierList[index].supplierName}");
//                               },
//                               child: Container(
//                                 color: isSelected ? blueDBF3 : Colors.transparent,
//                                 child: Padding(
//                                   padding: const EdgeInsets.symmetric(
//                                     vertical: 10,
//                                     horizontal: 10,
//                                   ),
//                                   child: Text(
//                                     provider.filteredCurrentSupplierList[index].supplierName,
//                                     style: const TextStyle(fontSize: 15,fontFamily: "Poppins",),
//                                   ),
//                                 ),
//                               ),
//                             );
//                           },
//                         );
//                       }
//                   ),
//                 ),
//
//                 Padding(
//                   padding: const EdgeInsets.symmetric(
//                     vertical: 10,
//                     horizontal: 16,
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       OutlinedButton(
//                         onPressed: () => Navigator.pop(context),
//                         style: OutlinedButton.styleFrom(
//                           padding: const EdgeInsets.symmetric(
//                             vertical: 10,
//                             horizontal: 40,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(50),
//                             side: const BorderSide(color: violet3F9D),
//                           ),
//                         ),
//                         child: const Text(
//                           "Back",
//                           style: TextStyle(
//                             color: violet3F9D,
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                       Consumer<SalesExecutiveProvider>(
//                           builder: (context12,provider,child) {
//                             return ElevatedButton(
//                               onPressed: () {
//                                 double bottomPadding = MediaQuery.of(context).size.height * 0.75;
//                                 double snackBarPosition = 30 + bottomPadding;
//                                 if( provider.enquiryCustomerCurrentSupplierCt.text.isNotEmpty||searchController.text.isNotEmpty){
//                                   if(searchController.text.isNotEmpty&&provider.enquiryCustomerCurrentSupplierCt.text.isEmpty){
//                                     bool containsBuildingName= provider.filteredCurrentSupplierList.any((location) => location.supplierName ==  searchController.text,);
//                                     if(!containsBuildingName){
//                                       provider.setCurrentSupplier(searchController.text);
//                                     }else{
//                                       SnackBar snackBar = SnackBar(duration: const Duration(seconds: 3),
//                                         content: const Text('Building already exists',
//                                             style: TextStyle(fontSize: 15)),
//                                         backgroundColor: Colors.red,
//                                         dismissDirection: DismissDirection.up,
//                                         behavior: SnackBarBehavior.floating,
//                                         margin: EdgeInsets.only(
//                                             bottom: snackBarPosition,
//                                             left: 10,
//                                             right: 10),
//                                       );
//                                       ScaffoldMessenger.of(context).showSnackBar(snackBar);
//                                     }
//                                   }else{
//                                     if(searchController.text.isNotEmpty){
//                                       provider.setCurrentSupplier(searchController.text);
//                                     }
//                                     finish(context);
//                                   }
//                                 }else{
//                                   SnackBar snackBar = SnackBar(duration: const Duration(seconds: 3),
//                                     content: const Text('Please select or add Building name ',
//                                         style: TextStyle(fontSize: 15)),
//                                     backgroundColor: Colors.red,
//                                     dismissDirection: DismissDirection.up,
//                                     behavior: SnackBarBehavior.floating,
//                                     margin: EdgeInsets.only(
//                                         bottom: snackBarPosition,
//                                         left: 10,
//                                         right: 10),
//                                   );
//                                   ScaffoldMessenger.of(context).showSnackBar(snackBar);
//                                 }
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 padding: const EdgeInsets.symmetric(
//                                   vertical: 10,
//                                   horizontal: 35,
//                                 ),
//                                 backgroundColor: violet3F9D,
//                                 foregroundColor: Colors.white,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(50),
//                                 ),
//                               ),
//                               child: const Text(
//                                 "Continue",
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             );
//                           }
//                       ),
//                     ],
//                   ),
//                 )
//               ],
//             ),
//           ),
//         );
//       });
//     },
//   );
// }
//
//
// void showLocationBottomSheetSalesManager(BuildContext context,String route,String region,String locationController) {
//   TextEditingController searchController = TextEditingController();
//   searchController.text=locationController;
//
//   int? selectedIndex;
//
//   showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     backgroundColor: Colors.transparent,
//     barrierColor: Colors.black54,
//     builder: (context) {
//       return StatefulBuilder(builder: (context, setState) {
//         return Container(
//           width: MediaQuery.of(context).size.width,
//           height: MediaQuery.of(context).size.height * 0.75,
//           decoration: const BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.only(
//               left: 16,
//               right: 16,
//               top: 15,
//             ),
//             child: Column(
//               children: [
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     IconButton(
//                       icon: const Icon(Icons.arrow_back_ios, size: 18),
//                       onPressed: () => Navigator.pop(context),
//                     ),
//                     const SizedBox(width: 3),
//                     const Text(
//                       "Select or Add Location",
//                       style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                       textAlign: TextAlign.center,
//                     ),
//                     const SizedBox(width: 48),
//                   ],
//                 ),
//                 const SizedBox(height: 10),
//                 Consumer<SalesExecutiveProvider>(
//                     builder: (context12,provider,child) {
//                       return TextFormField(
//                         controller: searchController,
//                         onChanged: (value) {
//                           setState(() {
//                             provider.filteredLocationList =provider.locationList
//                                 .where((location) => location.locationName.toLowerCase()
//                                 .contains(value.toLowerCase()))
//                                 .toList();
//                           });
//                         },
//                         decoration: InputDecoration(
//                           contentPadding: const EdgeInsets.symmetric(vertical: 5),
//                           hintText: "Select or Add Location",
//                           prefixIcon: const Icon(Icons.search),
//                           suffixIcon:  searchController.text.isNotEmpty
//                               ? IconButton(
//                             icon: Container(
//                               padding: const EdgeInsets.all(3),
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 border: Border.all(color: Colors.grey),
//                               ),
//                               child: const Icon(Icons.close, size: 17),
//                             ),
//                             onPressed: () {
//
//                               setState(() {
//                                 searchController.clear();
//                                 provider.enquiryCustomerLocationCt.clear();
//                                 provider.filteredLocationList = List.from(provider.locationList);
//                               });
//                             },
//                           )
//                               : null,
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                       );
//                     }
//                 ),
//                 const SizedBox(height: 10),
//                 Expanded(
//                   child:Consumer<SalesExecutiveProvider>(
//                       builder: (context125,provider,child) {
//                         return ListView.separated(
//                           itemCount: provider.filteredLocationList.length,
//                           separatorBuilder: (_, index) => const Divider(height: 1),
//                           itemBuilder: (_, index) {
//                             bool isSelected = selectedIndex == index;
//                             return InkWell(
//                               onTap: () {
//                                 setState(() {
//                                   selectedIndex = index;
//                                   provider.setLocation(provider.filteredLocationList[index].locationName);
//                                 });
//                                 print("Selected: ${provider.filteredLocationList[index].locationName}");
//                               },
//                               child: Container(
//                                 color: isSelected ? blueDBF3 : Colors.transparent,
//                                 child: Padding(
//                                   padding: const EdgeInsets.symmetric(
//                                     vertical: 10,
//                                     horizontal: 10,
//                                   ),
//                                   child: Text(
//                                     provider.filteredLocationList[index].locationName,
//                                     style: const TextStyle(fontSize: 15,fontFamily: "Poppins",),
//
//                                   ),
//                                 ),
//                               ),
//                             );
//                           },
//                         );
//                       }
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(
//                     vertical: 10,
//                     horizontal: 16,
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       OutlinedButton(
//                         onPressed: () => Navigator.pop(context),
//                         style: OutlinedButton.styleFrom(
//                           padding: const EdgeInsets.symmetric(
//                             vertical: 10,
//                             horizontal: 40,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(50),
//                             side: const BorderSide(color: violet3F9D),
//                           ),
//                         ),
//                         child: const Text(
//                           "Back",
//                           style: TextStyle(
//                             color: violet3F9D,
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                       Consumer<SalesExecutiveProvider>(
//                           builder: (context12,provider,child) {
//                             return ElevatedButton(
//                               onPressed: () {
//                                 double bottomPadding = MediaQuery.of(context).size.height * 0.75;
//                                 double snackBarPosition = 30 + bottomPadding;
//                                 if( provider.enquiryCustomerLocationCt.text.isNotEmpty||searchController.text.isNotEmpty){
//                                   if(searchController.text.isNotEmpty&&provider.enquiryCustomerLocationCt.text.isEmpty){
//                                     bool containsLocation = provider.filteredLocationList.any((location) => location.locationName ==  searchController.text,);
//                                     if(!containsLocation){
//                                       provider.setLocation(searchController.text);
//                                     }else{
//                                       SnackBar snackBar = SnackBar(duration: const Duration(seconds: 3),
//                                         content: const Text('Location already exists',
//                                             style: TextStyle(fontSize: 15)),
//                                         backgroundColor: Colors.red,
//                                         dismissDirection: DismissDirection.up,
//                                         behavior: SnackBarBehavior.floating,
//                                         margin: EdgeInsets.only(
//                                             bottom: snackBarPosition,
//                                             left: 10,
//                                             right: 10),
//                                       );
//                                       ScaffoldMessenger.of(context).showSnackBar(snackBar);
//                                     }
//                                   }else{
//                                     finish(context);
//                                   }
//                                 }else{
//                                   SnackBar snackBar = SnackBar(duration: const Duration(seconds: 3),
//                                     content: const Text('Please select or add location',
//                                         style: TextStyle(fontSize: 15)),
//                                     backgroundColor: Colors.red,
//                                     dismissDirection: DismissDirection.up,
//                                     behavior: SnackBarBehavior.floating,
//                                     margin: EdgeInsets.only(
//                                         bottom: snackBarPosition,
//                                         left: 10,
//                                         right: 10),
//                                   );
//                                   ScaffoldMessenger.of(context).showSnackBar(snackBar);
//                                 }
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 padding: const EdgeInsets.symmetric(
//                                   vertical: 10,
//                                   horizontal: 35,
//                                 ),
//                                 backgroundColor: violet3F9D,
//                                 foregroundColor: Colors.white,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(50),
//                                 ),
//                               ),
//                               child: const Text(
//                                 "Continue",
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             );
//                           }
//                       ),
//                     ],
//                   ),
//                 )
//               ],
//             ),
//           ),
//         );
//       });
//     },
//   );
// }