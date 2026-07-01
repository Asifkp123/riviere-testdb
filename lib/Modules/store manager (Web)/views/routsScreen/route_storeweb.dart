import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Operator/Provider/authProviderForStoreOperator.dart';
import '../../../Store Operator/modals/class.dart';
import '../../../Store Operator/native_date_monitor.dart';
import '../../Controllers/authProviderForStoreManager.dart';
import '../../Controllers/store_manager_web_controller.dart';

class RouteStoreweb extends StatefulWidget {
  String? regionId;
  RouteStoreweb({super.key, required this.regionId});

  @override
  State<RouteStoreweb> createState() => _RouteStorewebState();
}

class _RouteStorewebState extends State<RouteStoreweb> {
  @override
  void initState() {
    super.initState();

    // Start monitoring date changes
    _startDateMonitoring();

    final provider =
        Provider.of<StoreManagerWebProvider>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadRouteData();
    });
  }

  Future<void> _loadRouteData() async {
    if (!mounted) return;
    final authProvider =
        Provider.of<AuthProviderForStoreManager>(context, listen: false);
    final webProvider =
        Provider.of<StoreManagerWebProvider>(context, listen: false);

    authProvider.setRouteListLoader(true);
    try {
      print("🚀 RouteStoreweb - Fetching sales executives...");
      await webProvider.fetchSalesExecutives();

      print("🚀 RouteStoreweb - Fetching pending routes...");
      await webProvider.getStoreManagerApprovalPendingRoute(
          regionId: widget.regionId);

      print("🚀 RouteStoreweb - Fetching pending executives...");
      await webProvider.getStoreManagerApprovalPendingExecutive(
          regionId: widget.regionId);

      print("🚀 RouteStoreweb - Fetching daily closing counts...");
      await webProvider.fetchDailyClosingCounts(
          regionId: widget.regionId ?? '');
    } catch (e) {
      print("❌ Error loading route data in RouteStoreweb: $e");
    } finally {
      if (mounted) {
        authProvider.setRouteListLoader(false);
      }
    }
  }

  void _startDateMonitoring() {
    NativeDateMonitor.startMonitoring(
      onDateChanged: (type, oldDate, newDate) {
        _showDateChangeWarning(type, oldDate, newDate);
      },
    );
  }

  Widget buildWorkingDatePicker(dynamic driver) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.calendar_today, color: Colors.blue, size: 22),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Working Date',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                DateFormat('dd-MM-yyyy')
                    .format(driver.selectedDate ?? DateTime.now()),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade700,
                ),
              ),
            ],
          ),
          Spacer(),
          InkWell(
            onTap: () async {
              DateTime? pickedDate = await showDatePicker(
                context: context,
                initialDate: driver.selectedDate ?? DateTime.now(),
                firstDate: DateTime(2020),
                lastDate: DateTime.now(),
                builder: (context, child) {
                  return Theme(
                    data: Theme.of(context).copyWith(
                      colorScheme: ColorScheme.light(
                        primary: Colors.blue,
                      ),
                    ),
                    child: child!,
                  );
                },
              );

              if (pickedDate != null) {
                if (kIsWeb) {
                  _handleWebDateChange(pickedDate, driver);
                } else {
                  await _handleMobileDateChange(pickedDate, driver);
                }
              }
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Change',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 6),
                  Icon(Icons.edit_calendar, color: Colors.white, size: 18),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleWebDateChange(DateTime newDate, dynamic driver) {
    driver.updateSelectedDate(newDate);

    _showWebManualDateDialog(newDate, driver);
  }

  void _showWebManualDateDialog(
      DateTime newDate, AuthProviderForStoreOperator driver) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.info_outline,
                color: Colors.indigo,
                size: 26,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Date Changed in Web',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Working date has been set to:',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
            ),
            SizedBox(height: 14),

            /// Date Card
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.indigo.withOpacity(0.08),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  DateFormat('dd-MM-yyyy').format(newDate),
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo.shade800,
                  ),
                ),
              ),
            ),

            SizedBox(height: 18),

            /// Note Card
            Container(
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '⚠️ Note for Web Users:',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 8),
                  Text('• Working date saved in application',
                      style: TextStyle(fontSize: 13)),
                  Text('• Your computer system date will NOT change',
                      style: TextStyle(fontSize: 13)),
                  Text('• This is normal for web browsers',
                      style: TextStyle(fontSize: 13)),
                ],
              ),
            ),

            SizedBox(height: 12),

            Text(
              '💡 If you need to change your computer date manually:',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 6),

            /// System Info Card
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Windows: Settings → Time & Language → Date & Time',
                    style: TextStyle(fontSize: 11),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Mac: System Preferences → Date & Time',
                    style: TextStyle(fontSize: 11),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Linux: System Settings → Date & Time',
                    style: TextStyle(fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
        actionsPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
        actions: [
          TextButton(
            onPressed: () async {
              driver.updateSelectedDate(DateTime.now());
              Navigator.pop(context);
            },
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              driver.updateSelectedDate(DateTime.now());
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: Text(
              'Ok',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleMobileDateChange(DateTime newDate, dynamic driver) async {
    try {
      bool isRooted = await NativeDateMonitor.isDeviceRooted();

      if (!isRooted) {
        _showManualDateChangeDialog(newDate, driver);
        return;
      }

      driver.updateSelectedDate(newDate);
      bool success = await NativeDateMonitor.setSystemDate(newDate);

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '✅ Phone date updated to ${DateFormat('dd-MM-yyyy').format(newDate)}',
            ),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        _showManualDateChangeDialog(newDate, driver);
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  void _showManualDateChangeDialog(DateTime newDate, dynamic driver) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.info_outline,
                color: Colors.indigo,
                size: 26,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Manual Date Change Required',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Please change phone date manually to:',
              style: TextStyle(color: Colors.grey.shade700),
            ),
            SizedBox(height: 14),

            /// Date Card (same data)
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.indigo.withOpacity(0.08),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  DateFormat('dd-MM-yyyy').format(newDate),
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo.shade800,
                  ),
                ),
              ),
            ),

            SizedBox(height: 18),

            /// Steps Card (same text)
            Container(
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '📍 Steps:',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 6),
                  Text('1. Click "Open Settings" below'),
                  Text('2. Turn OFF "Automatic date & time"'),
                  Text(
                      '3. Set date to: ${DateFormat('dd-MM-yyyy').format(newDate)}'),
                  Text('4. Return to app'),
                ],
              ),
            ),
          ],
        ),
        actionsPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await NativeDateMonitor.openDateSettings();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: Text(
              'Open Settings',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  void _showDateChangeWarning(String type, DateTime oldDate, DateTime newDate) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          backgroundColor: Colors.white,
          title: Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.red, size: 35),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Date Changed Manually!',
                  style: TextStyle(
                    color: Colors.red.shade900,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red.shade200, width: 2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '⚠️ System date/time was changed manually from phone settings!',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.red.shade900,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Change Type: $type',
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                    ),
                    Divider(height: 15),
                    Row(
                      children: [
                        Icon(Icons.access_time,
                            size: 16, color: Colors.grey.shade700),
                        SizedBox(width: 5),
                        Text('Old: ', style: TextStyle(fontSize: 12)),
                        Expanded(
                          child: Text(
                            DateFormat('dd-MM-yyyy HH:mm:ss').format(oldDate),
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        Icon(Icons.access_time, size: 16, color: Colors.red),
                        SizedBox(width: 5),
                        Text('New: ', style: TextStyle(fontSize: 12)),
                        Expanded(
                          child: Text(
                            DateFormat('dd-MM-yyyy HH:mm:ss').format(newDate),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '⚠️ Please do NOT change phone date/time manually during duty hours. Use the app date picker instead!',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.orange.shade900,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              child: Text(
                'I Understand',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    if (!kIsWeb) {
      NativeDateMonitor.stopMonitoring();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenProviderForStoreManager>(context);
    final authProvider = context.watch<AuthProviderForStoreManager>();
    final tabProvider = context.watch<StoreManagerWebProvider>();

    print("🏗️ UI REBUILDING...");
    print("🔎 Current Loader State: ${authProvider.routeListLoader}");
    print("🔗 Provider Instance Hash: ${authProvider.hashCode}");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 2,
      initialIndex: tabProvider.selectedTabIndexForTab,
      child: Scaffold(
        backgroundColor: whiteFFFF,
        body: Container(
          padding: EdgeInsets.symmetric(
              horizontal: width / 80, vertical: width / 80),
          height: height,
          decoration: BoxDecoration(
            color: whiteFFFF,
            border: Border.all(color: greyEBEB),
          ),
          child: authProvider.routeListLoader
              ? Center(
                  child: Image.asset(
                    'assets/loading.gif',
                    scale: 3,
                  ),
                )
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 12),
                      child: Container(
                        color: Colors.white,
                        width: double.infinity,
                        child: Consumer<StoreManagerWebProvider>(
                          builder: (context, tabProvider, child) {
                            return TabBar(
                              onTap: (index) {
                                tabProvider.updateTabIndex(index);
                              },
                              indicatorColor: blue8ED0,
                              indicatorWeight: 4.0,
                              indicatorSize: TabBarIndicatorSize.tab,
                              labelColor: black1111,
                              unselectedLabelColor: Colors.grey,
                              labelStyle: TextStyle(
                                  fontSize: font18, fontWeight: wt500),
                              unselectedLabelStyle: TextStyle(
                                  fontSize: font18, fontWeight: wt500),
                              dividerColor: Colors.transparent,
                              isScrollable: false,
                              tabs: const [
                                Tab(text: 'Route'),
                                Tab(text: 'Sales Executive'),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                    sizedBoxHT10,
                    Consumer<AuthProviderForStoreOperator>(
                        builder: (context, driver, child) {
                      return buildWorkingDatePicker(driver);
                    }),
                    Expanded(
                      child: TabBarView(
                        children: [
                          RouteListManager(
                            regionId: widget.regionId,
                          ),
                          ExecutiveListManager(),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

// RouteList..................

final TextEditingController routeSearchController = TextEditingController();
final ValueNotifier<List<StockTransferClass>> routeFilteredListNotifier =
    ValueNotifier<List<StockTransferClass>>([]);

class RouteListManager extends StatelessWidget {
  String? regionId;
  RouteListManager({Key? key, this.regionId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // final TextEditingController searchController = TextEditingController();
    // final ValueNotifier<List<StockTransferClass>> filteredListNotifier =
    // ValueNotifier<List<StockTransferClass>>([]);

    return Consumer<DashboardScreenProviderForStoreManager>(
        builder: (context2, value2, child) {
      return Consumer<StoreManagerWebProvider>(
        builder: (context, value3, child) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (routeSearchController.text.isEmpty) {
              routeFilteredListNotifier.value =
                  value3.storeManagerAprovePendingListRoute;
            }
          });
          int closedRoutesCount = 0;
          int pendingRoutesCount = 0;
          for (var item in value3.storeManagerAprovePendingListRoute) {
            int pCount = value3.routePendingCount[item.routeNumber] ?? 0;
            int cCount = value3.routeClosedCount[item.routeNumber] ?? 0;
            if (pCount > 0) {
              pendingRoutesCount++;
            } else if (cCount > 0) {
              closedRoutesCount++;
            }
          }

          return Column(
            children: [
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: LinearGradient(
                      colors: [
                        Color.fromRGBO(44, 63, 157, 1), // First color
                        Color.fromRGBO(0, 127, 230, 1), // Second color
                      ],
                      begin: Alignment.topLeft, // Gradient starting point
                      end: Alignment.bottomRight, // Gradient ending point
                    ),
                  ),
                  child: Column(
                    children: [
                      FittedBox(
                        child: Text_Widget(
                          text: "Store Status",
                          fontSize: 20,
                          fontweight: wt500,
                          color: whiteFFFF,
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        height: 0.5,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color.fromRGBO(255, 255, 255, 0), // Pure white
                              Color.fromRGBO(
                                  245, 245, 245, 1), // Slightly off-white
                              Color.fromRGBO(
                                  235, 235, 235, 0), // Light grayish-white
                            ],
                            stops: [
                              0.0,
                              0.5,
                              1.0
                            ], // Color stops for equal distribution
                            begin: Alignment.topLeft, // Gradient starts here
                            end: Alignment.bottomRight, // Gradient ends here
                          ),
                        ),
                      ),
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                routeFilteredListNotifier.value =
                                    value3.storeManagerAprovePendingListRoute;
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 18),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(12)),
                                child: Column(
                                  children: [
                                    ShaderMask(
                                      shaderCallback: (bounds) =>
                                          LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 5, 150, 253), // First color
                                          Color.fromARGB(
                                              255, 0, 127, 230), // Second color
                                          Color.fromARGB(
                                              255, 0, 117, 225) // Light green
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(0.0, 0.0,
                                              bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: FittedBox(
                                        child: Text_Widget(
                                          text:
                                              "${value3.storeManagerAprovePendingListRoute.length} ",
                                          fontSize: font24,
                                          fontweight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      height: 0.5,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.white, Colors.grey[300]!,
                                            Colors.white // Light grayish-white
                                          ],
                                          stops: [
                                            0.0,
                                            0.5,
                                            1.0
                                          ], // Color stops for equal distribution
                                          begin: Alignment
                                              .topLeft, // Gradient starts here
                                          end: Alignment
                                              .bottomRight, // Gradient ends here
                                        ),
                                      ),
                                    ),
                                    ShaderMask(
                                      shaderCallback: (bounds) =>
                                          LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 5, 150, 253), // First color
                                          Color.fromARGB(
                                              255, 0, 127, 230), // Second color
                                          Color.fromARGB(
                                              255, 0, 117, 225), // Light green
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(0.0, 0.0,
                                              bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: FittedBox(
                                        child: Text_Widget(
                                          text: "Total Routes",
                                          fontSize: font10,
                                          fontweight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                routeFilteredListNotifier.value = value3
                                    .storeManagerAprovePendingListRoute
                                    .where((item) {
                                  int pCount = value3.routePendingCount[
                                          item.routeNumber] ??
                                      0;
                                  int cCount = value3
                                          .routeClosedCount[item.routeNumber] ??
                                      0;
                                  return pCount == 0 && cCount > 0;
                                }).toList();
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 18),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(12)),
                                child: Column(
                                  children: [
                                    ShaderMask(
                                      shaderCallback: (bounds) =>
                                          LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 0, 207, 117), // First color
                                          Color.fromARGB(
                                              255, 0, 188, 94), // Second color
                                          Color.fromARGB(
                                              255, 0, 158, 45), // Light green
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(0.0, 0.0,
                                              bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: Text_Widget(
                                        text: closedRoutesCount.toString(),
                                        fontSize: font24,
                                        fontweight: FontWeight.w800,
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      height: 0.5,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.white, Colors.grey[300]!,
                                            Colors.white // Light grayish-white
                                          ],
                                          stops: [
                                            0.0,
                                            0.5,
                                            1.0
                                          ], // Color stops for equal distribution
                                          begin: Alignment
                                              .topLeft, // Gradient starts here
                                          end: Alignment
                                              .bottomRight, // Gradient ends here
                                        ),
                                      ),
                                    ),
                                    ShaderMask(
                                      shaderCallback: (bounds) =>
                                          LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 0, 207, 117), // First color
                                          Color.fromARGB(
                                              255, 0, 188, 94), // Second color
                                          Color.fromARGB(
                                              255, 0, 158, 45), // Light green
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(0.0, 0.0,
                                              bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: FittedBox(
                                        child: Text_Widget(
                                          text: "Closed",
                                          fontSize: font10,
                                          fontweight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                routeFilteredListNotifier.value = value3
                                    .storeManagerAprovePendingListRoute
                                    .where((item) {
                                  int pCount = value3.routePendingCount[
                                          item.routeNumber] ??
                                      0;
                                  return pCount > 0;
                                }).toList();
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 4),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(12)),
                                child: Column(
                                  children: [
                                    ShaderMask(
                                      shaderCallback: (bounds) =>
                                          LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 255, 0, 0), // Red color
                                          Color.fromARGB(
                                              255, 220, 0, 0), // Darker Red
                                          Color.fromARGB(255, 200, 0,
                                              0), // Even Darker Red
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(0.0, 0.0,
                                              bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: FittedBox(
                                        child: Text_Widget(
                                          text: pendingRoutesCount
                                              .toString(), // Pending count
                                          fontSize: font24,
                                          fontweight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      height: 0.5,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.white,
                                            Colors.grey[300]!,
                                            Colors.white
                                          ],
                                          stops: [
                                            0.0,
                                            0.5,
                                            1.0
                                          ], // Color stops for equal distribution
                                          begin: Alignment
                                              .topLeft, // Gradient starts here
                                          end: Alignment
                                              .bottomRight, // Gradient ends here
                                        ),
                                      ),
                                    ),
                                    ShaderMask(
                                      shaderCallback: (bounds) =>
                                          LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 255, 0, 0), // Red color
                                          Color.fromARGB(
                                              255, 220, 0, 0), // Darker Red
                                          Color.fromARGB(255, 200, 0,
                                              0), // Even Darker Red
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(0.0, 0.0,
                                              bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: FittedBox(
                                        child: Text_Widget(
                                          text: "Pending",
                                          fontSize: font10,
                                          fontweight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.withOpacity(0.34)),
                  ),
                  child: TextField(
                    controller: routeSearchController,
                    decoration: InputDecoration(
                      hintText: "Search Routes",
                      prefixIcon: Icon(Icons.search),
                      suffixIcon: ValueListenableBuilder<TextEditingValue>(
                        valueListenable: routeSearchController,
                        builder: (context, value, child) {
                          return value.text.isNotEmpty
                              ? IconButton(
                                  icon: Icon(Icons.close, color: Colors.grey),
                                  onPressed: () {
                                    routeSearchController.clear();
                                    FocusScope.of(context).unfocus();
                                    routeFilteredListNotifier.value = value3
                                        .storeManagerAprovePendingListRoute;
                                  },
                                )
                              : SizedBox();
                        },
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 12),
                    ),
                    onChanged: (query) {
                      if (query.isEmpty) {
                        routeFilteredListNotifier.value =
                            value3.storeManagerAprovePendingListRoute;
                      } else {
                        routeFilteredListNotifier.value = value3
                            .storeManagerAprovePendingListRoute
                            .where((item) =>
                                item.routeNumber
                                    ?.toLowerCase()
                                    .contains(query.toLowerCase()) ==
                                true)
                            .toList();
                      }
                    },
                  ),
                ),
              ),
              sizedBoxHT10,
              value3.isLoadingRoutes
                  ? const Center(child: CircularProgressIndicator())
                  : value3.storeManagerAprovePendingListRoute.isEmpty
                      ? const Text('No Routes')
                      : ValueListenableBuilder<List<StockTransferClass>>(
                          valueListenable: routeFilteredListNotifier,
                          builder: (context, filteredList, child) {
                            return value3.isClickedLoading
                                ? const Center(
                                    child: CircularProgressIndicator())
                                : Expanded(
                                    child: Column(
                                      children: [
                                        Expanded(
                                          child: ListView.builder(
                                            shrinkWrap: true,
                                            itemCount: (filteredList.length >
                                                    (value3.routeCurrentPage +
                                                            1) *
                                                        value3
                                                            .routePaginationLimit)
                                                ? (value3.routeCurrentPage +
                                                        1) *
                                                    value3.routePaginationLimit
                                                : filteredList.length,
                                            physics:
                                                const BouncingScrollPhysics(),
                                            itemBuilder: (context, index) {
                                              final item = filteredList[index];
                                              final String status =
                                                  item.dailyClosingStatus ?? "";

                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    bottom: 10),
                                                child: Consumer<
                                                        DbProviderForStoreOperator>(
                                                    builder: (context2, value4,
                                                        child) {
                                                  int pendingCount = value3
                                                              .routePendingCount[
                                                          item.routeNumber] ??
                                                      0;
                                                  int closedCount = value3
                                                              .routeClosedCount[
                                                          item.routeNumber] ??
                                                      0;

                                                  String displayStatus = '';
                                                  if (pendingCount > 0) {
                                                    displayStatus = "Pending";
                                                  } else if (closedCount > 0) {
                                                    displayStatus = "Closed";
                                                  }

                                                  Color statusColor =
                                                      Colors.red;
                                                  if (displayStatus ==
                                                      "Closed") {
                                                    statusColor = Colors.green;
                                                  } else if (displayStatus ==
                                                      "Pending") {
                                                    statusColor = Colors.red;
                                                  }
                                                  return InkWell(
                                                    onTap: () async {
                                                      final provider = Provider
                                                          .of<DashboardScreenProviderForStoreManager>(
                                                              context,
                                                              listen: false);
                                                      value3.setSelectedRouteee(
                                                          item);

                                                      print(
                                                          "Route selected in ListView: ${item.routeNumber}");
                                                      print(
                                                          "what youndo : ${item.regionId}");

                                                      value3.setSelectedRoute(
                                                        item.routeNumber ?? "",
                                                      );
                                                      value3.setSelectedRouteId(
                                                          item.routeId ?? "");

                                                      if (item.routeNumber !=
                                                          null) {
                                                        value3.fetchRouteStocks(
                                                            item.routeNumber ??
                                                                "");
                                                        value3.fetchDamageData(
                                                            item.routeNumber ??
                                                                "");
                                                        value4.getOperatorSpecialOrders(
                                                            item.routeNumber ??
                                                                "");
                                                        value4.getExcessShortageData(
                                                            item.routeNumber ??
                                                                "");
                                                      }

                                                      if (item.dailyClosingStatus ==
                                                          "YES") {
                                                        provider.fetchDailyFinalClosingCountsStoreManager(
                                                            routeNumber:
                                                                item.routeNumber ??
                                                                    '');
                                                        provider
                                                            .fetchAllStockTransferData(
                                                          routeNumber:
                                                              item.routeNumber ??
                                                                  '',
                                                        );

                                                        // provider.fetchDailyFinalClosingCountsStoreManager(routeNumber: item.routeNumber??'');
                                                        // provider.fetchDailyFinalProductsDetailsStoreManager(routeNumber: item.routeNumber??'');
                                                        value2.showDailyClosingPageSecond(
                                                            regionId: regionId,
                                                            route:
                                                                item.routeNumber ??
                                                                    "");
                                                      } else {
                                                        value2.showRouteBottleStoreWebScreen(
                                                            executive: false,
                                                            routeNumber:
                                                                item.routeNumber ??
                                                                    "",
                                                            passRouteId:
                                                                item.routeId ??
                                                                    "",
                                                            selectedDriverId: item
                                                                .transferToExecutiveId);
                                                        print(
                                                            "Route Tapped id: ${item.routeId}");
                                                        print(
                                                            "Route addedBy id: ${item.addedBy}");
                                                        print(
                                                            "Route addedBy id: ${item.addedBy}");
                                                        print(
                                                            "Route transferToExecutiveId id: ${item.transferToExecutiveId}");
                                                      }
                                                    },
                                                    child: Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                              bottom: 5,
                                                              left: 2,
                                                              right: 2),
                                                      height: 48,
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 16),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        boxShadow: const [
                                                          BoxShadow(
                                                            color: Color(
                                                                0x0F000000),
                                                            offset:
                                                                Offset(0, 1),
                                                            blurRadius: 16,
                                                            spreadRadius: 0,
                                                          ),
                                                        ],
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12),
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          CircleAvatar(
                                                            radius: 14,
                                                            backgroundColor:
                                                                const Color(
                                                                    0x26008ED0),
                                                            child: Image.asset(
                                                              "assets/icons/route-03New.png",
                                                              scale: 4,
                                                              color: black0000,
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                              width: 8),
                                                          Text_Widget(
                                                            text: item
                                                                .routeNumber
                                                                .toString(),
                                                            fontSize: font14,
                                                            fontweight:
                                                                FontWeight.w500,
                                                          ),
                                                          const Spacer(),
                                                          displayStatus.isEmpty
                                                              ? SizedBox()
                                                              : Text_Widget(
                                                                  text:
                                                                      displayStatus,
                                                                  fontSize:
                                                                      font12,
                                                                  fontweight:
                                                                      FontWeight
                                                                          .w600,
                                                                  color:
                                                                      statusColor,
                                                                ),
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                }),
                                              );
                                            },
                                          ),
                                        ),
                                        if (filteredList.length >
                                            (value3.routeCurrentPage + 1) *
                                                value3.routePaginationLimit)
                                          Padding(
                                            padding: const EdgeInsets.all(16.0),
                                            child: Center(
                                              child: value3.isLoadingMoreRoutes
                                                  ? CircularProgressIndicator()
                                                  : InkWell(
                                                      onTap: () {
                                                        value3.loadMoreRoutes();
                                                      },
                                                      child: Container(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal: 20,
                                                                vertical: 5),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: blue3598,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(12),
                                                        ),
                                                        child: Text_Widget(
                                                          text: "Load More",
                                                          color: Colors.white,
                                                          fontSize: font13,
                                                          fontweight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                    ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  );
                          }),
            ],
          );
        },
      );
    });
  }
}

// Executive list .....

final TextEditingController executiveSearchController = TextEditingController();
final ValueNotifier<List<StockTransferClass>> executiveFilteredListNotifier =
    ValueNotifier<List<StockTransferClass>>([]);

class ExecutiveListManager extends StatelessWidget {
  String? regionId;
  ExecutiveListManager({Key? key, this.regionId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // final TextEditingController searchController = TextEditingController();
    // final ValueNotifier<List<StockTransferClass>> filteredListNotifier =
    //     ValueNotifier<List<StockTransferClass>>([]);
    return Consumer<DashboardScreenProviderForStoreManager>(
        builder: (context2, value2, child) {
      return Consumer<StoreManagerWebProvider>(
        builder: (context, value3, child) {
          // if (filteredListNotifier.value.isEmpty) {
          //   filteredListNotifier.value =
          //       value3.storeManagerAprovePendingListExecutive;
          // }

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (executiveSearchController.text.isEmpty) {
              executiveFilteredListNotifier.value =
                  value3.storeManagerAprovePendingListExecutive;
            }
          });
          int closedExecutivesCount = 0;
          int pendingExecutivesCount = 0;
          for (var item in value3.storeManagerAprovePendingListExecutive) {
            int pCount =
                value3.executivePendingCount[item.transferToExecutiveId] ?? 0;
            int cCount =
                value3.executiveClosedCount[item.transferToExecutiveId] ?? 0;
            if (pCount > 0) {
              pendingExecutivesCount++;
            } else if (cCount > 0) {
              closedExecutivesCount++;
            }
          }

          return Column(
            children: [
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: LinearGradient(
                      colors: [
                        Color.fromRGBO(44, 63, 157, 1), // First color
                        Color.fromRGBO(0, 127, 230, 1), // Second color
                      ],
                      begin: Alignment.topLeft, // Gradient starting point
                      end: Alignment.bottomRight, // Gradient ending point
                    ),
                  ),
                  child: Column(
                    children: [
                      FittedBox(
                        child: Text_Widget(
                          text: "Store Status",
                          fontSize: 20,
                          fontweight: wt500,
                          color: whiteFFFF,
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        height: 0.5,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color.fromRGBO(255, 255, 255, 0), // Pure white
                              Color.fromRGBO(
                                  245, 245, 245, 1), // Slightly off-white
                              Color.fromRGBO(
                                  235, 235, 235, 0), // Light grayish-white
                            ],
                            stops: [
                              0.0,
                              0.5,
                              1.0
                            ], // Color stops for equal distribution
                            begin: Alignment.topLeft, // Gradient starts here
                            end: Alignment.bottomRight, // Gradient ends here
                          ),
                        ),
                      ),
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                executiveFilteredListNotifier.value = value3
                                    .storeManagerAprovePendingListExecutive;
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 18),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(12)),
                                child: Column(
                                  children: [
                                    ShaderMask(
                                      shaderCallback: (bounds) =>
                                          LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 5, 150, 253), // First color
                                          Color.fromARGB(
                                              255, 0, 127, 230), // Second color
                                          Color.fromARGB(
                                              255, 0, 117, 225) // Light green
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(0.0, 0.0,
                                              bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: FittedBox(
                                        child: Text_Widget(
                                          text:
                                              "${value3.storeManagerAprovePendingListExecutive.length} ",
                                          fontSize: font24,
                                          fontweight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      height: 0.5,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.white, Colors.grey[300]!,
                                            Colors.white // Light grayish-white
                                          ],
                                          stops: [
                                            0.0,
                                            0.5,
                                            1.0
                                          ], // Color stops for equal distribution
                                          begin: Alignment
                                              .topLeft, // Gradient starts here
                                          end: Alignment
                                              .bottomRight, // Gradient ends here
                                        ),
                                      ),
                                    ),
                                    ShaderMask(
                                      shaderCallback: (bounds) =>
                                          LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 5, 150, 253), // First color
                                          Color.fromARGB(
                                              255, 0, 127, 230), // Second color
                                          Color.fromARGB(
                                              255, 0, 117, 225), // Light green
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(0.0, 0.0,
                                              bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: FittedBox(
                                        child: Text_Widget(
                                          text: "Total Executives",
                                          fontSize: font10,
                                          fontweight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                executiveFilteredListNotifier.value = value3
                                    .storeManagerAprovePendingListExecutive
                                    .where((item) {
                                  int pCount = value3.executivePendingCount[
                                          item.transferToExecutiveId] ??
                                      0;
                                  int cCount = value3.executiveClosedCount[
                                          item.transferToExecutiveId] ??
                                      0;
                                  return pCount == 0 && cCount > 0;
                                }).toList();
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 18),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(12)),
                                child: Column(
                                  children: [
                                    ShaderMask(
                                      shaderCallback: (bounds) =>
                                          LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 0, 207, 117), // First color
                                          Color.fromARGB(
                                              255, 0, 188, 94), // Second color
                                          Color.fromARGB(
                                              255, 0, 158, 45), // Light green
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(0.0, 0.0,
                                              bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: Text_Widget(
                                        text: closedExecutivesCount.toString(),
                                        fontSize: font24,
                                        fontweight: FontWeight.w800,
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      height: 0.5,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.white, Colors.grey[300]!,
                                            Colors.white // Light grayish-white
                                          ],
                                          stops: [
                                            0.0,
                                            0.5,
                                            1.0
                                          ], // Color stops for equal distribution
                                          begin: Alignment
                                              .topLeft, // Gradient starts here
                                          end: Alignment
                                              .bottomRight, // Gradient ends here
                                        ),
                                      ),
                                    ),
                                    ShaderMask(
                                      shaderCallback: (bounds) =>
                                          LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 0, 207, 117), // First color
                                          Color.fromARGB(
                                              255, 0, 188, 94), // Second color
                                          Color.fromARGB(
                                              255, 0, 158, 45), // Light green
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(0.0, 0.0,
                                              bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: FittedBox(
                                        child: Text_Widget(
                                          text: "Closed",
                                          fontSize: font10,
                                          fontweight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                executiveFilteredListNotifier.value = value3
                                    .storeManagerAprovePendingListExecutive
                                    .where((item) {
                                  int pCount = value3.executivePendingCount[
                                          item.transferToExecutiveId] ??
                                      0;
                                  return pCount > 0;
                                }).toList();
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 4),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(12)),
                                child: Column(
                                  children: [
                                    ShaderMask(
                                      shaderCallback: (bounds) =>
                                          LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 255, 0, 0), // Red color
                                          Color.fromARGB(
                                              255, 220, 0, 0), // Darker Red
                                          Color.fromARGB(255, 200, 0,
                                              0), // Even Darker Red
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(0.0, 0.0,
                                              bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: FittedBox(
                                        child: Text_Widget(
                                          text:
                                              pendingExecutivesCount.toString(),
                                          fontSize: font24,
                                          fontweight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      height: 0.5,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.white,
                                            Colors.grey[300]!,
                                            Colors.white
                                          ],
                                          stops: [
                                            0.0,
                                            0.5,
                                            1.0
                                          ], // Color stops for equal distribution
                                          begin: Alignment
                                              .topLeft, // Gradient starts here
                                          end: Alignment
                                              .bottomRight, // Gradient ends here
                                        ),
                                      ),
                                    ),
                                    ShaderMask(
                                      shaderCallback: (bounds) =>
                                          LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 255, 0, 0), // Red color
                                          Color.fromARGB(
                                              255, 220, 0, 0), // Darker Red
                                          Color.fromARGB(255, 200, 0,
                                              0), // Even Darker Red
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(0.0, 0.0,
                                              bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: FittedBox(
                                        child: Text_Widget(
                                          text: "Pending",
                                          fontSize: font10,
                                          fontweight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.withOpacity(0.34)),
                  ),
                  child: TextField(
                    controller: executiveSearchController,
                    decoration: InputDecoration(
                      hintText: "Search Executive",
                      prefixIcon: Icon(Icons.search),
                      suffixIcon: ValueListenableBuilder<TextEditingValue>(
                        valueListenable: executiveSearchController,
                        builder: (context, value, child) {
                          return value.text.isNotEmpty
                              ? IconButton(
                                  icon: Icon(Icons.close, color: Colors.grey),
                                  onPressed: () {
                                    executiveSearchController.clear();
                                    FocusScope.of(context).unfocus();
                                    // Update with proper type casting
                                    executiveFilteredListNotifier.value =
                                        List<StockTransferClass>.from(value3
                                            .storeManagerAprovePendingListExecutive);
                                  },
                                )
                              : SizedBox();
                        },
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 12),
                    ),
                    onChanged: (query) {
                      if (query.isEmpty) {
                        executiveFilteredListNotifier.value =
                            value3.storeManagerAprovePendingListExecutive;
                      } else {
                        executiveFilteredListNotifier.value = value3
                            .storeManagerAprovePendingListExecutive
                            .where((item) =>
                                item.executiveName
                                        ?.toLowerCase()
                                        .contains(query.toLowerCase()) ==
                                    true ||
                                item.routeNumber
                                        ?.toLowerCase()
                                        .contains(query.toLowerCase()) ==
                                    true)
                            .toList();
                      }
                    },
                  ),
                ),
              ),
              sizedBoxHT10,
              value3.storeManagerAprovePendingListExecutive.isEmpty
                  ? const Text("No Executive")
                  : ValueListenableBuilder<List<StockTransferClass>>(
                      valueListenable: executiveFilteredListNotifier,
                      builder: (context, filteredList, child) {
                        return value3.isClickedLoading
                            ? const Center(
                                child:
                                    CircularProgressIndicator()) // Show indicator
                            : Expanded(
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        itemCount: (filteredList.length >
                                                (value3.executiveCurrentPage +
                                                        1) *
                                                    value3
                                                        .executivePaginationLimit)
                                            ? (value3.executiveCurrentPage +
                                                    1) *
                                                value3.executivePaginationLimit
                                            : filteredList.length,
                                        physics: const BouncingScrollPhysics(),
                                        itemBuilder: (context, index) {
                                          final item = filteredList[index];
                                          print(
                                              "Building item at index $index: ${item.executiveName}");

                                          return Consumer<
                                                  StoreManagerWebProvider>(
                                              builder:
                                                  (context, value3, child) {
                                            int pendingCount = value3
                                                        .executivePendingCount[
                                                    item.transferToExecutiveId] ??
                                                0;
                                            int closedCount = value3
                                                        .executiveClosedCount[
                                                    item.transferToExecutiveId] ??
                                                0;

                                            String displayStatus = '';
                                            if (pendingCount > 0) {
                                              displayStatus = "Pending";
                                            } else if (closedCount > 0) {
                                              displayStatus = "Closed";
                                            }

                                            Color statusColor =
                                                displayStatus == "Closed"
                                                    ? Colors.green
                                                    : Colors.red;
                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                  bottom: 10),
                                              child: InkWell(
                                                onTap: () async {
                                                  final provider = Provider.of<
                                                          DashboardScreenProviderForStoreManager>(
                                                      context,
                                                      listen: false);
                                                  final store = Provider.of<
                                                          DbProviderForStoreOperator>(
                                                      context,
                                                      listen: false);
                                                  // print("Selected Executive ID: ${item.transferToExecutiveId}");
                                                  value3.fetchDamageDataExe(
                                                      item.transferToExecutiveId ??
                                                          "");
                                                  value3
                                                      .setSelectedExecutiveName(
                                                          item);
                                                  final String executiveName =
                                                      item.executiveName ?? "";
                                                  final String executiveId =
                                                      item.transferToExecutiveId ??
                                                          "";
                                                  await value3
                                                      .fetchExecutiveStocks(
                                                          executiveId);
                                                  print(
                                                      "Selected Executive Name: $executiveName");
                                                  print(
                                                      "Selected Executive Id: $executiveId");
                                                  if (item.dailyClosingStatus ==
                                                      "YES") {
                                                    provider
                                                        .fetchDailyFinalClosingCountsExecutive(
                                                      executive:
                                                          item.transferToExecutiveId ??
                                                              "",
                                                    );
                                                    provider
                                                        .fetchAllStockTransferDataExe(
                                                      executiveId:
                                                          item.transferToExecutiveId ??
                                                              "",
                                                    );
                                                    value2
                                                        .showDailyClosingPageSecond(
                                                      executiveName:
                                                          executiveName,
                                                      regionId: regionId,
                                                      executive: true,
                                                    );
                                                  } else {
                                                    store.getExcessShortageDataExe(
                                                        item.transferToExecutiveId ??
                                                            "");
                                                    value2
                                                        .showRouteBottleStoreWebScreen(
                                                      executive: true,
                                                      executiveName:
                                                          executiveName,
                                                      exeId:
                                                          item.transferToExecutiveId ??
                                                              "",
                                                    );
                                                  }
                                                },
                                                child: Container(
                                                  margin: const EdgeInsets.only(
                                                      bottom: 5,
                                                      left: 2,
                                                      right: 2),
                                                  height: 48,
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 16),
                                                  decoration: BoxDecoration(
                                                    color: whiteFFFF,
                                                    boxShadow: const [
                                                      BoxShadow(
                                                        color:
                                                            Color(0x0F000000),
                                                        offset: Offset(0, 1),
                                                        blurRadius: 10,
                                                        spreadRadius: 0,
                                                      ),
                                                    ],
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      CircleAvatar(
                                                        radius: 14,
                                                        backgroundColor:
                                                            const Color(
                                                                0x26008ED0),
                                                        child: Image.asset(
                                                          "assets/icons/route-03New.png",
                                                          scale: 4,
                                                          color: black0000,
                                                        ),
                                                      ),
                                                      const SizedBox(width: 8),
                                                      Text_Widget(
                                                        text:
                                                            item.executiveName ??
                                                                "noName",
                                                        fontSize: font14,
                                                        fontweight:
                                                            FontWeight.w500,
                                                      ),
                                                      const Spacer(),
                                                      displayStatus.isEmpty
                                                          ? SizedBox()
                                                          : Text_Widget(
                                                              text:
                                                                  displayStatus,
                                                              fontSize: font12,
                                                              fontweight:
                                                                  FontWeight
                                                                      .w600,
                                                              color:
                                                                  statusColor,
                                                            ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          });
                                        },
                                      ),
                                    ),
                                    if (filteredList.length >
                                        (value3.executiveCurrentPage + 1) *
                                            value3.executivePaginationLimit)
                                      Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Center(
                                          child: value3.isLoadingMoreExecutives
                                              ? CircularProgressIndicator()
                                              : InkWell(
                                                  onTap: () {
                                                    value3.loadMoreExecutives();
                                                  },
                                                  child: Container(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 20,
                                                            vertical: 5),
                                                    decoration: BoxDecoration(
                                                      color: blue3598,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                    ),
                                                    child: Text_Widget(
                                                      text: "Load More",
                                                      color: Colors.white,
                                                      fontSize: font13,
                                                      fontweight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                ),
                                        ),
                                      ),
                                  ],
                                ),
                              );
                      }),
            ],
          );
        },
      );
    });
  }
}
