import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/store_manager_web_controller.dart';

class MinimunOrderStoreweb extends StatelessWidget {
  MinimunOrderStoreweb({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForStoreManager>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                  color: whiteFFFF, border: Border.all(color: greyEBEB)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: provider.backToPreviousScreen,
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: whiteFFFF,
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x14000000),
                              offset: Offset.zero,
                              blurRadius: 16,
                              spreadRadius: 0,
                            ),
                          ],
                          border: Border.all(color: greyEBEB)),
                      child: const Center(
                        child: Icon(Icons.chevron_left),
                      ),
                    ),
                  ),
                  SizedBox(width: width / 50),
                  const Text_Widget(
                    text: "Minimum Order Quantity",
                    fontSize: 18,
                    fontweight: FontWeight.w500,
                    color: black1111,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(
                    horizontal: width / 80, vertical: width / 80),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  border: Border.all(color: greyEBEB),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        InkWell(
                          onTap: provider.showEditMOQScreen,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 30, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: blue2C3F,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.edit_outlined,
                                  color: whiteFFFF,
                                  size: 15,
                                ),
                                sizedBoxWT5,
                                Text_Widget(
                                  text: "Edit MOQ",
                                  fontSize: width / 100,
                                  fontweight: FontWeight.w500,
                                  color: whiteFFFF,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Expanded(
                      child: FutureBuilder<Map<String, List<Map<String, dynamic>>>>(
                        future: StoreManagerWebProvider().fetchMinimumStockGroupedByCategory(),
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
                          final entries = groupedData.entries.toList();
                          return ListView.builder(
                            itemCount: entries.length,
                            itemBuilder: (context, index) {
                              final entry = entries[index];
                              final categoryName = entry.key;
                              final products = entry.value;
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Text(
                                      categoryName,
                                      style:  TextStyle(
                                        color: black1111,
                                        fontWeight: FontWeight.w600, fontSize: font14,
                                      ),
                                    ),
                                  ),
                                  ...products.map((product) {
                                    return
                                      Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 10, horizontal: 10),
                                          margin: const EdgeInsets.symmetric(
                                              vertical: 5),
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
                                                margin: const EdgeInsets.only(
                                                    right: 10),
                                                padding: const EdgeInsets.all(6),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                  BorderRadius.circular(10),
                                                  boxShadow: const [
                                                    BoxShadow(
                                                      color: grey0D0D,
                                                      blurRadius: 1,
                                                      spreadRadius: 1,
                                                    ),
                                                  ],
                                                  color: whiteFFFF,
                                                ),
                                                 child: (product["PRODUCT_IMAGE"] != null &&
                                                         product["PRODUCT_IMAGE"].toString().isNotEmpty)
                                                     ? Image.network(
                                                         product["PRODUCT_IMAGE"].toString().startsWith('http') &&
                                                                 !product["PRODUCT_IMAGE"].toString().contains('cors-anywhere')
                                                             ? "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${product["PRODUCT_IMAGE"]}"
                                                             : "${product["PRODUCT_IMAGE"]}",
                                                         errorBuilder: (context, error, stackTrace) => Image.asset(
                                                           'assets/bottle_Img.png',
                                                           fit: BoxFit.contain,
                                                         ),
                                                       )
                                                     : Image.asset(
                                                         'assets/bottle_Img.png',
                                                         fit: BoxFit.contain,
                                                       ),
                                               ),
                                              Text_Widget(
                                                text: product["NAME"] ?? "Unnamed",
                                                fontSize: font14,
                                              ),
                                              const Spacer(),
                                              Text_Widget(
                                                text:"${product["MINIMUM_STOCK"] ?? "0"}",
                                                fontSize: font16,
                                                fontweight: wt600,
                                              )
                                            ],
                                          ));
                                  }).toList(),
                                ],
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


