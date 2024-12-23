import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/stocktransfer_approved_storeweb.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/stocktransfer_pending_storeweb.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_storeweb.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Manager/views/Inventory Transfer/inventoryTransfer_warehouse.dart';
import '../../../Store Manager/views/Inventory/inventory_out.dart';
import '../../Controllers/store_manager_web_controller.dart';
import '../Inventory Transfer/inventory_in_storemanger_web.dart';

class StockTransferTabStoreweb extends StatelessWidget {
  const StockTransferTabStoreweb({super.key});

  @override
  Widget build(BuildContext context) {
    // Extract dimensions once
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Consumer<StoreManagerWebController>(
          builder: (context, controller, _) => Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: whiteFFFF,
                border: Border.all(color: whiteEBEB),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12))
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: CustomTabBarForSmWeb(
                        onCategorySelected: _handleCategorySelection,
                      ),
                    ),
                    sizedBoxWT20,
                    TransferButton(
                      height: size.height,
                      width: size.width,
                      onTap: () => _navigateToTransferStore(context),
                    ),
                  ],
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Center(
                      child: _buildCategoryContent(context, controller.selectedTab),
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

  void _handleCategorySelection(String category) {
    // Handle category selection logic
  }

  void _navigateToTransferStore(BuildContext context) {
    callNext(const TransferStoreWeb(), context);
  }

  Widget _buildCategoryContent(BuildContext context, String category) {
    switch (category) {
      case "Pending":
        return const StockTransferPendingStoreWeb();
      case "Approved":
        return const StocktransferApprovedStoreweb();
      default:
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
        width: width / 2.5,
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
    return Consumer<StoreManagerWebController>(
      builder: (context, provider, child) {
        String selectedCategory = provider.selectedTab;
        return Container(
          width: width/2,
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