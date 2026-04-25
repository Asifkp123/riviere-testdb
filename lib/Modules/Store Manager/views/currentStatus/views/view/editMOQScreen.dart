import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Store%20Manager/views/currentStatus/views/view/widgets/editMcqFormfield_widget.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../store manager (Web)/Controllers/store_manager_web_controller.dart';

class EditMoqScreen_storeManager extends StatelessWidget {
  const EditMoqScreen_storeManager({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForStoreManager>(context);
    final moqProvider = Provider.of<StoreManagerWebProvider>(context);

    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Edit MOQ',
        onBackPressed: () {
          moqProvider.clearMoqData();
          provider.backToMinimumOrderScreen();
        },
        height: height / 12.7,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: FutureBuilder<Map<String, List<Map<String, dynamic>>>>(
          future: moqProvider.fetchMinimumStockGroupedByCategory(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            }

            final groupedData = snapshot.data ?? {};
            if (groupedData.isEmpty) {
              return const Center(child: Text("No products found"));
            }

            return ListView(
              children: groupedData.entries.map((entry) {
                final categoryName = entry.key;
                final products = entry.value;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        categoryName,
                        style: TextStyle(
                          color: black1111,
                          fontWeight: FontWeight.w600,
                          fontSize: font14,
                        ),
                      ),
                    ),
                    ...products.map((product) {
                      final productId = product["id"];
                      final key = "${moqProvider.warehouseDocId}|$productId";

                      final controller = moqProvider.moqControllers[key] ??
                          TextEditingController(text: product["MINIMUM_STOCK"]?.toString() ?? "0");

                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        width: width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: whiteFFFF,
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: height / 19,
                              width: 50,
                              margin: const EdgeInsets.only(right: 10),
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: const [
                                  BoxShadow(
                                    color: grey0D0D,
                                    blurRadius: 1,
                                    spreadRadius: 1,
                                  ),
                                ],
                                color: whiteFFFF,
                              ),
                              child: product["PRODUCT_IMAGE"] != null
                                  ? Image.network(
                                  "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${product["PRODUCT_IMAGE"]}")
                                  : const SizedBox(),
                            ),
                            Text_Widget(
                              text: product["NAME"] ?? "Unnamed",
                              fontSize: font14,
                            ),
                            const Spacer(),
                            EditMcqFormfield_WidgetNew(
                              controller: controller,
                              initialValue: product["MINIMUM_STOCK"]?.toString() ?? "0",
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                );
              }).toList(),
            );
          },
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SecondaryButton_Widget(
              text: 'Cancel',
              onPressed: () {
                moqProvider.clearMoqData();
                provider.backToMinimumOrderScreen();
              },
            ),
            PrimaryButton_Widget(
              text: 'Save',
              onPressed: () async {
                await moqProvider.updateChangedMOQsToFirestore();
                moqProvider.clearMoqData();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("MOQ updated successfully")),
                );
                provider.backToMinimumOrderScreen();
              },
            ),
          ],
        ),
      ),
    );
  }
}
