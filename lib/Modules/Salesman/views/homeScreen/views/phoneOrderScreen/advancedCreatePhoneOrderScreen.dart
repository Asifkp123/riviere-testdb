import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/cashier_homescreen.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/create_phone_order.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/SalesmanOrdersCard.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomersList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/PhoneOrderScreen2.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/searchSelectField.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../../models/advanceSearchModel.dart';

class AdvancedCreatePhoneOrderScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String fromWhere;
  String userDesignation;
  AdvancedCreatePhoneOrderScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.fromWhere,required this.userDesignation});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final provider = Provider.of<SalesmenHomescreenProvider>(context);
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Create Phone Order",
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: 66,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Consumer<SalesManProvider>(
              builder: (context, salesmanPro, child) {
                return Focus(
                  onFocusChange: (hasFocus) {
                    if (hasFocus && salesmanPro.buildingSearchCt.text.isEmpty) {
                      // Delay to allow focus to settle before notifying
                      Future.delayed(Duration(milliseconds: 100), () {
                        salesmanPro.notifyListeners();
                      });
                    }
                  },
                  child: Autocomplete<AdvanceSearchModel>(
                    optionsBuilder: (TextEditingValue textEditingValue) {
                      final seen = <String>{};

                      if (textEditingValue.text.isEmpty) {
                        return salesmanPro.routeBuildingList
                            .where((building) => seen.add(building.buildingName))
                            .toList();
                      }

                      return salesmanPro.routeBuildingList
                          .where((building) =>
                      building.buildingName.toLowerCase().contains(textEditingValue.text.toLowerCase()) &&
                          seen.add(building.buildingName))
                          .toList();
                    },
                    displayStringForOption: (AdvanceSearchModel option) => option.buildingName,
                    fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
                      salesmanPro.buildingSearchCt = textEditingController;

                      return StatefulBuilder(
                        builder: (context, setState) {
                          textEditingController.addListener(() {
                            setState(() {}); // Refresh suffix icon on change
                          });

                          return TextFormField(
                            controller: textEditingController,
                            focusNode: focusNode,
                            style: const TextStyle(color: Colors.black),
                            onTap: () {
                              if (!focusNode.hasFocus) {
                                focusNode.requestFocus();
                              }
                            },
                            decoration: InputDecoration(
                              enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(color: Colors.white10),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(color: Colors.white10),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              hintStyle: GoogleFonts.poppins(
                                color: Colors.grey,
                                fontWeight: FontWeight.w400,
                                fontSize: 13.5,
                              ),
                              labelStyle: GoogleFonts.poppins(
                                color: Colors.grey,
                                fontWeight: FontWeight.w400,
                                fontSize: 13.5,
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: const BorderSide(color: Colors.red),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 16),
                              fillColor: Colors.white,
                              filled: true,
                              suffixIcon: textEditingController.text.isEmpty
                                  ? const Icon(Icons.arrow_drop_down_sharp)
                                  : GestureDetector(
                                onTap: () {
                                  salesmanPro.clearSearchControllers(textEditingController, "building");
                                  salesmanPro.notifyListeners();
                                },
                                child: const Icon(Icons.close),
                              ),
                              border: InputBorder.none,
                              hintText: "Select Building Name",
                              label: const Text('Select Building Name',
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.grey)),
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please Select Building Name';
                              }
                              return null;
                            },
                            onFieldSubmitted: (_) => onFieldSubmitted(),
                          );
                        },
                      );
                    },
                    optionsViewBuilder: (context, onSelected, options) {
                      return Align(
                        alignment: Alignment.topLeft,
                        child: Material(
                          elevation: 4.0,
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.9,
                            constraints: const BoxConstraints(maxHeight: 200),
                            child: ListView.builder(
                              shrinkWrap: true,
                              padding: EdgeInsets.zero,
                              itemCount: options.length,
                              itemBuilder: (context, index) {
                                final AdvanceSearchModel option = options.elementAt(index);
                                return ListTile(
                                  title: Text(option.buildingName,
                                      style: const TextStyle(
                                          fontSize: 14, fontWeight: FontWeight.w500)),
                                  onTap: () {
                                    onSelected(option);
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                      );
                    },
                    onSelected: (AdvanceSearchModel selectedModel) {
                      salesmanPro.floorSearchCt.clear();
                      salesmanPro.roomSearchCt.clear();
                      salesmanPro.buildingSearchCt.text = selectedModel.buildingName;
                      salesmanPro.filterBuildingFloors(selectedModel.buildingId);
                      salesmanPro.notifyListeners();
                      FocusScope.of(context).unfocus();
                    },
                  ),
                );
              },
            ),
            Consumer<SalesManProvider>(
              builder: (context, salesmanPro, child) {
                return Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Focus(
                    onFocusChange: (hasFocus) {
                      if (hasFocus && salesmanPro.floorSearchCt.text.isEmpty) {
                        Future.delayed(Duration(milliseconds: 100), () {
                          salesmanPro.floorSearchCt.text = ''; // Trigger dropdown
                          salesmanPro.notifyListeners();       // Rebuild Autocomplete
                        });
                      }
                    },
                    child: Autocomplete<AdvanceSearchModel>(
                      optionsBuilder: (TextEditingValue textEditingValue) {
                        if (salesmanPro.buildingSearchCt.text.isEmpty) {
                          return const Iterable<AdvanceSearchModel>.empty();
                        }

                        final seen = <String>{};

                        if (textEditingValue.text.isEmpty) {
                          return salesmanPro.filterRouteFloorNumbersList
                              .where((floor) => seen.add(floor.floor))
                              .toList();
                        }

                        return salesmanPro.filterRouteFloorNumbersList
                            .where((item) =>
                        item.floor.toLowerCase().contains(textEditingValue.text.toLowerCase()) &&
                            seen.add(item.floor))
                            .toList();
                      },
                      displayStringForOption: (AdvanceSearchModel option) => option.floor,
                      fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
                        salesmanPro.floorSearchCt = textEditingController;

                        return StatefulBuilder(
                          builder: (context, setState) {
                            textEditingController.addListener(() {
                              setState(() {}); // For updating suffixIcon
                            });

                            return TextFormField(
                              controller: textEditingController,
                              focusNode: focusNode,
                              style: const TextStyle(color: Colors.black),
                              onTap: () {
                                if (!focusNode.hasFocus) {
                                  focusNode.requestFocus();
                                }

                                if (textEditingController.text.isEmpty) {
                                  textEditingController.text = ''; // Trigger dropdown
                                  salesmanPro.notifyListeners();   // Rebuild Autocomplete
                                }
                              },
                              decoration: InputDecoration(
                                enabledBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(color: Colors.white10),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(color: Colors.white10),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                hintStyle: GoogleFonts.poppins(
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 13.5,
                                ),
                                labelStyle: GoogleFonts.poppins(
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 13.5,
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(color: Colors.red),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 16),
                                fillColor: Colors.white,
                                filled: true,
                                suffixIcon: textEditingController.text.isEmpty
                                    ? const Icon(Icons.arrow_drop_down_sharp)
                                    : GestureDetector(
                                  onTap: () {
                                    salesmanPro.clearSearchControllers(textEditingController, "floor");
                                    salesmanPro.notifyListeners();
                                  },
                                  child: const Icon(Icons.close),
                                ),
                                border: InputBorder.none,
                                hintText: "Select Floor",
                                label: const Text('Select Floor',
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey)),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Please Select Floor';
                                }
                                return null;
                              },
                              onFieldSubmitted: (_) => onFieldSubmitted(),
                            );
                          },
                        );
                      },
                      optionsViewBuilder: (context, onSelected, options) {
                        return Align(
                          alignment: Alignment.topLeft,
                          child: Material(
                            elevation: 4.0,
                            child: Container(
                              width: MediaQuery.of(context).size.width * 0.9,
                              constraints: const BoxConstraints(maxHeight: 200),
                              child: ListView.builder(
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                itemCount: options.length,
                                itemBuilder: (BuildContext context, int index) {
                                  final AdvanceSearchModel option = options.elementAt(index);
                                  return ListTile(
                                    title: Text(option.floor,
                                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                                    onTap: () {
                                      onSelected(option);
                                    },
                                  );
                                },
                              ),
                            ),
                          ),
                        );
                      },
                      onSelected: (AdvanceSearchModel selectedModel) {
                        // Clear room field
                        salesmanPro.roomSearchCt.clear();

                        // Set selected floor
                        salesmanPro.floorSearchCt.text = selectedModel.floor;

                        // Fetch rooms and apply advanced search
                        salesmanPro.filterBuildingRooms(
                          selectedModel.buildingName,
                          selectedModel.floor,
                        );

                        salesmanPro.advancedSearchForCustomer(
                          selectedModel.routeNumber,
                          selectedModel.regionId,
                          selectedModel.floor,
                          '', // Room is empty
                          selectedModel.buildingName,
                        );

                        FocusScope.of(context).unfocus();
                      },
                    ),
                  ),
                );
              },
            ),
            Consumer<SalesManProvider>(
              builder: (context, salesmanPro, child) {
                return Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Focus(
                    onFocusChange: (hasFocus) {
                      if (hasFocus && salesmanPro.roomSearchCt.text.isEmpty) {
                        Future.delayed(const Duration(milliseconds: 100), () {
                          salesmanPro.notifyListeners(); // To trigger options showing up on focus
                        });
                      }
                    },
                    child: Autocomplete<AdvanceSearchModel>(
                      optionsBuilder: (TextEditingValue textEditingValue) {
                        // Ensure floor is selected before suggesting rooms
                        if (salesmanPro.floorSearchCt.text.isEmpty) {
                          return const Iterable<AdvanceSearchModel>.empty();
                        }

                        if (textEditingValue.text.isEmpty) {
                          return salesmanPro.filterRouteRoomNumbersList;
                        }

                        return salesmanPro.filterRouteRoomNumbersList.where((room) {
                          return room.roomNumber
                              .toLowerCase()
                              .contains(textEditingValue.text.toLowerCase().trim());
                        }).toList();
                      },
                      displayStringForOption: (AdvanceSearchModel option) => option.roomNumber,
                      fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
                        salesmanPro.roomSearchCt = textEditingController;

                        return StatefulBuilder(
                          builder: (context, setState) {
                            textEditingController.addListener(() {
                              setState(() {}); // Rebuild to update suffix icon
                            });

                            return TextFormField(
                              controller: textEditingController,
                              focusNode: focusNode,
                              style: const TextStyle(color: Colors.black),
                              onTap: () {
                                if (!focusNode.hasFocus) {
                                  focusNode.requestFocus();
                                }
                              },
                              decoration: InputDecoration(
                                enabledBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(color: Colors.white10),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(color: Colors.white10),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                hintStyle: GoogleFonts.poppins(
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 13.5,
                                ),
                                labelStyle: GoogleFonts.poppins(
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 13.5,
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(color: Colors.red),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 16),
                                fillColor: Colors.white,
                                filled: true,
                                suffixIcon: textEditingController.text.isEmpty
                                    ? const Icon(Icons.arrow_drop_down_sharp)
                                    : GestureDetector(
                                  onTap: () {
                                    salesmanPro.clearSearchControllers(textEditingController, "room");
                                    salesmanPro.notifyListeners(); // Also triggers options list update
                                  },
                                  child: const Icon(Icons.close),
                                ),
                                border: InputBorder.none,
                                hintText: "Select Room",
                                label: const Text('Select Room',
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey)),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Please Select Room';
                                }
                                return null;
                              },
                              onFieldSubmitted: (_) => onFieldSubmitted(),
                            );
                          },
                        );
                      },
                      optionsViewBuilder: (context, onSelected, options) {
                        return Align(
                          alignment: Alignment.topLeft,
                          child: Material(
                            elevation: 4.0,
                            child: Container(
                              width: MediaQuery.of(context).size.width * 0.9,
                              constraints: const BoxConstraints(maxHeight: 200),
                              child: ListView.builder(
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                itemCount: options.length,
                                itemBuilder: (BuildContext context, int index) {
                                  final AdvanceSearchModel option = options.elementAt(index);
                                  return ListTile(
                                    title: Text(
                                      option.roomNumber,
                                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                                    ),
                                    onTap: () {
                                      onSelected(option);
                                    },
                                  );
                                },
                              ),
                            ),
                          ),
                        );
                      },
                      onSelected: (AdvanceSearchModel selectedModel) {
                        FocusScope.of(context).unfocus();

                        salesmanPro.roomSearchCt.text = selectedModel.roomNumber;

                        salesmanPro.advancedSearchForCustomer(
                          selectedModel.routeNumber,
                          selectedModel.regionId,
                          selectedModel.floor,
                          selectedModel.roomNumber,
                          selectedModel.buildingName,
                        );
                      },
                    ),
                  ),
                );
              },
            ),


            SizedBox(height: 26),
            Consumer<SalesManProvider>(
              builder: (context21,salesmanPro,child) {
                return InkWell(
                  onTap: () {
                    // salesmanPro.advancedSearchForCustomer();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    height: 40,
                    decoration: BoxDecoration(
                      color: blue3F9D,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search, color: whiteFFFF),
                          SizedBox(width: 8),
                          Text_Widget(
                            fontSize: 16,
                            text: "Search",
                            color: whiteFFFF,
                            fontweight: FontWeight.w500,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }
            ),
            const SizedBox(
              height: 24,
            ),
             Consumer<SalesManProvider>(
                builder: (context21,salesmanPro,child) {
                    return salesmanPro.advancedSearchList.isNotEmpty?
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) => InkWell(
                              onTap: () async {
                                var customerDetailsModel = await salesmanPro.getCustomerDetails( salesmanPro.advancedSearchList[index].customerId);
                                if (customerDetailsModel != null) {
                                  callNextReplacement(PhoneOrderScreen2(customerType:customerDetailsModel.customerId, customerData: customerDetailsModel ,addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, fromWhere: fromWhere, userDesignation: '',), context);
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Customer details not found'))
                                  );
                                }
                                // Navigator.push(
                                //     context,
                                //     MaterialPageRoute(
                                //       builder: (context) => PhoneOrderScreen2(
                                //         customerType: widget.customerType[index],
                                //       ),
                                //     ));
                              },
                              child: SalesmanOrderCard(enquiry: salesmanPro.advancedSearchList[index],),
                            ),
                        separatorBuilder: (context, index) => const SizedBox(height: 16,),
                        itemCount: salesmanPro.advancedSearchList.length):const SizedBox.shrink();
                  }
                )

          ],
        ),
      ),
    );
  }

  final List<String> customerType = [
    'Residence Customer',
    'Residence Customer',
    'Residence Customer',
    'Residence Customer',
  ];
}

class SelectBuildingNameContainer extends StatefulWidget {
  final ValueChanged<String> onBuildingSelected;

  SelectBuildingNameContainer({required this.onBuildingSelected});

  @override
  _SelectBuildingNameContainerState createState() =>
      _SelectBuildingNameContainerState();
}

class _SelectBuildingNameContainerState
    extends State<SelectBuildingNameContainer> {
  bool isExpanded = false; // Track the expansion state
  String? selectedBuilding; // Variable to hold the selected building
  final List<String> buildings = [
    'Burj Khalifa',
    'Burj Al Arab',
    'Emirates Towers',
    'Jumeirah Beach Hotel',
  ]; // Sample list of buildings
  String searchQuery = ""; // Variable to track the search query
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.text = ""; // Set default input text
  }

  @override
  Widget build(BuildContext context) {
    List<String> filteredBuildings = buildings.where((building) => building.toLowerCase().contains(searchQuery.toLowerCase())).toList();
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: isExpanded ? 200 : 42, // Adjusted height for search field
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                isExpanded = !isExpanded;
              });
            },
            child: SizedBox(
              // padding: EdgeInsets.symmetric(horizontal: 10),
              height: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      onTap: () {
                        setState(() {
                          isExpanded = !isExpanded;
                        });
                      },
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value;
                        });
                      },
                      style: const TextStyle(fontSize: 14, color: Color(0xFF545454)),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        hintText: "Select Building Name",
                        contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                      ),
                    ),
                  ),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded)
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: Consumer<SalesManProvider>(
                      builder: (context58,salesmanPro,child) {
                        return ListView.builder(
                          itemCount:salesmanPro.routeBuildingList.length,
                          itemBuilder: (context58, index) {
                            var item=salesmanPro.routeBuildingList[index];
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedBuilding = filteredBuildings[index];
                                  isExpanded = false;
                                  searchQuery = ""; // Clear search query
                                  _controller.text = filteredBuildings[index];
                                });
                                widget.onBuildingSelected(filteredBuildings[index]);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                child: Text(item.buildingName,
                                  style: TextStyle(
                                    // color: selectedBuilding == filteredBuildings[index] ? Colors.blue : Colors.black,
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
        ],
      ),
    );
  }

}

class SelectFloorNumberContainer extends StatefulWidget {
  final ValueChanged<String> onFloorSelected;

  SelectFloorNumberContainer({required this.onFloorSelected});

  @override
  _SelectFloorNumberContainerState createState() =>
      _SelectFloorNumberContainerState();
}

class _SelectFloorNumberContainerState
    extends State<SelectFloorNumberContainer> {
  bool isExpanded = false; // Track the expansion state
  String? selectedFloor; // Variable to hold the selected floor
  final List<String> floors = [
    'Route 105 A',
    'Route 105 B',
    'Route 105 C',
    'Route 205 A',
    'Route 305 A',
  ]; // Sample list of floors
  String searchQuery = ""; // Variable to track the search query
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.text = ""; // Set default input text
  }

  @override
  Widget build(BuildContext context) {
    List<String> filteredFloors = floors
        .where(
            (floor) => floor.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: isExpanded ? 200 : 42, // Adjusted height for search field
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                isExpanded = !isExpanded;
              });
            },
            child: Container(
              // padding: EdgeInsets.symmetric(horizontal: 10),
              height: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      onTap: () {
                        setState(() {
                          isExpanded = !isExpanded;
                        });
                      },
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value;
                        });
                      },
                      style: TextStyle(fontSize: 14, color: Color(0xFF545454)),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        hintText: "Select Floor Number",
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                      ),
                    ),
                  ),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded)
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredFloors.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedFloor = filteredFloors[index];
                              isExpanded = false;
                              searchQuery = ""; // Clear search query
                              _controller.text = filteredFloors[index];
                            });
                            widget.onFloorSelected(filteredFloors[index]);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 8),
                            child: Text(
                              filteredFloors[index],
                              style: TextStyle(
                                color: selectedFloor == filteredFloors[index]
                                    ? Colors.blue
                                    : Colors.black,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class SelectRoomNumberContainer extends StatefulWidget {
  final ValueChanged<String> onRoomSelected;

  SelectRoomNumberContainer({required this.onRoomSelected});

  @override
  _SelectRoomNumberContainerState createState() =>
      _SelectRoomNumberContainerState();
}

class _SelectRoomNumberContainerState extends State<SelectRoomNumberContainer> {
  bool isExpanded = false; // Track the expansion state
  String? selectedRoom; // Variable to hold the selected room
  final List<String> rooms = [
    '101 A',
    '101 B',
    '101 C',
    '101 D'
  ]; // Sample list of rooms
  String searchQuery = ""; // Variable to track the search query
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.text = ""; // Set default input text
  }

  @override
  Widget build(BuildContext context) {
    List<String> filteredRooms = rooms
        .where((room) => room.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: isExpanded ? 200 : 42, // Adjusted height for search field
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                isExpanded = !isExpanded;
              });
            },
            child: Container(
              // padding: EdgeInsets.symmetric(horizontal: 10),
              height: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      onTap: () {
                        setState(() {
                          isExpanded = !isExpanded;
                        });
                      },
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value;
                        });
                      },
                      style: TextStyle(fontSize: 14, color: Color(0xFF545454)),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        hintText: "Select Room Number",
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                      ),
                    ),
                  ),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded)
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredRooms.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedRoom = filteredRooms[index];
                              isExpanded = false;
                              searchQuery = ""; // Clear search query
                              _controller.text = filteredRooms[index];
                            });
                            widget.onRoomSelected(filteredRooms[index]);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 8),
                            child: Text(
                              filteredRooms[index],
                              style: TextStyle(
                                color: selectedRoom == filteredRooms[index]
                                    ? Colors.blue
                                    : Colors.black,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

}


