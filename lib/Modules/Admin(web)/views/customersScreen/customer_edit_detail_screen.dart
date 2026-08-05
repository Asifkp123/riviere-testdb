import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/utils/extention.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/TextFormField_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/admin_controllers.dart';
import '../../models/adminModels.dart';

class CustomerEditDetailScreen extends StatelessWidget {
  final CustomerReportModel customer;

  const CustomerEditDetailScreen({
    super.key,
    required this.customer,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Consumer<AdminProvider>(
          builder: (ctx, provider, _) {
            final editData = provider.editData;
            if (editData.containsKey("CUSTOMER_CATEGORY")) {
              final cat = editData["CUSTOMER_CATEGORY"]?.toString() ?? "";
              if (cat.toUpperCase() == "CORPORATE" || cat == "Co CORPORATE") {
                editData["CUSTOMER_CATEGORY"] = "Corporate Customer";
              } else if (cat.toUpperCase() == "RESIDENCE") {
                editData["CUSTOMER_CATEGORY"] = "Residence Customer";
              } else if (cat.toUpperCase() == "WATCHMAN") {
                editData["CUSTOMER_CATEGORY"] = "Watchman";
              } else if (cat.toUpperCase() == "SHOP") {
                editData["CUSTOMER_CATEGORY"] = "Shop";
              }
            }

            final category = editData["CUSTOMER_CATEGORY"]?.toString() ?? "";
            final isCorporate = category == "Corporate Customer";
            final isShop = category == "Shop";
            final isWatchman = category == "Watchman";
            final isResidence = category == "Residence Customer";

            String nameLabel = "Customer Name";
            String phoneLabel = "Customer Phone";
            if (isCorporate) {
              nameLabel = "Company Name";
              phoneLabel = "Company Mobile Number";
            } else if (isShop) {
              nameLabel = "Shop Name";
              phoneLabel = "Shop Mobile Number";
            } else if (isWatchman) {
              nameLabel = "Watchman Name";
              phoneLabel = "Mobile Number";
            } else if (isResidence) {
              nameLabel = "Residence Customer Name";
              phoneLabel = "Customer Phone";
            }

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 🔹 TOP SECTION
                  Row(
                    children: [
                      const BackButton(),
                      Text_Widget(
                        text: customer.customerName,
                        fontSize: 18,
                        fontweight: wt500,
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// 🔹 READ-ONLY DETAILS
                  _customerInfoGrid(customer),

                  const SizedBox(height: 20),

                  /// 🔹 EDITABLE FIELDS
                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    children: [
                      // CUSTOMER CODE
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: "Customer Code",
                          fieldKey: "CUSTOMER_CODE",
                          provider: provider,
                          currentValue:
                              editData["CUSTOMER_CODE"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue:
                                  editData["CUSTOMER_CODE"]?.toString(),
                              onChanged: (val) =>
                                  editData["CUSTOMER_CODE"] = val,
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check,
                                      color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("CUSTOMER_CODE");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// CUSTOMER NAME
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: nameLabel,
                          fieldKey: "CUSTOMER_NAME",
                          provider: provider,
                          currentValue: provider.nameController.text,
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              controller: provider.nameController,
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check,
                                      color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("CUSTOMER_NAME");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// CUSTOMER PHONE
                      SizedBox(
                        width: 350,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: phoneLabel,
                                  fontSize: 12,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                if (provider.customerPhoneControllers.length <
                                    10)
                                  IconButton(
                                    icon: const Icon(Icons.add_circle_outline,
                                        color: Colors.blue, size: 20),
                                    onPressed: provider.addNewPhoneField,
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            _buildField(
                              label: "",
                              fieldKey: "CUSTOMER_PHONE",
                              provider: provider,
                              currentValue: provider.phoneController.text,
                              editWidget: SizedBox(
                                height: 45,
                                child: TextFormField(
                                  controller: provider.phoneController,
                                  keyboardType: TextInputType.phone,
                                  decoration: InputDecoration(
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 12),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    suffixIcon: IconButton(
                                      icon: const Icon(Icons.check,
                                          color: Colors.green, size: 18),
                                      onPressed: () {
                                        provider.stopEditing("CUSTOMER_PHONE");
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      ...List.generate(
                        provider.customerPhoneControllers.length,
                        (index) {
                          return SizedBox(
                            width: 350,
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextFormField_Widget(
                                    validator: (v) => null,
                                    controller: provider
                                        .customerPhoneControllers[index],
                                    title: "Alt Mobile ${index + 1}",
                                    keyboardType: TextInputType.phone,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                IconButton(
                                  icon: const Icon(Icons.clear,
                                      color: Colors.red),
                                  onPressed: () =>
                                      provider.removePhoneField(index),
                                ),
                              ],
                            ),
                          );
                        },
                      ),

                      /// WHATSAPP
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: "Whatsapp",
                          fieldKey: "WHATSAPP",
                          provider: provider,
                          currentValue: provider.whatsappController.text,
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              controller: provider.whatsappController,
                              keyboardType: TextInputType.phone,
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check,
                                      color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("WHATSAPP");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// EMAIL ID
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: "Email ID",
                          fieldKey: "EMAIL_ID",
                          provider: provider,
                          currentValue: editData["EMAIL_ID"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["EMAIL_ID"]?.toString(),
                              onChanged: (val) => editData["EMAIL_ID"] = val,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check,
                                      color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("EMAIL_ID");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 350,
                        child: Builder(
                          builder: (context) {
                            final selectedRoute = editData["ROUTE_NUMBER"]?.toString() ?? "";
                            final selectedRegion = editData["REGION"]?.toString() ?? "";
                            final locationOptions = provider.getLocationByRoute(context, selectedRoute, selectedRegion);
                            final currentValue = editData["LOCATION"]?.toString() ?? "";
                            return _buildField(
                              label: "Location",
                              fieldKey: "LOCATION",
                              provider: provider,
                              currentValue: currentValue,
                              editWidget: SizedBox(
                                height: 45,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Autocomplete<String>(
                                        initialValue: TextEditingValue(text: currentValue),
                                        optionsBuilder: (TextEditingValue textEditingValue) {
                                          if (textEditingValue.text.isEmpty) {
                                            return locationOptions;
                                          }
                                          return locationOptions.where((String option) {
                                            return option.toLowerCase().contains(textEditingValue.text.toLowerCase());
                                          });
                                        },
                                        onSelected: (String selection) {
                                          editData["LOCATION"] = selection;
                                          provider.refresh(context);
                                        },
                                        fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
                                          return TextFormField(
                                            controller: textEditingController,
                                            focusNode: focusNode,
                                            onChanged: (val) {
                                              editData["LOCATION"] = val;
                                            },
                                            decoration: InputDecoration(
                                              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                              border: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              suffixIcon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                      onPressed: () {
                                        provider.stopEditing("LOCATION");
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      /// BUILDING NAME
                      SizedBox(
                        width: 350,
                        child: Builder(
                          builder: (context) {
                            final selectedLocation = (editData["LOCATION"]?.toString() ?? "").trim();
                            final buildingNameOptions = provider.buildingDetailsList
                                .where((b) =>
                                    selectedLocation.isEmpty ||
                                    b.location.trim().toLowerCase() == selectedLocation.toLowerCase())
                                .map((b) => b.buildingName)
                                .where((name) => name.isNotEmpty)
                                .toSet()
                                .toList();

                            // Fallback if no building matches selected location
                            if (buildingNameOptions.isEmpty) {
                              buildingNameOptions.addAll(
                                provider.buildingDetailsList
                                    .map((b) => b.buildingName)
                                    .where((name) => name.isNotEmpty),
                              );
                            }

                            final currentValue = editData["BUILDING_NAME"]?.toString() ?? "";
                            if (currentValue.isNotEmpty && !buildingNameOptions.contains(currentValue)) {
                              buildingNameOptions.add(currentValue);
                            }

                            return _buildField(
                              label: "Building Name",
                              fieldKey: "BUILDING_NAME",
                              provider: provider,
                              currentValue: currentValue,
                              editWidget: SizedBox(
                                height: 45,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Autocomplete<String>(
                                        initialValue: TextEditingValue(text: currentValue),
                                        optionsBuilder: (TextEditingValue textEditingValue) {
                                          if (textEditingValue.text.isEmpty) {
                                            return buildingNameOptions;
                                          }
                                          return buildingNameOptions.where((String option) {
                                            return option.toLowerCase().contains(textEditingValue.text.toLowerCase());
                                          });
                                        },
                                        onSelected: (String selection) {
                                          editData["BUILDING_NAME"] = selection;
                                          // Auto-update location, section, building number, street based on selected building
                                          final selectedBuilding = provider.buildingDetailsList.firstWhere(
                                            (b) => b.buildingName == selection,
                                            orElse: () => BuildingsDetails("", "", "", "", "", 0.0, 0.0, "", "", "", ""),
                                          );
                                          if (selectedBuilding.section.isNotEmpty) {
                                            editData["SECTION"] = selectedBuilding.section;
                                          }
                                          if (selectedBuilding.location.isNotEmpty) {
                                            editData["LOCATION"] = selectedBuilding.location;
                                          }
                                          if (selectedBuilding.buildingNumber.isNotEmpty) {
                                            editData["BUILDING_NUMBER"] = selectedBuilding.buildingNumber;
                                          }
                                          if (selectedBuilding.buildingStreetName.isNotEmpty) {
                                            editData["STREET_NAME"] = selectedBuilding.buildingStreetName;
                                          }
                                          provider.refresh(context);
                                        },
                                        fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
                                          return TextFormField(
                                            controller: textEditingController,
                                            focusNode: focusNode,
                                            onChanged: (val) {
                                              editData["BUILDING_NAME"] = val;
                                            },
                                            decoration: InputDecoration(
                                              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                              border: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              suffixIcon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                      onPressed: () {
                                        provider.stopEditing("BUILDING_NAME");
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      /// BUILDING NUMBER
                      SizedBox(
                        width: 350,
                        child: Builder(
                          builder: (context) {
                            final selectedBuildingName = editData["BUILDING_NAME"]?.toString() ?? "";
                            final buildingNumberOptions = provider.buildingDetailsList
                                .where((b) => b.buildingName == selectedBuildingName)
                                .map((b) => b.buildingNumber)
                                .toSet()
                                .toList();
                            final currentValue = editData["BUILDING_NUMBER"]?.toString() ?? "";
                            return _buildField(
                              label: "Building No",
                              fieldKey: "BUILDING_NUMBER",
                              provider: provider,
                              currentValue: currentValue,
                              editWidget: SizedBox(
                                height: 45,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Autocomplete<String>(
                                        initialValue: TextEditingValue(text: currentValue),
                                        optionsBuilder: (TextEditingValue textEditingValue) {
                                          if (textEditingValue.text.isEmpty) {
                                            return buildingNumberOptions;
                                          }
                                          return buildingNumberOptions.where((String option) {
                                            return option.toLowerCase().contains(textEditingValue.text.toLowerCase());
                                          });
                                        },
                                        onSelected: (String selection) {
                                          editData["BUILDING_NUMBER"] = selection;
                                          provider.stopEditing("BUILDING_NUMBER");
                                        },
                                        fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
                                          return TextFormField(
                                            controller: textEditingController,
                                            focusNode: focusNode,
                                            onChanged: (val) {
                                              editData["BUILDING_NUMBER"] = val;
                                            },
                                            decoration: InputDecoration(
                                              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                              border: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              suffixIcon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                      onPressed: () {
                                        provider.stopEditing("BUILDING_NUMBER");
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      /// FLOOR
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: "Floor",
                          fieldKey: "FLOOR",
                          provider: provider,
                          currentValue: editData["FLOOR"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["FLOOR"]?.toString(),
                              onChanged: (val) => editData["FLOOR"] = val,
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8)),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check,
                                      color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("FLOOR");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// ROOM NUMBER
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: "Room No",
                          fieldKey: "ROOM_NUMBER",
                          provider: provider,
                          currentValue:
                              editData["ROOM_NUMBER"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["ROOM_NUMBER"]?.toString(),
                              onChanged: (val) => editData["ROOM_NUMBER"] = val,
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8)),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check,
                                      color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("ROOM_NUMBER");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// BUILDING LOCATION
                      SizedBox(
                        width: 350,
                        child: Builder(
                          builder: (context) {
                            final selectedBuildingName = editData["BUILDING_NAME"]?.toString() ?? "";
                            final buildingLocationOptions = <String>{};
                            for (var b in provider.buildingDetailsList) {
                              if (b.buildingName == selectedBuildingName) {
                                if (b.buildingLatitude != 0.0 && b.buildingLongitude != 0.0) {
                                  buildingLocationOptions.add("${b.buildingLatitude}, ${b.buildingLongitude}");
                                }
                              }
                            }
                            for (var c in provider.filterCustomersReportList) {
                              if (c.buildingName == selectedBuildingName && c.buildingLocation.isNotEmpty) {
                                buildingLocationOptions.add(c.buildingLocation);
                              }
                            }
                            final optionsList = buildingLocationOptions.toList();
                            final currentValue = editData["BUILDING_LOCATION"]?.toString() ?? "";

                            return _buildField(
                              label: "Building Location",
                              fieldKey: "BUILDING_LOCATION",
                              provider: provider,
                              currentValue: currentValue,
                              editWidget: SizedBox(
                                height: 45,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Autocomplete<String>(
                                        initialValue: TextEditingValue(text: currentValue),
                                        optionsBuilder: (TextEditingValue textEditingValue) {
                                          if (textEditingValue.text.isEmpty) {
                                            return optionsList;
                                          }
                                          return optionsList.where((String option) {
                                            return option.toLowerCase().contains(textEditingValue.text.toLowerCase());
                                          });
                                        },
                                        onSelected: (String selection) {
                                          editData["BUILDING_LOCATION"] = selection;
                                          provider.stopEditing("BUILDING_LOCATION");
                                        },
                                        fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
                                          return TextFormField(
                                            controller: textEditingController,
                                            focusNode: focusNode,
                                            onChanged: (val) {
                                              editData["BUILDING_LOCATION"] = val;
                                            },
                                            decoration: InputDecoration(
                                              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                              border: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              suffixIcon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                      onPressed: () {
                                        provider.stopEditing("BUILDING_LOCATION");
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      /// CATEGORY
                      SizedBox(
                        width: 350,
                        child: Builder(
                          builder: (context) {
                            final categoryOptions = [
                              "Residence Customer",
                              "Watchman",
                              "Corporate Customer",
                              "Shop",
                            ];
                            final currentVal =
                                editData["CUSTOMER_CATEGORY"]?.toString() ?? "";
                            if (currentVal.isNotEmpty &&
                                !categoryOptions.contains(currentVal)) {
                              categoryOptions.add(currentVal);
                            }
                            return _buildField(
                              label: "Category",
                              fieldKey: "CUSTOMER_CATEGORY",
                              provider: provider,
                              currentValue: currentVal,
                              editWidget: SizedBox(
                                height: 45,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: DropdownButtonFormField<String>(
                                        value: categoryOptions.contains(currentVal)
                                            ? currentVal
                                            : null,
                                        items: categoryOptions
                                            .map((e) => DropdownMenuItem(
                                                value: e, child: Text(e)))
                                            .toList(),
                                        onChanged: (val) {
                                          editData["CUSTOMER_CATEGORY"] = val;
                                          if (val != "Corporate Customer") {
                                            editData["CREDIT_CUSTOMER"] = "NO";
                                          }
                                          provider.refresh(context);
                                        },
                                        decoration: InputDecoration(
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  horizontal: 12),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.check,
                                          color: Colors.green, size: 18),
                                      onPressed: () {
                                        provider.stopEditing("CUSTOMER_CATEGORY");
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      /// CUSTOMER TYPE (Just after Category field)
                      SizedBox(
                        width: 350,
                        child: Builder(
                          builder: (context) {
                            final typeOptions = [
                              "None",
                              "Pet Bottle Customer",
                              "One Time Customer",
                            ];
                            final currentVal =
                                editData["CUSTOMER_TYPE"]?.toString() ?? "None";
                            return _buildField(
                              label: "Customer Type",
                              fieldKey: "CUSTOMER_TYPE",
                              provider: provider,
                              currentValue: currentVal,
                              editWidget: SizedBox(
                                height: 45,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: DropdownButtonFormField<String>(
                                        value: typeOptions.contains(currentVal)
                                            ? currentVal
                                            : "None",
                                        items: typeOptions
                                            .map((e) => DropdownMenuItem(
                                                value: e, child: Text(e)))
                                            .toList(),
                                        onChanged: (val) {
                                          editData["CUSTOMER_TYPE"] = val ?? "None";
                                          provider.refresh(context);
                                        },
                                        decoration: InputDecoration(
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  horizontal: 12),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.check,
                                          color: Colors.green, size: 18),
                                      onPressed: () {
                                        provider.stopEditing("CUSTOMER_TYPE");
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      /// AUTHORITY NAME (Corporate Customer & Shop)
                      if (isCorporate || isShop)
                        SizedBox(
                          width: 350,
                          child: _buildField(
                            label: "Authority Name",
                            fieldKey: "AUTHORITY_NAME",
                            provider: provider,
                            currentValue:
                                editData["AUTHORITY_NAME"]?.toString() ?? "",
                            editWidget: SizedBox(
                              height: 45,
                              child: TextFormField(
                                initialValue:
                                    editData["AUTHORITY_NAME"]?.toString(),
                                onChanged: (val) =>
                                    editData["AUTHORITY_NAME"] = val,
                                decoration: InputDecoration(
                                  contentPadding:
                                      const EdgeInsets.symmetric(horizontal: 12),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  suffixIcon: IconButton(
                                    icon: const Icon(Icons.check,
                                        color: Colors.green, size: 18),
                                    onPressed: () {
                                      provider.stopEditing("AUTHORITY_NAME");
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                      /// DESIGNATION (Corporate Customer & Shop)
                      if (isCorporate || isShop)
                        SizedBox(
                          width: 350,
                          child: _buildField(
                            label: "Designation",
                            fieldKey: "DESIGNATION",
                            provider: provider,
                            currentValue:
                                editData["DESIGNATION"]?.toString() ?? "",
                            editWidget: SizedBox(
                              height: 45,
                              child: TextFormField(
                                initialValue:
                                    editData["DESIGNATION"]?.toString(),
                                onChanged: (val) =>
                                    editData["DESIGNATION"] = val,
                                decoration: InputDecoration(
                                  contentPadding:
                                      const EdgeInsets.symmetric(horizontal: 12),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  suffixIcon: IconButton(
                                    icon: const Icon(Icons.check,
                                        color: Colors.green, size: 18),
                                    onPressed: () {
                                      provider.stopEditing("DESIGNATION");
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                      /// AUTHORITY MOBILE NUMBER (Corporate Customer & Shop)
                      if (isCorporate || isShop)
                        SizedBox(
                          width: 350,
                          child: _buildField(
                            label: "Authority Mobile Number",
                            fieldKey: "AUTHORITY_PHONE",
                            provider: provider,
                            currentValue:
                                editData["AUTHORITY_PHONE"]?.toString() ?? "",
                            editWidget: SizedBox(
                              height: 45,
                              child: TextFormField(
                                initialValue:
                                    editData["AUTHORITY_PHONE"]?.toString(),
                                keyboardType: TextInputType.phone,
                                onChanged: (val) =>
                                    editData["AUTHORITY_PHONE"] = val,
                                decoration: InputDecoration(
                                  contentPadding:
                                      const EdgeInsets.symmetric(horizontal: 12),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  suffixIcon: IconButton(
                                    icon: const Icon(Icons.check,
                                        color: Colors.green, size: 18),
                                    onPressed: () {
                                      provider.stopEditing("AUTHORITY_PHONE");
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                      /// TR NUMBER (Corporate Customer only)
                      if (isCorporate)
                        SizedBox(
                          width: 350,
                          child: _buildField(
                            label: "TR Number",
                            fieldKey: "TR_NUMBER",
                            isRequired:
                                editData["CREDIT_CUSTOMER"]?.toString() == "YES",
                            provider: provider,
                            currentValue:
                                editData["TR_NUMBER"]?.toString() ?? "",
                            editWidget: SizedBox(
                              height: 45,
                              child: TextFormField(
                                initialValue:
                                    editData["TR_NUMBER"]?.toString(),
                                onChanged: (val) =>
                                    editData["TR_NUMBER"] = val,
                                decoration: InputDecoration(
                                  contentPadding:
                                      const EdgeInsets.symmetric(horizontal: 12),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  suffixIcon: IconButton(
                                    icon: const Icon(Icons.check,
                                        color: Colors.green, size: 18),
                                    onPressed: () {
                                      provider.stopEditing("TR_NUMBER");
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                      /// CREDIT CUSTOMER (Only visible if Corporate Customer is selected)
                      if (isCorporate)
                        SizedBox(
                          width: 350,
                          child: Builder(
                            builder: (context) {
                              final currentVal = editData["CREDIT_CUSTOMER"]?.toString() ?? "NO";
                              return _buildField(
                                label: "Credit Customer",
                                fieldKey: "CREDIT_CUSTOMER",
                                provider: provider,
                                currentValue: currentVal,
                                editWidget: Row(
                                  children: [
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Radio<String>(
                                            value: "YES",
                                            groupValue: currentVal,
                                            activeColor: Colors.blue,
                                            onChanged: (value) {
                                              editData["CREDIT_CUSTOMER"] = value!;
                                              provider.refresh(context);
                                            },
                                          ),
                                          const Text("Yes"),
                                          const SizedBox(width: 10),
                                          Radio<String>(
                                            value: "NO",
                                            groupValue: currentVal,
                                            activeColor: Colors.blue,
                                            onChanged: (value) {
                                              editData["CREDIT_CUSTOMER"] = value!;
                                              provider.refresh(context);
                                            },
                                          ),
                                          const Text("No"),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.check,
                                          color: Colors.green, size: 18),
                                      onPressed: () {
                                        provider.stopEditing("CREDIT_CUSTOMER");
                                      },
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),

                      /// CREDIT FIELDS (Credit Limit, Payment Mode, Payment Term - Only visible if Corporate Customer & Credit Customer is YES)
                      if (isCorporate && (editData["CREDIT_CUSTOMER"]?.toString() == "YES")) ...[
                        SizedBox(
                          width: 350,
                          child: _buildField(
                            label: "Credit Limit",
                            fieldKey: "CREDIT_LIMIT",
                            provider: provider,
                            currentValue:
                                editData["CREDIT_LIMIT"]?.toString() ?? "",
                            editWidget: SizedBox(
                              height: 45,
                              child: TextFormField(
                                initialValue:
                                    editData["CREDIT_LIMIT"]?.toString(),
                                keyboardType: TextInputType.number,
                                onChanged: (val) =>
                                    editData["CREDIT_LIMIT"] = val,
                                decoration: InputDecoration(
                                  contentPadding:
                                      const EdgeInsets.symmetric(horizontal: 12),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  suffixIcon: IconButton(
                                    icon: const Icon(Icons.check,
                                        color: Colors.green, size: 18),
                                    onPressed: () {
                                      provider.stopEditing("CREDIT_LIMIT");
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 350,
                          child: Builder(
                            builder: (context) {
                              final modeOptions = ["Cash", "Upi", "Cheque"];
                              final currentVal = editData["PAYMENT_MODE"]?.toString() ?? "";
                              if (currentVal.isNotEmpty && !modeOptions.contains(currentVal)) {
                                modeOptions.add(currentVal);
                              }
                              return _buildField(
                                label: "Payment Mode",
                                fieldKey: "PAYMENT_MODE",
                                provider: provider,
                                currentValue: currentVal,
                                editWidget: SizedBox(
                                  height: 45,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: DropdownButtonFormField<String>(
                                          value: modeOptions.contains(currentVal) ? currentVal : null,
                                          items: modeOptions
                                              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                                              .toList(),
                                          onChanged: (val) {
                                            editData["PAYMENT_MODE"] = val;
                                            provider.stopEditing("PAYMENT_MODE");
                                          },
                                          decoration: InputDecoration(
                                            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                        onPressed: () {
                                          provider.stopEditing("PAYMENT_MODE");
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(
                          width: 350,
                          child: Builder(
                            builder: (context) {
                              final termOptions = ["30 days", "60 days", "3 Month", "4 Month"];
                              final currentVal = editData["PAYMENT_TERM"]?.toString() ?? "";
                              if (currentVal.isNotEmpty && !termOptions.contains(currentVal)) {
                                termOptions.add(currentVal);
                              }
                              return _buildField(
                                label: "Payment Term",
                                fieldKey: "PAYMENT_TERM",
                                provider: provider,
                                currentValue: currentVal,
                                editWidget: SizedBox(
                                  height: 45,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: DropdownButtonFormField<String>(
                                          value: termOptions.contains(currentVal) ? currentVal : null,
                                          items: termOptions
                                              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                                              .toList(),
                                          onChanged: (val) {
                                            editData["PAYMENT_TERM"] = val;
                                            provider.stopEditing("PAYMENT_TERM");
                                          },
                                          decoration: InputDecoration(
                                            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                        onPressed: () {
                                          provider.stopEditing("PAYMENT_TERM");
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],

                      /// REGION
                      SizedBox(
                        width: 350,
                        child: Builder(
                          builder: (context) {
                            final regionOptions = provider.allRegionsList
                                .map((e) => e.regionName)
                                .where((n) => n.isNotEmpty)
                                .toSet()
                                .toList();
                            final currentVal =
                                editData["REGION"]?.toString() ?? "";
                            if (currentVal.isNotEmpty &&
                                !regionOptions.contains(currentVal)) {
                              regionOptions.add(currentVal);
                            }
                            return _buildField(
                              label: "Region",
                              fieldKey: "REGION",
                              provider: provider,
                              currentValue: currentVal,
                              editWidget: SizedBox(
                                height: 45,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: DropdownButtonFormField<String>(
                                        value:
                                            regionOptions.contains(currentVal)
                                                ? currentVal
                                                : null,
                                        items: regionOptions
                                            .map((e) => DropdownMenuItem(
                                                value: e, child: Text(e)))
                                            .toList(),
                                        onChanged: (val) {
                                          editData["REGION"] = val;
                                          provider.refresh(context);
                                        },
                                        decoration: InputDecoration(
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  horizontal: 12),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.check,
                                          color: Colors.green, size: 18),
                                      onPressed: () {
                                        provider.stopEditing("REGION");
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      /// ROUTE
                      SizedBox(
                        width: 350,
                        child: Builder(
                          builder: (context) {
                            final selectedRegion = editData["REGION"]?.toString() ?? "";
                            List<String> routeOptions = [];
                            if (selectedRegion.isNotEmpty) {
                              routeOptions = provider
                                  .getRoutesByRegion(context, selectedRegion)
                                  .where((n) => n.isNotEmpty)
                                  .toSet()
                                  .toList();
                            }
                            if (routeOptions.isEmpty) {
                              routeOptions = provider.routeDetailsList
                                  .map((e) => e.routeNo)
                                  .where((n) => n.isNotEmpty)
                                  .toSet()
                                  .toList();
                            }
                            final currentVal =
                                editData["ROUTE_NUMBER"]?.toString() ?? "";
                            if (currentVal.isNotEmpty &&
                                !routeOptions.contains(currentVal)) {
                              routeOptions.add(currentVal);
                            }
                            return _buildField(
                              label: "Route",
                              fieldKey: "ROUTE_NUMBER",
                              provider: provider,
                              currentValue: currentVal,
                              editWidget: SizedBox(
                                height: 45,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Autocomplete<String>(
                                        initialValue: TextEditingValue(text: currentVal),
                                        optionsBuilder: (TextEditingValue textEditingValue) {
                                          if (textEditingValue.text.isEmpty) {
                                            return routeOptions;
                                          }
                                          return routeOptions.where((String option) {
                                            return option.toLowerCase().contains(textEditingValue.text.toLowerCase());
                                          });
                                        },
                                        onSelected: (String selection) {
                                          editData["ROUTE_NUMBER"] = selection;
                                          provider.refresh(context);
                                        },
                                        fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
                                          return TextFormField(
                                            controller: textEditingController,
                                            focusNode: focusNode,
                                            onChanged: (val) {
                                              editData["ROUTE_NUMBER"] = val;
                                            },
                                            decoration: InputDecoration(
                                              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                              border: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              suffixIcon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.check,
                                          color: Colors.green, size: 18),
                                      onPressed: () {
                                        provider.stopEditing("ROUTE_NUMBER");
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      /// SECTION
                      SizedBox(
                        width: 350,
                        child: Builder(
                          builder: (context) {
                            final sectionOptions = [...provider.sectionOptions];
                            final currentVal =
                                editData["SECTION"]?.toString() ?? "";
                            if (currentVal.isNotEmpty &&
                                !sectionOptions.contains(currentVal)) {
                              sectionOptions.add(currentVal);
                            }
                            return _buildField(
                              label: "Section",
                              fieldKey: "SECTION",
                              provider: provider,
                              currentValue: currentVal,
                              editWidget: SizedBox(
                                height: 45,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: DropdownButtonFormField<String>(
                                        value: sectionOptions.contains(currentVal)
                                            ? currentVal
                                            : null,
                                        hint: const Text("Select Section"),
                                        items: sectionOptions
                                            .map((e) => DropdownMenuItem(
                                                value: e, child: Text(e)))
                                            .toList(),
                                        onChanged: (val) {
                                          editData["SECTION"] = val;
                                          provider.stopEditing("SECTION");
                                        },
                                        decoration: InputDecoration(
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  horizontal: 12),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.check,
                                          color: Colors.green, size: 18),
                                      onPressed: () {
                                        provider.stopEditing("SECTION");
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      /// STREET
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: "Street Name",
                          fieldKey: "STREET_NAME",
                          provider: provider,
                          currentValue:
                              editData["STREET_NAME"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["STREET_NAME"]?.toString(),
                              onChanged: (val) => editData["STREET_NAME"] = val,
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check,
                                      color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("STREET_NAME");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// LANDMARK
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: "Landmark",
                          fieldKey: "LAND_MARK",
                          provider: provider,
                          currentValue: editData["LAND_MARK"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["LAND_MARK"]?.toString(),
                              onChanged: (val) => editData["LAND_MARK"] = val,
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check,
                                      color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("LAND_MARK");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// ROAD
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: "Main Road",
                          fieldKey: "MAIN_ROAD",
                          provider: provider,
                          currentValue: editData["MAIN_ROAD"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["MAIN_ROAD"]?.toString(),
                              onChanged: (val) => editData["MAIN_ROAD"] = val,
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check,
                                      color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("MAIN_ROAD");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// SERVICE DAY
                      SizedBox(
                        width: 350,
                        child: Builder(
                          builder: (context) {
                            final daysOfWeek = [
                              "Monday",
                              "Tuesday",
                              "Wednesday",
                              "Thursday",
                              "Friday",
                              "Saturday",
                              "Sunday"
                            ];
                            final currentVal =
                                editData["SERVICE_DAY"]?.toString() ?? "";
                            final serviceDayOptions = [...daysOfWeek];
                            if (currentVal.isNotEmpty &&
                                !serviceDayOptions.contains(currentVal)) {
                              serviceDayOptions.add(currentVal);
                            }
                            return _buildField(
                              label: "Service Day",
                              fieldKey: "SERVICE_DAY",
                              provider: provider,
                              currentValue: currentVal,
                              editWidget: SizedBox(
                                height: 45,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: DropdownButtonFormField<String>(
                                        value: serviceDayOptions
                                                .contains(currentVal)
                                            ? currentVal
                                            : null,
                                        items: serviceDayOptions
                                            .map((e) => DropdownMenuItem(
                                                value: e, child: Text(e)))
                                            .toList(),
                                        onChanged: (val) {
                                          editData["SERVICE_DAY"] = val;
                                          provider.stopEditing("SERVICE_DAY");
                                        },
                                        decoration: InputDecoration(
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  horizontal: 12),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.check,
                                          color: Colors.green, size: 18),
                                      onPressed: () {
                                        provider.stopEditing("SERVICE_DAY");
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      /// TAX CATEGORY
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: "Tax Category",
                          fieldKey: "TAX_CATEGORY",
                          provider: provider,
                          currentValue: provider.taxCategory,
                          editWidget: Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Radio<String>(
                                      value: "INCLUDING",
                                      groupValue: provider.taxCategory,
                                      activeColor: Colors.blue,
                                      onChanged: (value) {
                                        provider.taxCategory = value!;
                                        provider.refresh(context);
                                      },
                                    ),
                                    const Text("Including"),
                                    Radio<String>(
                                      value: "EXCLUDING",
                                      groupValue: provider.taxCategory,
                                      activeColor: Colors.blue,
                                      onChanged: (value) {
                                        provider.taxCategory = value!;
                                        provider.refresh(context);
                                      },
                                    ),
                                    const Text("Excluding"),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.check,
                                    color: Colors.green, size: 18),
                                onPressed: () {
                                  provider.stopEditing("TAX_CATEGORY");
                                },
                              ),
                            ],
                          ),
                        ),
                      ),

                      /// CUSTOMER STATUS
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: "Customer Status",
                          fieldKey: "CUSTOMER_STATUS",
                          provider: provider,
                          currentValue: provider.effectiveCustomerStatus,
                          editWidget: Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Radio<String>(
                                      value: "ACTIVE",
                                      groupValue:
                                          provider.effectiveCustomerStatus,
                                      activeColor: Colors.blue,
                                      onChanged: (value) {
                                        provider.customerStatus = value;
                                        provider.refresh(context);
                                      },
                                    ),
                                    const Text("Active"),
                                    const SizedBox(width: 10),
                                    Radio<String>(
                                      value: "INACTIVE",
                                      groupValue:
                                          provider.effectiveCustomerStatus,
                                      activeColor: Colors.blue,
                                      onChanged: (value) async {
                                        bool? confirm =
                                            await _confirmInactive(context);
                                        if (confirm == true) {
                                          if (!context.mounted) return;
                                          provider.customerStatus = value;
                                          provider.refresh(context);
                                        }
                                      },
                                    ),
                                    const Text("Inactive"),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.check,
                                    color: Colors.green, size: 18),
                                onPressed: () {
                                  provider.stopEditing("CUSTOMER_STATUS");
                                },
                              ),
                            ],
                          ),
                        ),
                      ),

                      /// CUSTOMER PRICE
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: "Customer Price",
                          fieldKey: "CUSTOMER_PRICE",
                          provider: provider,
                          currentValue: provider.priceController.text,
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              controller: provider.priceController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check,
                                      color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("CUSTOMER_PRICE");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// DND STATUS
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: "DND Status",
                          fieldKey: "DND_STATUS",
                          provider: provider,
                          currentValue:
                              editData["DND_STATUS"]?.toString() ?? "",
                          editWidget: Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Radio<String>(
                                      value: "ACTIVE",
                                      groupValue: editData["DND_STATUS"],
                                      activeColor: Colors.blue,
                                      onChanged: (value) {
                                        editData["DND_STATUS"] = value!;
                                        provider.refresh(context);
                                      },
                                    ),
                                    const Text("Active"),
                                    const SizedBox(width: 10),
                                    Radio<String>(
                                      value: "INACTIVE",
                                      groupValue: editData["DND_STATUS"],
                                      activeColor: Colors.blue,
                                      onChanged: (value) {
                                        editData["DND_STATUS"] = value!;
                                        provider.refresh(context);
                                      },
                                    ),
                                    const Text("Inactive"),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.check,
                                    color: Colors.green, size: 18),
                                onPressed: () {
                                  provider.stopEditing("DND_STATUS");
                                },
                              ),
                            ],
                          ),
                        ),
                      ),

                      /// VACATION STATUS
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: "Vacation Status",
                          fieldKey: "VACATION_STATUS",
                          provider: provider,
                          currentValue:
                              editData["VACATION_STATUS"]?.toString() ?? "",
                          editWidget: Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Radio<String>(
                                      value: "ACTIVE",
                                      groupValue: editData["VACATION_STATUS"],
                                      activeColor: Colors.blue,
                                      onChanged: (value) {
                                        editData["VACATION_STATUS"] = value!;
                                        provider.refresh(context);
                                      },
                                    ),
                                    const Text("Active"),
                                    const SizedBox(width: 10),
                                    Radio<String>(
                                      value: "INACTIVE",
                                      groupValue: editData["VACATION_STATUS"],
                                      activeColor: Colors.blue,
                                      onChanged: (value) {
                                        editData["VACATION_STATUS"] = value!;
                                        provider.refresh(context);
                                      },
                                    ),
                                    const Text("Inactive"),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.check,
                                    color: Colors.green, size: 18),
                                onPressed: () {
                                  provider.stopEditing("VACATION_STATUS");
                                },
                              ),
                            ],
                          ),
                        ),
                      ),

                      /// FOC
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: "FOC",
                          fieldKey: "APPROVED_FOC_BOTTLES",
                          provider: provider,
                          currentValue:
                              editData["APPROVED_FOC_BOTTLES"]?.toString() ??
                                  editData["EXTRA_APPROVED_FOC_COUNT"]?.toString() ??
                                  "0",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue:
                                  editData["APPROVED_FOC_BOTTLES"]?.toString() ??
                                      editData["EXTRA_APPROVED_FOC_COUNT"]?.toString(),
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              onChanged: (val) {
                                editData["APPROVED_FOC_BOTTLES"] = val;
                                editData["EXTRA_APPROVED_FOC_COUNT"] = val;
                              },
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check,
                                      color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("APPROVED_FOC_BOTTLES");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// MFOC
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: "MFOC",
                          fieldKey: "APPROVED_MARKETING_FOC_BOTTLES",
                          provider: provider,
                          currentValue:
                              editData["APPROVED_MARKETING_FOC_BOTTLES"]?.toString() ??
                                  editData["NUMBER_OF_MARKETING_FOC_BOTTLES"]?.toString() ??
                                  "0",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue:
                                  editData["APPROVED_MARKETING_FOC_BOTTLES"]?.toString() ??
                                      editData["NUMBER_OF_MARKETING_FOC_BOTTLES"]?.toString(),
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              onChanged: (val) {
                                editData["APPROVED_MARKETING_FOC_BOTTLES"] = val;
                                editData["NUMBER_OF_MARKETING_FOC_BOTTLES"] = val;
                              },
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check,
                                      color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("APPROVED_MARKETING_FOC_BOTTLES");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// REMARKS
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: "Remarks",
                          fieldKey: "REMARKS",
                          provider: provider,
                          currentValue: editData["REMARKS"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["REMARKS"]?.toString(),
                              onChanged: (val) => editData["REMARKS"] = val,
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check,
                                      color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("REMARKS");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Alt mobile fields removed and handled under Customer Phone column
                    ],
                  ),

                  const SizedBox(height: 30),

                  /// 🔹 SAVE BUTTON
                  Align(
                    alignment: Alignment.centerRight,
                    child: provider.isUpdatingCustomer
                        ? const CircularProgressIndicator()
                        : PrimaryButton_Widget(
                            text: "Update Customer",
                            onPressed: () => _updateCustomer(context, provider),
                          ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Future<bool?> _confirmInactive(BuildContext context) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text("Confirm Action"),
          content: const Text(
            "Are you sure you want to inactive this customer?",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("No"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text("Yes"),
            ),
          ],
        );
      },
    );
  }

  // ===================== READ ONLY GRID =====================

  Widget _customerInfoGrid(CustomerReportModel c) {
    final nonEditableKeys = {
      "Customer ID",
      "Added Staff",
      "Joined Date",
      "Inactive Date",
    };
    final entries = c
        .toUiMap()
        .entries
        .where((entry) => nonEditableKeys.contains(entry.key))
        .toList();
    const int columnCount = 4;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(columnCount, (col) {
        return Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (int i = col; i < entries.length; i += columnCount)
                _infoItem(
                  label: entries[i].key,
                  value: _formatValue(entries[i].value),
                ),
            ],
          ),
        );
      }),
    );
  }

  String _formatValue(dynamic value) {
    if (value == null) return "-";

    if (value is DateTime) {
      return DateFormat('dd/MM/yyyy').format(value);
    }

    return value.toString().isEmpty ? "-" : value.toString();
  }

  Widget _buildField({
    required String label,
    required String fieldKey,
    required AdminProvider provider,
    required Widget editWidget,
    required String currentValue,
    bool isRequired = false,
  }) {
    final isEditing = provider.isFieldEditing(fieldKey);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label.isNotEmpty) ...[
            Row(
              children: [
                Text_Widget(
                  text: label,
                  fontSize: 12,
                  fontweight: wt400,
                  color: grey9B9B,
                ),
                if (isRequired)
                  const Text(
                    " *",
                    style: TextStyle(color: Colors.red, fontSize: 12),
                  ),
              ],
            ),
            const SizedBox(height: 6),
          ],
          isEditing
              ? editWidget
              : InkWell(
                  onTap: () {
                    provider.startEditing(fieldKey);
                  },
                  child: Container(
                    height: 45,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: greyEBEB),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            currentValue.isEmpty ? "-" : currentValue,
                            style: const TextStyle(
                              fontSize: 14,
                              color: black1111,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Icon(
                          Icons.edit,
                          size: 16,
                          color: Colors.blue,
                        ),
                      ],
                    ),
                  ),
                ),
        ],
      ),
    );
  }

  // ===================== UPDATE =====================

  Future<void> _updateCustomer(
      BuildContext context, AdminProvider provider) async {
    final editData = provider.editData;
    final category = editData["CUSTOMER_CATEGORY"]?.toString() ?? "";
    final isCorporate = category == "Corporate Customer";
    final isCreditCustomer = editData["CREDIT_CUSTOMER"]?.toString() == "YES";

    if (isCorporate && isCreditCustomer) {
      final trNumber = editData["TR_NUMBER"]?.toString().trim() ?? "";
      if (trNumber.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please enter TR Number"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
    }
    List<String> altPhones = provider.customerPhoneControllers
        .map((c) => c.text.trim())
        .where((phone) => phone.isNotEmpty)
        .toList();

    List<String> allPhones = [
      provider.phoneController.text.trim(),
      ...altPhones
    ];
    allPhones = allPhones.toSet().toList();

    List<String> serviceDays = (editData["SERVICE_DAY"] ?? "")
        .toString()
        .split(",")
        .map((day) => day.trim())
        .where((day) => day.isNotEmpty)
        .toList();

    final newStatus = provider.effectiveCustomerStatus;
    DateTime? newInactiveDate;
    if (newStatus == "INACTIVE") {
      newInactiveDate = customer.inactiveDate ?? DateTime.now();
    } else {
      newInactiveDate = null;
    }

    final custType = editData["CUSTOMER_TYPE"]?.toString() ?? "None";
    final petBottle = custType == "Pet Bottle Customer" ? "YES" : "NO";
    final oneTime = custType == "One Time Customer" ? "YES" : "NO";

    await provider.updateCustomerDetails(
      customerId: customer.customerId,
      customerName: provider.nameController.text.trim(),
      customerPhone: provider.phoneController.text.trim(),
      whatsappNumber: provider.whatsappController.text.trim(),
      customerPhoneNumbers: allPhones,
      customerPrice:
          double.tryParse(provider.priceController.text.trim()) ?? 0.0,
      taxCategory: provider.taxCategory,
      customerStatus: newStatus,
      inactiveDate: newInactiveDate,
      customerCode: editData["CUSTOMER_CODE"]?.toString().trim() ?? "",
      email: editData["EMAIL_ID"]?.toString().trim() ?? "",
      customerCategory: editData["CUSTOMER_CATEGORY"]?.toString().trim() ?? "",
      dndStatus: editData["DND_STATUS"]?.toString().trim() ?? "",
      vacationStatus: editData["VACATION_STATUS"]?.toString().trim() ?? "",
      route: editData["ROUTE_NUMBER"]?.toString().trim() ?? "",
      region: editData["REGION"]?.toString().trim() ?? "",
      section: editData["SECTION"]?.toString().trim() ?? "",
      buildingName: editData["BUILDING_NAME"]?.toString().trim() ?? "",
      buildingNumber: editData["BUILDING_NUMBER"]?.toString().trim() ?? "",
      floor: editData["FLOOR"]?.toString().trim() ?? "",
      roomNumber: editData["ROOM_NUMBER"]?.toString().trim() ?? "",
      landmark: editData["LAND_MARK"]?.toString().trim() ?? "",
      street: editData["STREET_NAME"]?.toString().trim() ?? "",
      road: editData["MAIN_ROAD"]?.toString().trim() ?? "",
      requiredBottles:
          int.tryParse(editData["REQUIRED_BOTTLES"]?.toString().trim() ?? "") ??
              0,
      dsrBottles:
          int.tryParse(editData["DSR_BOTTLES"]?.toString().trim() ?? "") ?? 0,
      vatAmount:
          double.tryParse(editData["VAT_AMOUNT"]?.toString().trim() ?? "") ??
              0.0,
      depositCount:
          int.tryParse(editData["DEPOSIT"]?.toString().trim() ?? "") ?? 0,
      facilityCount:
          int.tryParse(editData["FACILITY"]?.toString().trim() ?? "") ?? 0,
      hotAndCoolDispenserCount: int.tryParse(
              editData["HOT_AND_COOL_DISPENSOR"]?.toString().trim() ?? "") ??
          0,
      salesman: customer.salesman,
      addedType: customer.addedType,
      remark: editData["REMARKS"]?.toString().trim() ?? "",
      location: editData["LOCATION"]?.toString().trim() ?? "",
      serviceDay: serviceDays,
      buildingLocation: editData["BUILDING_LOCATION"]?.toString().trim() ?? "",
      creditCustomer: editData["CREDIT_CUSTOMER"]?.toString().trim() ?? "NO",
      oldCreditCustomer: customer.creditCustomer,
      foc: editData["APPROVED_FOC_BOTTLES"]?.toString().trim() ??
          editData["EXTRA_APPROVED_FOC_COUNT"]?.toString().trim() ??
          "0",
      mfoc: editData["APPROVED_MARKETING_FOC_BOTTLES"]?.toString().trim() ??
          editData["NUMBER_OF_MARKETING_FOC_BOTTLES"]?.toString().trim() ??
          "0",
      authorityName: editData["AUTHORITY_NAME"]?.toString().trim() ?? "",
      designation: editData["DESIGNATION"]?.toString().trim() ?? "",
      authorityPhone: editData["AUTHORITY_PHONE"]?.toString().trim() ?? "",
      trNumber: editData["TR_NUMBER"]?.toString().trim() ?? "",
      creditLimit: editData["CREDIT_LIMIT"]?.toString().trim() ?? "",
      paymentMode: editData["PAYMENT_MODE"]?.toString().trim() ?? "",
      paymentTerm: editData["PAYMENT_TERM"]?.toString().trim() ?? "",
      petBottleCustomer: petBottle,
      oneTimeCustomer: oneTime,
    );
    provider.updateCustomerLocally(
      oldCustomer: customer,
      editData: editData,
      allPhones: allPhones,
      serviceDays: serviceDays,
      authorityName: editData["AUTHORITY_NAME"]?.toString().trim() ?? "",
      designation: editData["DESIGNATION"]?.toString().trim() ?? "",
      authorityPhone: editData["AUTHORITY_PHONE"]?.toString().trim() ?? "",
      trNumber: editData["TR_NUMBER"]?.toString().trim() ?? "",
      creditLimit: editData["CREDIT_LIMIT"]?.toString().trim() ?? "",
      paymentMode: editData["PAYMENT_MODE"]?.toString().trim() ?? "",
      paymentTerm: editData["PAYMENT_TERM"]?.toString().trim() ?? "",
      petBottleCustomer: petBottle,
      oneTimeCustomer: oneTime,
    );
    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Customer updated successfully"),
        backgroundColor: Colors.green,
      ),
    );

    provider.clearCustomerEdit();
    Navigator.pop(context);
  }
}

Widget _infoItem({
  required String label,
  required String value,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text_Widget(
          text: label,
          fontSize: 12,
          fontweight: wt400,
          color: grey9B9B,
        ),
        Text_Widget(
          text: value.toShortDays(),
          fontSize: 14,
          fontweight: wt400,
          color: black1111,
        ),
      ],
    ),
  );
}
