import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/orderCancellation.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/pendingOrderCard_salesExicutive.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomerdDetailCard.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderProductList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:riviere/Modules/Salesman/widgets/orderCancellation_ForSalesman.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';

import '../../../../../../Models/productModel.dart';
import '../../../../../Driver/views/homeScreen.dart/views/phoneOrderScreen/view/widget/salesDetailsContainer_Widget.dart';
import '../../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../../Sales Executive/views/navBar/bottomNavigation_Widget.dart';
import '../../../../controllers/authProviderForSalesMan.dart';
import '../../../navBarScreen/navBarScreen.dart';
// import 'provider/phone_order_provider.dart';

class PhoneOrderScreen2 extends StatelessWidget {
  final String customerType;
  final CustomerDetailsModel customerData;
  String addedById;
  String addedByName;
  String addedByPhone;
  String fromWhere;
  String userDesignation;
   PhoneOrderScreen2({super.key, required this.customerType,required this.customerData,required this.addedById,required this.addedByName,required this.addedByPhone,required this.fromWhere,required this.userDesignation});
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        height: 66,
        onBackPressed: () {
          back(context);
        },
        title: "Phone Orders",
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(11.0),
          child: ListView(
            children: [
               SalesDetailsContainer_Widget(customerData: customerData,addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, viewFrom: '',),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Consumer<SalesManProvider>(
                      builder: (context23,salesManPro,child) {
                        return InkWell(
                          onTap: () async {
                            salesManPro.selectDateDialogue(context: context,
                             lastDate: DateTime(2100),
                             firstDate: DateTime.now(),
                             initialDate: DateTime.now(),
                              iconColor: blue3F9D,
                             onDateSelected: (DateTime selectedDate) {
                               salesManPro.phoneOrderSelectDatetime=selectedDate;
                               String dateFormat= DateFormat('dd-MM-yyyy').format(selectedDate);
                               salesManPro.phoneDateSelected(dateFormat);
                             },
                            );
                          },
                          child:Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                        Text(salesManPro.phoneOrderSelectDate.isEmpty?
                        'Select Date':salesManPro.phoneOrderSelectDate,style: TextStyle(
                          color: salesManPro.phoneOrderSelectDate.isEmpty
                              ? Colors.grey
                              : Colors.black, fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),),
                        const SizedBox(width: 8),
                        const Icon(
                        Icons.calendar_month_outlined,
                        color: grey5454,
                        ),
                        ],
                        ),),
                        );
                      }
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Consumer<SalesManProvider>(
                      builder: (context53, salesManPro, child) {
                        return Container(
                          height: 44,
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: PopupMenuButton<String>(
                            color: Colors.white,
                            initialValue: salesManPro.selectedDeliveryTime,
                            offset: const Offset(15, 0),
                            position: PopupMenuPosition.under,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: width*.32,
                                  child: Text(
                                    salesManPro.selectedDeliveryTime.isEmpty
                                        ? 'Delivery Time'
                                        : salesManPro.selectedDeliveryTime,
                                    style: TextStyle(
                                      color: salesManPro.selectedDeliveryTime.isEmpty
                                          ? Colors.grey
                                          : Colors.black,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                                const Icon(
                                  Icons.keyboard_arrow_down,
                                  size: 20,
                                ),
                              ],
                            ),
                            onSelected: (String newValue) {
                              salesManPro.deliveryTimeSelection(newValue);
                            },
                            itemBuilder: (BuildContext context) {
                              return salesManPro.getAvailableSlots().map((String time) {
                                return PopupMenuItem<String>(
                                  value: time,
                                  child: Text(
                                    time,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                );
                              }).toList();
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              if (fromWhere == 'SALES_EXECUTIVE' ||
                  fromWhere == 'Sales Executive' ||
                  userDesignation == 'Sales Executive') ...[
                const SizedBox(height: 10),
                Consumer<SalesManProvider>(
                  builder: (context, salesManPro, child) {
                    List<String> routeOptions = ['None (Unassigned)'];

                    // Include customer's own route
                    final String customerRoute = customerData.route.trim();
                    if (customerRoute.isNotEmpty && !routeOptions.contains(customerRoute)) {
                      routeOptions.add(customerRoute);
                    }

                    for (var r in salesManPro.availableExecutiveRoutes) {
                      String rStr = r.trim();
                      if (rStr.isNotEmpty && !routeOptions.contains(rStr)) {
                        routeOptions.add(rStr);
                      }
                    }
                    try {
                      final seProvider =
                          Provider.of<SalesExecutiveProvider>(context, listen: false);
                      for (var r in seProvider.newRoutesListForSE) {
                        String rStr = r.toString().trim();
                        if (rStr.isNotEmpty && !routeOptions.contains(rStr)) {
                          routeOptions.add(rStr);
                        }
                      }
                    } catch (_) {}

                    String currentValue = salesManPro.selectedRouteForPhoneOrder.isEmpty
                        ? 'None (Unassigned)'
                        : (routeOptions.contains(salesManPro.selectedRouteForPhoneOrder)
                            ? salesManPro.selectedRouteForPhoneOrder
                            : 'None (Unassigned)');

                    return Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.alt_route, color: blue3F9D, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                isExpanded: true,
                                value: currentValue,
                                icon: const Icon(Icons.keyboard_arrow_down,
                                    size: 20, color: grey5454),
                                items: routeOptions.map((String route) {
                                  return DropdownMenuItem<String>(
                                    value: route,
                                    child: Text(
                                      route == 'None (Unassigned)'
                                          ? 'Assign Route: None (Optional)'
                                          : (route == customerRoute && customerRoute.isNotEmpty
                                              ? '$route (Customer Route)'
                                              : route),
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: route == 'None (Unassigned)'
                                            ? Colors.grey[600]
                                            : Colors.black,
                                        fontWeight: route == 'None (Unassigned)'
                                            ? FontWeight.w400
                                            : FontWeight.w600,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (String? newValue) {
                                  if (newValue != null) {
                                    if (newValue == 'None (Unassigned)') {
                                      salesManPro.setSelectedRouteForPhoneOrder('');
                                    } else {
                                      salesManPro.setSelectedRouteForPhoneOrder(newValue);
                                    }
                                  }
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
              const SizedBox(height: 10),
              // Customer Message Text Field
              Consumer<SalesManProvider>(
                builder: (context, salesManPro, child) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.message_outlined, color: blue3F9D, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: salesManPro.phoneOrderCustomerMessageCt,
                            maxLines: null,
                            style: const TextStyle(fontSize: 13, color: Colors.black),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Customer Message (Optional)",
                              hintStyle: TextStyle(fontSize: 13, color: Colors.grey[600]),
                              contentPadding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 24),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Five Gallon Bottle',
                          fontSize: font16,
                          fontweight: wt500,
                          color: blue3F9D,
                        ),
                        Text_Widget(
                          text: '${customerData.customerPrice} AED / Bottle',
                          fontSize: font16,
                          fontweight: FontWeight.w500,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                    sizedBoxHT20,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              CupertinoIcons.tag,
                              size: 24,
                              color: black0000,
                            ),
                            sizedBoxWT20,
                            Text_Widget(
                              text: 'Sales',
                              fontSize: font16,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                        const PhoneOrderSalesCounterWidget(),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Consumer<SalesManProvider>(
                builder: (context, provider, child) {
                  if (provider.allProductListForRegionVicePhoneOrder.isEmpty) {
                    return const Center(
                      child: Text('No products available'),
                    );
                  }

                  Map<String, List<PhoneOrderProductModel>> categorizedProducts = {};
                  for (var product in provider.allProductListForRegionVicePhoneOrder) {
                    if (!categorizedProducts.containsKey(product.productCategory)) {
                      categorizedProducts[product.productCategory] = [];
                    }
                    categorizedProducts[product.productCategory]!.add(product);
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(8),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: categorizedProducts.length,
                    itemBuilder: (context, categoryIndex) {
                      String category = categorizedProducts.keys.elementAt(categoryIndex);
                      List<PhoneOrderProductModel> products = categorizedProducts[category]!;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
                            child: Text(
                              category,
                              style:  const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                          ...products.asMap().entries.map((entry) {
                            int productIndex = provider.allProductListForRegionVicePhoneOrder
                                .indexOf(entry.value);
                            return ProductListItem(index: productIndex);
                          }).toList(),

                          const SizedBox(height: 8),
                        ],
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 6),
              const Text(
                "Coupons",
                style:  TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 6),
            Consumer<SalesManProvider>(
              builder: (context, provider, child) {

                if (provider.isLoadingCoupons) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (provider.couponsByRegionList.isEmpty) {
                  return const Center(child: Text("No Coupons Available"));
                }

                provider.couponsByRegionList.sort((a, b) => a.index.compareTo(b.index));

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: provider.couponsByRegionList.length,
                  itemBuilder: (context, index) {
                    return CouponListItem(index: index);
                  },
                );
              },
            ),

              const SizedBox(height: 6),
              Column(
                children: [
                  Align(
                    alignment: const Alignment(-0.88, 0),
                    child: Text(
                      'Remarks',
                      style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                              color: grey5454,
                              fontSize: font13,
                              fontWeight: wt400)),
                    ),
                  ),
                  const SizedBox(
                    height: 2,
                  ),
                  Consumer<SalesManProvider>(
                    builder: (context23,salesmanPro,child) {
                      return TextFormField(
                        controller:salesmanPro.phoneOrderRemarkCt,
                        keyboardType: TextInputType.multiline,

                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                          fillColor: whiteFFFF,
                          filled: true,
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          hintStyle: const TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        maxLines: 5,
                      );
                    }
                  ),
                ],
              ),
              const SizedBox(height: 6),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 10, left: 13, right: 13),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
        
              Expanded(
                child: Consumer2<SalesManProvider,AuthProviderForSalesMan>(
                  builder: (context23,salesManPro,authPro,child) {
                    return PrimaryButton_Widget(
                      text: "Create Order",
                      onPressed: ()=>runOnce(() {
                        if (salesManPro.phoneOrderSelectDatetime != null) {
                          if (salesManPro.selectedDeliveryTime.isNotEmpty) {
                          if (salesManPro.phoneOrderDsrSaleCount !=0 || salesManPro.selectedCouponsNew.isNotEmpty || salesManPro.selectedProducts.isNotEmpty) {
                            // if (salesManPro.phoneOrderDsrSaleCount > 0) {
                              salesManPro.createPhoneOrderBySalesManOrDriver(
                                customerData, addedById, addedByName, addedByPhone,fromWhere);
                              showConfirmationDialog(context, addedById,addedByName,addedByPhone,fromWhere,userDesignation);
                            // } else {
                            //   showSnackbar(context, "Please select sales count");
                            // }
                            }
                          else{
                            showSnackbar(context, "Please select a product");
                          }
                          } else {
                            showSnackbar(context, "Please select delivery time");
                          }
                        } else {
                          showSnackbar(context, "Please select date");
                        }
                      }),
        
                    );
                  }
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


}

void showConfirmationDialog(BuildContext context,String addedById,String addedByName,String addedByPhone,String fromWhere,String userDesignation,) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return PopScope(
        canPop:false,
        child: AlertDialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/images/Comfirm_Successfull.gif",
                scale: 7,
              ),
              const Text(
                'Order Successfully Created',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 10),
              Consumer<SalesManProvider>(
                builder: (context23,salesManPro,child) {
                  return PrimaryButton_Widget(
                    text: "Continue",
                    onPressed: () async {
                      final userData = await salesManPro.getUserData();
                      if(fromWhere=="DRIVER"){
                        pushAndRemoveUntil(NavBarScreen_Driver(userId: userData["userId"]??"",
                          userName: userData["userName"]??"", userPhone: userData["phoneNumber"]??"",
                          userRouteNumber: userData["route"]??"", userRegionId: userData["regionId"]??"",
                          userRegion:userData["region"]??"", userDesignation: userDesignation, userRouteId: userData["routeId"]??"", ), context);
                      }else if(fromWhere=="SALES_EXECUTIVE"){
                        pushAndRemoveUntil(BottomNavigation(userId: userData["userId"]??"", userName: userData["userName"]??"", userPhone: userData["phoneNumber"]??"", region: userData["region"]??"", regionId: userData["regionId"]??"",), context);
                      }
                      else{
                        pushAndRemoveUntil(NavBarScreenForSaleMan(userId: userData["userId"]??"", userName: userData["userName"]??"", userPhone: userData["phoneNumber"]??"", region: userData["region"]??"", regionId: userData["regionId"]??"", route: userData["route"]??"",
                          userDesignation: userDesignation, routeId:  userData["routeId"]??"",), context);
                      }
                    },
                  );
                }
              ),
            ],
          ),
          backgroundColor: whiteFFFF,
        ),
      );
    },
  );
}

class SelectDateTimeContainer extends StatefulWidget {
  const SelectDateTimeContainer({
    super.key,
    required this.text,
    required this.icon,
  });

  final String text;
  final Icon icon;

  @override
  State<SelectDateTimeContainer> createState() => _SelectDateTimeContainerState();
}

class _SelectDateTimeContainerState extends State<SelectDateTimeContainer> {
  String? selectedDate;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        height: 44,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Row(
          children: [
            Text(
              selectedDate ?? widget.text, // Display date or placeholder text
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 13,
                fontWeight: FontWeight.w400,
              ),
            ),
            const Spacer(),
            widget.icon,
          ],
        ),
      ),
    );
  }
}

class PhoneOrderSalesCounterWidget extends StatefulWidget {
  const PhoneOrderSalesCounterWidget({super.key});

  @override
  State<PhoneOrderSalesCounterWidget> createState() => _PhoneOrderSalesCounterWidgetState();
}

class _PhoneOrderSalesCounterWidgetState extends State<PhoneOrderSalesCounterWidget> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  late int _lastSyncQuantity;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
    _lastSyncQuantity = -1;
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    if (!_focusNode.hasFocus) {
      _updateQuantity();
    }
  }

  void _updateQuantity() {
    final provider = Provider.of<SalesManProvider>(context, listen: false);
    final enteredText = _controller.text.trim();
    if (enteredText.isEmpty) {
      provider.setPhoneOrderSaleCount(0);
      _controller.text = '0';
      return;
    }
    final value = int.tryParse(enteredText);

    if (value == null || value < 0 || enteredText.length > 5) {
      _controller.text = provider.phoneOrderDsrSaleCount.toString();
    } else {
      provider.setPhoneOrderSaleCount(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesManProvider>(
      builder: (context, salesmanPro, child) {
        if (_lastSyncQuantity != salesmanPro.phoneOrderDsrSaleCount) {
          _controller.text = salesmanPro.phoneOrderDsrSaleCount.toString();
          _lastSyncQuantity = salesmanPro.phoneOrderDsrSaleCount;
          if (_focusNode.hasFocus) {
            _controller.selection = TextSelection.fromPosition(
              TextPosition(offset: _controller.text.length),
            );
          }
        }

        return SizedBox(
          width: 115,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {
                  _focusNode.unfocus();
                  salesmanPro.decrementPhoneOrderSale();
                },
                child: const CircleAvatar(
                  radius: 15,
                  backgroundColor: blueF3FF,
                  child: Icon(
                    CupertinoIcons.minus,
                    color: blue3F9D,
                    size: 18,
                  ),
                ),
              ),
              SizedBox(
                width: 45,
                child: TextFormField(
                  controller: _controller,
                  focusNode: _focusNode,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: font18,
                    fontWeight: wt500,
                    color: black0000,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(5),
                  ],
                  onChanged: (val) {
                    final v = int.tryParse(val.trim());
                    if (v != null && v >= 0) {
                      _lastSyncQuantity = v;
                      salesmanPro.setPhoneOrderSaleCount(v);
                    }
                  },
                  onFieldSubmitted: (_) => _updateQuantity(),
                  onEditingComplete: () => _updateQuantity(),
                ),
              ),
              InkWell(
                onTap: () {
                  _focusNode.unfocus();
                  salesmanPro.incrementPhoneOrderSale();
                },
                child: const CircleAvatar(
                  radius: 15,
                  backgroundColor: blueF3FF,
                  child: Icon(
                    CupertinoIcons.plus,
                    color: blue3F9D,
                    size: 18,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

