import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Sales Men/models/BranchSalesManModel.dart';
import '../Sales Men/models/NewCustomerModel.dart';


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


  List<NewCustomerModel> branchWiseNewCustomersList = [];
  List<NewCustomerModel> filterBranchWiseNewCustomersList = [];

  int limit = 10;
  int currentPage = 1;
  int totalPages = 1;

  DocumentSnapshot? lastDocument;
  DocumentSnapshot? firstDocument;
  List<DocumentSnapshot> documentSnapshots = [];

  bool isNextPageAvailable = true;

// Store the first document of each page to allow backward navigation
  List<DocumentSnapshot> firstDocsOfEachPage = [];

  List<DocumentSnapshot> customerDocuments = [];
  DocumentSnapshot? firstDocumentOfPage;


  Future<void> getBranchAllNewCustomers() async {
    branchWiseNewCustomersList.clear();
    filterBranchWiseNewCustomersList.clear();
    loaderBool = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      String regionID = prefs.getString('regionId') ?? '';

      // Fetch total count
      final totalSnap = await db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionID)
          .where('RECENTLY_ADDED', isEqualTo: 'YES')
          .count()
          .get();

      int totalCount = totalSnap.count ?? 0;
      totalPages = (totalCount / limit).ceil();
      print(totalPages.toString()+' LFKRMFKRLFRF ');
      // Fetch first page
      QuerySnapshot snapshot = await db
          .collection('CUSTOMERS')
          // .where('CUSTOMER_ID', isEqualTo: 'CT1759576254580')
          .where('REGION_ID', isEqualTo: regionID)
          .where('RECENTLY_ADDED', isEqualTo: 'YES')
          .orderBy('ADDED_DATE', descending: true)
          .limit(limit)
          .get();

      if (snapshot.docs.isNotEmpty) {
        firstDocument = snapshot.docs.first;
        lastDocument = snapshot.docs.last;
        firstDocsOfEachPage = [snapshot.docs.first];
        currentPage = 1;
        isNextPageAvailable = snapshot.docs.length == limit;
        _processCustomers(snapshot.docs);
      } else {
        branchWiseNewCustomersList.clear();
        filterBranchWiseNewCustomersList.clear();
        totalPages = 1;
      }
    } catch (e) {
      loaderBool = false;
      notifyListeners();
      print("🔥 Error fetching first page: $e");
    } finally {

    }
  }

  Future<void> _processCustomers(List<DocumentSnapshot> docs) async {
    branchWiseNewCustomersList.clear();
    loaderBool = true;
    notifyListeners();
    DateTime now = DateTime.now().toUtc();

    // Helper: get last Sunday for a date
    DateTime lastSunday(DateTime date) => date.subtract(Duration(days: date.weekday % 7));

    // Helper: get Saturday of the week
    DateTime weekSaturday(DateTime sunday) =>
        sunday.add(Duration(days: 6, hours: 23, minutes: 59, seconds: 59, milliseconds: 999));

    // Calculate weeks
    DateTime thisWeekStart = lastSunday(now);
    DateTime thisWeekEnd = weekSaturday(thisWeekStart);

    DateTime lastWeekStart = thisWeekStart.subtract(Duration(days: 7));
    DateTime lastWeekEnd = weekSaturday(lastWeekStart);

    DateTime secondLastWeekStart = lastWeekStart.subtract(Duration(days: 7));
    DateTime secondLastWeekEnd = weekSaturday(secondLastWeekStart);

    // Function to get sum of bottles for a customer in a given week
    Future<int> getBottleSum(DateTime start, DateTime end, String customerId) async {
      try {
        final querySnap = await db
            .collection('BILLS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(start.toUtc()))
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: Timestamp.fromDate(end.toUtc()))
            .get();

        int sum = 0;
        for (var bill in querySnap.docs) {
          final billData = bill.data() as Map<String, dynamic>;
          sum += (billData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        }

        return sum;
      } catch (e, s) {
        print("Error in getBottleSum: $e");
        print(s);
        return 0;
      }
    }

    // Process each customer
    for (var doc in docs) {
      final data = doc.data() as Map<String, dynamic>;
      final customerId = data['CUSTOMER_ID'] ?? '';

      // Fetch sums for the three weeks
      int thisWeekSum = await getBottleSum(thisWeekStart, thisWeekEnd, customerId);
      int lastWeekSum = await getBottleSum(lastWeekStart, lastWeekEnd, customerId);
      int secondLastWeekSum = await getBottleSum(secondLastWeekStart, secondLastWeekEnd, customerId);

      // Add customer to the list once
      branchWiseNewCustomersList.add(
        NewCustomerModel(
          customerId,
          data['CUSTOMER_NAME'] ?? '',
          data['ROUTE_NUMBER'] ?? '',
          (data['ADDED_DATE'] != null) ? (data['ADDED_DATE'] as Timestamp).toDate() : DateTime.now(),
          data['ADDED_BY_NAME'] ?? '',
          (data['FIVE_GALLON_BOTTLE'] != null ? (data['FIVE_GALLON_BOTTLE']['TOTAL_COUNT'] ?? 0) : 0).toInt(),
          (data['DSR_BOTTLES'] ?? 0).toInt(),
          thisWeekSum.toString(),
          lastWeekSum.toString(),
          secondLastWeekSum.toString(),
        ),
      );
    }

    filterBranchWiseNewCustomersList = List.from(branchWiseNewCustomersList);
    loaderBool = false;
    notifyListeners();
  }


  Future<void> fetchPage(int pageIndex) async {
    if (loaderBool) return; // prevent double fetch
    loaderBool = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      String regionID = prefs.getString('regionId') ?? '';

      // Skip if out of bounds
      if (pageIndex < 1 || pageIndex > totalPages) return;

      Query baseQuery = db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionID)
          .where('RECENTLY_ADDED', isEqualTo: 'YES')
          .orderBy('ADDED_DATE', descending: true)
          .limit(limit);

      QuerySnapshot snapshot;

      if (pageIndex > currentPage) {
        // Next page
        if (lastDocument != null) {
          snapshot = await baseQuery.startAfterDocument(lastDocument!).get();
          if (snapshot.docs.isNotEmpty) {
            currentPage = pageIndex;
            firstDocsOfEachPage.add(snapshot.docs.first);
            firstDocument = snapshot.docs.first;
            lastDocument = snapshot.docs.last;
            await _processCustomers(snapshot.docs); // ✅ await here
            isNextPageAvailable = snapshot.docs.length == limit;
          } else {
            isNextPageAvailable = false;
          }
        }
      } else if (pageIndex < currentPage) {
        // Previous page
        int prevIndex = pageIndex - 1;
        if (prevIndex >= 0 && prevIndex < firstDocsOfEachPage.length) {
          DocumentSnapshot startDoc = firstDocsOfEachPage[prevIndex];
          snapshot = await baseQuery.startAtDocument(startDoc).get();
          if (snapshot.docs.isNotEmpty) {
            currentPage = pageIndex;
            firstDocument = snapshot.docs.first;
            lastDocument = snapshot.docs.last;
            await _processCustomers(snapshot.docs); // ✅ await here
            isNextPageAvailable = (pageIndex < totalPages);
          }
        }
      }
    } catch (e, stacktrace) {
      print("🔥 Error in fetchPage($pageIndex): $e");
      print(stacktrace);
    } finally {
      loaderBool = false;
      notifyListeners();
    }
  }



}