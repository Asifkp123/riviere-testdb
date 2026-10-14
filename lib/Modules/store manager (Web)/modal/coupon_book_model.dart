import 'package:cloud_firestore/cloud_firestore.dart';

class CouponBookModel {
  final String bookId; // e.g. "AA34503"
  final int bookNumber; // 34503
  final String seriesName; // "AA"
  final String couponId;
  final String couponName;
  final int totalLeafCount;
  final int useCount;
  final int pendingCount;
  final bool useCompleted;
  final List<String> leafNumbers; // ["AA379523", ... "AA379533"]
  final String firstLeafNumber;
  final String lastLeafNumber;
  final String regionId;
  final String regionName;
  final double couponBookPrice;
  final double leafPrice;
  final bool salesStatus; // false if unsold, true if sold to customer
  final String currentHolderType; // 'WAREHOUSE', 'CASHIER', 'SALESMAN', 'CUSTOMER'
  final String currentHolderId;
  final String currentHolderName;
  final Map<String, dynamic>? customerDetails;
  final Map<String, dynamic>? staffAndDateDetails;
  final Map<String, dynamic>? redeemedLeafs; // Map of redeemed leafId -> details
  final DateTime? createdAt;

  CouponBookModel({
    required this.bookId,
    required this.bookNumber,
    required this.seriesName,
    required this.couponId,
    required this.couponName,
    required this.totalLeafCount,
    this.useCount = 0,
    required this.pendingCount,
    this.useCompleted = false,
    required this.leafNumbers,
    required this.firstLeafNumber,
    required this.lastLeafNumber,
    required this.regionId,
    required this.regionName,
    required this.couponBookPrice,
    required this.leafPrice,
    this.salesStatus = false,
    required this.currentHolderType,
    required this.currentHolderId,
    required this.currentHolderName,
    this.customerDetails,
    this.staffAndDateDetails,
    this.redeemedLeafs,
    this.createdAt,
  });

  factory CouponBookModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    DateTime? parsedDate;
    final rawDate = data['createdAt'] ?? data['CREATED_AT'];
    if (rawDate is Timestamp) {
      parsedDate = rawDate.toDate();
    } else if (rawDate is String) {
      parsedDate = DateTime.tryParse(rawDate);
    }

    final rawLeafs = data['leafnumbers'] ?? data['LEAF_NUMBERS'] ?? [];
    final List<String> parsedLeafs = rawLeafs is List ? rawLeafs.map((e) => e.toString()).toList() : [];

    return CouponBookModel(
      bookId: doc.id,
      bookNumber: (data['bookNumber'] ?? data['BOOK_NUMBER'] ?? 0) is int
          ? (data['bookNumber'] ?? data['BOOK_NUMBER'] ?? 0)
          : int.tryParse((data['bookNumber'] ?? data['BOOK_NUMBER'] ?? '0').toString()) ?? 0,
      seriesName: (data['seriesname'] ?? data['seriesName'] ?? data['SERIES_NAME'] ?? '').toString(),
      couponId: (data['couponId'] ?? data['COUPON_ID'] ?? '').toString(),
      couponName: (data['couponName'] ?? data['COUPON_NAME'] ?? '').toString(),
      totalLeafCount: (data['total leaf count'] ?? data['totalLeafCount'] ?? data['TOTAL_LEAF_COUNT'] ?? 0) is int
          ? (data['total leaf count'] ?? data['totalLeafCount'] ?? data['TOTAL_LEAF_COUNT'] ?? 0)
          : int.tryParse((data['total leaf count'] ?? data['totalLeafCount'] ?? data['TOTAL_LEAF_COUNT'] ?? '0').toString()) ?? 0,
      useCount: (data['usecount'] ?? data['useCount'] ?? data['USE_COUNT'] ?? 0) is int
          ? (data['usecount'] ?? data['useCount'] ?? data['USE_COUNT'] ?? 0)
          : int.tryParse((data['usecount'] ?? data['useCount'] ?? data['USE_COUNT'] ?? '0').toString()) ?? 0,
      pendingCount: (data['pendingcount'] ?? data['pendingCount'] ?? data['PENDING_COUNT'] ?? 0) is int
          ? (data['pendingcount'] ?? data['pendingCount'] ?? data['PENDING_COUNT'] ?? 0)
          : int.tryParse((data['pendingcount'] ?? data['pendingCount'] ?? data['PENDING_COUNT'] ?? '0').toString()) ?? 0,
      useCompleted: (data['usecompleted'] ?? data['useCompleted'] ?? data['USE_COMPLETED'] ?? false) == true,
      leafNumbers: parsedLeafs,
      firstLeafNumber: (data['firstLeafNumber'] ?? data['FIRST_LEAF_NUMBER'] ?? '').toString(),
      lastLeafNumber: (data['lastLeafNumber'] ?? data['LAST_LEAF_NUMBER'] ?? '').toString(),
      regionId: (data['region id'] ?? data['regionId'] ?? data['REGION_ID'] ?? '').toString(),
      regionName: (data['regionname'] ?? data['regionName'] ?? data['REGION_NAME'] ?? '').toString(),
      couponBookPrice: (data['couponbook price'] ?? data['couponBookPrice'] ?? data['COUPON_BOOK_PRICE'] ?? 0).toDouble(),
      leafPrice: (data['leafprice'] ?? data['leafPrice'] ?? data['LEAF_PRICE'] ?? 0).toDouble(),
      salesStatus: (data['salesstatus'] ?? data['salesStatus'] ?? data['SALES_STATUS'] ?? false) == true,
      currentHolderType: (data['currentHolderType'] ?? data['CURRENT_HOLDER_TYPE'] ?? 'WAREHOUSE').toString(),
      currentHolderId: (data['currentHolderId'] ?? data['CURRENT_HOLDER_ID'] ?? '').toString(),
      currentHolderName: (data['currentHolderName'] ?? data['CURRENT_HOLDER_NAME'] ?? '').toString(),
      customerDetails: data['customer details'] is Map
          ? Map<String, dynamic>.from(data['customer details'])
          : (data['customerDetails'] is Map ? Map<String, dynamic>.from(data['customerDetails']) : null),
      staffAndDateDetails: data['staff and date details'] is Map
          ? Map<String, dynamic>.from(data['staff and date details'])
          : (data['staffAndDateDetails'] is Map ? Map<String, dynamic>.from(data['staffAndDateDetails']) : null),
      redeemedLeafs: data['redeemedLeafs'] is Map ? Map<String, dynamic>.from(data['redeemedLeafs']) : null,
      createdAt: parsedDate,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'bookId': bookId.toUpperCase().trim(),
      'bookNumber': bookNumber,
      'seriesname': seriesName.toUpperCase().trim(),
      'seriesName': seriesName.toUpperCase().trim(),
      'couponId': couponId,
      'couponName': couponName,
      'total leaf count': totalLeafCount,
      'usecount': useCount,
      'pendingcount': pendingCount,
      'usecompleted': useCompleted,
      'leafnumbers': leafNumbers.map((e) => e.toUpperCase().trim()).toList(),
      'firstLeafNumber': firstLeafNumber.toUpperCase().trim(),
      'lastLeafNumber': lastLeafNumber.toUpperCase().trim(),
      'region id': regionId,
      'regionname': regionName,
      'couponbook price': couponBookPrice,
      'leafprice': leafPrice,
      'salesstatus': salesStatus,
      'currentHolderType': currentHolderType,
      'currentHolderId': currentHolderId,
      'currentHolderName': currentHolderName,
      'customer details': customerDetails,
      'staff and date details': staffAndDateDetails,
      'redeemedLeafs': redeemedLeafs ?? {},
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : FieldValue.serverTimestamp(),
    };
  }
}

class CouponLeafModel {
  final String leafId; // e.g. "AA379523"
  final String seriesName;
  final int bookNumber;
  final String bookId;
  final String status; // 'UNUSED', 'USED', 'CANCELLED'
  final Map<String, dynamic>? statusLog;
  final Map<String, dynamic>? userDetails;
  final Map<String, dynamic>? salesmanDetails;
  final Map<String, dynamic>? scannedByDetails;
  final DateTime? redeemedAt;

  CouponLeafModel({
    required this.leafId,
    required this.seriesName,
    required this.bookNumber,
    required this.bookId,
    this.status = 'UNUSED',
    this.statusLog,
    this.userDetails,
    this.salesmanDetails,
    this.scannedByDetails,
    this.redeemedAt,
  });

  factory CouponLeafModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    DateTime? parsedDate;
    final rawDate = data['redeemedAt'] ?? data['REDEEMED_AT'];
    if (rawDate is Timestamp) {
      parsedDate = rawDate.toDate();
    } else if (rawDate is String) {
      parsedDate = DateTime.tryParse(rawDate);
    }

    return CouponLeafModel(
      leafId: doc.id,
      seriesName: (data['seriname'] ?? data['seriesName'] ?? '').toString(),
      bookNumber: (data['booknumber'] ?? data['bookNumber'] ?? 0) is int
          ? (data['booknumber'] ?? data['bookNumber'] ?? 0)
          : int.tryParse((data['booknumber'] ?? data['bookNumber'] ?? '0').toString()) ?? 0,
      bookId: (data['bookId'] ?? '').toString(),
      status: (data['status'] ?? data['STATUS'] ?? 'UNUSED').toString(),
      statusLog: data['status log'] is Map ? Map<String, dynamic>.from(data['status log']) : null,
      userDetails: data['user details'] is Map ? Map<String, dynamic>.from(data['user details']) : null,
      salesmanDetails: data['salesman details'] is Map ? Map<String, dynamic>.from(data['salesman details']) : null,
      scannedByDetails: data['scannedby details'] is Map ? Map<String, dynamic>.from(data['scannedby details']) : null,
      redeemedAt: parsedDate,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'leafId': leafId.toUpperCase().trim(),
      'seriname': seriesName.toUpperCase().trim(),
      'seriesName': seriesName.toUpperCase().trim(),
      'booknumber': bookNumber,
      'bookId': bookId.toUpperCase().trim(),
      'status': status.toUpperCase().trim(),
      'status log': statusLog,
      'user details': userDetails,
      'salesman details': salesmanDetails,
      'scannedby details': scannedByDetails,
      'redeemedAt': redeemedAt != null ? Timestamp.fromDate(redeemedAt!) : null,
    };
  }
}

class CouponBookTransferModel {
  final String id;
  final Map<String, dynamic> transferDetails;
  final String fromHolderType;
  final String fromHolderId;
  final String toHolderType;
  final String toHolderId;
  final String seriesName;
  final String couponId;
  final int startBook;
  final int endBook;
  final int totalBooks;
  final List<String> bookIds;
  final String status; // 'Pending', 'Approved', 'Rejected'
  final DateTime? createdAt;

  CouponBookTransferModel({
    required this.id,
    required this.transferDetails,
    required this.fromHolderType,
    required this.fromHolderId,
    required this.toHolderType,
    required this.toHolderId,
    required this.seriesName,
    required this.couponId,
    required this.startBook,
    required this.endBook,
    required this.totalBooks,
    required this.bookIds,
    this.status = 'Pending',
    this.createdAt,
  });

  factory CouponBookTransferModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    DateTime? parsedDate;
    final rawDate = data['createdAt'] ?? data['CREATED_AT'];
    if (rawDate is Timestamp) {
      parsedDate = rawDate.toDate();
    } else if (rawDate is String) {
      parsedDate = DateTime.tryParse(rawDate);
    }

    final rawBooks = data['bookIds'] ?? [];
    final List<String> parsedBooks = rawBooks is List ? rawBooks.map((e) => e.toString()).toList() : [];

    return CouponBookTransferModel(
      id: doc.id,
      transferDetails: data['transfer details'] is Map
          ? Map<String, dynamic>.from(data['transfer details'])
          : (data['transferDetails'] is Map ? Map<String, dynamic>.from(data['transferDetails']) : {}),
      fromHolderType: (data['fromHolderType'] ?? data['FROM_HOLDER_TYPE'] ?? '').toString(),
      fromHolderId: (data['fromHolderId'] ?? data['FROM_HOLDER_ID'] ?? '').toString(),
      toHolderType: (data['toHolderType'] ?? data['TO_HOLDER_TYPE'] ?? '').toString(),
      toHolderId: (data['toHolderId'] ?? data['TO_HOLDER_ID'] ?? '').toString(),
      seriesName: (data['seriesName'] ?? data['SERIES_NAME'] ?? '').toString(),
      couponId: (data['couponId'] ?? data['COUPON_ID'] ?? '').toString(),
      startBook: (data['startBook'] ?? data['START_BOOK'] ?? 0) is int
          ? (data['startBook'] ?? data['START_BOOK'] ?? 0)
          : int.tryParse((data['startBook'] ?? data['START_BOOK'] ?? '0').toString()) ?? 0,
      endBook: (data['endBook'] ?? data['END_BOOK'] ?? 0) is int
          ? (data['endBook'] ?? data['END_BOOK'] ?? 0)
          : int.tryParse((data['endBook'] ?? data['END_BOOK'] ?? '0').toString()) ?? 0,
      totalBooks: (data['totalBooks'] ?? data['TOTAL_BOOKS'] ?? 0) is int
          ? (data['totalBooks'] ?? data['TOTAL_BOOKS'] ?? 0)
          : int.tryParse((data['totalBooks'] ?? data['TOTAL_BOOKS'] ?? '0').toString()) ?? 0,
      bookIds: parsedBooks,
      status: (data['status'] ?? data['STATUS'] ?? 'Pending').toString(),
      createdAt: parsedDate,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'transfer details': transferDetails,
      'fromHolderType': fromHolderType,
      'fromHolderId': fromHolderId,
      'toHolderType': toHolderType,
      'toHolderId': toHolderId,
      'seriesName': seriesName.toUpperCase().trim(),
      'couponId': couponId,
      'startBook': startBook,
      'endBook': endBook,
      'totalBooks': totalBooks,
      'bookIds': bookIds.map((e) => e.toUpperCase().trim()).toList(),
      'status': status,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : FieldValue.serverTimestamp(),
    };
  }
}
