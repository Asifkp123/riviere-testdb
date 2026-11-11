import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'fleet_manager_home_screen.dart';
import '../../checklist/views/fleet_manager_checklist_view.dart';
import 'widgets/fleet_manager_sidebar.dart';

/// Main scaffold for the Fleet Manager web portal.
/// Combines the left-hand persistent sidebar with dynamically switched views:
/// - Index 0: Dashboard (Home)
/// - Index 1: Checklist Management
class FleetManagerMainScreen extends StatefulWidget {
  final int initialIndex;

  const FleetManagerMainScreen({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<FleetManagerMainScreen> createState() => _FleetManagerMainScreenState();
}

class _FleetManagerMainScreenState extends State<FleetManagerMainScreen> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;

    FirestoreLogger.I.setLocalContext(
      moduleName: 'FleetManager',
      screenName: 'Fleet Manager Main Screen',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Row(
        children: [
          // Left Sidebar
          FleetManagerSidebar(
            selectedIndex: _selectedIndex,
            onItemSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
          ),

          // Vertical divider between sidebar and dashboard
          const VerticalDivider(
            width: 1,
            thickness: 1,
            color: Color(0xFFE5E7EB),
          ),

          // Right Main Content View
          Expanded(
            child: Container(
              color: whiteFFFF,
              child: IndexedStack(
                index: _selectedIndex,
                children: const [
                  FleetManagerDashboardView(),
                  FleetManagerChecklistView(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

