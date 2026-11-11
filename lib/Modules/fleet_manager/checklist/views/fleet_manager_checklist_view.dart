import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/fleet_manager/checklist/views/widget/checklist_item_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class FleetManagerChecklistView extends StatefulWidget {
  const FleetManagerChecklistView({super.key});

  @override
  State<FleetManagerChecklistView> createState() =>
      _FleetManagerChecklistViewState();
}

class _FleetManagerChecklistViewState extends State<FleetManagerChecklistView> {
  bool _authorizedView = true;
  int _selectedItemIndex = 0;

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
    final titleController = TextEditingController();
    final descController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text_Widget(
          text: "Add Checklist Item",
          fontSize: font16,
          fontweight: wt700,
          color: black1111,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Item Title",
                hintText: "e.g. Battery condition",
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descController,
              decoration: const InputDecoration(
                labelText: "Description",
                hintText: "e.g. Check voltage and terminal connections.",
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancel", style: TextStyle(color: grey7070)),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.trim().isNotEmpty) {
                setState(() {
                  _items.add(
                    ChecklistDefinitionItem(
                      id: (_items.length + 1).toString(),
                      title: titleController.text.trim(),
                      description: descController.text.trim(),
                      icon: Icons.description_outlined,
                    ),
                  );
                });
                Navigator.pop(ctx);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0077D7),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text("Add", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Header
          Column(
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
              const SizedBox(height: 18),
              const Divider(
                height: 1,
                thickness: 1,
                color: Color(0xFFE5E7EB),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // 2. Control Bar: Authorized view toggle & "+ Add item" button
          Row(
            children: [
              Text_Widget(
                text: "Authorized view",
                fontSize: font13,
                fontweight: wt500,
                color: black1111,
              ),
              const SizedBox(width: 8),
              Switch(
                value: _authorizedView,
                onChanged: (val) {
                  setState(() {
                    _authorizedView = val;
                  });
                },
                activeThumbColor: whiteFFFF,
                activeTrackColor: const Color(0xFF0077D7),
                inactiveThumbColor: whiteFFFF,
                inactiveTrackColor: const Color(0xFFD1D5DB),
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: _showAddItemDialog,
                icon: const Icon(Icons.add, size: 18, color: Colors.white),
                label: const Text(
                  "Add item",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0077D7),
                  elevation: 0,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // 3. Checklist Definitions Card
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
                        });
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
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