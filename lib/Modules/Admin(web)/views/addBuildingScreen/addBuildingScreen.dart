import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AddBuildingScreen extends StatelessWidget {
  AddBuildingScreen({super.key});
  List regions = [
    'Dubai',
    'Dubai',
    'Dubai',
    'Dubai',
    'Dubai',
  ];
  List buildingName = [
    'Shadiya Buliding',
    'Oakridge Complex of Elegant Residences',
    'Pinecrest Residences and Nature Retreat',
    'Maplewood Heights Premier Living Community',
    'Crescent View Luxury Apartments and Townhomes'
  ];
  List buildingNumber = ['80', '80', '80', '80', '80'];
  List latitudes = [
    '25.199724909055885',
    '25.199724909055885',
    '25.199724909055885',
    '25.199724909055885',
    '25.199724909055885'
  ];
  List longitudes = [
    '55.26266789800922',
    '55.26266789800922',
    '55.26266789800922',
    '55.26266789800922',
    '55.26266789800922'
  ];
  List addresses = [
    '15c Street, Al Wasl, Dubai, UAE',
    '789 Ocean Drive, South Beach, Miami, Florida, UAE',
    '321 Pine Street, Historic District, Savannah, Georgia, UAE',
    '1234 Sunset Boulevard, Downtown, Los Angeles, California, UAE',
    '456 Maple Avenue, Central Park, New York City, New York, UAE'
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      color: whiteFFFF,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            decoration: BoxDecoration(
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 2,
                  offset: const Offset(0, 4), // changes position of shadow
                ),
              ],
            ),
            child: Row(
              children: [
                Text_Widget(
                  text: "Add Building",
                  fontSize: 22,
                  fontweight: wt500,
                ),
                Spacer(),
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      Text_Widget(
                        text: 'Total Building',
                        fontSize: 14,
                        fontweight: wt500,
                      ),
                      SizedBox(
                        width: 15,
                      ),
                      Text_Widget(
                        text: '1080',
                        fontSize: 14,
                        fontweight: wt600,
                      ),
                    ],
                  ),
                ),
                sizedBoxWT15,
                PrimaryButton_Widget(
                  text: 'Add Building',
                  fontSize: 19,
                  fontweight: wt500,
                  onPressed: () {
                    callNext(CreateBuildingScreen(), context);
                  },
                  height: 50,
                )
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.separated(
                  shrinkWrap: true,
                  itemBuilder: (context, index) => Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: whiteFFFF,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 2,
                              blurRadius: 2,
                              offset: const Offset(
                                  0, 1), // changes position of shadow
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            Image.asset(
                                              'assets/adminImages/region.png',
                                              scale: 4,
                                            ),
                                            sizedBoxWT10,
                                            Text_Widget(
                                              text: 'Region',
                                              fontSize: 16,
                                              fontweight: wt400,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Text_Widget(
                                          text: regions[index],
                                          fontSize: 16,
                                          fontweight: wt500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            Image.asset(
                                                'assets/adminImages/location.png',
                                                scale: 4),
                                            sizedBoxWT10,
                                            Text_Widget(
                                              text: 'Latitude',
                                              fontSize: 16,
                                              fontweight: wt400,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Row(
                                          children: [
                                            Text_Widget(
                                              text: latitudes[index],
                                              fontSize: 16,
                                              fontweight: wt500,
                                            ),
                                            Spacer(),
                                            InkWell(
                                              onTap: () {
                                                callNext(UpdateBuildings(), context);
                                              },
                                              child: Container(
                                                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                                                decoration: BoxDecoration(
                                                  color: Colors.white, // Fill color white
                                                  borderRadius: BorderRadius.circular(20),
                                                  border: Border.all(color: Color(0xFF2C3F9D)),
                                                ),
                                                child: Row(
                                                  children: [
                                                    Image.asset("assets/editIcons.png",scale: 5,),
                                                    SizedBox(width: 5),
                                                    Text(
                                                      "Edit",
                                                      style: GoogleFonts.poppins(
                                                          fontSize: 14, color: Color(0xFF2C3F9D),
                                                        fontWeight: wt500
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                    ],
                                  ),
                                )
                              ],
                            ),
                            sizedBoxHT10,
                            Row(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            Image.asset(
                                                'assets/adminImages/building.png',
                                                scale: 4),
                                            sizedBoxWT10,
                                            Text_Widget(
                                              text: ' Building Name',
                                              fontSize: 16,
                                              fontweight: wt400,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Text_Widget(
                                          text: buildingName[index],
                                          fontSize: 16,
                                          fontweight: wt500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            Image.asset(
                                                'assets/adminImages/location.png',
                                                scale: 4),
                                            sizedBoxWT10,
                                            Text_Widget(
                                              text: 'Longitude',
                                              fontSize: 16,
                                              fontweight: wt400,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Row(
                                          children: [
                                            Text_Widget(
                                              text: longitudes[index],
                                              fontSize: 16,
                                              fontweight: wt500,
                                            ),
                                            Spacer(),
                                            Container(
                                              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                                              decoration: BoxDecoration(
                                                color: Colors.white, // Fill color white
                                                borderRadius: BorderRadius.circular(20),
                                                border: Border.all(color: Color(0xFF2C3F9D)),
                                              ),
                                              child: Row(
                                                children: [
                                                  Icon(Icons.delete, color: Colors.red,size: 20,),
                                                  SizedBox(width: 5),
                                                  Text(
                                                    "Delete",
                                                    style: GoogleFonts.poppins(
                                                        fontSize: 14, color: Color(0xFF2C3F9D),
                                                        fontWeight: wt500
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            sizedBoxHT10,
                            Row(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            Image.asset(
                                                'assets/adminImages/buildingnumber.png',
                                                scale: 4),
                                            sizedBoxWT10,
                                            Text_Widget(
                                              text: '  Building Number',
                                              fontSize: 16,
                                              fontweight: wt400,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Text_Widget(
                                          text: buildingNumber[index],
                                          fontSize: 16,
                                          fontweight: wt500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            Image.asset(
                                                'assets/adminImages/address.png',
                                                scale: 4),
                                            sizedBoxWT10,
                                            Text_Widget(
                                              text: 'Address',
                                              fontSize: 16,
                                              fontweight: wt400,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Text_Widget(
                                          text: addresses[index],
                                          fontSize: 16,
                                          fontweight: wt500,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                  separatorBuilder: (context, index) => sizedBoxHT10,
                  itemCount: regions.length),
            ),
          ),
        ],
      ),
    ));
  }
}
// Add buildings
class CreateBuildingScreen extends StatelessWidget {
  CreateBuildingScreen({super.key});
  final List<String> regions = [
    'Dubai',
    'Abu Dhabi',
    'Al Ain',
    'Sharjah',
    'Ajman'
  ];
  @override
  Widget build(BuildContext context) {
    return Consumer<AdminController>(
      builder: (context2,addBuilding,child) {
        return Scaffold(
          backgroundColor: whiteFFFF,
          body: Center(
            child: Container(
              width: 781,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1), // Shadow color
                    spreadRadius: 2, // Spread radius
                    blurRadius: 5, // Blur radius
                    offset: Offset(0, 1), // Changes the position of the shadow
                  ),
                ],
              ),
              padding: EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Appbar_Widget(
                    title: 'Add Building',
                    fontSize: 22,
                    fontWeight: wt600,
                  ),
                  sizedBoxHT5,
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Row(
                                children: [
                                  Text_Widget(
                                    text: '   Region',
                                    fontSize: 12,
                                    fontweight: wt400,
                                  ),
                                  Text(
                                    ' *',
                                    style: TextStyle(color: Colors.red),
                                  )
                                ],
                              ),
                            ),
                            sizedBoxHT5,
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                  color: greyEBEB,
                                  borderRadius: BorderRadius.circular(10)),
                              height: 50,
                              width: 400,
                              child: Consumer<AdminController>(
                                builder: (context, categoryProvider, child) {
                                  return DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      value: categoryProvider.selectedRegion,
                                      items: regions.map((region) {
                                        return DropdownMenuItem<String>(
                                          value: region,
                                          child: Text(
                                            region,
                                            style: TextStyle(
                                                fontSize: 16, color: Colors.black),
                                          ),
                                        );
                                      }).toList(),
                                      onChanged: (value) {
                                        categoryProvider.updateRegion(value!);
                                      },
                                      icon: Icon(Icons.keyboard_arrow_down_outlined,
                                          color: Colors.black),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      sizedBoxWT15,
                      Expanded(
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: '   Latitude',
                                fontSize: 12,
                                fontweight: wt400,
                              ),
                            ),
                            sizedBoxHT5,
                            Container(
                              child: TextField(
                                controller: addBuilding.buildingLatitudeController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: greyEBEB,
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(8)),
                                  hintText: 'Enter Latitude',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Row(
                                children: [
                                  Text_Widget(
                                    text: '   Building Name',
                                    fontSize: 12,
                                    fontweight: wt400,
                                  ),
                                  Text(
                                    ' *',
                                    style: TextStyle(color: Colors.red),
                                  )
                                ],
                              ),
                            ),
                            sizedBoxHT5,
                            Container(
                              child: TextField(
                                controller: addBuilding.buildingNameController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: greyEBEB,
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(8)),
                                  hintText: 'Enter Building Name',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      sizedBoxWT15,
                      Expanded(
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: '   Longitude',
                                fontSize: 12,
                                fontweight: wt400,
                              ),
                            ),
                            sizedBoxHT5,
                            Container(
                              child: TextField(
                                controller: addBuilding.buildingLongitudeController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: greyEBEB,
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(8)),
                                  hintText: 'Enter Longitude',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Row(
                                children: [
                                  Text_Widget(
                                    text: '   Building Number',
                                    fontSize: 12,
                                    fontweight: wt400,
                                  ),
                                  Text(
                                    ' *',
                                    style: TextStyle(color: Colors.red),
                                  )
                                ],
                              ),
                            ),
                            sizedBoxHT5,
                            Container(
                              child: TextField(
                                controller: addBuilding.buildingNumberController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: greyEBEB,
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(8)),
                                  hintText: 'Enter Building Number',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      sizedBoxWT15,
                      Expanded(
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: '   Address',
                                fontSize: 12,
                                fontweight: wt400,
                              ),
                            ),
                            sizedBoxHT5,
                            Container(
                              child: TextField(
                                controller: addBuilding.buildingAddressController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: greyEBEB,
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(8)),
                                  hintText: 'Enter Address',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT20,
                  Row(
                    children: [
                      Expanded(
                          child:
                              PrimaryButton_Widget(text: 'Save', onPressed: () {
                                addBuilding.addBuildings();
                                addBuilding.clearBuildingValues();
                              }))
                    ],
                  )
                ],
              ),
            ),
          ),
        );
      }
    );
  }
}


// Update Buildings
class UpdateBuildings extends StatelessWidget {
  UpdateBuildings({super.key});
  final List<String> regions = [
    'Dubai',
    'Abu Dhabi',
    'Al Ain',
    'Sharjah',
    'Ajman'
  ];
  @override
  Widget build(BuildContext context) {
    return Consumer<AdminController>(
      builder: (context1,building,child) {
        return Scaffold(
          backgroundColor: whiteFFFF,
          body: Center(
            child: Container(
              width: 781,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1), // Shadow color
                    spreadRadius: 2, // Spread radius
                    blurRadius: 5, // Blur radius
                    offset: Offset(0, 1), // Changes the position of the shadow
                  ),
                ],
              ),
              padding: EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Appbar_Widget(
                    title: 'Add Building',
                    fontSize: 22,
                    fontWeight: wt600,
                  ),
                  sizedBoxHT5,
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Row(
                                children: [
                                  Text_Widget(
                                    text: '   Region',
                                    fontSize: 12,
                                    fontweight: wt400,
                                  ),
                                  Text(
                                    ' *',
                                    style: TextStyle(color: Colors.red),
                                  )
                                ],
                              ),
                            ),
                            sizedBoxHT5,
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                  color: greyEBEB,
                                  borderRadius: BorderRadius.circular(10)),
                              height: 50,
                              width: 400,
                              child: Consumer<AdminController>(
                                builder: (context, categoryProvider, child) {
                                  return DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      value: categoryProvider.selectedRegion,
                                      items: regions.map((region) {
                                        return DropdownMenuItem<String>(
                                          value: region,
                                          child: Text(
                                            region,
                                            style: TextStyle(
                                                fontSize: 16, color: Colors.black),
                                          ),
                                        );
                                      }).toList(),
                                      onChanged: (value) {
                                        categoryProvider.updateRegion(value!);
                                      },
                                      icon: Icon(Icons.keyboard_arrow_down_outlined,
                                          color: Colors.black),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      sizedBoxWT15,
                      Expanded(
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: '   Latitude',
                                fontSize: 12,
                                fontweight: wt400,
                              ),
                            ),
                            sizedBoxHT5,
                            Container(
                              child: TextField(
                                controller: building.buildingLatitudeController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: greyEBEB,
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(8)),
                                  hintText: 'Enter Latitude',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Row(
                                children: [
                                  Text_Widget(
                                    text: '   Building Name',
                                    fontSize: 12,
                                    fontweight: wt400,
                                  ),
                                  Text(
                                    ' *',
                                    style: TextStyle(color: Colors.red),
                                  )
                                ],
                              ),
                            ),
                            sizedBoxHT5,
                            Container(
                              child: TextField(
                                controller: building.buildingNameController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: greyEBEB,
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(8)),
                                  hintText: 'Enter Building Name',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      sizedBoxWT15,
                      Expanded(
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: '   Longitude',
                                fontSize: 12,
                                fontweight: wt400,
                              ),
                            ),
                            sizedBoxHT5,
                            Container(
                              child: TextField(
                                controller: building.buildingLongitudeController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: greyEBEB,
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(8)),
                                  hintText: 'Enter Longitude',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Row(
                                children: [
                                  Text_Widget(
                                    text: '   Building Number',
                                    fontSize: 12,
                                    fontweight: wt400,
                                  ),
                                  Text(
                                    ' *',
                                    style: TextStyle(color: Colors.red),
                                  )
                                ],
                              ),
                            ),
                            sizedBoxHT5,
                            Container(
                              child: TextField(
                                controller: building.buildingNumberController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: greyEBEB,
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(8)),
                                  hintText: 'Enter Building Number',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      sizedBoxWT15,
                      Expanded(
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: '   Address',
                                fontSize: 12,
                                fontweight: wt400,
                              ),
                            ),
                            sizedBoxHT5,
                            Container(
                              child: TextField(
                                controller: building.buildingAddressController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: greyEBEB,
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(8)),
                                  hintText: 'Enter Address',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT20,
                  Row(
                    children: [
                      Expanded(
                          child:
                              PrimaryButton_Widget(text: 'Update', onPressed: () {

                               back(context);
                              }))
                    ],
                  )
                ],
              ),
            ),
          ),
        );
      }
    );
  }
}
