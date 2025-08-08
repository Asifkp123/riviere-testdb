import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Driver/Dialogs/model/modelClass.dart';
import '../../Sales Executive/models/salesReportModelForSe.dart';
import '../models/salesDetailsModel.dart';

class SaleReportScreenProvider with ChangeNotifier {
  String _selectedCategory = "Dashboard"; // Default value
  final FirebaseFirestore db = FirebaseFirestore.instance;

  String get selectedCategory => _selectedCategory;

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners(); // Notify the UI of the change
  }

  String currentItem = "Creditors";
  void creditReportScreenTabString(String item) {
    currentItem = item;
    notifyListeners();
  }

  List<bool> _isExpandedList = List.filled(10, false); // Assuming 5 items

  bool isExpanded(int index) => _isExpandedList[index];

  void toggle(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }
  DateTime? selectedDashboardDate;

  void setSelectedDashboardDate(DateTime date) {
    selectedDashboardDate = date;
    notifyListeners();
  }
  paymentByCardListExpand(int index){
    filterSalesByCardList[index].isExpandedList=!filterSalesByCardList[index].isExpandedList;
    notifyListeners();
  }
  paymentByCardListCollapse(){
for(var element in filterSalesByCardList){
  element.isExpandedList=false;
}    notifyListeners();
  }

  TextEditingController salesByCardDateCt = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),
  );
  setSalesByCardDefault(DateTime date){
    salesByCardDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  TextEditingController dateController = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),
  );
  void resetToToday() {
    dateController =  TextEditingController(
      text: DateFormat('dd-MM-yyyy').format(DateTime.now()),);
    notifyListeners();
  }
  double totalSalesAmount=0;
  double totalSalesByCardAmount=0;
  int totalCountByCard=0;
  double totalSalesByCashAmount=0;
  int totalSalesByCashAmountCount=0;
  double totalCouponBookSaleAmount=0;
  int totalCouponBookSaleCount=0;
  double totalSalesByCorporateCustomers=0;
  int totalSalesByCorporateCustomersCount=0;
  double totalPenalty=0;
  int totalPenaltyCount=0;
  double totalSalesCoupon=0;
  int totalSalesCouponCount=0;
  double totalReturnSalesAmount=0;

  bool isFetchingSalesReport = false;

  TextEditingController dashboardDateCt = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),);

  setSalesDashboardDateDefault(){
    dashboardDateCt = TextEditingController(
      text: DateFormat('dd-MM-yyyy').format(DateTime.now()),);
    notifyListeners();
  }
  setDashboardDate(DateTime date){
    dashboardDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }
  Future<void> fetchDashboardReportForSalesman(String userId,DateTime startDate,DateTime endDate) async {
    // Prevent multiple simultaneous executions
    if (isFetchingSalesReport) {
      return;
    }
    try {
      isFetchingSalesReport = true;
      // Initialize variables
      totalSalesAmount = 0;
      totalSalesByCardAmount = 0;
      totalSalesByCashAmount = 0;
      totalSalesByCashAmountCount = 0;
      totalSalesByCorporateCustomers = 0;
      totalSalesByCorporateCustomersCount = 0;
      totalPenalty = 0;
      totalPenaltyCount = 0;
      totalSalesCoupon=0;
      totalSalesCouponCount=0;
      totalReturnSalesAmount=0;

      print("user id "+userId);
      // Use Future.wait to run queries in parallel
      final results = await Future.wait([
        // Get total sales amount
        db.collection("BILLS")
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('GRAND_TOTAL'))
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('CARD'))
            .get(),

    db.collection("BILLS")
        .where("ADDED_BY_ID", isEqualTo: userId)
        .where("STATUS", isEqualTo: "COMPLETED")
        .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
        .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
        .where("CARD", isGreaterThan: 0)
        .count()
        .get(),

        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('CREDIT'))
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .where("CREDIT", isGreaterThan: 0)
            .count()
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('CASH'))
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .where("CASH", isGreaterThan: 0)
            .count()
            .get(),
        /// lost payment
        db.collection("SERVICE_AGREEMENTS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            // .where("STATUS", isEqualTo: "COMPLETED")
            .where("AGREEMENT_TYPE",isEqualTo:"LOST")
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('TOTAL_PRICE'))
            .get(),
        /// lost count
        db.collection("SERVICE_AGREEMENTS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            // .where("STATUS", isEqualTo: "COMPLETED")
            .where("AGREEMENT_TYPE",isEqualTo:"LOST")
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .count()
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("COUPON",isGreaterThan:0)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .count()
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('COUPON'))
            .get(),
        /// total sales return amount
        db.collection("SERVICE_AGREEMENTS")
            .where("ADDED_BY_ID", isEqualTo: userId)
        // .where("STATUS", isEqualTo: "COMPLETED")
            .where("AGREEMENT_TYPE",isEqualTo:"RETURN")
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('TOTAL_PRICE'))
            .get(),

      ]);

      // Process results
      totalSalesAmount = results[0].getSum('GRAND_TOTAL')?? 0;
      totalSalesByCardAmount = results[1].getSum('CARD')?? 0;
      totalCountByCard = results[2].count ?? 0;
      totalSalesByCorporateCustomers = results[3].getSum('CREDIT') ?? 0;
      totalSalesByCorporateCustomersCount = results[4].count ?? 0;
      totalSalesByCashAmount = results[5].getSum('CASH') ?? 0;
      totalSalesByCashAmountCount = results[6].count ?? 0;
      totalPenalty = results[7].getSum('TOTAL_PRICE') ?? 0;
      totalPenaltyCount = results[8].count ?? 0;
      totalSalesCouponCount = results[9].count ?? 0;
      totalSalesCoupon = results[10].getSum('COUPON') ?? 0;
      totalReturnSalesAmount = results[11].getSum('TOTAL_PRICE') ?? 0;
     await getShortageExcessAmountsForCashPayable();
      notifyListeners();
    } finally {
      isFetchingSalesReport = false;
    }
  }

  /// shortage and excess calculation (total payable).......
  List<ShortageExcessAmountModel> shortageAmountItems = [];
  double totalShortageAmount = 0.0;
  double totalExcessAmount = 0.0;
  double adjustedPayableAmount = 0.0;
  bool isLoadingAmounts = false;

  Future<void> getShortageExcessAmountsForCashPayable() async {
    try {
      isLoadingAmounts = true;
      notifyListeners();

      shortageAmountItems.clear();
      totalShortageAmount = 0.0;
      totalExcessAmount = 0.0;

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(
          const Duration(hours: 23, minutes: 59, seconds: 59));

      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String> routeIdList = prefs.getStringList('routeId') ?? [];
      String? staffId = prefs.getString('staffId');
      String routeId = routeIdList.first;
      final db = FirebaseFirestore.instance;

      QuerySnapshot querySnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where("ADDED_BY_TYPE", isEqualTo: "Driver")
          .where("ADDED_BY", isEqualTo: staffId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ROUTE_ID", arrayContains: routeId)
          .get();

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        String type = data['TYPE'] ?? "EXCESS";
        List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];

        for (var product in otherProducts) {
          ShortageExcessAmountModel item = ShortageExcessAmountModel.fromMap(product, type);
          shortageAmountItems.add(item);

          if (type == "Shortage") {
            totalShortageAmount += item.totalAmount;
          } else if (type == "Excess") {
            totalExcessAmount += item.totalAmount;
          }
        }
      }

      adjustedPayableAmount = totalSalesByCashAmount + totalShortageAmount - totalExcessAmount;

      isLoadingAmounts = false;
      notifyListeners();
    } catch (error) {
      print("Error fetching shortage/excess amounts: $error");
      isLoadingAmounts = false;
      notifyListeners();
    }
  }



  String amountFormat(double totalCollection) {
    return NumberFormat('#,##,###.##').format(totalCollection);
  }
  loadSalesReport(bool value){
    isLoadSalesReport=value;
    notifyListeners();
  }
  List<SalesReportModelForSe>salesReportListForSalesman=[];
  List<SalesReportModelForSe>filterSalesReportListForSalesman=[];
  bool isLoadSalesReport=false;
  fetchSalesReportForSalesman(String userId, DateTime startDate, DateTime endDate) {
    loadSalesReport(true);

    if (!isLoadSalesReport) {
      return;
    }

    filterSalesReportListForSalesman.clear();
    salesReportListForSalesman.clear();

    db.collection("BILLS")
        .where("ADDED_BY_ID", isEqualTo: userId)
        .where("STATUS", isEqualTo: 'COMPLETED')
        .orderBy("ADDED_BY_DATE", descending: true)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
        .get()
        .then((value) {
      loadSalesReport(false);

      if (value.docs.isNotEmpty) {
        for (var element in value.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;

          DateTime saleDate = DateTime.now();
          if (map['ADDED_BY_DATE'] != null && map['ADDED_BY_DATE'] is Timestamp) {
            saleDate = (map['ADDED_BY_DATE'] as Timestamp).toDate();
          }

          salesReportListForSalesman.add(
            SalesReportModelForSe(
              map["CUSTOMER_ID"] ?? "",
              map["CUSTOMER_NAME"] ?? "",
              map["CUSTOMER_CATEGORY"] ?? "",
              map["BUILDING_NAME"] ?? "",
              map["INVOICE_NUMBER"] ?? "",
              map["CUSTOMER_PHONE"] ?? "",
              map["FLOOR"] ?? "",
              map["ROOM_NUMBER"] ?? "",
              map["DSR_BOTTLES"] ?? 0,
              map["PAYMENT_TYPE"] ?? [],
              saleDate,
              (map["GRAND_TOTAL"] ?? 0).toDouble(),
              0,
              false,
              [],
            ),
          );

          print('DSR_BOTTLES count: ${map["DSR_BOTTLES"] ?? 0}');
        }

        filterSalesReportListForSalesman = [...salesReportListForSalesman];
        notifyListeners();
      }
    }).catchError((error) {
      loadSalesReport(false);
      print("Error fetching sales report: $error");
    });
  }


  searchSaleReport(String query){
    filterSalesReportListForSalesman = salesReportListForSalesman.where((element) =>
    element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
        element.customerType.toLowerCase().contains(query.toLowerCase()) ||
        element.customerName.toLowerCase().contains(query.toLowerCase()) ||
        element.phone.toString().contains(query.toString()) ||
        element.roomNumber.toString().contains(query) ||
        element.floorNumber.toString().contains(query)).toList();
    notifyListeners();
  }
  salesReportListExpand(int index){
    filterSalesReportListForSalesman[index].isExpandedList=!filterSalesReportListForSalesman[index].isExpandedList;
    notifyListeners();
  }

  bool isLoadCreditSalesReport=false;
  loadCreditSalesReport(bool value){
    isLoadCreditSalesReport=value;
    notifyListeners();
  }

  List<SalesReportModelForSe>salesCreditReportListForSalesman=[];
  List<SalesReportModelForSe>filterSalesCreditReportListForSalesman=[];

  salesReportListExpandSalesman(int index,List<SalesReportModelForSe>items){
    items[index].isExpandedList=!items[index].isExpandedList;
    notifyListeners();
  }

  Future<void> fetchCreditReportForSalesman(String userId, DateTime startDate, DateTime endDate) async {
    if (!isLoadCreditSalesReport) {
      return;
    }
    loadCreditSalesReport(true);
    salesCreditReportListForSalesman.clear();
    filterSalesCreditReportListForSalesman.clear();
    try {
      QuerySnapshot value = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("PAYMENT_TYPE", isEqualTo: "Credit")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .orderBy("ADDED_BY_DATE", descending: true)  // Ensure index exists
          .get();

      if (value.docs.isNotEmpty) {
        salesCreditReportListForSalesman.clear();
        filterSalesCreditReportListForSalesman.clear();

        for (var element in value.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;

          DateTime saleDate = DateTime.now();
          if (map['ADDED_BY_DATE'] != null) {
            saleDate = (map['ADDED_BY_DATE'] as Timestamp).toDate();
          }

          salesCreditReportListForSalesman.add(SalesReportModelForSe(
              map["CUSTOMER_ID"] ?? "",
              map["CUSTOMER_NAME"] ?? "",
              map["CUSTOMER_CATEGORY"] ?? "",
              map["BUILDING_NAME"] ?? "",
              map["INVOICE_NUMBER"] ?? "",
              map["CUSTOMER_PHONE"] ?? "",
              map["FLOOR"] ?? "",
              map["ROOM_NUMBER"] ?? "",
              map["DSR_BOTTLES"] ?? 0,
              map["PAYMENT_TYPE"] ?? "",
              saleDate,
              (map["TOTAL_AMOUNT"] ?? 0).toDouble(),
              0,
              false,
              []
          ));
        }
        filterSalesCreditReportListForSalesman = List.from(salesCreditReportListForSalesman);
      }
    } catch (e) {
      print("Error fetching credit report: $e");
    } finally {
      loadCreditSalesReport(false);
      notifyListeners();
    }
  }

  int fiveGallonBottleCount = 0;
  List<ProductDetail> productReportPetBottles = [];
  List<ProductDetail> productReportAccessories = [];
  List<ProductDetail> productReportOthers = [];
  bool productReportIsLoading = false;
  String? errorMessage;

  Future<void> fetchProductCounts({
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      productReportIsLoading = true;
      productReportPetBottles.clear();
      productReportAccessories.clear();
      productReportOthers.clear();
      fiveGallonBottleCount = 0;
      notifyListeners();


      final fiveGallonQuery = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
          .get();
      fiveGallonBottleCount = fiveGallonQuery.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      print("Five gallon count: $fiveGallonBottleCount");
      notifyListeners();


      QuerySnapshot productCategories = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", whereIn: ['Pet Bottles','Accessories','Others'])
          .get();

      Map<String, List<Map<String, dynamic>>> productsByCategory = {
        'Pet Bottles': [],
        'Accessories': [],
        'Others': []
      };

      // Initialize maps with all products set to count 0
      Map<String, ProductDetail> petBottlesMap = {};
      Map<String, ProductDetail> accessoriesMap = {};
      Map<String, ProductDetail> othersMap = {};

      // Populate products with initial count of 0
      for (var doc in productCategories.docs) {
        String categoryName = doc['PRODUCT_CATEGORY_NAME'];
        var productDetail = ProductDetail(
          productName: doc['PRODUCT_NAME'],
          productId: doc['PRODUCT_ID'],
          imageUrl: doc['PRODUCT_IMAGE'] ?? '',
          count: 0, productTotal: 0,
        );

        if (categoryName == 'Pet Bottles') {
          petBottlesMap[doc['PRODUCT_ID']] = productDetail;
        }
        else if (categoryName == 'Accessories') {
          accessoriesMap[doc['PRODUCT_ID']] = productDetail;
        }
        else if (categoryName == 'Others') {
          othersMap[doc['PRODUCT_ID']] = productDetail;
        }

        productsByCategory[categoryName]?.add({
          'productName': doc['PRODUCT_NAME'],
          'productId': doc['PRODUCT_ID'],
          'imageUrl': doc['PRODUCT_IMAGE'] ?? '',
        });
      }

      // Fetch bills
      QuerySnapshot billSnapshot = await db
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .orderBy("ADDED_BY_DATE", descending: true)
          .get();

      // Process bills if they exist
      if (billSnapshot.docs.isNotEmpty) {
        for (var billDoc in billSnapshot.docs) {
          Map<String, dynamic> billData = billDoc.data() as Map<String, dynamic>;

          // if (billData.containsKey("FIVE_GALLON_BOTTLE")) {
          //   fiveGallonBottleCount += (billData["FIVE_GALLON_BOTTLE"]["TOTAL_COUNT"] ?? 0).toInt();
          // }

          if (billData.containsKey("PRODUCTS")) {
            Map<String, dynamic> productsData = billData["PRODUCTS"];

            for (var product in productsByCategory['Pet Bottles']!) {
              final productName = product['productName'];
              final productId = product['productId'];
              final imageUrl = product['imageUrl'];

              if (productsData.containsKey(productName)) {
                final productInfo = productsData[productName];
                final int productCount = (productInfo['QUANTITY'] ?? 0).toInt();
                final String productSaleType = productInfo['PLAN'] ?? '';
                final double unitPrice = (productInfo['PRICE'] ?? 0).toDouble();

                if (productCount > 0) {
                  final existing = petBottlesMap[productId]!;

                  // Calculate total for 'Sale' and 'Facility' items
                  final double additionalTotal = (productSaleType == "Sale" || productSaleType == "Facility")
                      ? productCount * unitPrice
                      : 0.0;
                  petBottlesMap[productId] = existing.copyWith(
                    productId:productId ,
                    productName:productName,
                    imageUrl: imageUrl,
                    count: existing.count + productCount,
                    productTotal: existing.productTotal + additionalTotal,
                  );
                }
              }
            }
            // Update Accessories counts
            for (var product in productsByCategory['Accessories']!) {
              final productName = product['productName'];
              final productId = product['productId'];
              final imageUrl = product['imageUrl'];

              if (productsData.containsKey(productName)) {
                final productInfo = productsData[productName];
                final int productCount = (productInfo['QUANTITY'] ?? 0).toInt();
                final String productSaleType = productInfo['PLAN'] ?? '';
                final double unitPrice = (productInfo['PRICE'] ?? 0).toDouble();

                if (productCount > 0) {
                  final existing = accessoriesMap[productId]!;
                  final double additionalTotal = productSaleType == "Sale"
                      ? productCount * unitPrice
                      : 0.0;

                  accessoriesMap[productId] = existing.copyWith(
                    productId:productId ,
                    productName:productName,
                    imageUrl: imageUrl,
                    count: existing.count + productCount,
                    productTotal: existing.productTotal + additionalTotal,
                  );
                }
              }
            }
            for (var product in productsByCategory['Others']!) {
              final productName = product['productName'];
              final productId = product['productId'];
              final imageUrl = product['imageUrl'];

              if (productsData.containsKey(productName)) {
                final productInfo = productsData[productName];
                final int productCount = (productInfo['QUANTITY'] ?? 0).toInt();
                final String productSaleType = productInfo['PLAN'] ?? '';
                final double unitPrice = (productInfo['PRICE'] ?? 0).toDouble();

                if (productCount > 0) {
                  final existing = othersMap[productId]!;
                  final double additionalTotal = productSaleType == "Sale"
                      ? productCount * unitPrice
                      : 0.0;

                  othersMap[productId] = existing.copyWith(
                    productId:productId ,
                    productName:productName,
                    imageUrl: imageUrl,
                    count: existing.count + productCount,
                    productTotal: existing.productTotal + additionalTotal,
                  );
                }
              }
            }
          }
        }
      }

      // Add all products to the result lists, even those with zero counts
      productReportPetBottles.addAll(petBottlesMap.values);
      productReportAccessories.addAll(accessoriesMap.values);
      productReportOthers.addAll(othersMap.values);

      productReportIsLoading = false;
      errorMessage = null;
      notifyListeners();
    } catch (e) {
      productReportIsLoading = false;
      notifyListeners();
    }
  }

  paymentByCashListExpand(int index){
    filterSalesByCashList[index].isExpandedList=!filterSalesByCashList[index].isExpandedList;
    notifyListeners();
  }
  paymentByCashListCollapse(){
    for(var element in filterSalesByCashList){
      element.isExpandedList=false;
    }    notifyListeners();
  }

  TextEditingController salesByCashDateCt = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),
  );
  setSalesByCashDefault(DateTime date){
    salesByCashDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }
  double totalCashPayments=0;
  int totalCashPaymentsCount=0;
  List<SalesReportModelForSe>filterSalesByCashList=[];
  List<SalesReportModelForSe>salesByCashList=[];
  bool isLoadingCashPayments=false;
  notifyCashPaymentsLoader(bool value){
    isLoadingCashPayments=value;
    notifyListeners();
  }
  Future<void> fetchSalesByCashForSalesman(
      String userId,
      DateTime startDate,
      DateTime endDate
      ) async {
    try {
      // Start loading state
      notifyCashPaymentsLoader(true);
      // Clear lists at beginning of function
      filterSalesByCashList.clear();
      salesByCashList.clear();
      totalCashPayments = 0;
      totalCashPaymentsCount = 0;

      // Get total card payment amount
      final salesAmount = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .aggregate(sum('CASH'))
          .get();

      totalCashPayments = salesAmount.getSum('CASH') ?? 0;

      // Get total card payment count
      final salesCount = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .where("CASH", isGreaterThan: 0)
          .count()
          .get();

      totalCashPaymentsCount = salesCount.count ?? 0;
      notifyListeners();

      // Get detailed card payment data
      final snapshot = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .where("CASH", isGreaterThan: 0)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data();

          DateTime saleDate = DateTime.now();
          if (map['ADDED_BY_DATE'] != null) {
            Timestamp timestamp = map['ADDED_BY_DATE'];
            saleDate = timestamp.toDate();
          }

          salesByCashList.add(SalesReportModelForSe(
              map["CUSTOMER_ID"] ?? "",
              map["CUSTOMER_NAME"] ?? "",
              map["CUSTOMER_CATEGORY"] ?? "",
              map["BUILDING_NAME"] ?? "",
              map["BILL_ID"] ?? "",
              map["CUSTOMER_PHONE"] ?? "",
              map["FLOOR"] ?? "",
              map["ROOM_NUMBER"] ?? "",
              map["DSR_BOTTLES"] ?? 0,
              map['PAYMENT_TYPE'] ?? [],
              saleDate,
              (map["CASH"] ?? 0).toDouble(),
              0,
              false,
              []
          ));
        }

        filterSalesByCashList = List.from(salesByCashList);
      }
    } catch (e) {
      print("Error fetching card sales: $e");
    } finally {
      notifyCashPaymentsLoader(false);
      notifyListeners();
    }
  }
  searchByCashReport(String query){
    filterSalesByCashList = salesByCashList.where((element) =>
    element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
        element.customerType.toLowerCase().contains(query.toLowerCase()) ||
        element.customerName.toLowerCase().contains(query.toLowerCase()) ||
        element.phone.toString().contains(query.toString()) ||
        element.roomNumber.toString().contains(query) ||
        element.floorNumber.toString().contains(query)).toList();
    notifyListeners();
  }


double totalCardPayments=0;
int totalCardPaymentsCount=0;
  List<SalesReportModelForSe>filterSalesByCardList=[];
  List<SalesReportModelForSe>salesByCardList=[];
  bool isLoadingCardPayments=false;
  notifyCardPaymentsLoader(bool value){
    isLoadingCardPayments=value;
    notifyListeners();
  }
  Future<void> fetchSalesByCardForSalesman(
      String userId,
      DateTime startDate,
      DateTime endDate
      ) async {
    try {
      // Start loading state
      notifyCardPaymentsLoader(true);

      // Clear lists at beginning of function
      filterSalesByCardList.clear();
      salesByCardList.clear();
      totalCardPayments = 0;
      totalCardPaymentsCount = 0;
      // Get total card payment amount
      final salesAmount = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .aggregate(sum('CARD'))
          .get();

      totalCardPayments = salesAmount.getSum('CARD') ?? 0;

      // Get total card payment count
      final salesCount = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .where("CARD", isGreaterThan: 0)
          .count()
          .get();

      totalCardPaymentsCount = salesCount.count ?? 0;
      notifyListeners();

      // Get detailed card payment data
      final snapshot = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .where("CARD", isGreaterThan: 0)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;

          DateTime saleDate = DateTime.now();
          if (map['ADDED_BY_DATE'] != null) {
            Timestamp timestamp = map['ADDED_BY_DATE'];
            saleDate = timestamp.toDate();
          }

          salesByCardList.add(SalesReportModelForSe(
              map["CUSTOMER_ID"] ?? "",
              map["CUSTOMER_NAME"] ?? "",
              map["CUSTOMER_CATEGORY"] ?? "",
              map["BUILDING_NAME"] ?? "",
              map["BILL_ID"] ?? "",
              map["CUSTOMER_PHONE"] ?? "",
              map["FLOOR"] ?? "",
              map["ROOM_NUMBER"] ?? "",
              map["DSR_BOTTLES"] ?? 0,
              map['PAYMENT_TYPE'] ?? [],
              saleDate,
              (map["CARD"] ?? 0).toDouble(),
              0,
              false,
              []
          ));
        }

        filterSalesByCardList = List.from(salesByCardList);
      }
    } catch (e) {
      print("Error fetching card sales: $e");
    } finally {
      notifyCardPaymentsLoader(false);
      notifyListeners();
    }
  }
  searchByCardReport(String query){
    filterSalesByCardList = salesByCardList.where((element) =>
    element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
        element.customerType.toLowerCase().contains(query.toLowerCase()) ||
        element.customerName.toLowerCase().contains(query.toLowerCase()) ||
        element.phone.toString().contains(query.toString()) ||
        element.roomNumber.toString().contains(query) ||
        element.floorNumber.toString().contains(query)).toList();
    notifyListeners();
  }

  double totalPenaltyPayments=0;
  int totalTotalPaymentsCount=0;
  List<SalesReportModelForSe>filterPenaltyReportList=[];
  List<SalesReportModelForSe>penaltyReportList=[];
  bool isLoadingPenaltyPayments=false;
  notifyPenaltyPaymentsLoader(bool value){
    isLoadingPenaltyPayments=value;
    notifyListeners();
  }
  TextEditingController salesPenaltyDateCt = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),
  );
  setSalesPenaltyDateDefault(DateTime date){
    salesPenaltyDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }
  paymentPenaltyExpand(int index){
    filterPenaltyReportList[index].isExpandedList=!filterPenaltyReportList[index].isExpandedList;
    notifyListeners();
  }
  paymentPenaltyCollapse(){
    for(var item in filterPenaltyReportList){
      item.isExpandedList=false;
    }
    notifyListeners();
  }
  Future<void> fetchPenaltyReportForSalesman(
      String userId,
      DateTime startDate,
      DateTime endDate
      ) async {
    try {
      // Start loading state
      notifyPenaltyPaymentsLoader(true);

      // Clear lists at beginning of function
      filterPenaltyReportList.clear();
      penaltyReportList.clear();
      totalPenaltyPayments = 0;
      totalTotalPaymentsCount = 0;

      // Get total card payment amount
      final salesAmount = await  db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("AGREEMENT_TYPE",isEqualTo:"LOST")
          .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
          .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
          .aggregate(sum('TOTAL_PRICE'))
          .get();
      totalPenaltyPayments = salesAmount.getSum('TOTAL_PRICE') ?? 0;

      // Get total card payment count
      final salesCount = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("AGREEMENT_TYPE",isEqualTo:"LOST")
          .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
          .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
          .count()
          .get();

      totalTotalPaymentsCount = salesCount.count ?? 0;
      notifyListeners();

      // Get detailed card payment data
      final snapshot = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("AGREEMENT_TYPE",isEqualTo:"LOST")
          .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
          .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data();

          DateTime saleDate = DateTime.now();
          if (map['ADDED_BY_DATE'] != null) {
            Timestamp timestamp = map['ADDED_BY_DATE'];
            saleDate = timestamp.toDate();
          }

          penaltyReportList.add(SalesReportModelForSe(
              map["CUSTOMER_ID"] ?? "",
              map["CUSTOMER_NAME"] ?? "",
              map["CUSTOMER_CATEGORY"] ?? "",
              map["BUILDING_NAME"] ?? "",
              map["BILL_ID"] ?? "",
              map["CUSTOMER_PHONE"] ?? "",
              map["FLOOR"] ?? "",
              map["ROOM_NUMBER"] ?? "",
              map["DSR_BOTTLES"] ?? 0,
              map['PAYMENT_TYPE'] ?? [],
              saleDate,
              (map["TOTAL_PRICE"] ?? 0).toDouble(),
              0,
              false,
              []
          ));
        }

        filterPenaltyReportList = List.from(penaltyReportList);
      }
    } catch (e) {
      print("Error fetching card sales: $e");
    } finally {
      notifyPenaltyPaymentsLoader(false);
      notifyListeners();
    }
  }

  searchPenaltyReport(String query){
    filterPenaltyReportList = penaltyReportList.where((element) =>
    element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
        element.customerType.toLowerCase().contains(query.toLowerCase()) ||
        element.customerName.toLowerCase().contains(query.toLowerCase()) ||
        element.phone.toString().contains(query.toString()) ||
        element.roomNumber.toString().contains(query) ||
        element.floorNumber.toString().contains(query)).toList();
    notifyListeners();
  }

  double totalCorporatePayments=0;
  int totalTotalCorporatePaymentsCount=0;
  List<SalesReportModelForSe>filterCorporateReportList=[];
  List<SalesReportModelForSe>corporateReportList=[];
  bool isLoadingCorporatePayments=false;
  notifyCorporatePaymentsLoader(bool value){
    isLoadingPenaltyPayments=value;
    notifyListeners();
  }
  TextEditingController salesCorporateDateCt = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),
  );
  setSalesCorporateDateDefault(DateTime date){
    salesCorporateDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }
  paymentCorporateExpand(int index){
    filterCorporateReportList[index].isExpandedList=!filterCorporateReportList[index].isExpandedList;
    notifyListeners();
  }
  paymentCorporateCollapse(){
for(var item in filterCorporateReportList){
  item.isExpandedList=false;
}
    notifyListeners();
  }

  Future<void> fetchCorporateReportForSalesman(
      String userId,
      DateTime startDate,
      DateTime endDate
      ) async {
    try {
      // Start loading state
      notifyCorporatePaymentsLoader(true);

      // Clear lists at beginning of function
      filterCorporateReportList.clear();
      corporateReportList.clear();
      totalCorporatePayments = 0;
      totalTotalCorporatePaymentsCount = 0;

      // Get total card payment amount
      final salesAmount = await  db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
          .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
          .where("CREDIT", isGreaterThan: 0)
          .aggregate(sum('CREDIT'))
          .get();
      totalCorporatePayments = salesAmount.getSum('CREDIT') ?? 0;

      // Get total card payment count
      final salesCount = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
          .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
          .where("CREDIT", isGreaterThan: 0)
          .count()
          .get();

      totalTotalCorporatePaymentsCount = salesCount.count ?? 0;
      notifyListeners();

      // Get detailed card payment data
      final snapshot = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("CREDIT", isGreaterThan: 0)
          .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
          .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data();

          DateTime saleDate = DateTime.now();
          if (map['ADDED_BY_DATE'] != null) {
            Timestamp timestamp = map['ADDED_BY_DATE'];
            saleDate = timestamp.toDate();
          }

          corporateReportList.add(SalesReportModelForSe(
              map["CUSTOMER_ID"] ?? "",
              map["CUSTOMER_NAME"] ?? "",
              map["CUSTOMER_CATEGORY"] ?? "",
              map["BUILDING_NAME"] ?? "",
              map["BILL_ID"] ?? "",
              map["CUSTOMER_PHONE"] ?? "",
              map["FLOOR"] ?? "",
              map["ROOM_NUMBER"] ?? "",
              map["DSR_BOTTLES"] ?? 0,
              map['PAYMENT_TYPE'] ?? [],
              saleDate,
              (map["CREDIT"] ?? 0).toDouble(),
              0,
              false,
              []
          ));
        }

        filterCorporateReportList = List.from(corporateReportList);
      }
    } catch (e) {
      print("Error fetching card sales: $e");
    } finally {
      notifyCorporatePaymentsLoader(false);
      notifyListeners();
    }
  }

  searchCorporateReport(String query){
    filterCorporateReportList = corporateReportList.where((element) =>
    element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
        element.customerType.toLowerCase().contains(query.toLowerCase()) ||
        element.customerName.toLowerCase().contains(query.toLowerCase()) ||
        element.phone.toString().contains(query.toString()) ||
        element.roomNumber.toString().contains(query) ||
        element.floorNumber.toString().contains(query)).toList();
    notifyListeners();
  }


    searchCouponReport(String query){
    filterCouponReportList = couponReportList.where((element) =>
    element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
        element.customerType.toLowerCase().contains(query.toLowerCase()) ||
        element.customerName.toLowerCase().contains(query.toLowerCase()) ||
        element.phone.toString().contains(query.toString()) ||
        element.roomNumber.toString().contains(query) ||
        element.floorNumber.toString().contains(query)).toList();
    notifyListeners();
  }

  List<SalesReportModelForSe>filterCouponReportList=[];
  List<SalesReportModelForSe>couponReportList=[];
  double totalSalesCouponDetails=0;
  int totalSalesCouponCountDetails=0;
  couponExpand(int index){
    filterCouponReportList[index].isExpandedList=!filterCouponReportList[index].isExpandedList;
    notifyListeners();
  }
  Future<void> fetchCouponsData(
      String userId,
      DateTime startDate,
      DateTime endDate,
      ) async {
    try {
      final results = await Future.wait([
      db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("COUPON",isGreaterThan:0)
          .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
          .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
          .count()
          .get(),
      db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
          .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
          .aggregate(sum('COUPON'))
          .get()
      ]);

      totalSalesCouponCountDetails = results[0].count ?? 0;
      totalSalesCouponDetails = results[1].getSum('COUPON') ?? 0;





    final snapshot = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("COUPON", isGreaterThan: 0)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .get();

      couponReportList.clear(); // clear old data
      filterCouponReportList.clear();

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data();

          final model = SalesReportModelForSe(
            map['CUSTOMER_ID'] ?? '',
            map['CUSTOMER_NAME'] ?? '',
            map['CUSTOMER_CATEGORY'] ?? '',
            map['BUILDING_NAME'] ?? '',
            map['BILL_ID'] ?? '',
            map['CUSTOMER_PHONE'] ?? '',
            map['FLOOR'] ?? '',
            map['ROOM_NUMBER'] ?? '',
            map['DSR_BOTTLES'] ?? 0,
            List<dynamic>.from(map['PAYMENT_TYPE'] ?? []),
            (map['ADDED_BY_DATE'] as Timestamp).toDate(),
            (map['COUPON'] ?? 0).toDouble(),
            (map['COUPON'] ?? 0).toDouble(),
            false, // default value for isExpandedList
            List<String>.from(map['COUPONS'] ?? []),
          );

          couponReportList.add(model);
        }

        // By default copy full list to filtered list
        filterCouponReportList.addAll(couponReportList);
        print(filterCouponReportList.length);
        print("ekjfewdlks");
      } else {
        print("No coupons found in this range.");
      }
    } catch (e) {
      print("Error fetching coupon data: $e");
    }finally{
      notifyListeners();
    }
  }

  List<SalesReportModelForSe>creditCustomerList=[];
  List<SalesReportModelForSe>filterCreditCustomerList=[];
  bool isLoadCreditReport=false;
  loadCreditCustomerReport(bool value){
    isLoadCreditReport=value;
    notifyListeners();
  }
  double creditCustomerTotalAmount=0;
  int creditCustomerCount=0;
  TextEditingController reportDateController=TextEditingController();
  var outputDateFormat = DateFormat('dd-MM-yyyy');
  setReportDate(DateTime selectDate){
    reportDateController.text=outputDateFormat.format(selectDate);
    notifyListeners();
  }


  Future<void> fetchCreditCustomerReportForSalesman(String userId, DateTime startDate, DateTime endDate) async {
    loadCreditCustomerReport(true);
    creditCustomerTotalAmount = 0;
    creditCustomerCount = 0;
    filterCreditCustomerList.clear();
    creditCustomerList.clear();

    try {
      // Get count of credit customers
      final queryCount = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .where("CREDIT_CUSTOMER", isEqualTo: "YES")
          .count()
          .get();
      creditCustomerCount = queryCount.count ?? 0;

      // Get total credit amount
      final queryAmount = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .where("CREDIT_CUSTOMER", isEqualTo: "YES")
          .aggregate(sum('CREDIT'))
          .get();
      creditCustomerTotalAmount = queryAmount.getSum('CREDIT') ?? 0;
      print(creditCustomerTotalAmount.toString()+"uhiukhkjhnjkhn");

      // Fetch report details
      final snapshot = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("CREDIT_CUSTOMER", isEqualTo: "YES")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();

      if (snapshot.docs.isNotEmpty) {
        filterCreditCustomerList.clear();
        creditCustomerList.clear();

        for (var doc in snapshot.docs) {
          Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

          DateTime saleDate = DateTime.now();
          if (map['ADDED_BY_DATE'] != null && map['ADDED_BY_DATE'] is Timestamp) {
            saleDate = (map['ADDED_BY_DATE'] as Timestamp).toDate();
          }

          List<String> couponNames = [];
          if (map['COUPONS'] != null) {
            if (map['COUPONS'] is List) {
              List<dynamic> coupons = map['COUPONS'];
              couponNames = coupons
                  .map<String>((coupon) => coupon["NAME"].toString())
                  .toList();
            } else if (map['COUPONS'] is Map) {
              Map<String, dynamic> couponMap = Map<String, dynamic>.from(map['COUPONS']);
              couponNames = couponMap.values
                  .map<String>((coupon) => coupon["NAME"].toString())
                  .toList();
            } else {
              debugPrint("Unexpected type for COUPONS: ${map['COUPONS'].runtimeType}");
            }
          }

          creditCustomerList.add(SalesReportModelForSe(
            map["CUSTOMER_ID"] ?? "",
            map["CUSTOMER_NAME"] ?? "",
            map["CUSTOMER_CATEGORY"] ?? "",
            map["BUILDING_NAME"] ?? "",
            map["INVOICE_NUMBER"] ?? "",
            map["CUSTOMER_PHONE"] ?? "",
            map["FLOOR"] ?? "",
            map["ROOM_NUMBER"] ?? "",
            map["DSR_BOTTLES"] ?? 0,
            map["PAYMENT_TYPE"] ?? "",
            saleDate,
            (map["GRAND_TOTAL"] ?? 0).toDouble(),
            (map["COUPON_AMOUNT"] ?? 0).toDouble(),
            false,
            couponNames,
          ));
        }

        filterCreditCustomerList = List.from(creditCustomerList);
      }

      loadCreditCustomerReport(false);
      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching credit customer report: $e");
      loadCreditCustomerReport(false);
    }
  }

  searchCreditCustomerReportSalesman(String query,){
    filterCreditCustomerList = creditCustomerList.where((element) =>
    // filterList = originalList.where((element) =>
    element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
        element.customerType.toLowerCase().contains(query.toLowerCase()) ||
        element.customerName.toLowerCase().contains(query.toLowerCase()) ||
        element.phone.toString().contains(query.toString()) ||
        element.roomNumber.toString().contains(query) ||
        element.floorNumber.toString().contains(query)).toList();
    notifyListeners();
  }

}
