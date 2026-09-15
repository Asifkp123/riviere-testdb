import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/stocktransfer_approved_storeweb.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/stocktransfer_pending_storeweb.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_storeweb.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/store_manager_web_controller.dart';
import 'RejectedStoreTransfersStoreWeb.dart';

class StockTransferTabStoreweb extends StatelessWidget {
  const StockTransferTabStoreweb({super.key});

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenProviderForStoreManager>(context);

    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Consumer<StoreManagerWebProvider>(
          builder: (context, controller, _) => Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: whiteFFFF,
                border: Border.all(color: whiteEBEB),
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(12))),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: CustomTabBarForSmWeb(
                        onCategorySelected: (category) =>
                            _handleCategorySelection(category, context),
                      ),
                    ),
                    sizedBoxWT20,
                    TransferButton(
                        height: size.height,
                        width: size.width,
                        onTap: () => provider.showTransferStatusScreen()),
                  ],
                ),
                sizedBoxHT15,
                Row(
                  children: [
                    SizedBox(
                      width: 300,
                      child: Container(
                        height: 45,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: whiteE6E6),
                        ),
                        child: TextField(
                          controller: controller.stockTransferSearchController,
                          style: const TextStyle(fontSize: 14),
                          decoration: InputDecoration(
                            hintText: "Search by Route or Executive...",
                            hintStyle: const TextStyle(
                              color: grey5454,
                              fontSize: 13,
                            ),
                            prefixIcon: const Icon(
                              Icons.search,
                              color: grey5454,
                              size: 20,
                            ),
                            suffixIcon: controller.stockTransferSearchController.text.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.clear, color: grey5454, size: 18),
                                    onPressed: () {
                                      controller.clearStockTransferSearch();
                                    },
                                  )
                                : null,
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                          ),
                          onSubmitted: (query) {
                            controller.searchStockTransfer(query);
                          },
                          onChanged: (query) {
                            if (query.isEmpty &&
                                controller.stockTransferSearchQuery.isNotEmpty) {
                              controller.clearStockTransferSearch();
                            }
                          },
                        ),
                      ),
                    ),
                    sizedBoxWT10,
                    InkWell(
                      onTap: () {
                        controller.searchStockTransfer(
                          controller.stockTransferSearchController.text,
                        );
                      },
                      child: Container(
                        height: 45,
                        padding: const EdgeInsets.symmetric(horizontal: 22),
                        decoration: BoxDecoration(
                          color: blue2C3F,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.search, color: whiteFFFF, size: 18),
                            sizedBoxWT8,
                            Text(
                              "Search",
                              style: TextStyle(
                                color: whiteFFFF,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (controller.stockTransferSearchQuery.isNotEmpty) ...[
                      sizedBoxWT10,
                      InkWell(
                        onTap: () {
                          controller.clearStockTransferSearch();
                        },
                        child: Container(
                          height: 45,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: greyF3F3,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: whiteE6E6),
                          ),
                          child: const Center(
                            child: Text(
                              "Clear",
                              style: TextStyle(
                                color: grey5454,
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                sizedBoxHT15,
                Expanded(
                  child: SingleChildScrollView(
                    child: Center(
                      child: _buildCategoryContent(
                          context, controller.selectedTab),
                    ),
                  ),
                ),
                sizedBoxHT20,
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _handleCategorySelection(String category, BuildContext context) async {
    final storeManagerProvider =
    Provider.of<StoreManagerWebProvider>(context, listen: false);

    if (category == "Approved") {
      if (!storeManagerProvider.isLoadingForApproved) {
        await storeManagerProvider.getApprovedTransfer();
      }
    } else if (category == "Pending") {
      if (!storeManagerProvider.isLoadingForPending) {
        await storeManagerProvider.getPendingTransfer();
      }
    }else if (category == "Rejected") {
      if (!storeManagerProvider.isLoadingForRejected) {
        await storeManagerProvider.getRejectedTransfer();
      }
    }
  }


  void _navigateToTransferStore(BuildContext context) {
    callNext(const StockTransferPageStoreManagerWeb(), context);
  }

  Widget _buildCategoryContent(BuildContext context, String category) {
    final provider = Provider.of<StoreManagerWebProvider>(context);
    if (category == "Pending") {
      if (provider.isLoadingForPending) {
        return const SizedBox(height:100,child: const Center(child: CircularProgressIndicator()));
      }
      return const StockTransferPendingStoreWeb();
    } else if (category == "Approved") {
      if (provider.isLoadingForApproved) {
        return SizedBox(height:100,child: const Center(child: CircularProgressIndicator()));
      }
      return const StocktransferApprovedStoreweb();
    } else if (category == "Rejected") {
      if (provider.isLoadingForRejected) {
        return SizedBox(height:100,child: const Center(child: CircularProgressIndicator()));
      }
      return const Rejectedstoretransfersstoreweb();
    } else {
      return const SizedBox.shrink();
    }
  }
}

// Extracted reusable button widget
class TransferButton extends StatelessWidget {
  final double height;
  final double width;
  final VoidCallback onTap;

  const TransferButton({
    super.key,
    required this.height,
    required this.width,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height / 15,
        width: width *0.4,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: blue2C3F,
        ),
        child: const Center(
          child: Text_Widget(
            text: "Transfer",
            fontSize: 14,
            fontweight: FontWeight.w600,
            color: whiteFFFF,
          ),
        ),
      ),
    );
  }
}

class CustomTabBarForSmWeb extends StatelessWidget {
  final Function(String) onCategorySelected;

  const CustomTabBarForSmWeb({super.key, required this.onCategorySelected});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Consumer<StoreManagerWebProvider>(
      builder: (context, provider, child) {
        String selectedCategory = provider.selectedTab;
        return Container(
          width: width / 2,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            border: Border.all(color: whiteE6E6),
            borderRadius: BorderRadius.circular(10.91),
            color: Colors.white,
          ),
          child: Row(
            children: [
              Expanded(
                child: _buildTab(
                  title: "Pending",
                  isSelected: selectedCategory == "Pending",
                  onTap: () {
                    onCategorySelected("Pending");
                    provider.setTab("Pending");
                    provider.setTabIndex(0);
                  },
                ),
              ),
              sizedBoxWT5,
              Expanded(
                child: _buildTab(
                  title: "Approved",
                  isSelected: selectedCategory == "Approved",
                  onTap: () {
                    onCategorySelected("Approved");
                    provider.setTab("Approved");
                    provider.setTabIndex(1);
                  },
                ),
              ),sizedBoxWT5,
              Expanded(
                child: _buildTab(
                  title: "Rejected",
                  isSelected: selectedCategory == "Rejected",
                  onTap: () {
                    onCategorySelected("Rejected");
                    provider.setTab("Rejected");
                    provider.setTabIndex(2);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTab({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected ? blue8ED0 : greyF3F3,
          borderRadius: BorderRadius.circular(5),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : grey5454,
            ),
          ),
        ),
      ),
    );
  }
}
