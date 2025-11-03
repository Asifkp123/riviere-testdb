import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/StoreOperator_provider.dart';
import 'package:riviere/Modules/Store%20Operator/views/transferLog/stockRejectedListScreen.dart';
import 'package:riviere/Modules/Store%20Operator/views/transferLog/stockTransferApproved.dart';
import 'package:riviere/Modules/Store%20Operator/views/transferLog/stockTransferPending.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../Driver/views/stockTransferScreen/RejectedStockTransfersScreen.dart';

class StockTransferScreen_StoreOprator extends StatelessWidget {
  const StockTransferScreen_StoreOprator({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return ChangeNotifierProvider(
      create: (_) => StoreOperator_provider(),
      child: DefaultTabController(
        length: 3,
        child: Consumer<DbProviderForStoreOperator>(
          builder: (context1,value,child) {
            int pendingCount = value.loadedOnlyPendingList.length +
                value.unloadedOnlyPendingList.length +
                value.loadedAndUnloadedPendingList.length;

            int approveCount = value.loadedOnlyApprovedList.length +
                value.unloadedOnlyApprovedList.length +
                value.loadedAndUnloadedApprovedList.length;

            int rejectedCount = value.loadedOnlyRejectedList.length +
                value.unloadedOnlyRejectedList.length +
                value.loadedAndUnloadedRejectedList.length;

            return Scaffold(
              backgroundColor: whiteF7F7,
              appBar: PreferredSize(
                preferredSize: const Size.fromHeight(50),
                child: Container(
                  color: whiteF7F7,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Consumer<DbProviderForStoreOperator>(
                      builder: (context22,value22,child) {
                        return Consumer<StoreOperator_provider>(
                          builder: (context, tabProvider, child) {
                            return
                              value22.isLoadingApproved?
                                  Center(child: CircularProgressIndicator()):
                              TabBar(
                              onTap: (index) {
                                tabProvider.updateTabIndex(index);
                                if (index == 1) {
                                  value.getApprovedData();
                                  // value.resetAllStockValues();
                                }else if(index==2){
                                  value.getRejectedData();
                                }
                              },
                              indicatorColor: blue8ED0,
                              labelColor: black1111,
                              unselectedLabelColor: black1111,
                              labelStyle: TextStyle(fontSize: font22, fontWeight: wt500),
                              unselectedLabelStyle: TextStyle(fontSize: font14, fontWeight: wt400),
                              dividerColor: Colors.transparent,
                              isScrollable: true,
                              tabAlignment: TabAlignment.start,
                              tabs: [
                                Tab(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Text('Pending'),
                                      const SizedBox(width: 8),
                                      tabProvider.selectedTabIndex == 0
                                          ? Container(
                                              height: 32,
                                              width: 32,
                                              decoration: const BoxDecoration(
                                                color: Colors.white,
                                                shape: BoxShape.circle,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  pendingCount.toString(),
                                                  style: TextStyle(
                                                    color: black1111,
                                                    fontSize: 18,
                                                    fontWeight: wt600,
                                                  ),
                                                ),
                                              ),
                                            )
                                          : Text(
                                        pendingCount.toString(),
                                              style: TextStyle(
                                                  color: black1111,
                                                  fontSize: 14,
                                                  fontWeight: wt500),
                                            ),
                                    ],
                                  ),
                                ),
                                Tab(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Text('Approved'),
                                      const SizedBox(width: 8),
                                      tabProvider.selectedTabIndex == 1
                                          ? Container(
                                              height: 32,
                                              width: 32,
                                              decoration: const BoxDecoration(
                                                color: Colors.white,
                                                shape: BoxShape.circle,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  approveCount.toString(),
                                                  style: TextStyle(
                                                    color: black1111,
                                                    fontSize: 18,
                                                    fontWeight: wt600,
                                                  ),
                                                ),
                                              ),
                                            )
                                          : Text(
                                        approveCount.toString(),
                                              style: TextStyle(
                                                  color: black1111,
                                                  fontSize: 14,
                                                  fontWeight: wt500),
                                            ),
                                    ],
                                  ),
                                ),
                                Tab(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Text('Rejected'),
                                      const SizedBox(width: 8),
                                      tabProvider.selectedTabIndex == 1
                                          ? Container(
                                        height: 32,
                                        width: 32,
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: Text(
                                            rejectedCount.toString(),
                                            style: TextStyle(
                                              color: black1111,
                                              fontSize: 18,
                                              fontWeight: wt600,
                                            ),
                                          ),
                                        ),
                                      )
                                          : Text(
                                        rejectedCount.toString(),
                                        style: TextStyle(
                                            color: black1111,
                                            fontSize: 14,
                                            fontWeight: wt500),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            );
                          },
                        );
                      }
                    ),
                  ),
                ),
              ),
              body: const TabBarView(
                children: [
                  StockTransferPending_storeOperator(),
                  StockTransferApproved_storeOperator(),
                  Stockrejectedlistscreen(),
                ],
              ),
            );
          }
        ),
      ),
    );
  }
}
