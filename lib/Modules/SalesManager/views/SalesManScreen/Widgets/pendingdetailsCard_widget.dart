import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/orderCardLIst.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../modelsScreen/percentage_Model.dart';

class PendingDetailsCardWidget extends StatelessWidget {
  final String locationName;
  final String bottleCount;
  final bool showDeliveryButton;
  final bool showFloorToggleButton;
  final String? shareToDriveButtonName;
  final Color? shareToDriveButtonColor;
  final Color? shareToDriveButtonTextColor;
  final Color? shareToDriveButtonIconColor;
  String addedById;
  String addedByName;
  String addedByPhone;String buildingId;
  // CustomerModel building;

   PendingDetailsCardWidget({
    super.key,
    required this.locationName,
    required this.bottleCount,
    required this.showDeliveryButton,
    required this.showFloorToggleButton,
    this.shareToDriveButtonName,
    this.shareToDriveButtonColor,
    this.shareToDriveButtonTextColor,
    this.shareToDriveButtonIconColor,
    required this.addedById,required this.addedByName,required this.addedByPhone,required this.buildingId,
     // required this.building
  });

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<SalesmanProvider_SalesManager>(context);
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Main Card
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          // height: 87,
          decoration: BoxDecoration(
            color: blue3F9D,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              const CircleAvatar(
                backgroundImage: AssetImage('assets/icons/buildingIcon.png'),
                radius: 23.64,
              ),
              const SizedBox(width: 15.6),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text_Widget(
                      text: locationName,
                      fontSize: 15,
                      fontweight: FontWeight.w700,
                      color: whiteFFFF,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              'assets/icons/water_bottle.png',
                              color: whiteFFFF,
                              scale: 3,
                            ),
                            sizedBoxWT5,
                            Text(
                              bottleCount,
                              style: const TextStyle(
                                color: whiteFFFF,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        if (showDeliveryButton)
                          _buildDeliveryButton(width, height, context,buildingId),
                        sizedBoxWT10,
                        // if (showFloorToggleButton)
                        //   FloorToggleButton(
                        //     isVisible: controller.isFloorListVisible,
                        //     onToggle: controller.toggleFloorListVisibility,
                        //   ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Expanded Floor List
        if (controller.isFloorListVisible) _buildFloorList(context,addedById,addedByName,addedByPhone),
      ],
    );
  }

  Widget _buildFloorList(
      BuildContext context,
      String addedById,
      String addedByName,
      String addedByPhone,
      // CustomerModel building,
      ) {
    final controller = context.watch<SalesmanProvider_SalesManager>();
    final provider = context.watch<AdminProvider>();

    // List<FloorModel> floorsList = provider.getFloorsList(building.buildingId ?? '');
    List<FloorModel> floorsList = [];

    if (floorsList.isEmpty) {
      return const Center(child: Text("No floors found"));
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: floorsList.length,
      itemBuilder: (context, index) {
        final floor = floorsList[index];
        final customers = floor.customers; // List of CustomerModel

        // Check if customers list is empty
        if (customers.isEmpty) {
          return Column(
            children: [
              sizedBoxHT10,
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(13.6),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 13.5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.layers_outlined, color: blue3F9D),
                    sizedBoxWT10,
                    Text(
                      floor.name,
                      style: const TextStyle(fontWeight: FontWeight.bold, color: blue3F9D),
                    ),
                    sizedBoxWT20,
                    Image.asset(
                      'assets/icons/waterBottleIcon.png',
                      color: blue3F9D,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      floor.dsrBottles.toString(),
                      style: const TextStyle(
                        color: blue3F9D,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    const Spacer(),
                    OrderToggleButton(
                      isVisible: controller.isDropdownOpen(index),
                      onToggle: () {
                        controller.toggleDropdown(index);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              if (controller.isDropdownOpen(index))
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text("No customers found for this floor"),
                ),
            ],
          );
        }

        // Iterate over customers for this floor
        return Column(
          children: [
            sizedBoxHT10,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13.6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 13.5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.layers_outlined, color: blue3F9D),
                  sizedBoxWT10,
                  Text(
                    floor.name,
                    style: const TextStyle(fontWeight: FontWeight.bold, color: blue3F9D),
                  ),
                  sizedBoxWT20,
                  Image.asset(
                    'assets/icons/waterBottleIcon.png',
                    color: blue3F9D,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    floor.dsrBottles.toString(),
                    style: const TextStyle(
                      color: blue3F9D,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const Spacer(),
                  OrderToggleButton(
                    isVisible: controller.isDropdownOpen(index),
                    onToggle: () {
                      controller.toggleDropdown(index);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            if (controller.isDropdownOpen(index))
              OrderCardListAdmin(
                addedByPhone: addedByPhone,
                addedById: addedById,
                addedByName: addedByName,
                orders: customers, // Pass the entire customers list
              ),
          ],
        );
      },
    );
  }



  Widget _buildDeliveryButton(double width, double height,
      BuildContext context,String buildingId) {
    return Consumer<AdminProvider>(
      builder: (context,adPro,_) {
        return InkWell(
          onTap: () {
            if (shareToDriveButtonName == "Change Route") {
              adPro.clearStaffField();
              showChangeDayOrRouteDialog(context,buildingId);
            }
          },
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            height: height / 28,
            decoration: BoxDecoration(
              color: shareToDriveButtonColor ?? whiteFFFF,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.transparent),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  "assets/icons/shareDeliverIcon (2).png",
                  color: shareToDriveButtonIconColor ?? blue3F9D,
                  scale: 3,
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: Text(
                    shareToDriveButtonName ?? "Share to Drive",
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        color: shareToDriveButtonTextColor ?? blue3F9D,
                        fontWeight: wt500,
                        fontSize: font14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }
    );
  }

  void showChangeDayOrRouteDialog(BuildContext context,String buildngId) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: whiteF4F4,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Container(
            width: 400,
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                sizedBoxHT10,
                Text_Widget(
                  text: 'Change Route',
                  fontSize: font14,
                  fontweight: wt600,
                  color: black1111,
                ),
                Container(
                  height: 59,
                  width: 500,
                  margin:
                  const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(
                      vertical: 3, horizontal: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Consumer<AdminProvider>(
                    builder:
                        (context, categoryProvider, child) {
                      return DropdownButtonHideUnderline(
                        child:DropdownButton<String>(
                          value: categoryProvider.regionModelList
                              .map((e) => e.regionName)
                              .contains(categoryProvider.selectedRegion)
                              ? categoryProvider.selectedRegion
                              : null,
                          hint: const Text("Select Region", style: TextStyle(color: Colors.black)),
                          items: categoryProvider.regionModelList.map((region) {
                            return DropdownMenuItem<String>(
                              value: region.regionName,
                              child: Text(
                                region.regionName,
                                style: const TextStyle(fontSize: 16, color: Colors.black),
                              ),
                            );
                          }).toList(),
                          onChanged: categoryProvider.regionEditable
                              ? (value) {
                            categoryProvider.updateRegion(value!, context);
                          }
                              : null,
                          icon: const Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black),
                        ),

                      );
                    },
                  ),
                ),
                sizedBoxHT10,
                Consumer<AdminProvider>(
                    builder: (context,provider,child) {
                      return Container(
                        height: 59,
                        width: double.infinity,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 3),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: provider.selectedRegion.isEmpty
                            ? Container(
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            "Please select a region",
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                        )
                            : Builder(
                          builder: (_) {
                            // Filter routes based on selected region
                            final filteredRoutes = provider.routeDetailsList
                                .where((route) => route.region == provider.selectedRegion)
                                .map((route) => route.routeNo)
                                .toList();

                            if (filteredRoutes.isEmpty) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  "No routes available ",
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 14,
                                  ),
                                ),
                              );
                            }

                            return DropdownButtonFormField<String>(
                              value: provider.selectedRoutes.isNotEmpty &&
                                  filteredRoutes.contains(provider.selectedRoutes.first)
                                  ? provider.selectedRoutes.first
                                  : null,
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(horizontal: 10),
                              ),
                              hint: const Text("Select Route", style: TextStyle(color: Colors.black)),
                              items: filteredRoutes.map((routeNo) {
                                return DropdownMenuItem<String>(
                                  value: routeNo,
                                  child: Text(routeNo),
                                );
                              }).toList(),
                              onChanged: (selected) {
                                if (selected != null) {
                                  provider.updateRoutes([selected]);
                                }
                              },
                              icon: const Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black),
                            );
                          },
                        ),
                      );
                    }
                ),
                sizedBoxHT10,
                Consumer<AdminProvider>(
                    builder: (context, staffValue, child) {
                      return Container(
                        height: 59,
                        width: double.infinity,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 3),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child:DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: staffValue.selectedSection.isNotEmpty
                                ? staffValue.selectedSection
                                : null,
                            hint: const Text("Select Section",
                                style: TextStyle(color: Colors.black)),
                            items: staffValue.sectionOptions.map((section) {
                              return DropdownMenuItem<String>(
                                value: section,
                                child: Text(section,
                                    style: const TextStyle(
                                        fontSize: 16, color: Colors.black)),
                              );
                            }).toList(),
                            onChanged: (value) {
                              staffValue.updateSection(value!);
                            },
                            icon: const Icon(Icons.keyboard_arrow_down_outlined,
                                color: Colors.black),
                            isExpanded: true,
                          ),
                        ),

                      );
                    }
                ),
                sizedBoxHT20,
                Consumer<AdminProvider>(
                  builder: (context,value,child) {
                    return Row(
                      children: [
                        Expanded(
                            child: SecondaryButton_Widget(
                                text: 'Cancel',
                                onPressed: () {
                                  Navigator.pop(context);
                                })),
                        sizedBoxWT10,
                        Expanded(
                          child: PrimaryButton_Widget(
                            text: "Submit",
                            showLoader: value.changeRoute,
                            onPressed: () async {
                              value.changeRoute=true;
                              await value.updateRouteForBuilding(context, buildngId);
                              value.changeRoute=false;


                            },
                          ),
                        ),
                      ],
                    );
                  }
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

//currect
class FloorToggleButton extends StatelessWidget {
  final bool isVisible;
  final VoidCallback onToggle;

  const FloorToggleButton({
    Key? key,
    required this.isVisible,
    required this.onToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onToggle,
      child: Container(
        height: 31,
        width: 31,
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Icon(
            isVisible ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
            color: blue3F9D,
            size: 30,
          ),
        ),
      ),
    );
  }
}

class OrderToggleButton extends StatelessWidget {
  final bool isVisible;
  final VoidCallback onToggle;

  const OrderToggleButton(
      {super.key, required this.isVisible, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onToggle,
      child: Container(
        height: 31,
        width: 31,
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Icon(
            isVisible ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
            color: blue3F9D,
            size: 30,
          ),
        ),
      ),
    );
  }
}
