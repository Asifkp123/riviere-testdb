import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Constants/myColors.dart';
import '../controllers/admin_controllers.dart';

class FilterButtonsForAdmin extends StatelessWidget {
  FilterButtonsForAdmin({
    super.key,
  });

  final List<String> cities = [
    'All',
    'Abu Dhabi',
    'Dubai',
    'Sharjah',
    'Ajman',
    'Al Ain'
  ];

  @override
  Widget build(BuildContext context) {
    final filterProvider = Provider.of<AdminController>(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: cities.map((city) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () {
                filterProvider.setSelectedCity(city);
              },
              child: Container(
                height: 41,
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1A000000),
                      offset: Offset(0, 4),
                      blurRadius: 10,
                      spreadRadius: -2,
                    ),
                    BoxShadow(
                      color: Color(0x33000000),
                      offset: Offset(0, 4),
                      blurRadius: 10,
                      spreadRadius: -2,
                    ),
                  ],
                  border: Border.all(
                      color: filterProvider.selectedCity == city
                          ? blue3F9D
                          : Colors.grey,
                      width: 1),
                  color: filterProvider.selectedCity == city
                      ? blue3F9D
                      : Colors.white,
                ),
                child: Center(
                  child: Text(
                    city,
                    style: TextStyle(
                      color: filterProvider.selectedCity == city
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}





