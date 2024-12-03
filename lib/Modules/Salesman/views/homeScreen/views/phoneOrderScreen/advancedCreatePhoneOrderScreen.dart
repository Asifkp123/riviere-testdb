import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/SalesmanOrdersCard.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomersList.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AdvancedCreatePhoneOrderScreen extends StatefulWidget {
  @override
  _AdvancedCreatePhoneOrderScreenState createState() =>
      _AdvancedCreatePhoneOrderScreenState();
  final List<String> customerType = [
    'Normal Customer',
    'Normal Customer',
    'Normal Customer',
    'Normal Customer',
  ];
}

class _AdvancedCreatePhoneOrderScreenState
    extends State<AdvancedCreatePhoneOrderScreen> {
  String? selectedBuilding; // To hold the selected building name
  String? selectedFloor; // To hold the selected floor number

  @override
  Widget build(BuildContext context) {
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
            Container(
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
            SizedBox(
              height: 24,
            ),
            // ListView.separated(
            //     shrinkWrap: true,
            //     physics: NeverScrollableScrollPhysics(),
            //     itemBuilder: (context, index) => Salesmanorderscard(
            //         showRedGreenIcon: true, customerType: customerType[index]),
            //     separatorBuilder: (context, index) => SizedBox(
            //           height: 16,
            //         ),
            //     itemCount: customerType.length),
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

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: isExpanded ? 150 : 42,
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
                    selectedBuilding ?? "Select Building Name",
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
              child: ListView.builder(
                itemCount: buildings.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedBuilding = buildings[index];
                        isExpanded = false;
                      });
                      widget.onBuildingSelected(buildings[index]);
                    },
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      child: Text(buildings[index]),
                    ),
                  );
                },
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

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: isExpanded ? 150 : 42,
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
              child: ListView.builder(
                itemCount: floors.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedFloor = floors[index];
                        isExpanded = false;
                      });
                      widget.onFloorSelected(floors[index]);
                    },
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      child: Text(floors[index]),
                    ),
                  );
                },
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
  String? selectedRooms; // Variable to hold the selected building
  final List<String> Rooms = [
    '101 A',
    '101 B',
    '101 C',
    '101 D',
  ]; // Sample list of buildings

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300), // Animation duration
      curve: Curves.easeInOut, // Animation curve
      height: isExpanded ? 150 : 42, // Expand height when expanded
      decoration: BoxDecoration(
        color: Colors.white, // Set the background color to white
        borderRadius: BorderRadius.circular(8),
        // border: Border.all(color: Colors.grey), // Optional: add border
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                isExpanded = !isExpanded; // Toggle the expansion state
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              height: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    selectedRooms ?? "Select Room Number",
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
          if (isExpanded) // Show the list of buildings when expanded
            Expanded(
              child: ListView.builder(
                itemCount: Rooms.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedRooms =
                            Rooms[index]; // Update selected building
                        isExpanded =
                            false; // Collapse the dropdown after selection
                      });
                    },
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      child: Text(Rooms[index]),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
