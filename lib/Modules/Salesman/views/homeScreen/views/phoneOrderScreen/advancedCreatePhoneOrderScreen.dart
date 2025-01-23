import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/cashier_homescreen.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/create_phone_order.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/SalesmanOrdersCard.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomersList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/PhoneOrderScreen2.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/searchSelectField.dart';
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
              SelectRoomNumberContainer(
                onRoomSelected: (String value) {},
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
                        hintText: "Select Building Name",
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
                      itemCount: filteredBuildings.length,
                      itemBuilder: (context, index) {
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
