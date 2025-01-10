import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';

class Region {
  final String name;
  final bool isSelected;
  final Color color;
  final int index;
  final DateTime? lastClickTime;

  Region({
    required this.name,
    this.isSelected = false,
    this.color = Colors.transparent,
    required this.index,
    this.lastClickTime,
  });

  Region copyWith({
    String? name,
    bool? isSelected,
    Color? color,
    int? index,
    DateTime? lastClickTime,
  }) {
    return Region(
      name: name ?? this.name,
      isSelected: isSelected ?? this.isSelected,
      color: color ?? this.color,
      index: index ?? this.index,
      lastClickTime: lastClickTime ?? this.lastClickTime,
    );
  }
}

class RegionProvider extends ChangeNotifier {
  List<Region> _regions = [
    Region(name: 'All', index: 0),
    Region(name: 'Dubai', index: 1),
    Region(name: 'Abu Dhabi', index: 2),
    Region(name: 'Al Ain', index: 3),
    Region(name: 'Sharjah', index: 4),
    Region(name: 'Ajman', index: 5),
  ];

  List<Region> get regions => _regions;

  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;

  void selectRegion(int index) {
    _selectedIndex = index;
    final now = DateTime.now();

    _regions = _regions.map((region) {
      if (region.index == index) {
        return region.copyWith(
          isSelected: true,
          color: Colors.blueAccent,
          lastClickTime: now,
        );
      } else {
        return region.copyWith(
          isSelected: false,
          color: Colors.transparent,
          lastClickTime: null,
        );
      }
    }).toList();

    notifyListeners();
  }

  String getTimeSinceLastClick(int index) {
    final region = _regions[index];
    if (region.lastClickTime == null) return '';

    final difference = DateTime.now().difference(region.lastClickTime!);
    return '${difference.inSeconds}s ago';
  }
}

class RegionSelection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<RegionProvider>(
      builder: (context, regionProvider, child) {
        return Container(
          height: 80, // Increased height to accommodate time display
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: regionProvider.regions.length,
            itemBuilder: (context, index) {
              final region = regionProvider.regions[index];
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: () {
                        regionProvider.selectRegion(region.index);
                      },
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 300),
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: region.isSelected ? region.color : Colors.grey[300],
                          borderRadius: BorderRadius.circular(8),
                          border: region.isSelected
                              ? Border.all(color: Colors.blueAccent, width: 2)
                              : null,
                        ),
                        child: Center(
                          child: Text(
                            region.name,
                            style: TextStyle(
                              color: region.isSelected ? Colors.white : Colors.black87,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      regionProvider.getTimeSinceLastClick(index),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}