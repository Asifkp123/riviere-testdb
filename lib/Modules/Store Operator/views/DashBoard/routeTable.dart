import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../Provider/DbProviderForStoreOperator.dart';


class RouteStatsTablePage extends StatefulWidget {
  const RouteStatsTablePage({Key? key}) : super(key: key);

  @override
  State<RouteStatsTablePage> createState() => _RouteStatsTablePageState();
}
class _RouteStatsTablePageState extends State<RouteStatsTablePage> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<DbProviderForStoreOperator>(context, listen: false).fetchRouteDataForTable();
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    const Color whiteFFFF = Color(0xFFFFFFFF);
    const Color whiteF7F7 = Color(0xFFF7F7F7);
    const Color blue0099 = Color(0xFF0099CC);
    const Color grey5454 = Color(0xFF545454);

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        toolbarHeight: height / 12.7,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios, size: 15),
        ),
        title: Center(
          child: Text(
            "Daily Closing",
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        actions: const [
          SizedBox(width: 48),
        ],
      ),
      body: SafeArea(
        child: Consumer<DbProviderForStoreOperator>(
          builder: (context, provider, child) {
            if (provider.isLoading) {
              return  Center(
                  child:  Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale:5,)),
              );
            }
            if (provider.routeStatsList.isEmpty) {
              return Center(
                child: Text(
                  "No routes found",
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: grey5454,
                  ),
                ),
              );
            }
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Card(
                  // elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    children: [
                      // Header Row
                      Container(
                        height: 50,
                        child: Row(
                          children: [
                            _buildHeaderCell("Route", flex: 2),
                            _buildHeaderCell("Total\nLoaded", flex: 2),
                            _buildHeaderCell("Total\nReturned", flex: 2),
                            _buildHeaderCell("Damage", flex: 2),
                            _buildHeaderCell("Empty\nBottles", flex: 2),
                          ],
                        ),
                      ),
        
                      // Data Rows
                      ...provider.routeStatsList.map((route) {
                        return Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            border: Border(
                              left: BorderSide(color: Colors.grey.shade300, width: 1.0),
                              right: BorderSide(color: Colors.grey.shade300, width: 1.0),
                              bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
                            ),
                          ),
                          child: Row(
                            children: [
                              _buildDataCell(route.routeNumber, flex: 2, isRoute: true),
                              _buildDataCell(route.totalLoaded.toString(), flex: 2),
                              _buildDataCell(route.totalReturned.toString(), flex: 2),
                              _buildDataCell(route.damage.toString(), flex: 2),
                              _buildDataCell(route.emptyBottles.toString(), flex: 2),
                            ],
                          ),
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeaderCell(String text, {required int flex}) {
    const Color blue0099 = Color(0xFF0099CC);

    return Expanded(
      flex: flex,
      child: Container(
        color: blue0099,
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14.0,
            ),
          ),
        ),
      ),
    );
  }


  Widget _buildDataCell(String text, {required int flex, bool isRoute = false}) {
    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        decoration: BoxDecoration(
          border: Border(
            right: BorderSide(
              color: Colors.grey.shade300,
              width: 1.0,
            ),
          ),
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isRoute ? FontWeight.w600 : FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}


class RouteStatsTablePageManager extends StatefulWidget {
  final String regionId;
  const RouteStatsTablePageManager({
    Key? key,
    required this.regionId
  }) : super(key: key);

  @override
  State<RouteStatsTablePageManager> createState() => _RouteStatsTablePageManagerState();
}
class _RouteStatsTablePageManagerState extends State<RouteStatsTablePageManager> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<DbProviderForStoreOperator>(context, listen: false).fetchRouteDataForTableManager(widget.regionId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    const Color whiteFFFF = Color(0xFFFFFFFF);
    const Color whiteF7F7 = Color(0xFFF7F7F7);
    const Color blue0099 = Color(0xFF0099CC);
    const Color grey5454 = Color(0xFF545454);

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        toolbarHeight: height / 12.7,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios, size: 15),
        ),
        title: Center(
          child: Text(
            "Daily Closing",
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        actions: const [
          SizedBox(width: 48),
        ],
      ),
      body: SafeArea(
        child: Consumer<DbProviderForStoreOperator>(
          builder: (context, provider, child) {
            if (provider.isLoading) {
              return  Center(
                child:  Center(child: CircularProgressIndicator()),
              );
            }

            if (provider.routeStatsList.isEmpty) {
              return Center(
                child: Text(
                  "No routes found",
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: grey5454,
                  ),
                ),
              );
            }

            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Card(
                  // elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    children: [
                      // Header Row
                      Container(
                        height: 50,
                        child: Row(
                          children: [
                            _buildHeaderCell("Route", flex: 2),
                            _buildHeaderCell("Total\nLoaded", flex: 2),
                            _buildHeaderCell("Total\nReturned", flex: 2),
                            _buildHeaderCell("Damage", flex: 2),
                            _buildHeaderCell("Empty\nBottles", flex: 2),
                          ],
                        ),
                      ),

                      // Data Rows
                      ...provider.routeStatsList.map((route) {
                        return Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            border: Border(
                              left: BorderSide(color: Colors.grey.shade300, width: 1.0),
                              right: BorderSide(color: Colors.grey.shade300, width: 1.0),
                              bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
                            ),
                          ),
                          child: Row(
                            children: [
                              _buildDataCell(route.routeNumber, flex: 2, isRoute: true),
                              _buildDataCell(route.totalLoaded.toString(), flex: 2),
                              _buildDataCell(route.totalReturned.toString(), flex: 2),
                              _buildDataCell(route.damage.toString(), flex: 2),
                              _buildDataCell(route.emptyBottles.toString(), flex: 2),
                            ],
                          ),
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeaderCell(String text, {required int flex}) {
    const Color blue0099 = Color(0xFF0099CC);

    return Expanded(
      flex: flex,
      child: Container(
        color: blue0099,
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14.0,
            ),
          ),
        ),
      ),
    );
  }


  Widget _buildDataCell(String text, {required int flex, bool isRoute = false}) {
    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        decoration: BoxDecoration(
          border: Border(
            right: BorderSide(
              color: Colors.grey.shade300,
              width: 1.0,
            ),
          ),
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isRoute ? FontWeight.w600 : FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
