import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../Constants/myColors.dart';
import '../../controllers/admin_controllers.dart';

Container buildLocationRegionDropdown(BuildContext context, AdminProvider adminPro) {
  return  Container(
    height: 50,
    width: 420,
    padding: const EdgeInsets.symmetric(horizontal: 14),
    decoration: BoxDecoration(
      color: const Color(0xFFEBEBEB),
      borderRadius: BorderRadius.circular(12),
    ),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        isExpanded: true,
        value: adminPro.selectedLocRegion.isNotEmpty
            ? adminPro.selectedLocRegion
            : null,
        icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.black),
        hint: Text(
          "Select Region",
          style: GoogleFonts.poppins(
            color: const Color(0xFF545454),
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
        items: adminPro.regionModelList.map((region) {
          return DropdownMenuItem<String>(
            value: region.regionName,
            child: Text(
              region.regionName,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
            // 👇 Attach the regionId for later use
            onTap: () {
              adminPro.updateLocRegion(region.regionName, region.regionId);
            },
          );
        }).toList(),
        onChanged: (_) {}, // handled in onTap inside DropdownMenuItem
        dropdownColor: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );

}
Container buildLocationRouteDropdown(BuildContext context, AdminProvider adminPro) {
  final filteredRoutes = adminPro.selectedLocRegion.isNotEmpty
      ? adminPro.getRoutesByRegion(context, adminPro.selectedLocRegion)
      : [];

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 14),
    decoration: BoxDecoration(
      color: const Color(0xFFEBEBEB),
      borderRadius: BorderRadius.circular(12),
    ),
    height: 50,
    width: 420,
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: adminPro.selectedLocRoute.isNotEmpty &&
            filteredRoutes.contains(adminPro.selectedLocRoute)
            ? adminPro.selectedLocRoute
            : null,
        hint: const Text(
          "Select Route",
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            color: Colors.grey,
            fontWeight: FontWeight.w400,
          ),
        ),
        items: filteredRoutes.map((routeNo) {
          return DropdownMenuItem<String>(
            value: routeNo,
            child: Text(
              routeNo,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        }).toList(),
        onChanged: filteredRoutes.isEmpty
            ? null
            : (value) {
          final selectedRoute = adminPro.routeDetailsList.firstWhere((route) => route.routeNo == value,);
          adminPro.updateLocRoute(value!,selectedRoute.routeId);


        },
        icon: const Icon(
          Icons.keyboard_arrow_down_outlined,
          color: Colors.black,
        ),
        dropdownColor: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}
