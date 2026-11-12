import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/fleet_manager/checklist/views/widget/checklist_item_widget.dart';
import 'package:riviere/Modules/fleet_manager/checklist/views/widget/fleet_manager_add_item_dialog.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class FleetManagerChecklistView extends StatefulWidget {
  const FleetManagerChecklistView({super.key});

  @override
  State<FleetManagerChecklistView> createState() =>
      _FleetManagerChecklistViewState();
}

class _FleetManagerChecklistViewState extends State<FleetManagerChecklistView> {
  int _selectedItemIndex = 0;
  ChecklistDefinitionItem? _viewingItem;

  final List<ChecklistDefinitionItem> _items = [
    const ChecklistDefinitionItem(
      id: "1",
      title: "Vehicle exterior condition",
      description:
          "Check for visible damage, dents, mirrors, and windscreen condition.",
      icon: Icons.description_outlined,
    ),
    const ChecklistDefinitionItem(
      id: "2",
      title: "Tyres & wheel pressure",
      description:
          "Inspect tread, damage, and record tyre pressure before departure.",
      icon: Icons.description_outlined,
    ),
    const ChecklistDefinitionItem(
      id: "3",
      title: "Fuel & fluid levels",
      description:
          "Confirm fuel, engine oil, coolant, and washer fluid levels.",
      icon: Icons.description_outlined,
    ),
    const ChecklistDefinitionItem(
      id: "4",
      title: "Safety equipment",
      description:
          "Verify first aid kit, fire extinguisher, and warning triangle.",
      icon: Icons.shield_outlined,
    ),
    const ChecklistDefinitionItem(
      id: "5",
      title: "Lights & signals",
      description:
          "Test headlights, brake lights, hazard lights, and indicators.",
      icon: Icons.local_shipping_outlined,
    ),
  ];

  void _showAddItemDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => FleetManagerAddItemDialog(
        isEdit: false,
        onAddItem: (heading, description, referenceImage) {
          setState(() {
            _items.add(
              ChecklistDefinitionItem(
                id: (_items.length + 1).toString(),
                title: heading,
                description: description,
                icon: Icons.description_outlined,
              ),
            );
          });
        },
      ),
    );
  }

  void _showEditItemDialog(ChecklistDefinitionItem item) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => FleetManagerAddItemDialog(
        isEdit: true,
        initialHeading: item.title,
        initialDescription: item.description,
        onAddItem: (heading, description, referenceImage) {
          final index = _items.indexOf(item);
          if (index != -1) {
            setState(() {
              final updatedItem = ChecklistDefinitionItem(
                id: item.id,
                title: heading,
                description: description,
                icon: item.icon,
              );
              _items[index] = updatedItem;
              _viewingItem = updatedItem;
            });
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
      child: _viewingItem != null
          ? _buildItemDetailView(_viewingItem!)
          : _buildListView(),
    );
  }

  Widget _buildListView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Header with Title on Left and "Add item" Button on Right
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: "Checklist management",
                        fontSize: font22,
                        fontweight: wt700,
                        color: black1111,
                      ),
                      const SizedBox(height: 4),
                      Text_Widget(
                        text:
                            "Create and maintain the standard route inspection checklist.",
                        fontSize: font13,
                        fontweight: wt400,
                        color: grey7070,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 138.6,
                  height: 42,
                  child: ElevatedButton(
                    onPressed: _showAddItemDialog,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0077D7),
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 17),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                        side: const BorderSide(
                          color: Color(0xFF0077D7),
                          width: 0.8,
                        ),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.add, size: 18, color: Colors.white),
                        SizedBox(width: 8),
                        Text(
                          "Add item",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Divider(
              height: 1,
              thickness: 1,
              color: Color(0xFFE5E7EB),
            ),
          ],
        ),

        const SizedBox(height: 24),

        // 2. Checklist Definitions Card
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFE5E7EB),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: black0000.withValues(alpha: 0.02),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Card Header
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: "Checklist definitions",
                        fontSize: font16,
                        fontweight: wt700,
                        color: black1111,
                      ),
                      const SizedBox(height: 3),
                      Text_Widget(
                        text: "${_items.length} standard items",
                        fontSize: font11,
                        fontweight: wt400,
                        color: grey7070,
                      ),
                    ],
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.more_horiz,
                      color: Color(0xFF9CA3AF),
                      size: 20,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),

              const SizedBox(height: 16),
              // checklist items list view
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _items.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final item = _items[index];

                  return ChecklistItemWidget(
                    title: item.title,
                    description: item.description,
                    icon: item.icon,
                    isSelected: index == _selectedItemIndex,
                    onTap: () {
                      setState(() {
                        _selectedItemIndex = index;
                        _viewingItem = item;
                      });
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Detail view for a selected checklist item (matching reference image)
  Widget _buildItemDetailView(ChecklistDefinitionItem item) {
    final itemIndex = _items.indexOf(item);
    final itemNumber = itemIndex >= 0 ? itemIndex + 1 : 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Back Header Bar
        Row(
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  _viewingItem = null;
                });
              },
              borderRadius: BorderRadius.circular(20),
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFE5E7EB),
                    width: 1,
                  ),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.chevron_left_rounded,
                  size: 18,
                  color: Color(0xFF4B5563),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              item.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111827),
              ),
            ),
          ],
        ),

        const SizedBox(height: 18),
        const Divider(
          height: 1,
          thickness: 1,
          color: Color(0xFFE5E7EB),
        ),

        const SizedBox(height: 24),

        // 2. Main Detail Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFE5E7EB),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: black0000.withValues(alpha: 0.02),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Item Badge, Icon & Title Row
              Row(
                children: [
                  Container(
                    height: 42,
                    width: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDE9FE),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      item.icon,
                      color: const Color(0xFF6366F1),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "ITEM ${itemNumber.toString().padLeft(2, '0')}",
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0077D7),
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF111827),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 22),
              const Divider(
                height: 1,
                thickness: 1,
                color: Color(0xFFF3F4F6),
              ),
              const SizedBox(height: 22),

              // DESCRIPTION
              const Text(
                "DESCRIPTION",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF9CA3AF),
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                item.description,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF374151),
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 24),

              // DRIVER INPUT
              const Text(
                "DRIVER INPUT",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF9CA3AF),
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: const Color(0xFFE5E7EB),
                    width: 1,
                  ),
                ),
                child: const Text(
                  "Driver will add inspection notes here...",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // PHOTO EVIDENCE
              const Text(
                "PHOTO EVIDENCE",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF9CA3AF),
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 10),
              const Row(
                children: [
                  Icon(
                    Icons.image_outlined,
                    color: Color(0xFF0077D7),
                    size: 18,
                  ),
                  SizedBox(width: 8),
                  Text(
                    "Optional photo upload enabled",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF4B5563),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 36),

              // Bottom Actions: Delete & Edit item
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Delete Button
                  InkWell(
                    onTap: () {
                      setState(() {
                        _items.remove(item);
                        _viewingItem = null;
                      });
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF2F2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.delete_outline_rounded,
                            size: 16,
                            color: Color(0xFFEF4444),
                          ),
                          SizedBox(width: 6),
                          Text(
                            "Delete",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFEF4444),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Edit item Button
                  ElevatedButton.icon(
                    onPressed: () => _showEditItemDialog(item),
                    icon: const Icon(
                      Icons.edit_outlined,
                      size: 16,
                      color: Colors.white,
                    ),
                    label: const Text(
                      "Edit item",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0077D7),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 11,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}


/// Data model representing a checklist definition entry.
class ChecklistDefinitionItem {
  final String id;
  final String title;
  final String description;
  final IconData icon;

  const ChecklistDefinitionItem({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
  });
}