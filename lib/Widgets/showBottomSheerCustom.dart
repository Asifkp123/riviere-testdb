import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';

import '../Constants/myColors.dart';

void showLocationBottomSheet(BuildContext context,String route,String region,String locationController) {
  TextEditingController searchController = TextEditingController();
   searchController.text=locationController;

  int? selectedIndex;

  showModalBottomSheet( 
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54,
    builder: (context) {
      return StatefulBuilder(builder: (context, setState) {
        return Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              top: 15,
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 8.0),
                      child: Text(
                        "Select or Add Location",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    IconButton(
                      icon: Container(
                          height: 23,
                          width: 23,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.black,)
                          ),
                          child: const Icon(Icons.close, size: 18,color: Colors.black,)),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),

                const SizedBox(height: 10),
                Consumer<SalesExecutiveProvider>(
                  builder: (context12,provider,child) {
                    return TextFormField(
                      controller: searchController,
                      onChanged: (value) {
                        setState(() {
                          provider.filteredLocationList =provider.locationList
                              .where((location) => location.locationName.toLowerCase()
                              .contains(value.toLowerCase()))
                              .toList();
                        });
                      },
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(vertical: 5),
                        hintText: "Select or Add Location",
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon:  searchController.text.isNotEmpty
                            ? IconButton(
                          icon: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.grey),
                            ),
                            child: const Icon(Icons.close, size: 17),
                          ),
                          onPressed: () {

                            setState(() {
                              searchController.clear();
                              provider.enquiryCustomerLocationCt.clear();
                              provider.filteredLocationList = List.from(provider.locationList);
                            });
                          },
                        )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    );
                  }
                ),
                const SizedBox(height: 10),
                Expanded(
                  child:Consumer<SalesExecutiveProvider>(
                      builder: (context125,provider,child) {
                      return ListView.separated(
                        itemCount: provider.filteredLocationList.length,
                        separatorBuilder: (_, index) => const Divider(height: 1),
                        itemBuilder: (_, index) {
                          bool isSelected = selectedIndex == index;
                          return InkWell(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                                provider.setLocation(provider.filteredLocationList[index].locationName);
                              });
                              print("Selected: ${provider.filteredLocationList[index].locationName}");
                            },
                            child: Container(
                              color: isSelected ? blueDBF3 : Colors.transparent,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                  horizontal: 10,
                                ),
                                child: Text(
                                  provider.filteredLocationList[index].locationName,
                                  style: const TextStyle(fontSize: 15,fontFamily: "Poppins",),

                                ),
                              ),
                            ),
                          );
                        },
                      );
                    }
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 16,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 40,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                            side: const BorderSide(color: violet3F9D),
                          ),
                        ),
                        child: const Text(
                          "Back",
                          style: TextStyle(
                            color: violet3F9D,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Consumer<SalesExecutiveProvider>(
                          builder: (context12,provider,child) {
                          return ElevatedButton(
                            onPressed: () {

                              if( provider.enquiryCustomerLocationCt.text.isNotEmpty||searchController.text.isNotEmpty){
                                if(searchController.text.isNotEmpty&&provider.enquiryCustomerLocationCt.text.isEmpty){
                                  bool containsLocation = provider.filteredLocationList.any((location) => location.locationName ==  searchController.text,);
                                  if(!containsLocation){
                                    provider.setLocation(searchController.text);
                                  }else{
                                    ScaffoldMessenger.of(context).clearSnackBars();
                                    final screenHeight = MediaQuery.of(context).size.height;
                                    final safeBottomMargin = screenHeight * 0.8;
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        duration: const Duration(seconds: 3),
                                        content: const Text(
                                            'Location already exists',
                                          style: TextStyle(fontSize: 15),
                                        ),
                                        backgroundColor: Colors.red,
                                        dismissDirection: DismissDirection.up,
                                        behavior: SnackBarBehavior.floating,
                                        margin: EdgeInsets.only(
                                          bottom: safeBottomMargin,
                                          left: 10,
                                          right: 10,
                                        ),
                                      ),
                                    );

                                  }
                                }else{
                                  finish(context);
                                }
                              }else{
                                ScaffoldMessenger.of(context).clearSnackBars();
                                final screenHeight = MediaQuery.of(context).size.height;
                                final safeBottomMargin = screenHeight * 0.8;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    duration: const Duration(seconds: 3),
                                    content: const Text(
                                      'Please select or add location',
                                      style: TextStyle(fontSize: 15),
                                    ),
                                    backgroundColor: Colors.red,
                                    dismissDirection: DismissDirection.up,
                                    behavior: SnackBarBehavior.floating,
                                    margin: EdgeInsets.only(
                                      bottom: safeBottomMargin,
                                      left: 10,
                                      right: 10,
                                    ),
                                  ),
                                );
                              }
                              },
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 35,
                              ),
                              backgroundColor: violet3F9D,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(50),
                              ),
                            ),
                            child: const Text(
                              "Continue",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                        }
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      });
    },
  );
}

void showBuildingNameBottomSheet(BuildContext context,String route,String region,String buildingNameController) {
  TextEditingController searchController = TextEditingController();
   searchController.text=buildingNameController;

  int? selectedIndex;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54,
    builder: (context) {
      return StatefulBuilder(builder: (context, setState) {
        return Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              top: 15,
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 8.0),
                      child: Text(
                        "Select or Add Building",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    IconButton(
                      icon: Container(
                        height: 23,
                          width: 23,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.black,)
                          ),
                          child: const Icon(Icons.close, size: 18,color: Colors.black,)),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Consumer<SalesExecutiveProvider>(
                  builder: (context12,provider,child) {
                    return TextFormField(
                      controller: searchController,
                      onChanged: (value) {
                        setState(() {
                          provider.filteredBuildingsList =provider.buildingsList
                              .where((location) => location.buildingName.toLowerCase()
                              .contains(value.toLowerCase()))
                              .toList();
                        });
                      },
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(vertical: 5),
                        hintText: "Select or Add Building",
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon:  searchController.text.isNotEmpty
                            ? IconButton(
                          icon: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.grey),
                            ),
                            child: const Icon(Icons.close, size: 17),
                          ),
                          onPressed: () {

                            setState(() {
                              searchController.clear();
                              provider.enquiryCustomerBuildingNameCt.clear();
                              provider.filteredBuildingsList = List.from(provider.buildingsList);
                            });
                          },
                        )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    );
                  }
                ),
                const SizedBox(height: 10),
                Expanded(
                  child:Consumer<SalesExecutiveProvider>(
                      builder: (context125,provider,child) {
                      return ListView.separated(
                        itemCount: provider.filteredBuildingsList.length,
                        separatorBuilder: (_, index) => const Divider(height: 1),
                        itemBuilder: (_, index) {
                          bool isSelected = selectedIndex == index;
                          return InkWell(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                                provider.setBuildingName(provider.filteredBuildingsList[index].buildingName);
                              });
                              print("Selected: ${provider.filteredBuildingsList[index].buildingName}");
                            },
                            child: Container(
                              color: isSelected ? blueDBF3 : Colors.transparent,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                  horizontal: 10,
                                ),
                                child: Text(
                                  "${provider.filteredBuildingsList[index].buildingName} - No:${provider.filteredBuildingsList[index].buildingNumber}",
                                  style: const TextStyle(fontSize: 15,fontFamily: "Poppins",),
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    }
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 16,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 40,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                            side: const BorderSide(color: violet3F9D),
                          ),
                        ),
                        child: const Text(
                          "Back",
                          style: TextStyle(
                            color: violet3F9D,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Consumer<SalesExecutiveProvider>(
                          builder: (context12,provider,child) {
                          return ElevatedButton(
                            onPressed: () {
                              if( provider.enquiryCustomerBuildingNameCt.text.isNotEmpty||searchController.text.isNotEmpty){
                                if(searchController.text.isNotEmpty&&provider.enquiryCustomerBuildingNameCt.text.isEmpty){
                                  bool containsBuildingName= provider.filteredBuildingsList.any((location) => location.buildingName ==  searchController.text,);
                                  if(!containsBuildingName){
                                    provider.setBuildingName(searchController.text);
                                  }else{
                                    ScaffoldMessenger.of(context).clearSnackBars();
                                    final screenHeight = MediaQuery.of(context).size.height;
                                    final safeBottomMargin = screenHeight * 0.8;
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        duration: const Duration(seconds: 3),
                                        content: const Text(
                                          'Building already exists',
                                          style: TextStyle(fontSize: 15),
                                        ),
                                        backgroundColor: Colors.red,
                                        dismissDirection: DismissDirection.up,
                                        behavior: SnackBarBehavior.floating,
                                        margin: EdgeInsets.only(
                                          bottom: safeBottomMargin,
                                          left: 10,
                                          right: 10,
                                        ),
                                      ),
                                    );
                                  }
                                }else{
                                  if(searchController.text.isNotEmpty){
                               provider.setBuildingName(searchController.text);
                                  }
                                  finish(context);
                                }
                              }else{
                                ScaffoldMessenger.of(context).clearSnackBars();
                                final screenHeight = MediaQuery.of(context).size.height;
                                final safeBottomMargin = screenHeight * 0.8;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    duration: const Duration(seconds: 3),
                                    content: const Text(
                                      'Please select or add Building name ',
                                      style: TextStyle(fontSize: 15),
                                    ),
                                    backgroundColor: Colors.red,
                                    dismissDirection: DismissDirection.up,
                                    behavior: SnackBarBehavior.floating,
                                    margin: EdgeInsets.only(
                                      bottom: safeBottomMargin,
                                      left: 10,
                                      right: 10,
                                    ),
                                  ),
                                );
                              }
                              },
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 35,
                              ),
                              backgroundColor: violet3F9D,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(50),
                              ),
                            ),
                            child: const Text(
                              "Continue",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                        }
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      });
    },
  );
}

void showCurrentSupplierBottomSheet(BuildContext context,String route,String region,String supplierController) {
  TextEditingController searchController = TextEditingController();
   searchController.text=supplierController;
  int? selectedIndex;
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54,
    builder: (context88) {
      return StatefulBuilder(builder: (context56, setState) {
        return Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              top: 15,
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 8.0),
                      child: Text(
                        "Select or Current Supplier",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    IconButton(
                      icon: Container(
                          height: 23,
                          width: 23,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.black,)
                          ),
                          child: const Icon(Icons.close, size: 18,color: Colors.black,)),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Consumer<SalesExecutiveProvider>(
                  builder: (context12,provider,child) {
                    return TextFormField(
                      controller: searchController,
                      onChanged: (value) {
                        setState(() {
                          provider.filteredCurrentSupplierList =provider.currentSupplierList
                              .where((location) => location.supplierName.toLowerCase()
                              .contains(value.toLowerCase()))
                              .toList();
                        });
                      },
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(vertical: 5),
                        hintText: "Select or Current Supplier",
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon:  searchController.text.isNotEmpty
                            ? IconButton(
                          icon: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.grey),
                            ),
                            child: const Icon(Icons.close, size: 17),
                          ),
                          onPressed: () {
                            setState(() {
                              searchController.clear();
                              provider.enquiryCustomerCurrentSupplierCt.clear();
                              provider.filteredCurrentSupplierList = List.from(provider.currentSupplierList);
                            });
                          },
                        )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    );
                  }
                ),
                const SizedBox(height: 10),
                Expanded(
                  child:Consumer<SalesExecutiveProvider>(
                      builder: (context125,provider,child) {
                      return ListView.separated(
                        itemCount: provider.filteredCurrentSupplierList.length,
                        separatorBuilder: (_, index) => const Divider(height: 1),
                        itemBuilder: (_, index) {
                          bool isSelected = selectedIndex == index;
                          return InkWell(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                                provider.setCurrentSupplier(provider.filteredCurrentSupplierList[index].supplierName);
                              });
                              print("Selected: ${provider.filteredCurrentSupplierList[index].supplierName}");
                            },
                            child: Container(
                              color: isSelected ? blueDBF3 : Colors.transparent,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                  horizontal: 10,
                                ),
                                child: Text(
                                  provider.filteredCurrentSupplierList[index].supplierName,
                                  style: const TextStyle(fontSize: 15,fontFamily: "Poppins",),
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    }
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 16,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 40,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                            side: const BorderSide(color: violet3F9D),
                          ),
                        ),
                        child: const Text(
                          "Back",
                          style: TextStyle(
                            color: violet3F9D,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Consumer<SalesExecutiveProvider>(
                          builder: (context12,provider,child) {
                          return ElevatedButton(
                            onPressed: () {
                              if( provider.enquiryCustomerCurrentSupplierCt.text.isNotEmpty||searchController.text.isNotEmpty){
                                if(searchController.text.isNotEmpty&&provider.enquiryCustomerCurrentSupplierCt.text.isEmpty){
                                  bool containsBuildingName= provider.filteredCurrentSupplierList.any((location) => location.supplierName ==  searchController.text,);
                                  if(!containsBuildingName){
                                    provider.setCurrentSupplier(searchController.text);
                                  }else{
                                    ScaffoldMessenger.of(context).clearSnackBars();
                                    final screenHeight = MediaQuery.of(context).size.height;
                                    final safeBottomMargin = screenHeight * 0.8;
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        duration: const Duration(seconds: 3),
                                        content: const Text(
                                            'Building already exists',
                                          style: TextStyle(fontSize: 15),
                                        ),
                                        backgroundColor: Colors.red,
                                        dismissDirection: DismissDirection.up,
                                        behavior: SnackBarBehavior.floating,
                                        margin: EdgeInsets.only(
                                          bottom: safeBottomMargin,
                                          left: 10,
                                          right: 10,
                                        ),
                                      ),
                                    );
                                  }
                                }else{
                                  if(searchController.text.isNotEmpty){
                               provider.setCurrentSupplier(searchController.text);
                                  }
                                  finish(context);
                                }
                              }else{
                                ScaffoldMessenger.of(context).clearSnackBars();
                                final screenHeight = MediaQuery.of(context).size.height;
                                final safeBottomMargin = screenHeight * 0.8;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    duration: const Duration(seconds: 3),
                                    content: const Text(
                                      'Please select or add Building name ',
                                      style: TextStyle(fontSize: 15),
                                    ),
                                    backgroundColor: Colors.red,
                                    dismissDirection: DismissDirection.up,
                                    behavior: SnackBarBehavior.floating,
                                    margin: EdgeInsets.only(
                                      bottom: safeBottomMargin,
                                      left: 10,
                                      right: 10,
                                    ),
                                  ),
                                );
                              }
                              },
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 35,
                              ),
                              backgroundColor: violet3F9D,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(50),
                              ),
                            ),
                            child: const Text(
                              "Continue",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                        }
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      });
    },
  );
}

void showWeekBottomSheet(BuildContext context,String weekController) {
  TextEditingController searchController = TextEditingController();
   searchController.text=weekController;

  int? selectedIndex;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54,
    builder: (context) {
      return StatefulBuilder(builder: (context56, setState) {
        return Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * 0.47,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              top: 15,
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 8.0),
                      child: Text(
                        "Select delivery day",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    IconButton(
                      icon: Container(
                          height: 23,
                          width: 23,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.black,)
                          ),
                          child: const Icon(Icons.close, size: 18,color: Colors.black,)),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),

                const SizedBox(height: 10),
                Expanded(
                  child:Consumer<SalesExecutiveProvider>(
                      builder: (context125,provider,child) {
                        return ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: provider.daysOfWeek.length,
                          separatorBuilder: (_, index) => const Divider(height: 1),
                          itemBuilder: (_, index) {
                            bool isSelected = selectedIndex == index;
                            return InkWell(
                              onTap: () {
                                setState(() {
                                  selectedIndex = index;
                                  provider.pickWeek(provider.daysOfWeek[index]);
                                  finish(context);

                                });
                              },
                              child: Container(
                                color: isSelected ? blueDBF3 : Colors.transparent,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 10,
                                  ),
                                  child: Text(
                                    provider.daysOfWeek[index],
                                    style: const TextStyle(fontSize: 15,fontFamily: "Poppins",),
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      }
                  ),
                ),
              ],
            ),
          ),
        );
      });
    },
  );
}