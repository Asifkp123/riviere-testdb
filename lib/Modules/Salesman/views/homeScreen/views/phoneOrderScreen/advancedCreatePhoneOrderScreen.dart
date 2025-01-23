import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/create_phone_order.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/SalesmanOrdersCard.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomersList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/PhoneOrderScreen2.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AdvancedCreatePhoneOrderScreen extends StatefulWidget {
  @override
  _AdvancedCreatePhoneOrderScreenState createState() =>
      _AdvancedCreatePhoneOrderScreenState();
  final List<String> customerType = [
    'Residence Customer',
    'Residence Customer',
    'Residence Customer',
    'Residence Customer',
  ];
}

class _AdvancedCreatePhoneOrderScreenState
    extends State<AdvancedCreatePhoneOrderScreen> {
  String? selectedBuilding; // To hold the selected building name
  String? selectedFloor; // To hold the selected floor number

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SalesmenHomescreenController>(context);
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
            // Building Container
            SelectBuildingNameContainer(
              onBuildingSelected: (value) {
                setState(() {
                  selectedBuilding = value; // Update the selected building
                  selectedFloor = null; // Reset floor selection
                });
              },
            ),
            if (selectedBuilding != null) ...[
              SizedBox(height: 16),
              // Floor Container
              SelectFloorNumberContainer(
                onFloorSelected: (value) {
                  setState(() {
                    selectedFloor = value; // Update the selected floor
                  });
                },
              ),
            ],
            if (selectedFloor != null) ...[
              SizedBox(height: 16),
              // Room Container
              SelectRoomNumberContainer(),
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
            provider.isShowSearchList == true && selectedFloor != null
                ? ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) => InkWell(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PhoneOrderScreen2(
                                    customerType: widget.customerType[index],
                                  ),
                                ));
                          },
                          child: Salesmanorderscard(
                              showRedGreenIcon: true,
                              customerType: widget.customerType[index]),
                        ),
                    separatorBuilder: (context, index) => SizedBox(
                          height: 16,
                        ),
                    itemCount: widget.customerType.length)
                : SizedBox()
          ],
        ),
      ),
    );
  }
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
    'Building A',
    'Building B',
    'Building C',
    'Building D',
  ]; // Sample list of buildings
  String searchQuery = ""; // Variable to track the search query

  @override
  Widget build(BuildContext context) {
    List<String> filteredBuildings = buildings
        .where((building) =>
            building.toLowerCase().contains(searchQuery.toLowerCase()))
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
              padding: EdgeInsets.symmetric(horizontal: 10),
              height: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        selectedBuilding ?? "Select Building Name",
                        style:
                            TextStyle(fontSize: 14, color: Color(0xFF545454)),
                      ),
                    ],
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
                  // Search Field
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: "Search for a building...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                      ),
                    ),
                  ),
                  // Filtered List of Buildings
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredBuildings.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedBuilding = filteredBuildings[index];
                              isExpanded = false;
                              searchQuery = ""; // Clear search query
                            });
                            widget.onBuildingSelected(filteredBuildings[index]);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 8),
                            child: Text(
                              filteredBuildings[index],
                              style: TextStyle(
                                color:
                                    selectedBuilding == filteredBuildings[index]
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

class SelectFloorNumberContainer extends StatefulWidget {
  final ValueChanged<String> onFloorSelected;

  SelectFloorNumberContainer({required this.onFloorSelected});

  @override
  _SelectFloorNumberContainerState createState() =>
      _SelectFloorNumberContainerState();
}

class _SelectFloorNumberContainerState
    extends State<SelectFloorNumberContainer> {
  bool isExpanded = false;
  String? selectedFloor;
  final List<String> floors = ['101', '102', '103', '104'];
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    // Filter floors based on search query
    List<String> filteredFloors =
        floors.where((floor) => floor.contains(searchQuery)).toList();

    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: isExpanded ? 200 : 42, // Increased height for search input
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
              padding: EdgeInsets.symmetric(horizontal: 10),
              height: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    selectedFloor ?? "Select Floor Number",
                    style: TextStyle(fontSize: 14, color: Color(0xFF545454)),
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
                  // Search field for filtering floors
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: "Search for a floor...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                      ),
                    ),
                  ),
                  // List of filtered floors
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
  @override
  _SelectRoomNumberContainerState createState() =>
      _SelectRoomNumberContainerState();
}

class _SelectRoomNumberContainerState extends State<SelectRoomNumberContainer> {
  bool isExpanded = false; // Track the expansion state
  String? selectedRoom; // Variable to hold the selected room
  final List<String> rooms = ['101 A', '101 B', '101 C', '101 D'];
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    // Filter rooms based on search query
    List<String> filteredRooms =
        rooms.where((room) => room.contains(searchQuery)).toList();

    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: isExpanded ? 200 : 42, // Increased height for search input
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
              padding: EdgeInsets.symmetric(horizontal: 10),
              height: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    selectedRoom ?? "Select Room Number",
                    style: TextStyle(fontSize: 14, color: Color(0xFF545454)),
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
                  // Search field for filtering rooms
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: "Search for a room...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                      ),
                    ),
                  ),
                  // List of filtered rooms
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
                            });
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
