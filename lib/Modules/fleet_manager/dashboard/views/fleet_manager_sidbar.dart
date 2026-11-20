import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/fleet_manager/auth/controllers/auth_provider_fleet_manager.dart';
import 'package:riviere/Modules/fleet_manager/auth/views/fleet_manager_profile_dialog.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'fleet_manager_home_screen.dart';
import '../../checklist/views/fleet_manager_checklist_view.dart';
import 'widgets/fleet_manager_responsive_helper.dart';
import 'widgets/fleet_manager_sidebar.dart';

/// Main scaffold for the Fleet Manager web & mobile portal.
/// Dynamically switches between Desktop persistent sidebar layout and
/// Tablet / Mobile app drawer + responsive navigation layout:
/// - Index 0: Dashboard (Home)
/// - Index 1: Checklist Management
class FleetManagerSidbar extends StatefulWidget {
  final int initialIndex;

  const FleetManagerSidbar({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<FleetManagerSidbar> createState() => _FleetManagerSidbarState();
}

/// Backward-compatible alias for previous name
typedef FleetManagerMainScreen = FleetManagerSidbar;

class _FleetManagerSidbarState extends State<FleetManagerSidbar> {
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
    final isDesktop = FleetResponsive.isDesktop(context);
    final isMobile = FleetResponsive.isMobile(context);

    // Desktop UI remains 100% untouched and unchanged
    if (isDesktop) {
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
                    FleetManagerDashboardScreen(),
                    FleetManagerChecklistView(),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    // Tablet & Mobile Layout
    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: 0,
        leading: Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Icons.menu, color: Color(0xFF374151)),
            tooltip: "Open menu",
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        ),
        title: SizedBox(
          height: 28,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/images/agthia.png',
                  height: 28,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: 8),
                Image.asset(
                  'assets/rivier_new.png',
                  height: 28,
                  fit: BoxFit.contain,
                ),
              ],
            ),
          ),
        ),
        actions: [
          Flexible(
            fit: FlexFit.loose,
            child: Padding(
              padding: const EdgeInsets.only(right: 14),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: InkWell(
                  onTap: () async {
                    final authProvider = Provider.of<AuthProviderFleetManager>(
                      context,
                      listen: false,
                    );
                    await authProvider.fetchFleetManagerDetails(context: context);
                    if (!context.mounted) return;
                    FleetManagerProfileDialog.show(
                      context,
                      onLogout: () {
                        authProvider.logOutAlert(context);
                      },
                    );
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: const CircleAvatar(
                    radius: 16,
                    backgroundColor: Color(0xFF1A3B8B),
                    child: Icon(Icons.person, size: 18, color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(
            height: 1,
            thickness: 1,
            color: Color(0xFFE5E7EB),
          ),
        ),
      ),
      drawer: Drawer(
        backgroundColor: whiteFFFF,
        elevation: 4,
        child: SafeArea(
          child: FleetManagerSidebar(
            width: double.infinity,
            selectedIndex: _selectedIndex,
            onItemSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
              Navigator.pop(context);
            },
          ),
        ),
      ),
      bottomNavigationBar: isMobile
          ? BottomNavigationBar(
              currentIndex: _selectedIndex,
              onTap: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              backgroundColor: whiteFFFF,
              selectedItemColor: const Color(0xFF0077D7),
              unselectedItemColor: const Color(0xFF6B7280),
              selectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),
              elevation: 8,
              items: [
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    "assets/fleet_manager/fleet_home.svg",
                    width: 20,
                    height: 20,
                    colorFilter: ColorFilter.mode(
                      _selectedIndex == 0
                          ? const Color(0xFF0077D7)
                          : const Color(0xFF6B7280),
                      BlendMode.srcIn,
                    ),
                  ),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    "assets/fleet_manager/checlist.svg",
                    width: 20,
                    height: 20,
                    colorFilter: ColorFilter.mode(
                      _selectedIndex == 1
                          ? const Color(0xFF0077D7)
                          : const Color(0xFF6B7280),
                      BlendMode.srcIn,
                    ),
                  ),
                  label: "Checklist",
                ),
              ],
            )
          : null,
      body: Container(
        color: whiteFFFF,
        child: IndexedStack(
          index: _selectedIndex,
          children: const [
            FleetManagerDashboardScreen(),
            FleetManagerChecklistView(),
          ],
        ),
      ),
    );
  }
}

