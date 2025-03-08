import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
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
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Search Field
                  Consumer<AdminProvider>(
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
                                    .contains(
                                        searchController.text.toLowerCase()))
                                .toList();

                            return ListView.separated(
                              controller: scrollController,
                              itemCount: filteredList.length,
                              separatorBuilder: (_, index) => const Divider(
                                height: 7,
                                thickness: 0.33,
                              ),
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
                                    color: isSelected
                                        ? Colors.blue[100]
                                        : Colors.transparent,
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
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Back Button
                        Expanded(
                          flex: 1,
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.white,
                              side: const BorderSide(
                                  color: Color(0xFF2C3F9D)), // Border color
                              padding: const EdgeInsets.symmetric(
                                vertical: 14,
                              ),
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: const Text(
                              "Back",
                              style: TextStyle(
                                  color: Color(0xFF2C3F9D),
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        sizedBoxWT10,
                        // Continue Button
                        Consumer<SalesManagerMainProvider>(
                          builder: (context, managerProvider, child) {
                            return Expanded(
                              flex: 1,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color(0xFF2C3F9D), // Fill color
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                ),
                                onPressed: () {
                                  if (managerProvider.selectedBuildingName ==
                                          null ||
                                      managerProvider.selectedIndex == null) {
                                    back(context);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                            "Please select a buildingName!"),
                                        backgroundColor: Colors.red,
                                        behavior: SnackBarBehavior.floating,
                                        margin: EdgeInsets.only(
                                            top: 20, left: 16, right: 16),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  } else {
                                    // If selected, proceed
                                    Navigator.pop(context);
                                    managerProvider.setBuildingName(
                                      managerProvider.selectedBuildingName!,
                                      managerProvider.selectedIndex!,
                                    );
                                  }
                                },
                                child: const Text(
                                  "Continue",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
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

void showRoutesNameBottomSheetSalesManager(BuildContext context) {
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
          return Consumer<AdminProvider>(builder: (context12, database, child) {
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
                          "Select or Add Routes",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Search Field
                    Consumer<AdminProvider>(
                      builder: (context, provider, child) {
                        return TextFormField(
                          controller: searchController,
                          onChanged: (value) {
                            setState(
                                () {}); // Refresh UI on search input change
                          },
                          decoration: InputDecoration(
                            hintText: "Select or Add Routes",
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: searchController.text.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.close),
                                    onPressed: () {
                                      searchController.clear();
                                      setState(
                                          () {}); // Refresh UI when clearing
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
                              var filteredList = database.routeDetailsList
                                  .where((routes) => routes.routeNo
                                      .toLowerCase()
                                      .contains(
                                          searchController.text.toLowerCase()))
                                  .toList();

                              return ListView.separated(
                                controller: scrollController,
                                itemCount: filteredList.length,
                                separatorBuilder: (_, index) => const Divider(
                                  height: 7,
                                  thickness: 0.33,
                                ),
                                itemBuilder: (_, index) {
                                  bool isSelected = _selectedIndex == index;
                                  var routes = filteredList[index];

                                  return InkWell(
                                    onTap: () {
                                      setState(() {
                                        _selectedIndex = index;
                                        provider.setSelectedRoute(
                                          routes.routeNo,
                                          index,
                                          routes.routeId,
                                        );
                                      });
                                    },
                                    child: Container(
                                      color: isSelected
                                          ? Colors.blue[100]
                                          : Colors.transparent,
                                      padding: const EdgeInsets.all(10),
                                      child: Text(
                                        routes.routeNo,
                                        style: const TextStyle(
                                            fontSize: 15,
                                            fontFamily: "Poppins"),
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
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Back Button
                          Expanded(
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                backgroundColor: Colors.white,
                                side: const BorderSide(
                                    color: Color(0xFF2C3F9D)), // Border color
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                              ),
                              onPressed: () => Navigator.pop(context),
                              child: const Text(
                                "Back",
                                style: TextStyle(
                                    color: Color(0xFF2C3F9D),
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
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
                                    backgroundColor:
                                        const Color(0xFF2C3F9D), // Fill color
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                  ),
                                  onPressed: () {
                                    if (managerProvider.selectedRouteName ==
                                            null ||
                                        managerProvider.selectedIndexRoutes ==
                                            null) {
                                      back(context);
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content:
                                              Text("Please select a Route!"),
                                          backgroundColor: Colors.red,
                                          behavior: SnackBarBehavior.floating,
                                          margin: EdgeInsets.only(
                                              top: 20, left: 16, right: 16),
                                          duration: Duration(seconds: 2),
                                        ),
                                      );
                                    } else {
                                      // If selected, proceed
                                      Navigator.pop(context);
                                      managerProvider.setSelectedRoute(
                                        managerProvider.selectedRouteName!,
                                        managerProvider.selectedIndexRoutes!,
                                        managerProvider.selectedRouteId!,
                                      );
                                    }
                                  },
                                  child: const Text(
                                    "Continue",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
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
          });
        },
      );
    },
  );
}

void showLocationNameBottomSheetSalesManager(BuildContext context) {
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
                        "Select or Add Location",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Search Field
                  Consumer<AdminProvider>(
                    builder: (context, provider, child) {
                      return TextFormField(
                        controller: searchController,
                        onChanged: (value) {
                          setState(() {}); // Refresh UI on search input change
                        },
                        decoration: InputDecoration(
                          hintText: "Select or Add Location",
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
                            var filteredList = admin.locationsModelList
                                .where((location) => location.locationName
                                    .toLowerCase()
                                    .contains(
                                        searchController.text.toLowerCase()))
                                .toList();

                            return ListView.separated(
                              controller: scrollController,
                              itemCount: filteredList.length,
                              separatorBuilder: (_, index) =>
                                  const Divider(height: 7, thickness: 0.33),
                              itemBuilder: (_, index) {
                                bool isSelected = _selectedIndex == index;
                                var location = filteredList[index];

                                return InkWell(
                                  onTap: () {
                                    setState(() {
                                      _selectedIndex = index;
                                      provider.setLocationName(
                                          location.locationName, index);
                                    });
                                  },
                                  child: Container(
                                    color: isSelected
                                        ? Colors.blue[100]
                                        : Colors.transparent,
                                    padding: const EdgeInsets.all(10),
                                    child: Text(
                                      "${location.locationName} - No:${location.locationName}",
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
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Back Button
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.white,
                              side: const BorderSide(
                                  color: Color(0xFF2C3F9D)), // Border color
                              padding: const EdgeInsets.symmetric(
                                vertical: 14,
                              ),
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: const Text(
                              "Back",
                              style: TextStyle(
                                  color: Color(0xFF2C3F9D),
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold),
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
                                  backgroundColor:
                                      const Color(0xFF2C3F9D), // Fill color
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 14),
                                ),
                                onPressed: () {
                                  if (managerProvider.selectedLocationName ==
                                          null ||
                                      managerProvider.selectedLocationIndex ==
                                          null) {
                                    Navigator.pop(context);

                                    Future.delayed(Duration(milliseconds: 100),
                                        () {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content:
                                              Text("Please select a location!"),
                                          backgroundColor: Colors.red,
                                          behavior: SnackBarBehavior.floating,
                                          margin: EdgeInsets.only(
                                              top: 20, left: 16, right: 16),
                                          duration: Duration(seconds: 2),
                                        ),
                                      );
                                    });

                                    return;
                                  }

                                  managerProvider.setLocationName(
                                    managerProvider.selectedLocationName!,
                                    managerProvider.selectedLocationIndex!,
                                  );
                                  Navigator.pop(context);
                                },
                                child: const Text(
                                  "Continue",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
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

// day shwwt...........
void showDayBottomSheetSalesManager(BuildContext context) {
  int? _selectedIndex;
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Consumer<SalesManagerMainProvider>(
            builder: (context1, provider, child) {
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
                            "Select Delivery Day",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Building List with Default Items
                      Expanded(
                        child: Consumer<SalesManagerMainProvider>(
                          builder: (context, provider, child) {
                            List<String> defaultDays = [
                              'Monday',
                              'Tuesday',
                              'Wednesday',
                              'Thursday',
                              'Friday',
                              'Saturday',
                              'Sunday',
                            ];

                            return ListView.separated(
                              itemCount: defaultDays.length,
                              separatorBuilder: (_, index) =>
                                  const Divider(height: 7, thickness: 0.33),
                              itemBuilder: (_, index) {
                                bool isSelected = _selectedIndex == index;
                                String dayName = defaultDays[index];

                                return InkWell(
                                  onTap: () {
                                    setState(() {
                                      _selectedIndex = index;
                                      provider.customerDeliveryDayNameController
                                          .text = dayName; // Set selected day
                                      provider.setDeliveryDayName(
                                          dayName, index);
                                    });
                                  },
                                  child: Container(
                                    color: isSelected
                                        ? Colors.blue[100]
                                        : Colors.transparent,
                                    padding: const EdgeInsets.all(10),
                                    child: Text(
                                      dayName,
                                      style: const TextStyle(
                                          fontSize: 15, fontFamily: "Poppins"),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),

                      // Buttons
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Back Button
                            Expanded(
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  side: const BorderSide(
                                      color: Color(0xFF2C3F9D)),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 14),
                                ),
                                onPressed: () => Navigator.pop(context),
                                child: const Text(
                                  "Back",
                                  style: TextStyle(
                                      color: Color(0xFF2C3F9D),
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            // Continue Button
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF2C3F9D),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 14),
                                ),
                                onPressed: () {
                                  if (_selectedIndex == null) {
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text("Please select a day!"),
                                        backgroundColor: Colors.red,
                                        behavior: SnackBarBehavior.floating,
                                        margin: EdgeInsets.only(
                                            top: 20, left: 16, right: 16),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                    return;
                                  }
                                  Navigator.pop(context);
                                },
                                child: const Text(
                                  "Continue",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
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
    },
  );
}

// snack bar ..........

void showTopSnackbar(BuildContext context, String message) {
  final snackBar = SnackBar(
    content: Text(message, style: TextStyle(color: Colors.white, fontSize: 16)),
    backgroundColor: Colors.red,
    behavior: SnackBarBehavior.floating,
    margin: EdgeInsets.only(
      top: MediaQuery.of(context).padding.top + 10, // Screen Top-ൽ
      left: 10,
      right: 10,
    ),
    duration: Duration(seconds: 2),
  );

  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}




/// A simple custom alert dialog that shows a message with a single OK button.
class CustomAlertDialogNewScreen {
  /// Shows an alert dialog with a title, message, and a single OK button.
  static void show({
    required BuildContext context,
    required String message,
    String buttonText = "OK",
    VoidCallback? onPressed,
    IconData? icon,
    Color iconColor = Colors.blue,
    Color buttonColor = Colors.blue,
  }) {
    // Use a post-frame callback to ensure we're not showing a dialog during build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Check if the context is still valid and mounted
      if (context.mounted) {
        showDialog(
          context: context,
          barrierDismissible: true,
          builder: (BuildContext dialogContext) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0),
            ),
            // title: Row(
            //   children: [
            //     if (icon != null) ...[
            //       Icon(icon, color: iconColor, size: 28),
            //       const SizedBox(width: 12),
            //     ],
            //     Expanded(
            //       child: Text(
            //         title,
            //         style: const TextStyle(
            //           fontWeight: FontWeight.bold,
            //         ),
            //       ),
            //     ),
            //   ],
            // ),
            content: Text(message,style: GoogleFonts.poppins(
                textStyle: TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                    fontWeight: wt400))),
            actions: [
              SizedBox(
              width: 240,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                    if (onPressed != null) {
                      onPressed();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonColor,
                  ),
                  child: Text(buttonText,style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                  color: Colors.white,
                      fontSize: 16,
                      fontWeight: wt600))),
                ),
              ),
            ],
            actionsPadding: const EdgeInsets.fromLTRB(0, 0, 16, 16),
          ),
        );
      }
    });
  }
}