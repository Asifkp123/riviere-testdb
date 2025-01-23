import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/pendingOrderList_salesExecutive.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/SalesmanOrdersCard.dart';

import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AdvancedCreatePhoneOrderScreen extends StatelessWidget {
  final List<String> customerType = [
    'Residence Customer',
    'Residence Customer',
    'Residence Customer',
    'Residence Customer',
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Createphoneorderscreencontroller>(context);
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Create Phone Order",
        backgroundColor: whiteFFFF,
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: 66,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Building Container
            SelectBuildingNameContainer(
              onBuildingSelected: (value) {
                provider.selectBuilding(value);
                provider.selectFloor(null);
              },
            ),
            if (provider.selectedBuilding != null) ...[
              SizedBox(height: 16),
              // Floor Container
              SelectFloorNumberContainer(
                onFloorSelected: (value) {
                  provider.selectFloor(value);
                },
              ),
            ],
            if (provider.selectedFloor != null) ...[
              SizedBox(height: 16),
              // Room Container
              SelectRoomNumberContainer(
                onRoomSelected: (String value) {
                  provider.selectRoom(value);
                },
              ),
            ],
            SizedBox(height: 26),
            InkWell(
              onTap: () {
                provider.showSearchList();
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                height: 40,
                decoration: BoxDecoration(
                  color: blue3F9D,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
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
            ),
            SizedBox(
              height: 24,
            ),
            provider.isShowSearchList == true && provider.selectedFloor != null
                ? ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) => InkWell(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      PhoneOrderDetailScreenForSalesExecutive(
                                    customerType: customerType[index],
                                  ),
                                ));
                          },
                          child: Salesmanorderscard(
                              showRedGreenIcon: true,
                              customerType: customerType[index]),
                        ),
                    separatorBuilder: (context, index) => SizedBox(
                          height: 16,
                        ),
                    itemCount: customerType.length)
                : SizedBox()
          ],
        ),
      ),
    );
  }
}

class SelectBuildingNameContainer extends StatelessWidget {
  final ValueChanged<String> onBuildingSelected;

  SelectBuildingNameContainer({required this.onBuildingSelected});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Createphoneorderscreencontroller>(context);
    List<String> filteredBuildings = provider.buildings
        .where((building) =>
            building.toLowerCase().contains(provider.searchQuery.toLowerCase()))
        .toList();

    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: provider.isBuildingExpanded
          ? 200
          : 42, // Adjusted height for search field
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              provider.toggleBuildingExpansion();
            },
            child: Container(
              height: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextField(
                      controller: provider.buildingController,
                      onTap: () {
                        provider.toggleBuildingExpansion();
                      },
                      onChanged: (value) {
                        provider.updateSearchQuery(value);
                      },
                      style: TextStyle(fontSize: 14, color: Color(0xFF545454)),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        hintText: "Select Building Name",
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                      ),
                    ),
                  ),
                  Icon(
                    provider.isBuildingExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
          ),
          if (provider.isBuildingExpanded)
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredBuildings.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            provider.selectBuilding(filteredBuildings[index]);
                            onBuildingSelected(filteredBuildings[index]);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 8),
                            child: Text(
                              filteredBuildings[index],
                              style: TextStyle(
                                color: provider.selectedBuilding ==
                                        filteredBuildings[index]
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

class SelectFloorNumberContainer extends StatelessWidget {
  final ValueChanged<String> onFloorSelected;

  SelectFloorNumberContainer({required this.onFloorSelected});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Createphoneorderscreencontroller>(context);
    List<String> filteredFloors = provider.floors
        .where((floor) =>
            floor.toLowerCase().contains(provider.searchQuery.toLowerCase()))
        .toList();

    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: provider.isFloorExpanded
          ? 200
          : 42, // Adjusted height for search field
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              provider.toggleFloorExpansion();
            },
            child: Container(
              height: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextField(
                      controller: provider.floorController,
                      onTap: () {
                        provider.toggleFloorExpansion();
                      },
                      onChanged: (value) {
                        provider.updateSearchQuery(value);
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
                    provider.isFloorExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
          ),
          if (provider.isFloorExpanded)
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredFloors.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            provider.selectFloor(filteredFloors[index]);
                            onFloorSelected(filteredFloors[index]);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 8),
                            child: Text(
                              filteredFloors[index],
                              style: TextStyle(
                                color: provider.selectedFloor ==
                                        filteredFloors[index]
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

class SelectRoomNumberContainer extends StatelessWidget {
  final ValueChanged<String> onRoomSelected;

  SelectRoomNumberContainer({required this.onRoomSelected});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Createphoneorderscreencontroller>(context);
    List<String> filteredRooms = provider.rooms
        .where((room) =>
            room.toLowerCase().contains(provider.searchQuery.toLowerCase()))
        .toList();

    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: provider.isRoomExpanded
          ? 200
          : 42, // Adjusted height for search field
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              provider.toggleRoomExpansion();
            },
            child: Container(
              height: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextField(
                      controller: provider.roomController,
                      onTap: () {
                        provider.toggleRoomExpansion();
                      },
                      onChanged: (value) {
                        provider.updateSearchQuery(value);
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
                    provider.isRoomExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
          ),
          if (provider.isRoomExpanded)
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredRooms.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            provider.selectRoom(filteredRooms[index]);
                            onRoomSelected(filteredRooms[index]);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 8),
                            child: Text(
                              filteredRooms[index],
                              style: TextStyle(
                                color: provider.selectedRoom ==
                                        filteredRooms[index]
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
