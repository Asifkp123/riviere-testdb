import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';

import '../Constants/myColors.dart';

void showCustomBottomSheet(BuildContext context,String route,String region) {
  TextEditingController searchController = TextEditingController();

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
          height: MediaQuery.of(context).size.height * 0.75,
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
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios, size: 18),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 3),
                    const Text(
                      "Select or Add Location",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(width: 48),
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
                            searchController.clear();
                            setState(() {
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
                                  vertical: 14,
                                  horizontal: 10,
                                ),
                                child: Text(
                                  provider.filteredLocationList[index].locationName,
                                  style: const TextStyle(fontSize: 16),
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
                                    provider.addNewLocation(context,route,region, provider.enquiryCustomerLocationCt.text);
                                    print('Location added:${ provider.enquiryCustomerLocationCt.text}');
                                  }else{
                                    SnackBar snackBar = SnackBar(duration: const Duration(seconds: 3),
                                      content: const Text('Location already exists',
                                          style: TextStyle(fontSize: 15)),
                                      backgroundColor: Colors.red,
                                      dismissDirection: DismissDirection.up,
                                      behavior: SnackBarBehavior.floating,
                                      margin: EdgeInsets.only(
                                          bottom: MediaQuery.of(context).size.height - 100,
                                          left: 10,
                                          right: 10),
                                    );
                                    ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                  }
                                }else{
                                  finish(context);
                                }

                              }else{
                                SnackBar snackBar = SnackBar(duration: const Duration(seconds: 3),
                                  content: const Text('Please select or add location',
                                      style: TextStyle(fontSize: 15)),
                                  backgroundColor: Colors.red,
                                  dismissDirection: DismissDirection.up,
                                  behavior: SnackBarBehavior.floating,
                                  margin: EdgeInsets.only(
                                      bottom: MediaQuery.of(context).size.height - 150,
                                      left: 10,
                                      right: 10),
                                );
                                ScaffoldMessenger.of(context).showSnackBar(snackBar);
                              }

                              print("Continue pressed");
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