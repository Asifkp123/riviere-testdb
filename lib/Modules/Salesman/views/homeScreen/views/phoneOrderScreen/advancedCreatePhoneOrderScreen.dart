import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/SalesmanOrdersCard.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomersList.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AdvancedCreatePhoneOrderScreen extends StatelessWidget {
  AdvancedCreatePhoneOrderScreen({super.key});
  final List<String> customerType = [
    'Normal Customer',
    'Normal Customer',
    'Normal Customer',
    'Normal Customer',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
            title: "Create Phone Order",
            onBackPressed: () {
              Navigator.pop(context);
            },
            height: 66),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              SelectBuildingNameContainer(),
              SizedBox(
                height: 16,
              ),
              SelectFloorNumberContainer(),
              SizedBox(
                height: 16,
              ),
              SelectRoomNumberContainer(),
              SizedBox(
                height: 26,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                height: 40,
                decoration: BoxDecoration(
                    color: blue3F9D, borderRadius: BorderRadius.circular(8)),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.search,
                        color: whiteFFFF,
                      ),
                      SizedBox(
                        width: 8,
                      ),
                      Text_Widget(
                        fontSize: 16,
                        text: "Serach",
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
              ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) => Salesmanorderscard(
                      showRedGreenIcon: true,
                      customerType: customerType[index]),
                  separatorBuilder: (context, index) => SizedBox(
                        height: 16,
                      ),
                  itemCount: customerType.length),
            ],
          ),
        ));
  }
}

class SelectBuildingNameContainer extends StatefulWidget {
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
          if (isExpanded) // Show the list of buildings when expanded
            Expanded(
              child: ListView.builder(
                itemCount: buildings.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedBuilding =
                            buildings[index]; // Update selected building
                        isExpanded =
                            false; // Collapse the dropdown after selection
                      });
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
  @override
  _SelectFloorNumberContainerState createState() =>
      _SelectFloorNumberContainerState();
}

class _SelectFloorNumberContainerState
    extends State<SelectFloorNumberContainer> {
  bool isExpanded = false; // Track the expansion state
  String? selectedFloors; // Variable to hold the selected building
  final List<String> floors = [
    '101',
    '102',
    '103',
    '104',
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
                    selectedFloors ?? "Select Floor Number",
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
                itemCount: floors.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedFloors =
                            floors[index]; // Update selected building
                        isExpanded =
                            false; // Collapse the dropdown after selection
                      });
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
