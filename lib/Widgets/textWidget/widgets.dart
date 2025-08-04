import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';

class header extends StatelessWidget {
  const header({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: () => Navigator.pop(context), // Go back
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(Icons.arrow_back, size: 20),
          ),
        ),
        sizedBoxWT3,
        const Expanded(
          child: Text(
            "Add Customer",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        InkWell(
          onTap: () => Navigator.pop(context),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(Icons.close, size: 16),
          ),
        ),
      ],
    );
  }
}

class messageContainer extends StatelessWidget {
  const messageContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            style: const TextStyle(
                fontSize: 15, color: Color(0xFF9B9B9B), fontFamily: 'Poppins'),
            decoration: const InputDecoration(
              hintText: "Customer Message",
              hintStyle: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}

Widget buildTabItem({
  required String text,
  required int index,
  required bool isSelected,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.only(bottom: 5),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isSelected ? blue51C2 : Colors.transparent,
            width: 1.5,
          ),
        ),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: GoogleFonts.poppins(
          color: isSelected ? blue51C2 : Colors.black,
          fontWeight: FontWeight.w500,
          fontSize: isSelected ? 16 : 14,
        ),
      ),
    ),
  );
}

Widget buildRegionSelector() {
  return WillPopScope(
    onWillPop: () async {
      return false;
    },
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Select Region",
          style: TextStyle(fontSize: 12, color: Color(0xFF9B9B9B)),
        ),
        const SizedBox(height: 5),
        SizedBox(
          height: 36,
          child: Consumer2<CustomerCareWebMainProvider, SalesExecutiveProvider>(
            builder: (context, rValue, salesProvider, child) {
              return ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: rValue.regionList.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final region = rValue.regionList[index];
                  final isSelected = region.regionName == rValue.regionName;

                  return InkWell(
                    onTap: () async {
                      final adminProvider =
                          Provider.of<AdminProvider>(context, listen: false);
                      // final salesProvider = Provider.of<SalesExecutiveProvider>(context, listen: false);
                      rValue.toggleRegion(region.regionName, region.regionId);

                      List<String> regionRoutes = await rValue
                          .getRoutesByRegionCC(context, region.regionName);
                      rValue.fetchCoupons();
                      rValue.updateProductPricesForRegion(
                          region.regionName, adminProvider);
                      rValue.addDefaultFiveGallonBottle(
                          region.regionName, adminProvider);
                      salesProvider
                          .fetchPetBottlesAndAccessories(region.regionName);
                      rValue.getRoutesByRegionCCForRoute(
                          context, region.regionName);
                    },
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      width: 200,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        color:
                            isSelected ? const Color(0xFF3F9DD1) : Colors.white,
                        boxShadow: [
                          if (!isSelected)
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            )
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF545454),
                            size: 15,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            region.regionName,
                            style: GoogleFonts.poppins(
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF545454),
                              fontWeight: FontWeight.w400,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    ),
  );
}
