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

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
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
    var height = MediaQuery.of(context).size.height;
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
            const SizedBox(
              height: 12,
            ),
            Consumer<SalesManProvider>(
              builder: (context45, salesmanPro, child) {
                return Autocomplete<AdvanceSearchModel>(
                  optionsBuilder: (TextEditingValue textEditingValue) {
                    return (salesmanPro.routeBuildingList).where((AdvanceSearchModel item) => item.buildingName.toLowerCase().contains(textEditingValue.text.toLowerCase())).toList();
                  },
                  displayStringForOption: (AdvanceSearchModel option) => option.buildingName,
                  fieldViewBuilder: (BuildContext context,
                      TextEditingController textEditingController,
                      FocusNode focusNode,
                      VoidCallback onFieldSubmitted) {
                    return TextField(
                      controller: textEditingController,
                      focusNode: focusNode,
                      style: const TextStyle(color: Colors.black),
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
                            textEditingController.clear();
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
                    );
                  },
                  optionsViewBuilder: (BuildContext context,
                      AutocompleteOnSelected<AdvanceSearchModel> onSelected,
                      Iterable<AdvanceSearchModel> options) {
                    return Align(
                      alignment: Alignment.topLeft,
                      child: Material(
                        elevation: 4.0,
                        color: Colors.white,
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
                     salesmanPro.filterBuildingFloors(selectedModel.buildingId);
                     // salesmanPro.floorSearchCt.clear();
                     // salesmanPro.roomSearchCt.clear();
                     salesmanPro.buildingSearchCt.text = selectedModel.buildingId;
                     // FocusScope.of(context).unfocus();

                  },
                );
              },
            ),
            Consumer<SalesManProvider>(
              builder: (context58, salesmanPro, child) {
                return Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Autocomplete<AdvanceSearchFloorModel>(
                    key: ValueKey("floor-${salesmanPro.buildingSearchCt.text}"),
                    optionsBuilder: (TextEditingValue textEditingValue) {
                      return (salesmanPro.filterRouteFloorNumbersList).where((AdvanceSearchFloorModel item) => item.floor.toLowerCase().contains(textEditingValue.text.toLowerCase())).toList();
                    },
                    displayStringForOption: (AdvanceSearchFloorModel option) => option.floor,
                    fieldViewBuilder: (BuildContext context,
                        TextEditingController textEditingController,
                        FocusNode focusNode,
                        VoidCallback onFieldSubmitted) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        textEditingController.text=salesmanPro.floorSearchCt.text;
                      });

                      return TextField(
                        controller: textEditingController,
                        focusNode: focusNode,
                        style: const TextStyle(color: Colors.black),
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
                          suffixIcon: salesmanPro.floorSearchCt.text.isEmpty
                              ? const Icon(Icons.arrow_drop_down_sharp)
                              : GestureDetector(
                            onTap: () {
                              salesmanPro.clearSearchControllers(textEditingController, "floor");
                              textEditingController.clear();
                            },
                            child: const Icon(Icons.close),
                          ),
                          border: InputBorder.none,
                          hintText: "Select Floor",
                          label: const Text('Select Floor',
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey)),
                        ),
                      );
                    },
                    optionsViewBuilder: (BuildContext context,
                        AutocompleteOnSelected<AdvanceSearchFloorModel> onSelected,
                        Iterable<AdvanceSearchFloorModel> options) {
                      return Align(
                        alignment: Alignment.topLeft,
                        child: Material(
                          color: Colors.white,
                          elevation: 4.0,
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.9,
                            constraints: const BoxConstraints(maxHeight: 200),
                            child: ListView.builder(
                              shrinkWrap: true,
                              padding: EdgeInsets.zero,
                              itemCount: options.length,
                              itemBuilder: (BuildContext context8, int index) {
                                final AdvanceSearchFloorModel option = options.elementAt(index);
                                return ListTile(
                                  title: Text(option.floor,
                                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500,color: Colors.black)),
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
                    onSelected: (AdvanceSearchFloorModel selectedModel) {
                      // Clear room field
                      salesmanPro.filterBuildingRooms(
                        selectedModel.buildingId,
                        selectedModel.floor,
                      );

                      salesmanPro.advancedSearchForCustomer(
                        selectedModel.routeNumber,
                        selectedModel.regionId,
                        selectedModel.floor,
                        '', // Room is empty
                        selectedModel.buildingName,
                      );
                      salesmanPro.roomSearchCt.clear();

                      // Set selected floor
                      salesmanPro.floorSearchCt.text = selectedModel.floor;

                      // Fetch rooms and apply advanced search


                      // FocusScope.of(context).unfocus();
                    },
                  ),
                );
              },
            ),
            Consumer<SalesManProvider>(
              builder: (context4, salesmanPro, child) {
                return Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Autocomplete<AdvanceSearchRoomModel>(
                    key: ValueKey("room-${salesmanPro.buildingSearchCt.text}"),
                    optionsBuilder: (TextEditingValue textEditingValue) {
                      return (salesmanPro.filterRouteRoomNumbersList).where((AdvanceSearchRoomModel item) => item.roomNumber.toLowerCase().contains(textEditingValue.text.toLowerCase())).toList();
                    },
                    displayStringForOption: (AdvanceSearchRoomModel option) => option.roomNumber,
                    fieldViewBuilder: (BuildContext context,
                        TextEditingController textEditingController,
                        FocusNode focusNode,
                        VoidCallback onFieldSubmitted) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        textEditingController.text=salesmanPro.roomSearchCt.text;
                      });
                      return TextField(
                        controller: textEditingController,
                        focusNode: focusNode,
                        style: const TextStyle(color: Colors.black),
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
                          suffixIcon: salesmanPro.roomSearchCt.text.isEmpty
                              ? const Icon(Icons.arrow_drop_down_sharp)
                              : GestureDetector(
                            onTap: () {
                              salesmanPro.clearSearchControllers(textEditingController, "room");
                              textEditingController.clear();
                            },
                            child: const Icon(Icons.close),
                          ),
                          border: InputBorder.none,
                          hintText: "Select Room",
                          label: const Text('Select Room',
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey)),
                        ),
                      );
                    },
                    optionsViewBuilder: (BuildContext context,
                        AutocompleteOnSelected<AdvanceSearchRoomModel> onSelected,
                        Iterable<AdvanceSearchRoomModel> options) {
                      return Align(
                        alignment: Alignment.topLeft,
                        child: Material(
                          color: Colors.white,
                          elevation: 4.0,
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.9,
                            constraints: const BoxConstraints(maxHeight: 200),
                            child: ListView.builder(
                              shrinkWrap: true,
                              padding: EdgeInsets.zero,
                              itemCount: options.length,
                              itemBuilder: (BuildContext context57, int index) {
                                final AdvanceSearchRoomModel option = options.elementAt(index);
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
                    onSelected: (AdvanceSearchRoomModel selectedModel) {
                      // FocusScope.of(context).unfocus();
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
                );
              },
            ),


            // const SizedBox(height: 26),
            // Consumer<SalesManProvider>(
            //   builder: (context21,salesmanPro,child) {
            //     return InkWell(
            //       onTap: () {
            //         // salesmanPro.advancedSearchForCustomer();
            //       },
            //       child: Container(
            //         padding: const EdgeInsets.symmetric(horizontal: 10),
            //         height: 40,
            //         decoration: BoxDecoration(
            //           color: blue3F9D,
            //           borderRadius: BorderRadius.circular(8),
            //         ),
            //         child: const Center(
            //           child: Row(
            //             mainAxisAlignment: MainAxisAlignment.center,
            //             children: [
            //               Icon(Icons.search, color: whiteFFFF),
            //               SizedBox(width: 8),
            //               Text_Widget(
            //                 fontSize: 16,
            //                 text: "Search",
            //                 color: whiteFFFF,
            //                 fontweight: FontWeight.w500,
            //               ),
            //             ],
            //           ),
            //         ),
            //       ),
            //     );
            //   }
            // ),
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
                        itemCount: salesmanPro.advancedSearchList.length):Container(
                      height: height/2,
                          alignment: Alignment.center,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset("assets/saleExecutive/emptyEnquiryList.png",scale: 1.1,),

                              Text_Widget(
                               text: "No Data found",
                                                    fontSize: font14,
                                                    fontweight: wt500,
                                                    color: Colors.black,
                                                  ),
                            ],
                          ),
                        );
                  }
                )

          ],
        ),
      ),
    );
  }

}



