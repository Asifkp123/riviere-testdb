import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

class HeadCashierRegionMultiSelect extends StatelessWidget {
  final bool enabled;
  const HeadCashierRegionMultiSelect({super.key, this.enabled = true});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        final selectedRegions = provider.selectedHeadCashierRegions;
        return InkWell(
          onTap: enabled
              ? () async {
                  await showDialog(
                    context: context,
                    builder: (dialogCtx) {
                      return StatefulBuilder(
                        builder: (ctx, setStateDialog) {
                          return AlertDialog(
                            backgroundColor: Colors.white,
                            surfaceTintColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Select Regions",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.close),
                                  onPressed: () => Navigator.pop(dialogCtx),
                                ),
                              ],
                            ),
                            content: SizedBox(
                              width: 400,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      TextButton(
                                        onPressed: () {
                                          setStateDialog(() {
                                            provider.selectAllHeadCashierRegions();
                                          });
                                        },
                                        child: const Text("Select All"),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          setStateDialog(() {
                                            provider.clearHeadCashierRegions();
                                          });
                                        },
                                        child: const Text("Clear All"),
                                      ),
                                    ],
                                  ),
                                  const Divider(height: 1),
                                  Flexible(
                                    child: SingleChildScrollView(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: provider.regionModelList
                                            .map((region) {
                                          final isChecked = provider
                                              .selectedHeadCashierRegions
                                              .contains(region.regionName);
                                          return CheckboxListTile(
                                            activeColor:
                                                const Color(0xFF2C3F9D),
                                            controlAffinity:
                                                ListTileControlAffinity.leading,
                                            title: Text(
                                              region.regionName,
                                              style: const TextStyle(
                                                fontSize: 15,
                                                color: Colors.black,
                                              ),
                                            ),
                                            value: isChecked,
                                            onChanged: (bool? val) {
                                              setStateDialog(() {
                                                provider.toggleHeadCashierRegion(
                                                    region.regionName);
                                              });
                                            },
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            actions: [
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF2C3F9D),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: () => Navigator.pop(dialogCtx),
                                child: const Text(
                                  "Done",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  );
                }
              : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    selectedRegions.isNotEmpty
                        ? selectedRegions.join(", ")
                        : "Select Region",
                    style: TextStyle(
                      fontSize: 16,
                      color: selectedRegions.isNotEmpty
                          ? Colors.black
                          : Colors.grey[600],
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down_outlined,
                  color: Colors.black,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
