import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/GoogleMapLocation/locationPickerWeb.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/mapProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/assignto_chckbox.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../Customer Care (Web)/Widgets/showDialogs/ShiftCustomer_showDialogue.dart';
import '../../../Customer Care (Web)/modalClass/Ticket.dart';
import '../../../Customer Care (Web)/Widgets/route_dropdown_widget.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../modalClass/modalClass.dart';

class EditShiftLocationScreen extends StatefulWidget {
  final CustomerCareTaskClass taskData;

  const EditShiftLocationScreen({super.key, required this.taskData});

  @override
  State<EditShiftLocationScreen> createState() => _EditShiftLocationScreenState();
}

class _EditShiftLocationScreenState extends State<EditShiftLocationScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isLoading = true;
  bool isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _fetchAndPopulateData();
  }

  Future<void> _fetchAndPopulateData() async {
    try {
      final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      final mapPro = Provider.of<MapProvider>(context, listen: false);
      
      // Fetch document from CUSTOMER_CARE_LOGS
      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection("CUSTOMER_CARE_LOGS")
          .doc(widget.taskData.id)
          .get();

      if (!doc.exists) {
        // Try CUSTOMER_CARE_PENDING_TASKS
        doc = await FirebaseFirestore.instance
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .doc(widget.taskData.id)
            .get();
      }

      if (doc.exists) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        
        // Populate form fields
        provider.messageController.text = data['CUSTOMER_MESSAGE'] ?? '';
        provider.streetNameForShiftCustomerController.text = data['SHIFTED_STREET_NAME'] ?? widget.taskData.shiftedStreetName ?? '';
        provider.landmarkShiftCustomerController.text = data['SHIFTED_LAND_MARK'] ?? widget.taskData.shiftedLandMark ?? '';
        provider.buildingNameShiftCustomerController.text = data['SHIFTED_BUILDING_NAME'] ?? widget.taskData.shiftedBuildingName ?? '';
        provider.buildingNumberShiftCustomerController.text = data['SHIFTED_BUILDING_NUMBER'] ?? widget.taskData.shiftedBuildingNumber ?? '';
        provider.floorNumberShiftCustomerController.text = data['SHIFTED_FLOOR'] ?? widget.taskData.shiftedFloor ?? '';
        provider.roomNumberShiftCustomerController.text = data['SHIFTED_ROOM_NUMBER'] ?? widget.taskData.shiftedRoomNumber ?? '';
        provider.bottlesCarriedShiftCustomerController.text = data['DSR_IN_SHIFT'] ?? widget.taskData.dsrInShift ?? '';
        provider.bottlesNeededShiftCustomerController.text = data['REQUIRED_BOTTLES']?.toString() ?? '';
        
        // Set shifting date
        if (data['SHIFTING_DATE'] != null) {
          try {
            DateTime? shiftingDate;
            if (data['SHIFTING_DATE'] is Timestamp) {
              shiftingDate = (data['SHIFTING_DATE'] as Timestamp).toDate();
            } else if (data['SHIFTING_DATE'] is String) {
              shiftingDate = DateTime.tryParse(data['SHIFTING_DATE']);
              if (shiftingDate == null) {
                // Try parsing DD-MM-YYYY format
                List<String> parts = data['SHIFTING_DATE'].split('-');
                if (parts.length == 3) {
                  shiftingDate = DateTime(
                    int.parse(parts[2]),
                    int.parse(parts[1]),
                    int.parse(parts[0]),
                  );
                }
              }
            }
            if (shiftingDate != null) {
              provider.setShiftingDate(shiftingDate);
            }
          } catch (e) {
            print("Error parsing shifting date: $e");
          }
        }

        // Set location
        if (data['SHIFTING_LOCATION'] != null) {
          mapPro.setSelectedAddress(data['SHIFTING_LOCATION']);
        } else if (widget.taskData.shiftingLocation != null) {
          mapPro.setSelectedAddress(widget.taskData.shiftingLocation!);
        }

        // Set region
        String shiftedRegion = data['SHIFTED_REGION'] ?? widget.taskData.shiftedRegion ?? widget.taskData.region;
        if (shiftedRegion.isNotEmpty) {
          provider.updateRegionForProductPriceChange(shiftedRegion);
          // Find and select the region in the list
          for (int i = 0; i < provider.regionList.length; i++) {
            if (provider.regionList[i].regionName == shiftedRegion) {
              provider.selectRegion(i);
              provider.toggleRegion(shiftedRegion, provider.regionList[i].regionId);
              provider.getRoutesByRegionCCForRoute(context, shiftedRegion);
              break;
            }
          }
        }

        // Set route
        String shiftedRoute = data['SHIFTED_ROUTE'] ?? widget.taskData.shiftedRoute ?? '';
        if (shiftedRoute.isNotEmpty) {
          provider.selectedPhoneOrderRouteId = shiftedRoute;
        }

        // Load image if exists
        if (data['image'] != null) {
          try {
            if (data['image'] is Blob) {
              provider.selectedShiftLocationImage = (data['image'] as Blob).bytes as Uint8List?;
            } else if (data['image'] is Uint8List) {
              provider.selectedShiftLocationImage = data['image'] as Uint8List;
            }
          } catch (e) {
            print("Error loading image: $e");
          }
        } else if (widget.taskData.photo != null) {
          provider.selectedShiftLocationImage = widget.taskData.photo;
        }
      }
    } catch (e) {
      print("Error fetching data: $e");
      showSnackbar(context, "Error loading data: $e");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: provider.shiftingDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      provider.setShiftingDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // Define a consistent TextFormField style
    InputDecoration textFieldDecoration = const InputDecoration(
      border: InputBorder.none,
      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      isDense: true,
    );

    TextStyle textFieldStyle = TextStyle(
      fontSize: font10,
      fontWeight: wt400,
      color: black1111,
    );

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Edit Shift Location",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          finish(context);
        },
      ),
      body: isLoading
          ? Center(child: Image.asset('assets/loading.gif', scale: 5))
          : SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Consumer2<CustomerCareWebMainProvider, MapProvider>(
                  builder: (context2, provider, mapPro, child) {
                    return Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Customer Message
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedBoxHT10,
                              Container(
                                width: width,
                                decoration: BoxDecoration(
                                  border: Border.all(width: 1, color: Colors.black12),
                                  borderRadius: BorderRadius.circular(14),
                                  color: whiteFFFF,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 10, top: 7),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: "Customer Message",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: Colors.black,
                                      ),
                                      TextFormField(
                                        controller: provider.messageController,
                                        decoration: textFieldDecoration.copyWith(
                                          contentPadding: const EdgeInsets.only(top: 5),
                                        ),
                                        style: TextStyle(
                                          fontSize: font11,
                                          fontWeight: wt400,
                                          color: black1111,
                                        ),
                                        maxLines: 3,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              // Region Selection
                              Row(
                                children: [
                                  Text(
                                    "Select Region",
                                    style: TextStyle(
                                      fontSize: font10,
                                      fontWeight: wt400,
                                      color: grey9B9B,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              SizedBox(
                                child: Wrap(
                                  spacing: 10,
                                  runSpacing: 10,
                                  children: provider.regionList.asMap().entries.map((entry) {
                                    final index = entry.key;
                                    final region = entry.value;
                                    return GestureDetector(
                                      onTap: () {
                                        provider.selectRegion(index);
                                        provider.updateRegionForProductPriceChange(region.regionName);
                                        provider.toggleRegion(region.regionName, region.regionId);
                                        provider.getRoutesByRegionCCForRoute(context, region.regionName);
                                      },
                                      child: Container(
                                        width: 210,
                                        height: height / 26,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(17),
                                          color: region.isSelected ? blue8ED0 : whiteFFFF,
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.location_on_rounded,
                                              color: region.isSelected ? whiteFFFF : grey5454,
                                              size: 14,
                                            ),
                                            sizedBoxWT5,
                                            Text(
                                              region.regionName,
                                              style: TextStyle(
                                                fontSize: font10,
                                                fontWeight: wt400,
                                                color: region.isSelected ? whiteFFFF : grey5454,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          ),
                          // Location and Route Row
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        const RouteSelector(),
                                        sizedBoxWT20,
                                        Text_Widget(
                                          text: "Previous Route : ",
                                          fontSize: font11,
                                          fontweight: wt500,
                                          color: grey9B9B,
                                        ),
                                        Text_Widget(
                                          text: widget.taskData.routeNumber,
                                          fontSize: font12,
                                          fontweight: wt600,
                                          color: Colors.black54,
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT10,
                                    Row(
                                      children: [
                                        Text_Widget(
                                          text: "Location",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: grey9B9B,
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    InkWell(
                                      onTap: () {
                                        callNext(
                                          DetailedMapWebScreen(
                                            onLocationPicked: (LatLng location, String address) {
                                              print('Picked location: $location, Address: $address');
                                              Future.delayed(const Duration(seconds: 1), () {
                                                mapPro.setSelectedAddress(address);
                                              });
                                            },
                                          ),
                                          context,
                                        );
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                        height: height / 22,
                                        width: MediaQuery.of(context).size.width * 0.8,
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: mapPro.selectedLocation != null
                                                  ? ' ${mapPro.address}'
                                                  : 'No location selected',
                                              fontSize: font10,
                                              fontweight: wt400,
                                              color: blue8ED0,
                                            ),
                                            Image.asset("assets/mapButton.png"),
                                          ],
                                        ),
                                      ),
                                    ),
                                    sizedBoxHT20,
                                    // Street Name
                                    Row(
                                      children: [
                                        Text_Widget(
                                          text: "Street Name",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: grey9B9B,
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Container(
                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                      height: height / 22,
                                      width: MediaQuery.of(context).size.width * 0.8,
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: TextFormField(
                                        controller: provider.streetNameForShiftCustomerController,
                                        decoration: textFieldDecoration,
                                        style: textFieldStyle,
                                      ),
                                    ),
                                    sizedBoxHT20,
                                    // Landmark
                                    Row(
                                      children: [
                                        Text_Widget(
                                          text: "Landmark",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: grey9B9B,
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Container(
                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                      height: height / 22,
                                      width: MediaQuery.of(context).size.width * 0.8,
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: TextFormField(
                                        controller: provider.landmarkShiftCustomerController,
                                        decoration: textFieldDecoration,
                                        style: textFieldStyle,
                                      ),
                                    ),
                                    sizedBoxHT5,
                                  ],
                                ),
                              ),
                              const SizedBox(width: 20),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 16),
                                    // Building Number, Floor, Room Number Row
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            text: 'Building Number',
                                            style: TextStyle(
                                              fontSize: font10,
                                              fontWeight: wt400,
                                              color: grey9B9B,
                                            ),
                                          ),
                                        ),
                                        RichText(
                                          text: TextSpan(
                                            text: 'Floor Number',
                                            style: TextStyle(
                                              fontSize: font10,
                                              fontWeight: wt400,
                                              color: grey9B9B,
                                            ),
                                            children: const [
                                              TextSpan(
                                                text: ' *',
                                                style: TextStyle(
                                                  color: Colors.red,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Text_Widget(
                                          text: "Room Number",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: grey9B9B,
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(vertical: 10),
                                            height: height / 22,
                                            decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: TextFormField(
                                              controller: provider.buildingNumberShiftCustomerController,
                                              decoration: textFieldDecoration,
                                              style: textFieldStyle,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(vertical: 10),
                                            height: height / 22,
                                            decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: TextFormField(
                                              controller: provider.floorNumberShiftCustomerController,
                                              decoration: textFieldDecoration,
                                              style: textFieldStyle,
                                              validator: (value) {
                                                if (value == null || value.isEmpty) {
                                                  return 'This cannot be empty';
                                                }
                                                return null;
                                              },
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(vertical: 10),
                                            height: height / 22,
                                            decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: TextFormField(
                                              controller: provider.roomNumberShiftCustomerController,
                                              decoration: textFieldDecoration,
                                              style: textFieldStyle,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT10,
                                    // Bottles carried during shift
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            text: 'Bottles carried during shift',
                                            style: TextStyle(
                                              fontSize: font10,
                                              fontWeight: wt400,
                                              color: grey9B9B,
                                            ),
                                            children: const [
                                              TextSpan(
                                                text: ' *',
                                                style: TextStyle(
                                                  color: Colors.red,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(vertical: 10),
                                            height: height / 22,
                                            decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: TextFormField(
                                              validator: (value) {
                                                if (value == null || value.isEmpty) {
                                                  return 'This cannot be empty';
                                                }
                                                return null;
                                              },
                                              controller: provider.bottlesCarriedShiftCustomerController,
                                              decoration: textFieldDecoration,
                                              style: textFieldStyle,
                                              keyboardType: TextInputType.number,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT10,
                                    // Shifting Date and Bottles needed
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            text: 'Shifting Date',
                                            style: TextStyle(
                                              fontSize: font10,
                                              fontWeight: wt400,
                                              color: grey9B9B,
                                            ),
                                            children: const [
                                              TextSpan(
                                                text: ' *',
                                                style: TextStyle(
                                                  color: Colors.red,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        RichText(
                                          text: TextSpan(
                                            text: 'Bottles need in new location',
                                            style: TextStyle(
                                              fontSize: font10,
                                              fontWeight: wt400,
                                              color: grey9B9B,
                                            ),
                                            children: const [
                                              TextSpan(
                                                text: ' *',
                                                style: TextStyle(
                                                  color: Colors.red,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Consumer<CustomerCareWebMainProvider>(
                                            builder: (context, provider, _) {
                                              return Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  GestureDetector(
                                                    onTap: () => _selectDate(context),
                                                    child: Container(
                                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                                      height: height / 22,
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(12),
                                                        border: Border.all(color: Colors.black12),
                                                      ),
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Text_Widget(
                                                            text: provider.shiftingDate != null
                                                                ? "${provider.shiftingDate!.day}-${provider.shiftingDate!.month}-${provider.shiftingDate!.year}"
                                                                : "Select Date",
                                                            fontSize: font10,
                                                            fontweight: wt400,
                                                            color: black1111,
                                                          ),
                                                          const Icon(Icons.calendar_month, color: blue3F9D, size: 15),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  if (provider.shiftingDateError != null)
                                                    Padding(
                                                      padding: const EdgeInsets.only(top: 5, left: 8),
                                                      child: Text(
                                                        provider.shiftingDateError!,
                                                        style: const TextStyle(color: Colors.red, fontSize: 10),
                                                      ),
                                                    ),
                                                ],
                                              );
                                            },
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(vertical: 10),
                                            height: height / 22,
                                            decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: TextFormField(
                                              validator: (value) {
                                                if (value == null || value.isEmpty) {
                                                  return 'This cannot be empty';
                                                }
                                                return null;
                                              },
                                              controller: provider.bottlesNeededShiftCustomerController,
                                              decoration: textFieldDecoration,
                                              style: textFieldStyle,
                                              keyboardType: TextInputType.number,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT10,
                                    // Building Name
                                    Row(
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            text: 'Building Name',
                                            style: TextStyle(
                                              fontSize: font10,
                                              fontWeight: wt400,
                                              color: grey9B9B,
                                            ),
                                            children: const [
                                              TextSpan(
                                                text: ' *',
                                                style: TextStyle(
                                                  color: Colors.red,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT10,
                                    Container(
                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                      height: height / 22,
                                      width: MediaQuery.of(context).size.width * 0.45,
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: TextFormField(
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return 'This cannot be empty';
                                          }
                                          return null;
                                        },
                                        controller: provider.buildingNameShiftCustomerController,
                                        decoration: textFieldDecoration,
                                        style: textFieldStyle,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          // Upload Photo
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: "Upload Photo",
                                  fontSize: font11,
                                  color: grey5454,
                                  fontweight: wt400,
                                ),
                                sizedBoxHT5,
                                Consumer<CustomerCareWebMainProvider>(
                                  builder: (context, value12, child) {
                                    return value12.selectedShiftLocationImage != null
                                        ? GestureDetector(
                                            onTap: () {
                                              value12.pickTicketImage(context, "shift_location", "", 0);
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(vertical: 10),
                                              height: height / 4,
                                              width: width / 4,
                                              decoration: BoxDecoration(
                                                color: whiteF4F4,
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: Image.memory(
                                                value12.selectedShiftLocationImage!,
                                                fit: BoxFit.contain,
                                              ),
                                            ),
                                          )
                                        : InkWell(
                                            onTap: () {
                                              value12.pickTicketImage(context, "shift_location", "", 0);
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                                              height: height / 15.5,
                                              width: width / 4,
                                              decoration: BoxDecoration(
                                                color: blueDBF3,
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Align(
                                                    alignment: Alignment.centerLeft,
                                                    child: Text_Widget(
                                                      text: "Upload Photo",
                                                      fontSize: font11,
                                                      fontweight: wt400,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  const Icon(Icons.add_photo_alternate_outlined, color: violet3F9D)
                                                ],
                                              ),
                                            ),
                                          );
                                  },
                                ),
                              ],
                            ),
                          ),
                          // Assignment section
                          Column(
                            children: [
                              sizedBoxHT20,
                              sizedBoxHT10,
                               // AssigncheckboxforcustomerShiftLocation(),
                              Consumer<CustomerCareWebMainProvider>(
                                builder: (context1, provider, child) {
                                  return Align(
                                    alignment: Alignment.bottomLeft,
                                    child: Text(provider.selectedAgents.map((a) => a.agentName).join(', ')),
                                  );
                                },
                              ),
                              sizedBoxHT25,
                              // Submit and Cancel buttons
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      finish(context);
                                    },
                                    child: Container(
                                      height: 48,
                                      width: width / 3.9,
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(25),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Colors.black12,
                                            blurStyle: BlurStyle.outer,
                                            blurRadius: 5,
                                          )
                                        ],
                                        border: Border.all(
                                          color: black0000.withAlpha(20),
                                        ),
                                      ),
                                      child: Center(
                                        child: Text_Widget(
                                          text: "Cancel",
                                          fontSize: font11,
                                          fontweight: wt600,
                                          color: blue3F9D,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Consumer<CustomerCareWebMainProvider>(
                                    builder: (context1, value10, child) {
                                      return InkWell(
                                        onTap: isSubmitting
                                            ? null
                                            : () async {
                                                if (!_formKey.currentState!.validate()) return;

                                                if (value10.shiftingDate == null) {
                                                  value10.setShiftingDateError("Please select a shifting date");
                                                  return;
                                                } else {
                                                  value10.setShiftingDateError(null);
                                                }

                                                final jobRoleError = value10.jobRollValidationShiftLocations();
                                                if (jobRoleError != null) {
                                                  showDialog(
                                                    context: context,
                                                    builder: (context) => AlertDialog(
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(15),
                                                      ),
                                                      backgroundColor: Colors.white,
                                                      title: const Row(
                                                        children: [
                                                          Icon(Icons.warning_amber_rounded, color: Colors.orange),
                                                        ],
                                                      ),
                                                      content: Text(
                                                        jobRoleError,
                                                        style: const TextStyle(
                                                            fontSize: 14,
                                                            color: Colors.black87,
                                                            fontWeight: FontWeight.bold),
                                                      ),
                                                      actions: [
                                                        TextButton(
                                                          onPressed: () => Navigator.pop(context),
                                                          child: const Text(
                                                            "OK",
                                                            style: TextStyle(
                                                              fontWeight: FontWeight.w600,
                                                              color: Colors.blue,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                  return;
                                                }

                                                final selectedRegion = value10.regionList.any((region) => region.isSelected);
                                                if (!selectedRegion) {
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    const SnackBar(
                                                      content: Text("Please select a region"),
                                                      backgroundColor: Colors.red,
                                                    ),
                                                  );
                                                  return;
                                                }

                                                String? error = value10.jobRollValidationShiftLocation(selectedAgents: value10.selectedAgents);

                                                setState(() {
                                                  isSubmitting = true;
                                                });

                                                TicketResult result = await value10.editShiftLocation(
                                                  widget.taskData.customerId,
                                                  "SHIFT_LOCATION",
                                                  widget.taskData.id,
                                                  context,
                                                  widget.taskData.routeNumber,
                                                );

                                                setState(() {
                                                  isSubmitting = false;
                                                });

                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  SnackBar(
                                                    content: Text(result.message),
                                                    backgroundColor: result.success ? Colors.green : Colors.red,
                                                    duration: const Duration(seconds: 2),
                                                  ),
                                                );

                                                if (result.success) {
                                                  value10.clearShiftCustomer();
                                                  Navigator.of(context).pop();
                                                }
                                              },
                                        child: isSubmitting
                                            ? const Center(
                                                child: CircularProgressIndicator(color: blue3F9D))
                                            : Container(
                                                height: 48,
                                                width: width / 3.9,
                                                decoration: BoxDecoration(
                                                  color: blue3F9D,
                                                  boxShadow: const [
                                                    BoxShadow(
                                                      color: Colors.black12,
                                                      blurStyle: BlurStyle.outer,
                                                      blurRadius: 5,
                                                    )
                                                  ],
                                                  borderRadius: BorderRadius.circular(25),
                                                ),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: "Submit",
                                                    fontSize: font11,
                                                    fontweight: wt600,
                                                    color: whiteFFFF,
                                                  ),
                                                ),
                                              ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
    );
  }
}
