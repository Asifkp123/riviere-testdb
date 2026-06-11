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

                      /// CUSTOMER CODE
                      SizedBox(
                        width: 250,
                        child: _buildField(
                          label: "Customer Code",
                          fieldKey: "CUSTOMER_CODE",
                          provider: provider,
                          currentValue: editData["CUSTOMER_CODE"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["CUSTOMER_CODE"]?.toString(),
                              onChanged: (val) => editData["CUSTOMER_CODE"] = val,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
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
                        width: 250,
                        child: _buildField(
                          label: "Customer Name",
                          fieldKey: "CUSTOMER_NAME",
                          provider: provider,
                          currentValue: provider.nameController.text,
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              controller: provider.nameController,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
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
                        width: 250,
                        child: _buildField(
                          label: "Customer Phone",
                          fieldKey: "CUSTOMER_PHONE",
                          provider: provider,
                          currentValue: provider.phoneController.text,
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              controller: provider.phoneController,
                              keyboardType: TextInputType.phone,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("CUSTOMER_PHONE");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// WHATSAPP
                      SizedBox(
                        width: 250,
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
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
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
                        width: 250,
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
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("EMAIL_ID");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// CATEGORY
                      SizedBox(
                        width: 250,
                        child: _buildField(
                          label: "Category",
                          fieldKey: "CUSTOMER_CATEGORY",
                          provider: provider,
                          currentValue: editData["CUSTOMER_CATEGORY"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["CUSTOMER_CATEGORY"]?.toString(),
                              onChanged: (val) => editData["CUSTOMER_CATEGORY"] = val,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("CUSTOMER_CATEGORY");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// CUSTOMER PRICE
                      SizedBox(
                        width: 200,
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
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("CUSTOMER_PRICE");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// VAT AMOUNT
                      SizedBox(
                        width: 200,
                        child: _buildField(
                          label: "VAT Amount",
                          fieldKey: "VAT_AMOUNT",
                          provider: provider,
                          currentValue: editData["VAT_AMOUNT"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["VAT_AMOUNT"]?.toString(),
                              onChanged: (val) => editData["VAT_AMOUNT"] = val,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("VAT_AMOUNT");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// TAX CATEGORY
                      SizedBox(
                        width: 300,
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
                                icon: const Icon(Icons.check, color: Colors.green, size: 18),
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
                        width: 300,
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
                                      groupValue: provider.effectiveCustomerStatus,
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
                                      groupValue: provider.effectiveCustomerStatus,
                                      activeColor: Colors.blue,
                                      onChanged: (value) async {
                                        bool? confirm = await _confirmInactive(context);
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
                                icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                onPressed: () {
                                  provider.stopEditing("CUSTOMER_STATUS");
                                },
                              ),
                            ],
                          ),
                        ),
                      ),

                      /// DND STATUS
                      SizedBox(
                        width: 300,
                        child: _buildField(
                          label: "DND Status",
                          fieldKey: "DND_STATUS",
                          provider: provider,
                          currentValue: editData["DND_STATUS"]?.toString() ?? "",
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
                                icon: const Icon(Icons.check, color: Colors.green, size: 18),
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
                        width: 300,
                        child: _buildField(
                          label: "Vacation Status",
                          fieldKey: "VACATION_STATUS",
                          provider: provider,
                          currentValue: editData["VACATION_STATUS"]?.toString() ?? "",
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
                                icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                onPressed: () {
                                  provider.stopEditing("VACATION_STATUS");
                                },
                              ),
                            ],
                          ),
                        ),
                      ),

                      /// ROUTE
                      SizedBox(
                        width: 200,
                        child: Builder(
                          builder: (context) {
                            final routeOptions = provider.routeDetailsList
                                .map((e) => e.routeNo)
                                .where((n) => n.isNotEmpty)
                                .toSet()
                                .toList();
                            final currentVal = editData["ROUTE_NUMBER"]?.toString() ?? "";
                            if (currentVal.isNotEmpty && !routeOptions.contains(currentVal)) {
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
                                      child: DropdownButtonFormField<String>(
                                        value: routeOptions.contains(currentVal) ? currentVal : null,
                                        items: routeOptions
                                            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                                            .toList(),
                                        onChanged: (val) {
                                          editData["ROUTE_NUMBER"] = val;
                                          provider.stopEditing("ROUTE_NUMBER");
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

                      /// REGION
                      SizedBox(
                        width: 250,
                        child: Builder(
                          builder: (context) {
                            final regionOptions = provider.allRegionsList
                                .map((e) => e.regionName)
                                .where((n) => n.isNotEmpty)
                                .toSet()
                                .toList();
                            final currentVal = editData["REGION"]?.toString() ?? "";
                            if (currentVal.isNotEmpty && !regionOptions.contains(currentVal)) {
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
                                        value: regionOptions.contains(currentVal) ? currentVal : null,
                                        items: regionOptions
                                            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                                            .toList(),
                                        onChanged: (val) {
                                          editData["REGION"] = val;
                                          provider.stopEditing("REGION");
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

                      /// SECTION
                      SizedBox(
                        width: 200,
                        child: Builder(
                          builder: (context) {
                            final sectionOptions = {
                              ...provider.customersReportList.map((e) => e.section).where((s) => s.isNotEmpty),

                            }.toList();
                            final currentVal = editData["SECTION"]?.toString() ?? "";
                            if (currentVal.isNotEmpty && !sectionOptions.contains(currentVal)) {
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
                                        value: sectionOptions.contains(currentVal) ? currentVal : null,
                                        items: sectionOptions
                                            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                                            .toList(),
                                        onChanged: (val) {
                                          editData["SECTION"] = val;
                                          provider.stopEditing("SECTION");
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

                      /// BUILDING NAME
                      SizedBox(
                        width: 250,
                        child: _buildField(
                          label: "Building Name",
                          fieldKey: "BUILDING_NAME",
                          provider: provider,
                          currentValue: editData["BUILDING_NAME"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["BUILDING_NAME"]?.toString(),
                              onChanged: (val) => editData["BUILDING_NAME"] = val,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("BUILDING_NAME");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// BUILDING NUMBER
                      SizedBox(
                        width: 200,
                        child: _buildField(
                          label: "Building No",
                          fieldKey: "BUILDING_NUMBER",
                          provider: provider,
                          currentValue: editData["BUILDING_NUMBER"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["BUILDING_NUMBER"]?.toString(),
                              onChanged: (val) => editData["BUILDING_NUMBER"] = val,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("BUILDING_NUMBER");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// FLOOR
                      SizedBox(
                        width: 200,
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
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8)),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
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
                        width: 200,
                        child: _buildField(
                          label: "Room No",
                          fieldKey: "ROOM_NUMBER",
                          provider: provider,
                          currentValue: editData["ROOM_NUMBER"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["ROOM_NUMBER"]?.toString(),
                              onChanged: (val) => editData["ROOM_NUMBER"] = val,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8)),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("ROOM_NUMBER");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// LANDMARK
                      SizedBox(
                        width: 250,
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
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("LAND_MARK");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// STREET
                      SizedBox(
                        width: 250,
                        child: _buildField(
                          label: "Street Name",
                          fieldKey: "STREET_NAME",
                          provider: provider,
                          currentValue: editData["STREET_NAME"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["STREET_NAME"]?.toString(),
                              onChanged: (val) => editData["STREET_NAME"] = val,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("STREET_NAME");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// ROAD
                      SizedBox(
                        width: 250,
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
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("MAIN_ROAD");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// LOCATION NAME
                      SizedBox(
                        width: 250,
                        child: _buildField(
                          label: "Location",
                          fieldKey: "LOCATION",
                          provider: provider,
                          currentValue: editData["LOCATION"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["LOCATION"]?.toString(),
                              onChanged: (val) => editData["LOCATION"] = val,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("LOCATION");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// SERVICE DAY
                      SizedBox(
                        width: 250,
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
                            final currentVal = editData["SERVICE_DAY"]?.toString() ?? "";
                            final serviceDayOptions = [...daysOfWeek];
                            if (currentVal.isNotEmpty && !serviceDayOptions.contains(currentVal)) {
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
                                        value: serviceDayOptions.contains(currentVal) ? currentVal : null,
                                        items: serviceDayOptions
                                            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                                            .toList(),
                                        onChanged: (val) {
                                          editData["SERVICE_DAY"] = val;
                                          provider.stopEditing("SERVICE_DAY");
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

                      /// REQUIRED BOTTLES
                      SizedBox(
                        width: 200,
                        child: _buildField(
                          label: "Required Bottles",
                          fieldKey: "REQUIRED_BOTTLES",
                          provider: provider,
                          currentValue: editData["REQUIRED_BOTTLES"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["REQUIRED_BOTTLES"]?.toString(),
                              onChanged: (val) => editData["REQUIRED_BOTTLES"] = val,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("REQUIRED_BOTTLES");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// DSR BOTTLES
                      SizedBox(
                        width: 200,
                        child: _buildField(
                          label: "DSR Bottles",
                          fieldKey: "DSR_BOTTLES",
                          provider: provider,
                          currentValue: editData["DSR_BOTTLES"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["DSR_BOTTLES"]?.toString(),
                              onChanged: (val) => editData["DSR_BOTTLES"] = val,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("DSR_BOTTLES");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// DEPOSIT COUNT
                      SizedBox(
                        width: 200,
                        child: _buildField(
                          label: "Deposit Count",
                          fieldKey: "DEPOSIT",
                          provider: provider,
                          currentValue: editData["DEPOSIT"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["DEPOSIT"]?.toString(),
                              onChanged: (val) => editData["DEPOSIT"] = val,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("DEPOSIT");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// FACILITY COUNT
                      SizedBox(
                        width: 200,
                        child: _buildField(
                          label: "Facility Count",
                          fieldKey: "FACILITY",
                          provider: provider,
                          currentValue: editData["FACILITY"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["FACILITY"]?.toString(),
                              onChanged: (val) => editData["FACILITY"] = val,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("FACILITY");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// HOT & COOL DISPENSER
                      SizedBox(
                        width: 200,
                        child: _buildField(
                          label: "Hot & Cool Dispenser",
                          fieldKey: "HOT_AND_COOL_DISPENSOR",
                          provider: provider,
                          currentValue: editData["HOT_AND_COOL_DISPENSOR"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["HOT_AND_COOL_DISPENSOR"]?.toString(),
                              onChanged: (val) => editData["HOT_AND_COOL_DISPENSOR"] = val,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("HOT_AND_COOL_DISPENSOR");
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
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("REMARKS");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      ///Email
                      SizedBox(
                        width: 350,
                        child: _buildField(
                          label: "Email",
                          fieldKey: "Email",
                          provider: provider,
                          currentValue: editData["EMAIL_ID"]?.toString() ?? "",
                          editWidget: SizedBox(
                            height: 45,
                            child: TextFormField(
                              initialValue: editData["EMAIL_ID"]?.toString(),
                              onChanged: (val) => editData["EMAIL_ID"] = val,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green, size: 18),
                                  onPressed: () {
                                    provider.stopEditing("EMAIL_ID");
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      /// ALT MOBILE FIELDS
                      Consumer<AdminProvider>(
                        builder: (context, provider, child) {
                          return Wrap(
                            spacing: 12,
                            runSpacing: 10,
                            children: List.generate(
                              provider.customerPhoneControllers.length,
                              (index) {
                                return SizedBox(
                                  width: 220,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      TextFormField_Widget(
                                        validator: (v) => null,
                                        controller:
                                        provider.customerPhoneControllers[index],
                                        title: "Alt Mobile ${index + 1}",
                                        keyboardType: TextInputType.phone,
                                        inputFormatters: [
                                          FilteringTextInputFormatter.digitsOnly,
                                        ],
                                      ),

                                      Row(
                                        children: [

                                          /// ADD FIELD
                                          IconButton(
                                            icon: const Icon(Icons.add),
                                            onPressed: provider.addNewPhoneField,
                                          ),

                                          /// REMOVE FIELD
                                          IconButton(
                                            icon: const Icon(Icons.clear),
                                            onPressed: () =>
                                                provider.removePhoneField(index),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),

                    ],
                  ),

                  const SizedBox(height: 30),

                  /// 🔹 SAVE BUTTON
                  provider.isUpdatingCustomer
                      ? const Center(child: CircularProgressIndicator())
                      : PrimaryButton_Widget(
                          text: "Update Customer",
                          onPressed: () => _updateCustomer(context, provider),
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
      "Added By Name",
      "Added Type",
      "Added By",
    };
    final entries = c
        .toUiMap()
        .entries
        .where((entry) => nonEditableKeys.contains(entry.key))
        .toList();
    const int columnCount = 3;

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
  }) {
    final isEditing = provider.isFieldEditing(fieldKey);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: label,
            fontSize: 12,
            fontweight: wt400,
            color: grey9B9B,
          ),
          const SizedBox(height: 6),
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

  Future<void> _updateCustomer(BuildContext context, AdminProvider provider) async {
    final editData = provider.editData;
    List<String> altPhones = provider.customerPhoneControllers
        .map((c) => c.text.trim())
        .where((phone) => phone.isNotEmpty)
        .toList();

    List<String> allPhones = [provider.phoneController.text.trim(), ...altPhones];
    allPhones = allPhones.toSet().toList();

    List<String> serviceDays = (editData["SERVICE_DAY"] ?? "")
        .toString()
        .split(",")
        .map((day) => day.trim())
        .where((day) => day.isNotEmpty)
        .toList();

    await provider.updateCustomerDetails(
      customerId: customer.customerId,
      customerName: provider.nameController.text.trim(),
      customerPhone: provider.phoneController.text.trim(),
      whatsappNumber: provider.whatsappController.text.trim(),
      customerPhoneNumbers: allPhones,
      customerPrice: double.tryParse(provider.priceController.text.trim()) ?? 0.0,
      taxCategory: provider.taxCategory,
      customerStatus: provider.effectiveCustomerStatus,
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
      requiredBottles: int.tryParse(editData["REQUIRED_BOTTLES"]?.toString().trim() ?? "") ?? 0,
      dsrBottles: int.tryParse(editData["DSR_BOTTLES"]?.toString().trim() ?? "") ?? 0,
      vatAmount: double.tryParse(editData["VAT_AMOUNT"]?.toString().trim() ?? "") ?? 0.0,
      depositCount: int.tryParse(editData["DEPOSIT"]?.toString().trim() ?? "") ?? 0,
      facilityCount: int.tryParse(editData["FACILITY"]?.toString().trim() ?? "") ?? 0,
      hotAndCoolDispenserCount: int.tryParse(editData["HOT_AND_COOL_DISPENSOR"]?.toString().trim() ?? "") ?? 0,
      salesman: customer.salesman,
      addedType: customer.addedType,
      remark: editData["REMARKS"]?.toString().trim() ?? "",
      location: editData["LOCATION"]?.toString().trim() ?? "",
      serviceDay: serviceDays,
    );
    provider.updateCustomerLocally(
      oldCustomer: customer,
      editData: editData,
      allPhones: allPhones,
      serviceDays: serviceDays,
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
