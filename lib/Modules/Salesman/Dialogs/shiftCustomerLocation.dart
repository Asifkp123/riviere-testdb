import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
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
import '../../General Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import '../controllers/customerDetailScreenController.dart';

void showShiftLocationForSMDialog(BuildContext context, CustomerDetailsModel customerDetailsModel,) {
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
                  TextFormField_Widget_for_RegionDropDown(
                    dropdownItems: ["Dubai", "Abu Dhabi", "Al Ain", "Sharjah", "Ajman"],
                    title: "Region ",
                    titleColor: grey5454,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Street name';
                      }
                      return null;
                    },
                    borderColor:Colors.transparent,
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

  const ShiftLocationForSalesMan({super.key});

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
          child: Column(
            children: [
              TextFormFieldWidgetForRegionDropDown(
                title: "Region ",
                titleColor: grey5454,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select a region';
                  }
                  return null;
                },
                borderColor:Colors.transparent,
              ),
              Consumer<AdminProvider>(
                  builder: (context, provider, child) {
                    return CustomAutocomplete(
                      hintTextSize: 14,
                      hintTextWeight: wt400,
                      hintTextColor: Colors.black,
                      height: 50,
                      backgroundColor: whiteFFFF,
                      title: 'Route',
                      borderRadius: 14,
                      borderColor: whiteF5F5,
                      showTitle: true,
                      hintText: 'Select Route',

                      // Convert RouteDetails to strings:
                      options: provider.filteredRoutes1.map((route) => route.routeName).toList(),
                      onSelected: (String value) {
                        provider.updateSelectedRoute(value);
                      },
                    );
                  }
              ),
              // TextFormField2_Widget(
              //   title: "Route",
              //   titleColor: grey5454,
              //   length: width ,
              //
              //   validator: (value) {
              //     if (value == null || value.isEmpty) {
              //       return 'Please enter your Region';
              //     }
              //     return null;
              //   },
              // ),
              Consumer<CustomerdetailscreenProvider>(
                builder: (context,value,child) {
                  return TextFormField_Widget(
                    title: "Location Name",
                    titleColor: grey5454,
                    controller: value.locationCt,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Main Road name';
                      }
                      return null;
                    },
                  );
                }
              ),
              Consumer<CustomerdetailscreenProvider>(
                builder: (context,value,child) {
                  return TextFormField_Widget(
                    title: "Building Name",
                    titleColor: grey5454,
                    controller: value.buildingNameCt,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Landmark';
                      }
                      return null;
                    },
                  );
                }
              ),

              Consumer<CustomerdetailscreenProvider>(
                builder: (context,value,child) {
                  return TextFormField_Widget(
                    title: "Street Name",
                    controller: value.streetNameCt,
                    titleColor: grey5454,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Landmark';
                      }
                      return null;
                    },
                  );
                }
              ),
              Consumer<CustomerdetailscreenProvider>(
                builder: (context,value,child) {
                  return TextFormField_Widget(
                    title: "Road Name",
                    titleColor: grey5454,
                    controller: value.roadNameCt,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Landmark';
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
                    child: Consumer<CustomerdetailscreenProvider>(
                      builder: (context,value,child) {
                        return TextFormField2_Widget(
                          title: "Floor",
                          controller: value.floorCt,
                          titleColor: grey5454,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter Delivery Day';
                            }
                            return null;
                          },
                        );
                      }
                    ),
                  ),
                  sizedBoxWT5,
                  Expanded(
                    child: Consumer<CustomerdetailscreenProvider>(
                      builder: (context,value,child) {
                        return TextFormField2_Widget(
                          title: "Building Number",
                          controller: value.buildingNumberCt,
                          titleColor: grey5454,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter Building Number';
                            }
                            return null;
                          },
                        );
                      }
                    ),
                  ),
                ],
              ),
              Consumer<CustomerdetailscreenProvider>(
                builder: (context,value,child) {
                  return TextFormField_Widget(
                    title: "Remarks",
                    controller: value.remarksCt,
                    titleColor: grey5454,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter Remarks';
                      }
                      return null;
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
  }
}
