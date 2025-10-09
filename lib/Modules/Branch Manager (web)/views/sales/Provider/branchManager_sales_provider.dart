import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Sales Men/models/BranchSalesManModel.dart';


class BranchManagerSalesProvider extends ChangeNotifier{
  final FirebaseFirestore db = FirebaseFirestore.instance;
  List<BranchSalesManModel> branchWiseSalesManList=[];
  List<BranchSalesManModel> filterBranchWiseSalesManList=[];

  bool loaderBool=false;
  Future<void> fetchBranchWiseSalesMan() async {
    branchWiseSalesManList.clear();
    filterBranchWiseSalesManList.clear();
    loaderBool=true;
    notifyListeners();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('regionId').toString();

    print(regionID+' JRRKRF ');
    final querySnapshot = await db
        .collection('STAFF_DETAILS')
        .where("STAFF_REGION_ID", isEqualTo: regionID)
        .where("STAFF_JOB_ROLE", isEqualTo: 'Salesman')
        .get();

    if (querySnapshot.docs.isNotEmpty) {
      for (var element in querySnapshot.docs) {
        Map<String, dynamic> map = element.data() as Map<String, dynamic>;

        List<String> routes = [];
        if (map["STAFF_ROUTE"] is List) {
          routes = List<String>.from(map["STAFF_ROUTE"]);
        } else if (map["STAFF_ROUTE"] != null) {
          routes = [map["STAFF_ROUTE"].toString()];
        }

        List<String> routeIds = [];
        if (map["STAFF_ROUTE_ID"] is List) {
          routeIds = List<String>.from(map["STAFF_ROUTE_ID"]);
        } else if (map["STAFF_ROUTE_ID"] != null) {
          routeIds = [map["STAFF_ROUTE_ID"].toString()];
        }

        // ✅ Extract image string
        String? base64Image = map["STAFF_IMAGE_BASE64"];

        branchWiseSalesManList.add(
          BranchSalesManModel(
            element.id,
            map["STAFF_ID"] ?? "",
            map["STAFF_NAME"] ?? "",
            map["STAFF_PHONE_NUMBER"] ?? "",
            routes,
            routeIds,
            map["STAFF_REGION"] ?? "",
            map["STAFF_REGION_ID"] ?? "",
            false,
            (map["CREDIT_LIMIT"] ?? 0).toDouble(),
            map["STAFF_JOB_ROLE"] ?? "",
            map["STAFF_EMPLOYEE_ID"] ?? "",
            map["STAFF_EMIRATES_ID"] ?? "",
            map["SECTION"] ?? "",
            base64Image: base64Image,
          ),
        );
      }

      filterBranchWiseSalesManList = branchWiseSalesManList;
      loaderBool=false;
      print("✅ Salesmen fetched: ${branchWiseSalesManList.length}");
      notifyListeners();
    }
  }


  late BranchSalesManModel salesmanDetails;

  void setSalesManDetails(BranchSalesManModel details){
    salesmanDetails=details;
    notifyListeners();
  }

  double totalCreditAmount = 0.0;
  bool isLoadingCreditAmount = false;


  Future<void> fetchCreditAmount(String staffId,String routeNo) async {
    isLoadingCreditAmount = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('regionId');
    totalCreditAmount = 0.0;

    print(regionId.toString()+' iIEIFRF '+routeNo.toString());
    try {
      final query = db
          .collection('CASHIER_SETTLEMENT')
          .where('REGION_ID', isEqualTo: regionId)
          .where('STAFF_JOB_ROLE', whereIn: ['Salesman','Driver'])
          .where('ROUTE_NUMBER', arrayContains: routeNo);
      // .where('STAFF_ID', isEqualTo: staffId);

      final aggregateSnapshot = await query.aggregate(sum('PENDING_AMOUNT')).get();

      totalCreditAmount = aggregateSnapshot.getSum('PENDING_AMOUNT') ?? 0.0;

      print("Total Credit Amount: ooooo $totalCreditAmount");
    } catch (e) {
      print("Error fetching credit amount: $e");
    } finally {
      isLoadingCreditAmount = false;
      notifyListeners();
    }
  }

  double totalCreditPaidAmount = 0.0;
  Future<void> fetchTotalPaidCreditAmount(String routeNo) async {

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('regionId');

    totalCreditPaidAmount = 0.0;

    print(regionId.toString()+' KRFRKF '+routeNo);
    try {
      final totalBottleQuery = db
          .collection('CREDIT_SETTLEMENT')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', arrayContains: routeNo)
          .where('STAFF_JOB_ROLE', whereIn: ['Salesman','Driver']);

      final aggregateQuery = totalBottleQuery.aggregate(sum('RECEIVED_AMOUNT')); // Correct aggregation syntax

      final snapshot = await aggregateQuery.get(); // Get the AggregateQuerySnapshot

      totalCreditPaidAmount = snapshot.getSum('RECEIVED_AMOUNT') ?? 0.0; // Use getSum to retrieve the sum

      print("Total Credit Amount: $totalCreditPaidAmount");

    } catch (e) {
      print("Error fetching credit amount: $e");
      totalCreditPaidAmount = 0.0; // Reset on error
    }

    notifyListeners();
  }


}