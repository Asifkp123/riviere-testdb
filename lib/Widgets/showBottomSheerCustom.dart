import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../Constants/fontSize.dart';
import '../Constants/fontWeights.dart';
import '../Constants/myColors.dart';
import 'TextFormField_Widget.dart';
import 'dart:developer' as developer;
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> showLocationBottomSheet(BuildContext context, String locationController,
    String route, String region, GlobalKey<FormState> formKey, {bool showAddOption = true}) async {
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54,
    builder: (context) {
      return _LocationBottomSheetContent(
        locationController: locationController,
        route: route,
        region: region,
        formKey: formKey,
        showAddOption: showAddOption,
      );
    },
  );
}

class _LocationBottomSheetContent extends StatefulWidget {
  final String locationController;
  final String route;
  final String region;
  final GlobalKey<FormState> formKey;
  final bool showAddOption;

  const _LocationBottomSheetContent({
    required this.locationController,
    required this.route,
    required this.region,
    required this.formKey,
    required this.showAddOption,
  });

  @override
  State<_LocationBottomSheetContent> createState() => _LocationBottomSheetContentState();
}

class _LocationBottomSheetContentState extends State<_LocationBottomSheetContent> {
  late TextEditingController searchController;
  late FocusNode searchFocusNode;
  int? selectedIndex;

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController(text: widget.locationController);
    searchFocusNode = FocusNode();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      searchFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var route = widget.route;
    var region = widget.region;
    var formKey = widget.formKey;
    var showAddOption = widget.showAddOption;

    return SafeArea(
      child: Container(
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
              const Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 8.0),
                    child: Text(
                      "Select or Add Location",
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Consumer<SalesExecutiveProvider>(
                  builder: (context12, provider, child) {
                searchFocusNode.onKey = (FocusNode node, RawKeyEvent event) {
                  print("DEBUG: showLocationBottomSheet onKey: ${event.logicalKey.keyLabel}, eventType: ${event.runtimeType}");
                  if (event is RawKeyDownEvent && provider.filteredLocationList.isNotEmpty) {
                    if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
                      setState(() {
                        if (selectedIndex == null) {
                          selectedIndex = 0;
                        } else {
                          selectedIndex = (selectedIndex! + 1) % provider.filteredLocationList.length;
                        }
                      });
                      return KeyEventResult.handled;
                    } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                      setState(() {
                        if (selectedIndex == null || selectedIndex == 0) {
                          selectedIndex = provider.filteredLocationList.length - 1;
                        } else {
                          selectedIndex = selectedIndex! - 1;
                        }
                      });
                      return KeyEventResult.handled;
                    } else if (event.logicalKey == LogicalKeyboardKey.enter ||
                        event.logicalKey == LogicalKeyboardKey.numpadEnter) {
                      final activeIndex = selectedIndex ?? 0;
                      if (activeIndex >= 0 && activeIndex < provider.filteredLocationList.length) {
                        final item = provider.filteredLocationList[activeIndex];
                        setState(() {
                          selectedIndex = activeIndex;
                          provider.setLocation(item.locationName);
                          provider.enquiryCustomerBuildingNameCt.clear();
                          provider.enquiryCustomerBuildingSectionCt.clear();
                          provider.enquiryCustomerBuildingNumberCt.clear();
                          provider.enquiryCustomerBuildingIdCt.clear();
                          provider.fetchBuildings(region, route, item.locationName);
                        });
                        finish(context);
                      }
                      return KeyEventResult.handled;
                    }
                  }
                  return KeyEventResult.ignored;
                };

                return TextFormField(
                  controller: searchController,
                  focusNode: searchFocusNode,
                  autofocus: true,
                  onChanged: (value) {
                    setState(() {
                      provider.filteredLocationList = provider.locationList
                          .where((location) => location.locationName
                              .toLowerCase()
                              .contains(value.toLowerCase()))
                              .toList();
                      selectedIndex = null;
                    });
                  },
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(vertical: 5),
                    hintText: "Select Location",
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: searchController.text.isNotEmpty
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
                                provider.filteredLocationList =
                                    List.from(provider.locationList);
                                selectedIndex = null;
                              });
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                );
              }),
              if (showAddOption)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 10,
                  ),
                  child: InkWell(
                    onTap: () {
                      finish(context);
                      addNewLocationBottomSheet(
                          context, route, region, formKey);
                    },
                    child: Row(
                      children: [
                        const Icon(
                          Icons.add,
                          size: 20,
                          color: blue3F9D,
                        ),
                        Text(
                          " Add New Location",
                          style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: blue3F9D),
                        ),
                      ],
                    ),
                  ),
                ),
              Expanded(
                child: Consumer<SalesExecutiveProvider>(
                    builder: (context125, provider, child) {
                  return provider.isLocationLoading
                      ? Center(
                          child: CircleAvatar(
                            backgroundColor: Colors.transparent,
                            radius: 20,
                            child: Image.asset('assets/loading.gif'),
                          ),
                        )
                      : provider.filteredLocationList.isNotEmpty
                          ? ListView.separated(
                              itemCount:
                                  provider.filteredLocationList.length,
                              padding: const EdgeInsets.only(bottom: 15),
                              separatorBuilder: (_, index) =>
                                  const Divider(height: 1),
                              itemBuilder: (_, index) {
                                bool isSelected = selectedIndex == index;
                                var item =
                                    provider.filteredLocationList[index];
                                return InkWell(
                                  onTap: () {
                                    setState(() {
                                      selectedIndex = index;
                                      provider
                                          .setLocation(item.locationName);
                                      provider.enquiryCustomerBuildingNameCt
                                          .clear();
                                      provider
                                          .enquiryCustomerBuildingSectionCt
                                          .clear();
                                      provider
                                          .enquiryCustomerBuildingNumberCt
                                          .clear();
                                      provider.enquiryCustomerBuildingIdCt
                                          .clear();
                                      provider.fetchBuildings(
                                          region, route, item.locationName);
                                    });
                                    finish(context);
                                  },
                                  child: Container(
                                    color: isSelected
                                        ? blueDBF3
                                        : Colors.transparent,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 10,
                                        horizontal: 10,
                                      ),
                                      child: Text(
                                        item.locationName,
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontFamily: "Poppins",
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            )
                          : Padding(
                              padding: const EdgeInsets.only(top: 80),
                              child: Text_Widget(
                                text: "No Data found !!!",
                                fontSize: font14,
                                fontweight: wt500,
                                color: Colors.grey,
                              ),
                            );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void addNewLocationBottomSheet(BuildContext context, String route,
    String region, GlobalKey<FormState> formKey) {
  final localFormKey = GlobalKey<FormState>();
  TextEditingController searchController = TextEditingController();
  var width = MediaQuery.of(context).size.width;
  // searchController.text=buildingNameController;
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54,
    builder: (context) {
      return Padding(
        padding:
            EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: StatefulBuilder(builder: (context55, setState) {
          return Container(
            width: MediaQuery.of(context).size.width,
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
              child: Form(
                key: localFormKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 8.0),
                          child: Text(
                            "Add New Location",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w500),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Consumer<SalesExecutiveProvider>(
                        builder: (context12, provider, child) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 10.0),
                              child: Row(
                                children: [
                                  Text(
                                    'Location',
                                    style: GoogleFonts.plusJakartaSans(
                                        textStyle: TextStyle(
                                            color: cl3333,
                                            fontSize: 12,
                                            fontWeight: wt400)),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            TextFormField(
                              controller: searchController,
                              style: GoogleFonts.poppins(
                                  textStyle: const TextStyle(
                                      color: cl3333,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500)),
                              maxLines: 1,
                              inputFormatters: [
                                CapitalizeFirstLetterFormatter(),
                              ],
                              keyboardType: TextInputType.name,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 1, horizontal: 10),
                                hintText: "Location",
                                border: const OutlineInputBorder(
                                  borderSide: BorderSide(color: clB4B4B4),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                ),
                                enabledBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(color: clB4B4B4),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                ),
                                disabledBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(color: clB4B4B4),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10.0)),
                                ),
                                hintStyle: TextStyle(
                                    fontSize: 12,
                                    fontWeight: wt400,
                                    color: grey9B9B),
                              ),
                              onChanged: (value) {
                                String initialValue = value;
                                if (initialValue.isNotEmpty) {
                                  initialValue = initialValue[0].toUpperCase() +
                                      initialValue.substring(1);
                                }
                                searchController.text = initialValue;
                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  if (provider
                                      .enquiryCustomerLocationCt.text.isEmpty) {
                                    return 'Please add Location';
                                  }
                                } else {
                                  bool containsLocation =
                                      provider.filteredLocationList.any(
                                    (location) =>
                                        location.locationName.toLowerCase() ==
                                        value.toLowerCase(),
                                  );
                                  if (containsLocation) {
                                    return 'Location already exists';
                                  }
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              height: 45,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  border: Border.all(color: Colors.black54),
                                  borderRadius: BorderRadius.circular(30)),
                              child: const Text(
                                "Close",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        Consumer<SalesExecutiveProvider>(
                            builder: (context12, provider, child) {
                          return Expanded(
                            child: InkWell(
                              onTap: () {
                                if (localFormKey.currentState!.validate()) {
                                  provider.setLocation(searchController.text);
                                  provider.addNewLocationToList(searchController.text, route, region);
                                  finish(context);
                                }
                              },
                              child: Container(
                                width: width * .42,
                                height: 45,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: violet3F9D,
                                    borderRadius: BorderRadius.circular(30)),
                                child: const Text(
                                  "Add",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                    const SizedBox(height: 15),
                  ],
                ),
              ),
            ),
          );
        }),
      );
    },
  );
}

void showBuildingNameBottomSheet(
    BuildContext context,
    String route,
    String region,
    String buildingNameController,
    GlobalKey<FormState> formKey) {
  TextEditingController searchController = TextEditingController();
  searchController.text = buildingNameController;
  Provider.of<SalesExecutiveProvider>(context, listen: false).fetchSalesmanStaff();

  int? selectedIndex;
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54,
    builder: (context) {
      return StatefulBuilder(builder: (context45, setState) {
        return SafeArea(
          child: Container(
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
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 8.0),
                        child: Text(
                          "Select or Add Building",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      // IconButton(
                      //   icon: Container(
                      //     height: 23,
                      //       width: 23,
                      //       decoration: BoxDecoration(
                      //         color: Colors.white,
                      //         shape: BoxShape.circle,
                      //         border: Border.all(color: Colors.black,)
                      //       ),
                      //       child: const Icon(Icons.close, size: 18,color: Colors.black,)),
                      //   onPressed: () => Navigator.pop(context),
                      // ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Consumer<SalesExecutiveProvider>(
                      builder: (context12, provider, child) {
                    return TextFormField(
                      controller: searchController,
                      onChanged: (value) {
                        setState(() {
                          provider.filteredBuildingsList = provider
                              .buildingsList
                              .where((location) => location.buildingName
                                  .toLowerCase()
                                  .contains(value.toLowerCase()))
                              .toList();
                        });
                      },
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(vertical: 5),
                        hintText: "Search Buildings",
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: searchController.text.isNotEmpty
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
                                    provider.enquiryCustomerBuildingNameCt
                                        .clear();
                                    provider.enquiryCustomerBuildingNumberCt
                                        .clear();
                                    provider.filteredBuildingsList =
                                        List.from(provider.buildingsList);
                                  });
                                },
                              )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    );
                  }),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 10,
                    ),
                    child: Consumer<SalesExecutiveProvider>(
                        builder: (context, salesExPro, _) {
                      return InkWell(
                        onTap: () {
                          finish(context);
                          salesExPro.fetchSalesmanStaff();
                          addNewBuildingBottomSheet(
                              context, route, region, formKey);
                        },
                        child: Row(
                          children: [
                            const Icon(
                              Icons.add,
                              size: 20,
                              color: blue3F9D,
                            ),
                            Text(
                              " Add New Building",
                              style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: blue3F9D),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                  Expanded(
                    child: Consumer<SalesExecutiveProvider>(
                        builder: (context125, provider, child) {
                      final Map<String, String> sectionStaffMap = {};
                      for (var staff in provider.salesmanStaffList) {
                        final sec = staff['section'];
                        final name = staff['name'];
                        if (sec != null && sec.isNotEmpty && name != null && name.isNotEmpty) {
                          if (sectionStaffMap.containsKey(sec)) {
                            sectionStaffMap[sec] = '${sectionStaffMap[sec]}, $name';
                          } else {
                            sectionStaffMap[sec] = name;
                          }
                        }
                      }
                      return provider.filteredBuildingsList.isNotEmpty
                          ? ListView.separated(
                              itemCount: provider.filteredBuildingsList.length,
                              padding: const EdgeInsets.only(bottom: 15),
                              separatorBuilder: (_, index) =>
                                  const Divider(height: 1),
                              itemBuilder: (_, index) {
                                bool isSelected = selectedIndex == index;
                                var item =
                                    provider.filteredBuildingsList[index];
                                final staffNames = item.section.isNotEmpty
                                    ? (sectionStaffMap[item.section] ?? '')
                                    : '';
                                return InkWell(
                                  onTap: () {
                                    setState(() {
                                      selectedIndex = index;
                                      provider.setBuildingName(
                                          item.buildingName,
                                          item.buildingId,
                                          item.buildingNumber,
                                          item.section);
                                    });
                                    finish(context);
                                  },
                                  child: Container(
                                    color: isSelected
                                        ? blueDBF3
                                        : Colors.transparent,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 10,
                                        horizontal: 10,
                                      ),
                                      child: Text(
                                        "${item.buildingName} - No:${item.buildingNumber}${item.section.isNotEmpty ? ' - ${item.section}' : ''}${provider.isLoadingSalesmanStaff && item.section.isNotEmpty && staffNames.isEmpty ? ' (Loading...)' : (staffNames.isNotEmpty ? ' ($staffNames)' : '')}",
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontFamily: "Poppins",
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            )
                          : Padding(
                              padding: const EdgeInsets.only(top: 80),
                              child: Text_Widget(
                                text: "No Data found !!!",
                                fontSize: font14,
                                fontweight: wt500,
                                color: Colors.grey,
                              ),
                            );
                    }),
                  ),
                ],
              ),
            ),
          ),
        );
      });
    },
  );
}

void showBuildingNumberBottomSheet(
    BuildContext context,
    String route,
    String region,
    String buildingNumberController,
    GlobalKey<FormState> formKey) {
  TextEditingController searchController = TextEditingController();
  searchController.text = buildingNumberController;
  Provider.of<SalesExecutiveProvider>(context, listen: false).fetchSalesmanStaff();

  int? selectedIndex;
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54,
    builder: (context) {
      return StatefulBuilder(builder: (context45, setState) {
        return SafeArea(
          child: Container(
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
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 8.0),
                        child: Text(
                          "Select or Add Building Number",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      // IconButton(
                      //   icon: Container(
                      //     height: 23,
                      //       width: 23,
                      //       decoration: BoxDecoration(
                      //         color: Colors.white,
                      //         shape: BoxShape.circle,
                      //         border: Border.all(color: Colors.black,)
                      //       ),
                      //       child: const Icon(Icons.close, size: 18,color: Colors.black,)),
                      //   onPressed: () => Navigator.pop(context),
                      // ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Consumer<SalesExecutiveProvider>(
                      builder: (context12, provider, child) {
                    return TextFormField(
                      controller: searchController,
                      onChanged: (value) {
                        setState(() {
                          provider.filteredBuildingsList = provider
                              .buildingsList
                              .where((location) => location.buildingNumber
                                  .toLowerCase()
                                  .contains(value.toLowerCase()))
                              .toList();
                        });
                      },
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(vertical: 5),
                        hintText: "Search Buildings",
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: searchController.text.isNotEmpty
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
                                    provider.enquiryCustomerBuildingNameCt
                                        .clear();
                                    provider.enquiryCustomerBuildingNumberCt
                                        .clear();
                                    provider.filteredBuildingsList =
                                        List.from(provider.buildingsList);
                                  });
                                },
                              )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    );
                  }),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 10,
                    ),
                    child: Consumer<SalesExecutiveProvider>(
                        builder: (context, salesExPro, _) {
                      return InkWell(
                        onTap: () {
                          finish(context);
                          salesExPro.fetchSalesmanStaff();
                          addNewBuildingBottomSheet(
                              context, route, region, formKey);
                        },
                        child: Row(
                          children: [
                            const Icon(
                              Icons.add,
                              size: 20,
                              color: blue3F9D,
                            ),
                            Text(
                              " Add New Building",
                              style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: blue3F9D),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                  Expanded(
                    child: Consumer<SalesExecutiveProvider>(
                        builder: (context125, provider, child) {
                      final Map<String, String> sectionStaffMap = {};
                      for (var staff in provider.salesmanStaffList) {
                        final sec = staff['section'];
                        final name = staff['name'];
                        if (sec != null && sec.isNotEmpty && name != null && name.isNotEmpty) {
                          if (sectionStaffMap.containsKey(sec)) {
                            sectionStaffMap[sec] = '${sectionStaffMap[sec]}, $name';
                          } else {
                            sectionStaffMap[sec] = name;
                          }
                        }
                      }
                      return provider.filteredBuildingsList.isNotEmpty
                          ? ListView.separated(
                              itemCount: provider.filteredBuildingsList.length,
                              padding: const EdgeInsets.only(bottom: 15),
                              separatorBuilder: (_, index) =>
                                  const Divider(height: 1),
                              itemBuilder: (_, index) {
                                bool isSelected = selectedIndex == index;
                                var item =
                                    provider.filteredBuildingsList[index];
                                final staffNames = item.section.isNotEmpty
                                    ? (sectionStaffMap[item.section] ?? '')
                                    : '';
                                return InkWell(
                                  onTap: () {
                                    setState(() {
                                      selectedIndex = index;
                                      provider.setBuildingName(
                                          item.buildingName,
                                          item.buildingId,
                                          item.buildingNumber,
                                          item.section);
                                    });
                                    finish(context);
                                  },
                                  child: Container(
                                    color: isSelected
                                        ? blueDBF3
                                        : Colors.transparent,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 10,
                                        horizontal: 10,
                                      ),
                                      child: Text(
                                        "${item.buildingName} - No:${item.buildingNumber}${item.section.isNotEmpty ? ' - ${item.section}' : ''}${provider.isLoadingSalesmanStaff && item.section.isNotEmpty && staffNames.isEmpty ? ' (Loading...)' : (staffNames.isNotEmpty ? ' ($staffNames)' : '')}",
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontFamily: "Poppins",
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            )
                          : Padding(
                              padding: const EdgeInsets.only(top: 80),
                              child: Text_Widget(
                                text: "No Data found !!!",
                                fontSize: font14,
                                fontweight: wt500,
                                color: Colors.grey,
                              ),
                            );
                    }),
                  ),
                ],
              ),
            ),
          ),
        );
      });
    },
  );
}

// void addNewBuildingBottomSheet(BuildContext context,String route,String region,GlobalKey<FormState> formKey) {
//   TextEditingController searchController = TextEditingController();
//   var height = MediaQuery.of(context).size.height;
//   var width = MediaQuery.of(context).size.width;
//
//   // searchController.text=buildingNameController;
//    showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     backgroundColor: Colors.transparent,
//     barrierColor: Colors.black54,
//     builder: (context) {
//       return StatefulBuilder(builder: (context58, setState) {
//         return Container(
//           width: MediaQuery.of(context).size.width,
//           height: MediaQuery.of(context).size.height * 0.8,
//           alignment: Alignment.topCenter,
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
//             child: Form(
//               key: formKey,
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Row(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8.0),
//                         child: Text(
//                           "Add New Building",
//                           style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//                           textAlign: TextAlign.center,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   Consumer<SalesExecutiveProvider>(
//                       builder: (context12,provider,child) {
//                         return Padding(
//                           padding: const EdgeInsets.symmetric(),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Padding(
//                                 padding: const EdgeInsets.only(left: 10.0),
//                                 child: Row(
//                                   children: [
//                                     Text(
//                                       'Building Name',
//                                       style: GoogleFonts.plusJakartaSans(
//                                           textStyle: TextStyle(
//                                               color: cl3333,
//                                               fontSize: 12,
//                                               fontWeight: wt400)),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               const SizedBox(
//                                 height: 2,
//                               ),
//                               TextFormField(
//                                 controller: searchController,
//                                 style: GoogleFonts.poppins(
//                                     textStyle: const TextStyle(
//                                         color: cl3333,
//                                         fontSize: 14,
//                                         fontWeight: FontWeight.w500)),
//                                 maxLines: 1,
//                                 keyboardType:  TextInputType.name,
//                                 inputFormatters: [
//                                   CapitalizeFirstLetterFormatter(),
//                                 ],
//                                 decoration: InputDecoration(
//                                   contentPadding: const EdgeInsets.symmetric(vertical: 1, horizontal: 10),
//                                   hintText: "Building Name",
//                                   border: const OutlineInputBorder(
//                                     borderSide: BorderSide(color: clB4B4B4),
//                                     borderRadius:
//                                     BorderRadius.all(Radius.circular(10)),
//                                   ),
//                                   enabledBorder: const OutlineInputBorder(
//                                     borderSide: BorderSide(color: clB4B4B4),
//                                     borderRadius:
//                                     BorderRadius.all(Radius.circular(10)),
//                                   ),
//                                   disabledBorder: const OutlineInputBorder(
//                                     borderSide: BorderSide(color: clB4B4B4),
//                                     borderRadius:
//                                     BorderRadius.all(Radius.circular(10)),
//                                   ),
//                                   focusedBorder: const OutlineInputBorder(
//                                     borderRadius:
//                                     BorderRadius.all(Radius.circular(10.0)),
//                                   ),
//                                   hintStyle: TextStyle(fontSize: 12, fontWeight: wt400, color: grey9B9B),
//                                 ),
//                                 validator: (value){
//                                   if (value == null || value.isEmpty) {
//                                     if (provider.enquiryCustomerBuildingNameCt.text.isEmpty) {
//                                       return 'Please add Building name';
//                                     }
//                                   } else {
//                                     bool containsBuildingName = provider.filteredBuildingsList.any(
//                                           (location) => location.buildingName.toLowerCase() == value.toLowerCase(),
//                                     );
//                                     if (containsBuildingName) {
//                                       return 'Building already exists';
//                                     }
//                                   }
//                                   return null;
//                               },
//
//                               ),
//                               const SizedBox(
//                                 height: 15,
//                               ),
//
//                               DropdownButtonFormField<String>(
//                                 dropdownColor: Colors.white,
//                                 decoration: InputDecoration(
//                                   contentPadding: const EdgeInsets.symmetric(vertical: 1, horizontal: 10),
//                                   hintText: "Building Section",
//                                   hintStyle: TextStyle(fontSize: 12, fontWeight: wt400, color: grey9B9B),
//                                   border: const OutlineInputBorder(
//                                     borderSide: BorderSide(color: clB4B4B4),
//                                     borderRadius: BorderRadius.all(Radius.circular(10)),
//                                   ),
//                                   enabledBorder: const OutlineInputBorder(
//                                     borderSide: BorderSide(color: clB4B4B4),
//                                     borderRadius: BorderRadius.all(Radius.circular(10)),
//                                   ),
//                                   disabledBorder: const OutlineInputBorder(
//                                     borderSide: BorderSide(color: clB4B4B4),
//                                     borderRadius: BorderRadius.all(Radius.circular(10)),
//                                   ),
//                                   focusedBorder: const OutlineInputBorder(
//                                     borderRadius: BorderRadius.all(Radius.circular(10.0)),
//                                   ),
//                                 ),
//                                 style: GoogleFonts.poppins(
//                                   textStyle: const TextStyle(
//                                     color: cl3333,
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                                 items: const [
//                                   DropdownMenuItem(value: 'Section A', child: Text('Section A')),
//                                   DropdownMenuItem(value: 'Section B', child: Text('Section B')),
//                                 ],
//                                 onChanged: (value) {
//                                   setState(() {
//                                     provider.enquiryCustomerBuildingSectionCt.text = value!;
//                                     // enquiryCustomerBuildingSectionCt.text=
//                                   });
//                                 },
//                                 validator: (value) {
//                                   if (value == null || value.isEmpty) {
//                                     return 'Please add Building Section';
//                                   }
//                                   return null;
//                                 },
//                               ),
//
//                             ],
//                           ),
//                         );
//                       }
//                   ),
//                   const SizedBox(height: 30),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Expanded(
//                         child: InkWell(
//                           onTap: () => Navigator.pop(context),
//                           child: Container(
//                             // width: width*.42,
//                             height: 45,
//                             alignment: Alignment.center,
//                             decoration: BoxDecoration(
//                               border: Border.all(color: Colors.black54),
//                               borderRadius: BorderRadius.circular(30)
//                             ),
//                             child: const Text(
//                               "Close",
//                               style: TextStyle(
//                                 color: Colors.black,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 5,),
//                       Consumer<SalesExecutiveProvider>(
//                           builder: (context12,provider,child) {
//                           return Expanded(
//                             child: InkWell(
//                               onTap: () {
//                                 if (formKey.currentState != null && formKey.currentState!.validate()) {
//                                   if (searchController.text.isNotEmpty) {
//                                     provider.setBuildingName(searchController.text,'','',provider.enquiryCustomerBuildingSectionCt.text);
//                                     finish(context);
//                                     // finish(context);
//                                   }
//
//                                 }
//                               },
//                               child: Container(
//                                 width: width*.42,
//                                 height: 45,
//                                 alignment: Alignment.center,
//                                 decoration: BoxDecoration(
//                                 color: violet3F9D,borderRadius: BorderRadius.circular(30)
//                               ),
//                                 child: const Text(
//                                   "Add",
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           );
//                         }
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 15),
//                 ],
//               ),
//             ),
//           ),
//         );
//       });
//     },
//   );
// }
void addNewBuildingBottomSheet(BuildContext context, String route,
    String region, GlobalKey<FormState> formKey) {
  final localFormKey = GlobalKey<FormState>();
  TextEditingController searchController = TextEditingController();
  TextEditingController buildingNumberController = TextEditingController();
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  // searchController.text=buildingNameController;
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54,
    builder: (context) {
      return StatefulBuilder(builder: (context58, setState) {
        return Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * 0.8,
          alignment: Alignment.topCenter,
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
            child: Form(
              key: localFormKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 8.0),
                        child: Text(
                          "Add New Building",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w500),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Consumer<SalesExecutiveProvider>(
                      builder: (context12, provider, child) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 10.0),
                            child: Row(
                              children: [
                                Text(
                                  'Building Name',
                                  style: GoogleFonts.plusJakartaSans(
                                      textStyle: TextStyle(
                                          color: cl3333,
                                          fontSize: 12,
                                          fontWeight: wt400)),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 2,
                          ),
                          TextFormField(
                            controller: searchController,
                            style: GoogleFonts.poppins(
                                textStyle: const TextStyle(
                                    color: cl3333,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500)),
                            maxLines: 1,
                            keyboardType: TextInputType.name,
                            inputFormatters: [
                              CapitalizeFirstLetterFormatter(),
                            ],
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 1, horizontal: 10),
                              hintText: "Building Name",
                              border: const OutlineInputBorder(
                                borderSide: BorderSide(color: clB4B4B4),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              enabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide(color: clB4B4B4),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              disabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide(color: clB4B4B4),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10.0)),
                              ),
                              hintStyle: TextStyle(
                                  fontSize: 12,
                                  fontWeight: wt400,
                                  color: grey9B9B),
                            ),
                            validator: (value) {
                              if ((value == null || value.isEmpty) &&
                                  buildingNumberController.text.isEmpty) {
                                return 'Enter Building Name or Number';
                              }

                              if (value != null &&
                                  value.isNotEmpty &&
                                  buildingNumberController.text.isNotEmpty) {
                                bool alreadyExists =
                                    provider.filteredBuildingsList.any(
                                  (location) =>
                                      location.buildingName.toLowerCase() ==
                                          value.toLowerCase() &&
                                      location.buildingNumber.toLowerCase() ==
                                          buildingNumberController.text
                                              .toLowerCase(),
                                );
                                if (alreadyExists) {
                                  return 'Building already exists';
                                }
                              }
                              return null;
                            },
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 10.0),
                            child: Row(
                              children: [
                                Text(
                                  'Building Number',
                                  style: GoogleFonts.plusJakartaSans(
                                      textStyle: TextStyle(
                                          color: cl3333,
                                          fontSize: 12,
                                          fontWeight: wt400)),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 2,
                          ),
                          TextFormField(
                            controller: buildingNumberController,
                            style: GoogleFonts.poppins(
                                textStyle: const TextStyle(
                                    color: cl3333,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500)),
                            maxLines: 1,
                            keyboardType: TextInputType.text,
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 1, horizontal: 10),
                              hintText: "Building Number",
                              border: const OutlineInputBorder(
                                borderSide: BorderSide(color: clB4B4B4),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              enabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide(color: clB4B4B4),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              disabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide(color: clB4B4B4),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10.0)),
                              ),
                              hintStyle: TextStyle(
                                  fontSize: 12,
                                  fontWeight: wt400,
                                  color: grey9B9B),
                            ),
                            validator: (value) {
                              if ((value == null || value.isEmpty) &&
                                  searchController.text.isEmpty) {
                                return 'Enter Building Name or Number';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          DropdownButtonFormField<String>(
                            dropdownColor: Colors.white,
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 1, horizontal: 10),
                              hintText: provider.isLoadingSalesmanStaff
                                  ? "Loading Building Section..."
                                  : "Building Section",
                              suffixIcon: provider.isLoadingSalesmanStaff
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: Center(
                                        child: SizedBox(
                                          width: 14,
                                          height: 14,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        ),
                                      ),
                                    )
                                  : null,
                              hintStyle: TextStyle(
                                  fontSize: 12,
                                  fontWeight: wt400,
                                  color: grey9B9B),
                              border: const OutlineInputBorder(
                                borderSide: BorderSide(color: clB4B4B4),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              enabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide(color: clB4B4B4),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              disabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide(color: clB4B4B4),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10.0)),
                              ),
                            ),
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                color: cl3333,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            value: provider.enquiryCustomerBuildingSectionCt.text.isNotEmpty &&
                                    provider.salesmanStaffList.any((staff) => staff['section'] == provider.enquiryCustomerBuildingSectionCt.text)
                                ? provider.enquiryCustomerBuildingSectionCt.text
                                : null,
                            items: () {
                              final Map<String, List<String>> sectionStaffMap = {};
                              for (var staff in provider.salesmanStaffList) {
                                final sec = staff['section'];
                                final name = staff['name'];
                                if (sec != null && sec.isNotEmpty) {
                                  sectionStaffMap.putIfAbsent(sec, () => []).add(name ?? '');
                                }
                              }
                              return sectionStaffMap.entries.map((entry) {
                                final sec = entry.key;
                                final names = entry.value.where((n) => n.isNotEmpty).join(', ');
                                return DropdownMenuItem<String>(
                                  value: sec,
                                  child: Text(names.isNotEmpty ? "$sec ($names)" : sec),
                                );
                              }).toList();
                            }(),
                            onChanged: (value) {
                              setState(() {
                                provider.enquiryCustomerBuildingSectionCt.text =
                                    value!;
                                // enquiryCustomerBuildingSectionCt.text=
                              });
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                  return 'Please add Building Section';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            // width: width*.42,
                            height: 45,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                border: Border.all(color: Colors.black54),
                                borderRadius: BorderRadius.circular(30)),
                            child: const Text(
                              "Close",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Consumer<SalesExecutiveProvider>(
                          builder: (context12, provider, child) {
                        return Expanded(
                          child: InkWell(
                            onTap: () {
                              if (localFormKey.currentState != null &&
                                  localFormKey.currentState!.validate()) {
                                String buildingName =
                                    searchController.text.isNotEmpty
                                        ? searchController.text
                                        : "";
                                String buildingNumber =
                                    buildingNumberController.text.isNotEmpty
                                        ? buildingNumberController.text
                                        : "";

                                provider.setBuildingName(
                                    buildingName,
                                    '',
                                    buildingNumber,
                                    provider
                                        .enquiryCustomerBuildingSectionCt.text);
                                provider.addNewBuildingToList(
                                  buildingName: buildingName,
                                  buildingNumber: buildingNumber,
                                  section: provider.enquiryCustomerBuildingSectionCt.text,
                                  route: route,
                                  region: region,
                                );
                                finish(context);
                              }
                            },
                            child: Container(
                              width: width * .42,
                              height: 45,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  color: violet3F9D,
                                  borderRadius: BorderRadius.circular(30)),
                              child: const Text(
                                "Add",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 15),
                ],
              ),
            ),
          ),
        ),
      );
      });
    },
  );
}

void showCurrentSupplierBottomSheet(BuildContext context, String route,
    String region, String supplierController, GlobalKey<FormState> formKey) {
  TextEditingController searchController = TextEditingController();
  searchController.text = supplierController;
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
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 8.0),
                      child: Text(
                        "Select or Add Current Supplier",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Consumer<SalesExecutiveProvider>(
                    builder: (context12, provider, child) {
                  return TextFormField(
                    controller: searchController,
                    onChanged: (value) {
                      setState(() {
                        provider.filteredCurrentSupplierList = provider
                            .currentSupplierList
                            .where((location) => location.supplierName
                                .toLowerCase()
                                .contains(value.toLowerCase()))
                            .toList();
                      });
                    },
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(vertical: 5),
                      hintText: "Select Current Supplier",
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: searchController.text.isNotEmpty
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
                                  provider.enquiryCustomerCurrentSupplierIdCt
                                      .clear();
                                  provider.enquiryCustomerCurrentSupplierCt
                                      .clear();
                                  provider.filteredCurrentSupplierList =
                                      List.from(provider.currentSupplierList);
                                });
                              },
                            )
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                }),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 10,
                  ),
                  child: InkWell(
                    onTap: () {
                      finish(context);
                      addNewSupplierBottomSheet(
                          context, route, region, formKey);
                    },
                    child: Row(
                      children: [
                        const Icon(
                          Icons.add,
                          size: 20,
                          color: blue3F9D,
                        ),
                        Text(
                          " Add New Current Supplier",
                          style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: blue3F9D),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Consumer<SalesExecutiveProvider>(
                      builder: (context125, provider, child) {
                    return provider.filteredCurrentSupplierList.isNotEmpty
                        ? ListView.separated(
                            itemCount: provider.filteredCurrentSupplierList
                                .where((supplier) =>
                                    supplier.supplierName.trim().isNotEmpty)
                                .toList()
                                .length,
                            padding: const EdgeInsets.only(bottom: 15),
                            separatorBuilder: (_, index) =>
                                const Divider(height: 1),
                            itemBuilder: (_, index) {
                              var item = provider.filteredCurrentSupplierList
                                  .where((supplier) =>
                                      supplier.supplierName.trim().isNotEmpty)
                                  .toList()[index];
                              bool isSelected = selectedIndex == index;
                              return InkWell(
                                onTap: () {
                                  setState(() {
                                    selectedIndex = index;
                                    provider.setCurrentSupplier(
                                        item.supplierName, item.supplierId);
                                  });
                                  finish(context);
                                },
                                child: Container(
                                  color: isSelected
                                      ? blueDBF3
                                      : Colors.transparent,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 10,
                                      horizontal: 10,
                                    ),
                                    child: Text(
                                      item.supplierName,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontFamily: "Poppins",
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          )
                        : Padding(
                            padding: const EdgeInsets.only(top: 80),
                            child: Text_Widget(
                              text: "No Data found !!!",
                              fontSize: font14,
                              fontweight: wt500,
                              color: Colors.grey,
                            ),
                          );
                  }),
                ),
              ],
            ),
          ),
        );
      });
    },
  );
}

void addNewSupplierBottomSheet(BuildContext context, String route,
    String region, GlobalKey<FormState> formKey) {
  final localFormKey = GlobalKey<FormState>();
  TextEditingController searchController = TextEditingController();
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54,
    builder: (context) {
      return Padding(
        padding:
            EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: StatefulBuilder(builder: (context56, setState) {
          return Container(
            width: MediaQuery.of(context).size.width,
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
              child: Form(
                key: localFormKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 8.0),
                          child: Text(
                            "Add New Current Supplier",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w500),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Consumer<SalesExecutiveProvider>(
                        builder: (context12, provider, child) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 10.0),
                              child: Row(
                                children: [
                                  Text(
                                    'Current Supplier',
                                    style: GoogleFonts.plusJakartaSans(
                                        textStyle: TextStyle(
                                            color: cl3333,
                                            fontSize: 12,
                                            fontWeight: wt400)),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            TextFormField(
                              controller: searchController,
                              style: GoogleFonts.poppins(
                                  textStyle: const TextStyle(
                                      color: cl3333,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500)),
                              maxLines: 1,
                              keyboardType: TextInputType.name,
                              inputFormatters: [
                                CapitalizeFirstLetterFormatter(),
                              ],
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 1, horizontal: 10),
                                hintText: "Current Supplier",
                                border: const OutlineInputBorder(
                                  borderSide: BorderSide(color: clB4B4B4),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                ),
                                enabledBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(color: clB4B4B4),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                ),
                                disabledBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(color: clB4B4B4),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10.0)),
                                ),
                                hintStyle: TextStyle(
                                    fontSize: 12,
                                    fontWeight: wt400,
                                    color: grey9B9B),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  if (provider.enquiryCustomerCurrentSupplierCt
                                      .text.isEmpty) {
                                    return 'Please add current supplier';
                                  }
                                } else {
                                  bool containsSupplierName =
                                      provider.filteredCurrentSupplierList.any(
                                    (location) =>
                                        location.supplierName.toLowerCase() ==
                                        value.toLowerCase(),
                                  );
                                  if (containsSupplierName) {
                                    return 'Current supplier already exists';
                                  }
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              // width: width*.42,
                              height: 45,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  border: Border.all(color: Colors.black54),
                                  borderRadius: BorderRadius.circular(30)),
                              child: const Text(
                                "Close",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        Consumer<SalesExecutiveProvider>(
                            builder: (context12, provider, child) {
                          return Expanded(
                            child: InkWell(
                              onTap: () {
                                if (localFormKey.currentState!.validate()) {
                                  provider.setCurrentSupplier(
                                      searchController.text, '');
                                  finish(context);
                                  // finish(context);
                                }
                              },
                              child: Container(
                                width: width * .42,
                                height: 45,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: violet3F9D,
                                    borderRadius: BorderRadius.circular(30)),
                                child: const Text(
                                  "Add",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                    const SizedBox(height: 15),
                  ],
                ),
              ),
            ),
          );
        }),
      );
    },
  );
}

// void showWeekBottomSheet(BuildContext context,String weekController) {
//   TextEditingController searchController = TextEditingController();
//    searchController.text=weekController;
//
//   int? selectedIndex;
//
//   showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     backgroundColor: Colors.transparent,
//     barrierColor: Colors.black54,
//     builder: (context) {
//       return StatefulBuilder(builder: (context56, setState) {
//         return Container(
//           width: MediaQuery.of(context).size.width,
//           height: MediaQuery.of(context).size.height * 0.47,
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
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     const Padding(
//                       padding: EdgeInsets.only(left: 8.0),
//                       child: Text(
//                         "Select delivery day",
//                         style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                         textAlign: TextAlign.center,
//                       ),
//                     ),
//
//                     IconButton(
//                       icon: Container(
//                           height: 23,
//                           width: 23,
//                           decoration: BoxDecoration(
//                               color: Colors.white,
//                               shape: BoxShape.circle,
//                               border: Border.all(color: Colors.black,)
//                           ),
//                           child: const Icon(Icons.close, size: 18,color: Colors.black,)),
//                       onPressed: () => Navigator.pop(context),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 10),
//                 Expanded(
//                   child:Consumer<SalesExecutiveProvider>(
//                       builder: (context125,provider,child) {
//                         return ListView.separated(
//                           shrinkWrap: true,
//                           physics: const NeverScrollableScrollPhysics(),
//                           itemCount: provider.daysOfWeek.length,
//                           separatorBuilder: (_, index) => const Divider(height: 1),
//                           itemBuilder: (_, index) {
//                             bool isSelected = selectedIndex == index;
//                             return InkWell(
//                               onTap: () {
//                                 setState(() {
//                                   selectedIndex = index;
//                                   provider.pickWeek(provider.daysOfWeek[index]);
//                                   finish(context);
//
//                                 });
//                               },
//                               child: Container(
//                                 color: isSelected ? blueDBF3 : Colors.transparent,
//                                 child: Padding(
//                                   padding: const EdgeInsets.symmetric(
//                                     vertical: 10,
//                                     horizontal: 10,
//                                   ),
//                                   child: Text(
//                                     provider.daysOfWeek[index],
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
//               ],
//             ),
//           ),
//         );
//       });
//     },
//   );
// }

void showWeekBottomSheet(BuildContext context, String weekController) {
  TextEditingController searchController = TextEditingController();
  searchController.text = weekController;

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54,
    isScrollControlled: true,
    builder: (context) {
      return Container(
        height: MediaQuery.of(context).size.height * 0.65,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(24),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Consumer<SalesExecutiveProvider>(
              builder: (context, provider, child) {
                bool isAllSelected = provider.selectedDeliveryDays.length ==
                    provider.deliveryDayList.length;

                return Column(
                  children: [
                    /// Drag Indicator
                    Container(
                      height: 4,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),

                    const SizedBox(height: 18),

                    /// Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Select Delivery Day",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close),
                        )
                      ],
                    ),

                    const SizedBox(height: 6),

                    /// Selected Count + Select All
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${provider.selectedDeliveryDays.length} Selected",
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 13,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            provider
                                .toggleSelectAllDays(provider.deliveryDayList);
                          },
                          child: Text(
                            isAllSelected ? "Clear All" : "Select All",
                            style: TextStyle(
                              color: violet3F9D,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    const Divider(height: 1),

                    const SizedBox(height: 10),

                    /// Scrollable List
                    Expanded(
                      child: ListView.builder(
                        itemCount: provider.deliveryDayList.length,
                        itemBuilder: (context, index) {
                          String day = provider.deliveryDayList[index].day;

                          bool isSelected =
                              provider.selectedDeliveryDays.contains(day);

                          return InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () {
                              provider
                                  .pickWeekkk(provider.deliveryDayList[index]);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 12),
                              margin: const EdgeInsets.only(bottom: 6),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? violet3F9D.withOpacity(0.08)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      day,
                                      style: GoogleFonts.poppins(
                                        fontSize: 15,
                                        fontWeight: isSelected
                                            ? FontWeight.w600
                                            : FontWeight.w400,
                                        color:
                                            isSelected ? violet3F9D : black3333,
                                      ),
                                    ),
                                  ),
                                  Checkbox(
                                    value: isSelected,
                                    activeColor: violet3F9D,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    onChanged: (_) {
                                      provider.pickWeekkk(
                                          provider.deliveryDayList[index]);
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 12),

                    /// Done Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: violet3F9D,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Done",
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      );
    },
  );
}
