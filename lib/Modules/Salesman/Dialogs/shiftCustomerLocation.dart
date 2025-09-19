import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Sales%20Executive/models/customerDetailsModel.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Modules/Salesman/widgets/TextFiledForRigionDropDown.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/customizedFormField2.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';

import '../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../General Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../Sales Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart';
import '../controllers/customerDetailScreenController.dart';
import '../controllers/salesManProvider.dart';

void showShiftLocationForSMDialog(BuildContext context,) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF7F7,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Container(
            width: width,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
            decoration: BoxDecoration(
              color: whiteF7F7,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text_Widget(
                    text: 'Shift Location',
                    fontSize: font14,
                    fontweight: wt600,
                  ),
                  sizedBoxHT10,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                      SizedBox(height: 8), // Add some spacing
                      Selector<CustomerCareWebMainProvider, List<RegionModel>>(
                        selector: (_, provider) => provider.regionsList,
                        builder: (context, regions, child) {
                          return Wrap(
                            spacing: 10, // Space between buttons
                            runSpacing: 10, // Space between rows if it wraps
                            children: regions.asMap().entries.map((entry) {
                              final index = entry.key;
                              final region = entry.value;
                              return GestureDetector(
                                onTap: () async {
                                  context.read<CustomerCareWebMainProvider>().selectRegion(index);
                                  // List<String> regionRoutes = await context.read<CustomerCareWebMainProvider>()
                                  //     .getRoutesByRegionCC(context, region.regionName);

                                },
                                child: Container(
                                  width: width / 10,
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
                          );
                        },
                      ),

                    ],
                  ),

                  TextFormField_Widget(
                    title: "Location Name",
                    titleColor: grey5454,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Main Road name';
                      }
                      return null;
                    },
                  ),
                  TextFormField_Widget(
                    title: "Street Name",
                    titleColor: grey5454,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Landmark';
                      }
                      return null;
                    },
                  ),
                  TextFormField_Widget(
                    title: "Road Name",
                    titleColor: grey5454,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Landmark';
                      }
                      return null;
                    },
                  ),
                  TextFormField_Widget(
                    title: "Building Name",
                    titleColor: grey5454,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Landmark';
                      }
                      return null;
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextFormField2_Widget(
                        title: "Route",
                        titleColor: grey5454,
                        length: width / 3,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your Region';
                          }
                          return null;
                        },
                      ),
                      sizedBoxWT5,
                      Expanded(
                        child: TextFormField2_Widget(
                          title: "Building Number",
                          titleColor: grey5454,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your Route';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: TextFormField2_Widget(
                          title: "Floor",
                          titleColor: grey5454,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter Delivery Day';
                            }
                            return null;
                          },
                        ),
                      ),
                      sizedBoxWT5,
                      Expanded(
                        child: TextFormField2_Widget(
                          title: "Building Name",
                          titleColor: grey5454,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter Building Number';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  TextFormField_Widget(
                    title: "Remarks",
                    titleColor: grey5454,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter Remarks';
                      }
                      return null;
                    },
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: SecondaryButton_Widget(
                          text: 'Cancel',
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          width: width / 3.1,
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: PrimaryButton_Widget(
                          text: 'Submit',
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          width: width / 3.1,
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        );
      });
}

 class ShiftLocationForSalesMan extends StatelessWidget {
String customerId;
String regionId;
String addedById;
String addedByPhone;
String addedByName;
String addedByType;
   ShiftLocationForSalesMan({super.key,required this.customerId,required this.regionId,required this.addedById,required this.addedByPhone,required this.addedByName,required this.addedByType});

    final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
        title: 'Shift Location',
        onBackPressed: () => Navigator.pop(context),
    height: MediaQuery
        .of(context)
        .size
    .height / 12.7,
    ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [

                Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Row(
                        children: [
                          Text_Widget(
                            text: '   Region',
                            color:  grey5454,
                            fontSize: 13,
                            fontweight: wt400,
                          )
                        ],
                      ),
                    ),
                    sizedBoxHT5,

                    Consumer<AdminProvider>(
                      builder: (context, categoryProvider, child) {
                        return FormField<String>(
                          validator: (value) {
                            if (categoryProvider.selectedBuildingRegion.isEmpty) {
                              return 'Please select a region';
                            }
                            return null;
                          },
                          builder: (FormFieldState<String> state) {
                            return InputDecorator(
                              decoration: InputDecoration(

                                hoverColor: whiteFFFF,
                                filled: true,
                                fillColor: whiteFFFF,
                                labelStyle: const TextStyle(fontSize: 10, color: Colors.black),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                ),

                                focusedBorder: OutlineInputBorder(

                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: const BorderSide(color: Colors.blue, width: 1),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: const BorderSide(color: Colors.red, width: 1),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: const BorderSide(color: Colors.red, width: 1),
                                ),
                                errorText: state.hasError ? state.errorText : null,
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: categoryProvider.selectedBuildingRegion.isNotEmpty
                                      ? categoryProvider.selectedBuildingRegion
                                      : null,
                                  hint: const Text("Select Region",style: TextStyle(fontSize: 14, )),


                                  items: categoryProvider.regionModelList.map((region) {
                                    return DropdownMenuItem<String>(
                                      value: region.regionName,
                                      child: Text(region.regionName,
                                          style: const TextStyle(fontSize: 14, color: Colors.black)),
                                    );
                                  }).toList(),
                                  onChanged: (value) {
                                    categoryProvider.updateBuildingRegion(value!);
                                    state.didChange(value);
                                  },
                                  icon: const Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    )

                  ],
                ),
                sizedBoxHT5,
                Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text_Widget(
                        text: '   Route',
                        color:  grey5454,
                        fontSize: 13,
                        fontweight: wt400,
                      ),
                    ),
                    sizedBoxHT5,
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(10)),
                      height: 50,
                      width: 400,
                      child: Consumer<AdminProvider>(
                        builder: (context, categoryProvider, child) {

                          List<String> filteredRoutes = categoryProvider
                              .selectedBuildingRegion.isNotEmpty
                              ? categoryProvider.getRoutesByRegion(
                              context,
                              categoryProvider.selectedBuildingRegion)
                              : [];

                          return DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: categoryProvider
                                  .selectedBuildingRoute.isNotEmpty
                                  ? categoryProvider.selectedBuildingRoute
                                  : null,
                              hint: const Text("Select Route",style: TextStyle(fontSize: 14,)),
                              items: filteredRoutes.map((route) {
                                return DropdownMenuItem<String>(
                                  value: route,
                                  child: Text(route,
                                      style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.black)),
                                );
                              }).toList(),
                              onChanged: (value) {
                                // print("eeeeeeee");
                                categoryProvider.updateBuildingRoute(
                                  value!,
                                );
                              },
                              icon: const Icon(
                                  Icons.keyboard_arrow_down_outlined,
                                  color: Colors.black),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),

                sizedBoxHT5,
                Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text_Widget(
                        text: '   Location',
                        color:  grey5454,
                        fontSize: 13,
                        fontweight: wt400,
                      ),
                    ),
                    sizedBoxHT5,
                    // Location Dropdown
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(10)),
                      height: 50,
                      width: 400,
                      child: Consumer<AdminProvider>(
                        builder: (context, categoryProvider, child) {
                          // Get filtered locations for the selected route
                          List<String> filteredLocations =
                          categoryProvider
                              .selectedBuildingRoute.isNotEmpty
                              ? categoryProvider.getLocationByRoute(
                              context,
                              categoryProvider
                                  .selectedBuildingRoute)
                              : [];

                          // Reset the selected location if the route changes and the current location isn't in the new list
                          if (categoryProvider
                              .selectedBuildingRoute.isNotEmpty &&
                              categoryProvider
                                  .selectedBuildingLocation.isNotEmpty &&
                              !filteredLocations.contains(categoryProvider
                                  .selectedBuildingLocation)) {
                            // Use Future.microtask to avoid rebuilding during build
                            Future.microtask(() => categoryProvider
                                .updateBuildingLocation(''));
                          }

                          return DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: categoryProvider
                                  .selectedBuildingLocation
                                  .isNotEmpty &&
                                  filteredLocations.contains(
                                      categoryProvider
                                          .selectedBuildingLocation)
                                  ? categoryProvider
                                  .selectedBuildingLocation
                                  : null,
                              hint: const Text(
                                  "Select Location",style: TextStyle(fontSize: 14,)), // "Select Location" in Malayalam
                              items: filteredLocations.map((location) {
                                return DropdownMenuItem<String>(
                                  value: location,
                                  child: Text(location,
                                      style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.black)),
                                );
                              }).toList(),
                              onChanged: (value) {
                                if (value != null) {
                                  categoryProvider
                                      .updateBuildingLocation(value);
                                }
                              },
                              icon: const Icon(
                                  Icons.keyboard_arrow_down_outlined,
                                  color: Colors.black),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),

                Consumer<CustomerDetailsProvider>(
                  builder: (context,value,child) {
                    return TextFormField_Widget(
                      title: "Building Name",
                      titleColor: grey5454,
                      controller: value.buildingNameCt,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your Building Name';
                        }
                        return null;
                      },
                    );
                  }
                ),

                Consumer<CustomerDetailsProvider>(
                    builder: (context,value,child) {
                      return TextFormField_Widget(
                        title: "Building Number",
                        titleColor: grey5454,
                        controller:  value.buildingNumberCt,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Building Number';
                          }
                          return null;
                        },
                      );
                    }
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: Consumer<CustomerDetailsProvider>(
                          builder: (context,value,child) {
                            return TextFormField2_Widget(
                              title: "Floor",
                              controller: value.floorCt,
                              titleColor: grey5454,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter Floor';
                                }
                                return null;
                              },
                            );
                          }
                      ),
                    ),
                    sizedBoxWT5,
                    Expanded(
                      child: Consumer<CustomerDetailsProvider>(
                          builder: (context,value,child) {
                            return TextFormField2_Widget(
                              title: "Room Number",
                              controller: value.roomNumberCt,
                              titleColor: grey5454,
                              validator: (value) {
                                // if (value == null || value.isEmpty) {
                                //   return 'Please enter Room Number';
                                // }
                                // return null;
                              },
                            );
                          }
                      ),
                    ),
                  ],
                ),

                Consumer<CustomerDetailsProvider>(
                  builder: (context,value,child) {
                    return TextFormField_Widget(
                      title: "Street Name",
                      controller: value.streetNameCt,
                      titleColor: grey5454,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your Street Name';
                        }
                        return null;
                      },
                    );
                  }
                ),
                Consumer<CustomerDetailsProvider>(
                  builder: (context,value,child) {
                    return TextFormField_Widget(
                      title: "Road Name",
                      titleColor: grey5454,
                      controller: value.roadNameCt,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your Road Name';
                        }
                        return null;
                      },
                    );
                  }
                ),


                Consumer<CustomerDetailsProvider>(
                  builder: (context,value,child) {
                    return TextFormField_Widget(
                      title: "Remarks",
                      controller: value.remarksCt,
                      titleColor: grey5454,
                      validator: (value) {
                        // if (value == null || value.isEmpty) {
                        //   return 'Please enter Remarks';
                        // }
                        // return null;
                      },
                    );
                  }
                ),
                sizedBoxHT10,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                        text: 'Cancel',
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        width: width / 3.1,
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Consumer<CustomerDetailsProvider>(
                        builder: (context,customerProvider,child) {
                          return PrimaryButton_Widget(
                            text: 'Submit',
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                SalesManProvider salesmanPro= Provider.of<SalesManProvider>(context,listen: false);
                                String requestId = DateTime.now().millisecondsSinceEpoch.toString();
                                print('customerId $customerId');
                                customerProvider.submitShiftLocation(context, requestId,customerId,regionId,addedById,addedByPhone,addedByType,addedByName);
                                back(context);
                              }

                            },
                            width: width / 3.1,
                          );
                        }
                      ),
                    )
                  ],
                ),
                sizedBoxHT10,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
