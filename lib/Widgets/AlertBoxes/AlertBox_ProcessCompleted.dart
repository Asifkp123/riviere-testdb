import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottomNavigation_Widget.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Modules/Store Manager/views/navBar_storeManager/navBar_StoreManager.dart';
import '../../Modules/Store Operator/Provider/StoreOperator_provider.dart';
import '../../Modules/store manager (Web)/views/Inventory Transfer/inventory_transfer_home_for_smweb.dart';
import '../../Modules/store manager (Web)/views/Inventory Transfer/inventory_warehouse_storemanager_web.dart';
import '../../Modules/store manager (Web)/views/Stock Transfer/stock_transfer_tab_storeweb.dart';
import '../textWidget/texts_Widget.dart';

class AlertBox_ProcessCompleted extends StatelessWidget {
  bool fromStoreManagerInventory;
  bool fromStoreManagerStockTransfer;
  bool stockTransfer3ForStoreOperator;
  bool stockTransferScreenForDriver;
  bool stockTransferScreenForSalesExecutive;
  bool stockTransferScreenForStoreManagerWeb;
  bool stockInventoryTransferScreenForStoreManagerWeb;
  String addedById;
  String addedByName;
  String addedByPhone;
  String userRoute;
  String userRegionId;
  String userRegion;
  String userDesignation;
  String userRouteId;
  AlertBox_ProcessCompleted({
    super.key,
    required this.fromStoreManagerInventory,
    required this.fromStoreManagerStockTransfer,
    required this.stockTransfer3ForStoreOperator,
    required this.stockTransferScreenForDriver,
    required this.stockTransferScreenForSalesExecutive,
    required this.stockTransferScreenForStoreManagerWeb,
    required this.stockInventoryTransferScreenForStoreManagerWeb,
    required this.addedById,required this.addedByName,required this.addedByPhone,
    required this.userRoute,required this.userRegionId,required this.userRegion,
    required this.userDesignation,required this.userRouteId,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return
        Consumer<DbProviderForStoreOperator>(
        builder: (context1,value,child) {
          return AlertDialog(
          backgroundColor: whiteFFFF,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: 'Process Completed',
                    fontSize: font16,
                    fontweight: wt500,
                  ),
                  Text_Widget(
                    text:
                        'Process successfully completed. Confirm to update inventory records.',
                    fontSize: font12,
                    fontweight: wt400,
                  ),
                ],
              ),
              sizedBoxHT25,
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Cancel Button
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      height: height / 23,
                      width: width / 5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: greyF4F4,
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: "Cancel",
                          fontSize: font14,
                          fontweight: wt600,
                          color: black1111,
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT10,
                  InkWell(
                    onTap: () async{
                      SharedPreferences prefs = await SharedPreferences.getInstance();
                      String? driverRouteId = prefs.getString('driverrouteId') ?? '';
                      String? staffRegion = prefs.getString('operatorRegion');
                      String? operatorRegionId = prefs.getString('operatorRegionId');
print("region name............."+staffRegion!);
                      finish(context);
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (BuildContext context) {
                          Future.delayed(Duration(seconds: 1), () {
                            if (fromStoreManagerInventory == true ||
                                fromStoreManagerStockTransfer == true) {
                              callNext(NavBarStoreManager(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,), context);
                            } else if (stockTransferScreenForDriver == true) {
                              callNext(NavBarScreen_Driver(userName: addedByName,userId: addedById,userPhone: addedByPhone, userRouteNumber: '', userRegionId: '', userRegion: '', userDesignation: '', userRouteId: driverRouteId,), context);
                            } else if (stockTransfer3ForStoreOperator == true) {
                              final storePro = Provider.of<StoreOperator_provider>(context, listen: false);
                              storePro.setSelectedIndex(1);
                              callNext(NavBar_storeOparator(addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,regionId:operatorRegionId??'',regionName: staffRegion,), context);
                            }else if (stockTransferScreenForSalesExecutive == true) {
                              callNext(BottomNavigation(userId: '', userName: '', userPhone: '', region: '', regionId: '',), context);
                            }else if (stockTransferScreenForStoreManagerWeb == true) {
                              callNext(StockTransferTabStoreweb(), context);
                            }else if (stockInventoryTransferScreenForStoreManagerWeb == true) {
                              callNext(const InventoryTransferHomeForSMWeb(), context);
                            }
                            else {
                              back(context);
                            }
                          });
 
                          return AlertDialog(
                            backgroundColor: Colors.green,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            content: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.check_circle,
                                  color: Colors.white,
                                  size: 38,
                                ),
                                sizedBoxHT8,
                                Text_Widget(
                                  text: 'Process Completed',
                                  fontSize: font16,
                                  fontweight: wt600,
                                  color: whiteFFFF,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                    child: InkWell(
                      onTap: () async {
                        // Show loading indicator
                        SharedPreferences prefs = await SharedPreferences.getInstance();
                        String? staffRegion = prefs.getString('operatorRegion');
                        String? operatorRegionId = prefs.getString('operatorRegionId');
 
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (BuildContext context) {
                            return Center(
                              child: Image.asset(
                                'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                scale: 5,
                              ),
                            );
                          },
                        );
 
                        // Wait for stock transfer to complete
                        await value.addStockTranferStoreOperator();
 
                        Navigator.of(context).pop();
                        final storePro = Provider.of<StoreOperator_provider>(context, listen: false);
                        storePro.setSelectedIndex(1);
                        storePro.updateTabIndex(0);
                        callNextReplacement(
                            NavBar_storeOparator(
                              addedByPhone: addedByPhone,
                              addedById: addedById,
                              addedByName: addedByName,
                              regionId: operatorRegionId??'',
                              regionName: staffRegion,
                            ),
                            context
                        );
                      },
                      child: Container(
                        height: height / 23,
                        width: width / 5,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: blue3F9D,
                        ),
                        child: Center(
                          child: Text_Widget(
                            text: "Confirm",
                            fontSize: font14,
                            fontweight: wt600,
                            color: whiteFFFF,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
              );
        }
      );
  }
}

class AlertBox_SuccessfullyAssigned extends StatelessWidget {
  AlertBox_SuccessfullyAssigned({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteFFFF,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                        image: AssetImage('assets/images/Right gif.gif'))),
              ),
              sizedBoxHT10,
              Text_Widget(
                text: 'Successfully Assigned',
                fontSize: font16,
                fontweight: wt500,
              ),
            ],
          ),
        ],
      ),
    );
  }
}


// For StoreMnager Inventory ...........
class AlertBox_ProcessCompletedStoreMnager extends StatelessWidget {
  final bool fromStoreManagerInventory;
  final bool fromStoreManagerStockTransfer;
  final bool stockTransfer3ForStoreOperator;
  final bool stockTransferScreenForDriver;
  final bool stockTransferScreenForSalesExecutive;
  final bool stockTransferScreenForStoreManagerWeb;
  final bool stockInventoryTransferScreenForStoreManagerWeb;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  AlertBox_ProcessCompletedStoreMnager({
    super.key,
    required this.fromStoreManagerInventory,
    required this.fromStoreManagerStockTransfer,
    required this.stockTransfer3ForStoreOperator,
    required this.stockTransferScreenForDriver,
    required this.stockTransferScreenForSalesExecutive,
    required this.stockTransferScreenForStoreManagerWeb,
    required this.stockInventoryTransferScreenForStoreManagerWeb,
    required this.onConfirm,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<DbProviderForStoreOperator>(
      builder: (context1, value, child) {
        return AlertDialog(
          backgroundColor: whiteFFFF,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Align(
                   alignment: Alignment.topLeft,
                    child: Text_Widget(
                    text: 'Process Completed',
                    fontSize: font16,
                    fontweight: wt500,
                  ),
                  ),
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text_Widget(
                      text: 'Process successfully completed. Confirm to update inventory records.',
                      fontSize: font12,
                      fontweight: wt400,
                    ),
                  ),
                ],
              ),
              sizedBoxHT25,
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Cancel Button
                  InkWell(
                    onTap: onCancel, // 🔥 Call the passed cancel function
                    child: Container(
                      height: height / 23,
                      width: width / 5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: greyF4F4,
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: "Cancel",
                          fontSize: font14,
                          fontweight: wt600,
                          color: black1111,
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT10,
                  // Confirm Button
                  InkWell(
                    onTap: onConfirm, // 🔥 Call the passed confirm function
                    child: Container(
                      height: height / 23,
                      width: width / 5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: blue3F9D,
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: "Confirm",
                          fontSize: font14,
                          fontweight: wt600,
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }
}

