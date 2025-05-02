import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Admin(web)/models/adminModels.dart';

import '../model/CorpurateCustomerListModel.dart';


class HeadCashierMainProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;


  /// Head cashier fetch function ........

  List<StaffDetailsClass> headCashierList = [];

  bool isLoading = false;
  String errorMessage = 'Error fetching head cashier';

  Future<void> fetchHeadCashiers() async {
    try {
      isLoading = true;
      notifyListeners();

      headCashierList.clear();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionId = prefs.getString('staffRegionId') ?? "";
      print("rrrrrrrrrrrrr"+regionId);

      final QuerySnapshot staffSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Cashier')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .get();

      for (var doc in staffSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        StaffDetailsClass staff = StaffDetailsClass(
          data['transferToRouteNumber'] ?? '',
          data['section'] ?? '',
          data['transferToRouteId'] ?? '',
          data['staffJobRole'] ?? '',
          data['staffId'] ?? '',
          data['staffRegion'] ?? '',
          data['staffRegionId'] ?? '',
          data['staffEmployeeId'] ?? '',
          data['staffEmiratesId'] ?? '',
          data['staffName'] ?? '',
          data['staffImage'] ?? '',
          data['staffPhoneNumber'] ?? '',
          data['staffWhatsappNumber'] ?? '',
          data['stafflatitude'] ?? '',
          data['stafflongitude'] ?? '',
          (data['staffRoute'] ?? []).cast<String>(),
          (data['staffRouteId'] ?? []).cast<String>(),
          data['activeCustomer'] ?? '',
          data['addedDate'] ?? '',
          isDeactivated: data['isDeactivated'] ?? false,
        );

        headCashierList.add(staff);
      }

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      notifyListeners();
    }
  }











  /// fetch corpurate customer list


  List<CorporateCustomerModel> corporatesCustomerModelList=[];
  List<CorporateCustomerModel> filteredCorporateCustomerList=[];





  void fetchCorporateCustomer(DateTime startDate, DateTime endDate) async {
    // Adjust the range to include the entire endDate
    DateTime start = DateTime(startDate.year, startDate.month, startDate.day);
    DateTime end = DateTime(endDate.year, endDate.month, endDate.day).add(Duration(days: 1));

    print("Querying from $start to $end");

    try {
      print("Fetching corporate customers...");
      corporatesCustomerModelList.clear();
      filteredCorporateCustomerList.clear();

      final snapshot = await db.collection("CUSTOMERS")
          .where('CUSTOMER_CATEGORY', isEqualTo: "Corporate Customer")
          .where('timestamp', isGreaterThanOrEqualTo: start)
          .where('timestamp', isLessThan: end)
          .get();

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;

          List<FiveGallonBottleModel> bottleList = [];

          // ✅ Correct handling when FIVE_GALLON_BOTTLE is a Map
          if (map["FIVE_GALLON_BOTTLE"] is Map) {
            var item = map["FIVE_GALLON_BOTTLE"] as Map;

            double parseToDouble(dynamic value) {
              if (value == null) return 0.0;
              if (value is double) return value;
              if (value is int) return value.toDouble();
              if (value is String) return double.tryParse(value) ?? 0.0;
              return 0.0;
            }

            bottleList.add(
              FiveGallonBottleModel(
                parseToDouble(item["DEPOSIT_COUNT"]),
                parseToDouble(item["DEPOSIT_PRICE"]),
                parseToDouble(item["FACILITY_COUNT"]),
                parseToDouble(item["FACILITY_PRICE"]),
                parseToDouble(item["TOTAL_COUNT"]),
                parseToDouble(item["TOTAL_PRICE"]),
              ),
            );
          }

          corporatesCustomerModelList.add(
            CorporateCustomerModel(
              element.id,
              map["CUSTOMER_NAME"]?.toString() ?? '',
              map["CUSTOMER_PHONE"]?.toString() ?? '',
              map["CUSTOMER_CATEGORY"]?.toString() ?? '',
              map["BUILDING_NAME"]?.toString() ?? '',
              map["BUILDING_NUMBER"]?.toString() ?? '',
              bottleList,
            ),
          );
        }
        filteredCorporateCustomerList = corporatesCustomerModelList;
        notifyListeners();
      } else {
        print("No corporate customers found in this date range.");
      }
    } catch (e) {
      print("Error fetching data: $e");
    }
  }


/// search


  void searchCorporateCustomer(String query) {
    filteredCorporateCustomerList = corporatesCustomerModelList.where((customer) {
      final name = customer.buildingName.toLowerCase();
      final phone = customer.customerPhone.toLowerCase();
      final input = query.toLowerCase();
      return name.contains(input) || phone.contains(input);
    }).toList();
    notifyListeners();
  }




}