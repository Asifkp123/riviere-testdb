import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Service%20Technician/controllers/serviceTech_Provider.dart';

class SparePartsPage extends StatelessWidget {
  const SparePartsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Center(child: const Text('Spare Parts')),
          backgroundColor: blue2C3F,
          foregroundColor: whiteFFFF,
        ),
        body: Consumer<ServiceTechProvider>(
          builder: (context, serTech, _) {
            if (serTech.isLoadingSpares) {
              return const Center(child: CircularProgressIndicator());
            }

            return Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: TextField(
                    controller: serTech.sparePartsSearchController,
                    onChanged: (val) => serTech.searchSpareParts(val),
                    decoration: InputDecoration(
                      hintText: 'Search spare parts...',
                      hintStyle:
                          const TextStyle(fontSize: 13, color: black1111),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: black1111,
                        size: 20,
                      ),
                      suffixIcon: serTech.sparePartsSearchQuery.isNotEmpty
                          ? GestureDetector(
                              onTap: () => serTech.clearSparePartsSearch(),
                              child: const Icon(
                                Icons.close,
                                color: black1111,
                                size: 18,
                              ),
                            )
                          : null,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 16),
                      filled: true,
                      fillColor: whiteF4F4,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide:
                            const BorderSide(color: black0000, width: 1),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide:
                            const BorderSide(color: black0000, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide:
                            const BorderSide(color: black0000, width: 1.5),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide:
                            const BorderSide(color: black0000, width: 1),
                      ),
                    ),
                  ),
                ),

                if (serTech.selectedSpareParts.isNotEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    color: blue2C3F.withOpacity(0.08),
                    child: Text(
                      '${serTech.selectedSpareParts.length} part(s) selected',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: blue2C3F,
                      ),
                    ),
                  ),

                if (serTech.filteredSparePartsList.isEmpty)
                  Expanded(
                    child: Center(
                      child: Text(
                        serTech.sparePartsSearchQuery.isEmpty
                            ? 'No spare parts found.'
                            : 'No results for "${serTech.sparePartsSearchQuery}"',
                        style: const TextStyle(fontSize: 13, color: grey9B9B),
                      ),
                    ),
                  )
                else
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: serTech.filteredSparePartsList.length,
                      separatorBuilder: (_, __) => Divider(
                        height: 1,
                        color: Colors.grey.shade300,
                        indent: 16,
                        endIndent: 16,
                      ),
                      itemBuilder: (context, index) {
                        final product = serTech.filteredSparePartsList[index];
                        final qty =
                            serTech.selectedSparePartsQty[product.productId] ??
                                0;
                        final isOutOfStock = product.stock <= 0;

                        return Opacity(
                          opacity: isOutOfStock ? 0.45 : 1.0,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 16),
                            color: qty > 0
                                ? blue2C3F.withOpacity(0.06)
                                : Colors.transparent,
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        product.productName,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: isOutOfStock
                                              ? grey9B9B
                                              : const Color(0xFF2C2C2C),
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        "${product.price.toStringAsFixed(2)} AED",
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: isOutOfStock
                                              ? grey9B9B
                                              : blue2C3F,
                                        ),
                                      ),
                                      if (product.productDescription.isNotEmpty)
                                        Text(
                                          product.productDescription,
                                          style: const TextStyle(
                                              fontSize: 12, color: grey9B9B),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                    ],
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    GestureDetector(
                                      onTap: qty == 0
                                          ? null
                                          : () => serTech
                                              .decrementSparePart(product),
                                      child: Container(
                                        width: 30,
                                        height: 30,
                                        decoration: BoxDecoration(
                                          color: qty > 0
                                              ? blueCEF3
                                              : Colors.grey.shade300,
                                          borderRadius:
                                              BorderRadius.circular(6),
                                        ),
                                        child: Icon(
                                          Icons.remove,
                                          size: 15,
                                          color: qty > 0 ? whiteFFFF : grey9B9B,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 36,
                                      child: Text(
                                        '$qty',
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF2C2C2C),
                                        ),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: isOutOfStock
                                          ? null
                                          : () => serTech.incrementSparePart(
                                              context, product),
                                      child: Container(
                                        width: 30,
                                        height: 30,
                                        decoration: BoxDecoration(
                                          color: isOutOfStock
                                              ? Colors.grey.shade300
                                              : blueCEF3,
                                          borderRadius:
                                              BorderRadius.circular(6),
                                        ),
                                        child: Icon(
                                          Icons.add,
                                          size: 15,
                                          color: isOutOfStock
                                              ? grey9B9B
                                              : whiteFFFF,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                // ── Done button ──
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // // ✅ Current selected qty snapshot edukuka — ith new baseline aakum
                        // serTech.updateSavedSparePartsSnapshot();
                        serTech.clearSparePartsSearch();
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: blue2C3F,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Done',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
