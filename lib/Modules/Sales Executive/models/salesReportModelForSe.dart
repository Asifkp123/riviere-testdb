
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Sales%20Executive/models/customerDetailsModel.dart';

import '../../SalesManager/modalClass/coupenModel.dart';

  class SalesReportModelForSe {
    String customerId;
    String customerCode;
    String customerName;
    String customerType;
    String buildingName;
    String invoiceId;
    String phone;
    String floorNumber;
    String roomNumber;
    int bottleCount;
    List<dynamic> paymentType;
    List<dynamic> agreements;
    DateTime saleDate;
    bool isExpandedList;
    double totalAmount;
    double totalBillAmount;
    double totalPrice;
    double couponAmount;
    List<String> coupons;
    int waterQuantity;
    Map<String, dynamic> products;
    List<Map<String, dynamic>> productsList; // ✅ Added field
    final Map<String, dynamic> couponDataList;
    String agreementType;
    FiveGallonBottleModel fiveGallonBottle;
    String approvedCreditCustomer;
    double depositReturnAmount;
    double cash;
    double card;
    double coupon;
    double bankAmount;
    String bankType;
    String cardType;
    int couponCount;
    double credit;
    double couponBook;
    double couponAmountBook;
    Map<String, dynamic> couponData;
    String taxCategory;
    double vatAmount;
    int focBottles;
    int mfocBottles;
    int petBottleFocCount;
    final List<Map<String, dynamic>> couponDetails;
    String addedByName;
    double petBottleTotalAmount;


    SalesReportModelForSe({
      required this.customerId,
      this.customerCode = '',
      required this.customerName,
      required this.customerType,
      required this.buildingName,
      required this.invoiceId,
      required this.phone,
      required this.floorNumber,
      required this.roomNumber,
      required this.bottleCount,
      required this.paymentType,
      required this.agreements,
      required this.saleDate,
      required this.totalAmount,
      required this.totalBillAmount,
      required this.totalPrice,
      required this.couponAmount,
      required this.isExpandedList,
      required this.coupons,
      required this.waterQuantity,
      required this.products,
      required this.productsList, // ✅ required
      required this.couponDataList,
      required this.agreementType,
      FiveGallonBottleModel? fiveGallonBottle,
      required this.approvedCreditCustomer,
      required this.depositReturnAmount,
      required this.cash,
      required this.card,
      required this.coupon,
      required this.bankAmount,
      required this.bankType,
      this.cardType = '',
      required this.couponCount,
      required this.credit,
      required this.couponBook,
      required this.couponAmountBook,
      required this.couponData,
      this.taxCategory = 'INCLUDING',
      this.vatAmount = 0,
      this.focBottles = 0,
      this.mfocBottles = 0,
      this.petBottleFocCount = 0,
      required this.couponDetails,
      required this.addedByName,
      this.petBottleTotalAmount = 0,
    }) : fiveGallonBottle = fiveGallonBottle ??
        FiveGallonBottleModel(
          deposit: 0,
          facility: 0,
          totalPrice: 0,
          totalCount: 0,
          depositPrice: 0,
          facilityPrice: 0,
        );
    static String _safeString(dynamic value) {
      if (value == null) return "";
      if (value is String) return value;
      if (value is Map) {

        return (value["TYPE"] ?? "").toString();
      }
      if (value is List) return "";
      return value.toString();
    }
    factory SalesReportModelForSe.fromMap(Map<String, dynamic> map) {
      // Handle saleDate
      DateTime saleDate = DateTime.now();
      if (map['ADDED_BY_DATE'] != null) {
        var dateVal = map['ADDED_BY_DATE'];
        if (dateVal is String) {
          saleDate = DateTime.tryParse(dateVal) ?? DateTime.now();
        } else if (dateVal is Timestamp) {
          saleDate = dateVal.toDate();
        }
      }

      // Handle coupons list
      List<String> couponNames = [];
      if (map['COUPONS'] != null) {
        if (map['COUPONS'] is List) {
          List<dynamic> coupons = map['COUPONS'];
          couponNames =
              coupons.map<String>((coupon) => coupon["NAME"].toString()).toList();
        } else if (map['COUPONS'] is Map) {
          Map<String, dynamic> couponMap = map['COUPONS'];
          couponNames =
              couponMap.values.map<String>((coupon) => coupon["NAME"].toString()).toList();
        }
      }

      // Handle FIVE_GALLON_BOTTLE
      FiveGallonBottleModel fiveGallonBottle = FiveGallonBottleModel(
        deposit: 0,
        facility: 0,
        totalPrice: 0,
        totalCount: 0,
        depositPrice: 0,
        facilityPrice: 0,
        totalVatAmount: 0,
      );
      if (map['FIVE_GALLON_BOTTLE'] != null) {
        try {
          fiveGallonBottle = FiveGallonBottleModel.fromMap(
              map['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>);
        } catch (e) {
          print('Error parsing FIVE_GALLON_BOTTLE: $e');
        }
      }

      // Handle PRODUCTS — both as Map<ProductsModel> and List<Map<String, dynamic>>
      Map<String, ProductsModel> products = {};
      List<Map<String, dynamic>> productsList = [];
      if (map['FILLED_FIVE_GALLON_BOTTLE'] != null) {
        int totalFiveGallon = map['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        int couponCount = map['NUMBER_OF_COUPONS'] ?? 0;
        int fiveGallon = totalFiveGallon - couponCount;
        if (fiveGallon > 0) {
          productsList.add({
            'productName': 'Water',
            'category': 'Water',
            'price': map['CUSTOMER_PRICE'] ?? 6.5,
            'qty': fiveGallon.toDouble(),
            'agreementType': '',
            'plan': '',
            'productId': '',
            'returnProductId': '',
            'imageUrl': '',
            'totalVatAmount': map['FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL'] ?? 6.5,
            // 'productVatTotal': value["PRODUCT_VAT_AMOUNT_TOTAL"] ?? "",

          });
        }
      }
      if (map['PRODUCTS'] != null) {
        var productsData = map['PRODUCTS'];

        if (productsData is Map) {
          productsData.forEach((key, value) {
            if (value is Map<String, dynamic>) {
              products[key] = ProductsModel.fromMap(value);
              productsList.add({
                'productName': value["NAME"] ?? "",
                'category': value["CATEGORY"] ?? "",
                'price': (value["PRICE"] ?? 0).toDouble(),
                'qty': (value["QUANTITY"] ?? 0).toDouble(),
                'foc': (value["FOC"] ?? 0).toInt(),
                'agreementType': value["AGREEMENT_TYPE"] ?? "",
                'plan': value["PLAN"] ?? "",
                'productId': value["PRODUCT_ID"] ?? "",
                'returnProductId': value["RETURN_PRODUCT_ID"] ?? "",
                'imageUrl': value["IMAGE_URL"] ?? "",
                'productVatTotal': value["PRODUCT_VAT_AMOUNT_TOTAL"] ?? "",
              });
            }
          });
        } else if (productsData is List) {
          for (var value in productsData) {
            if (value is Map<String, dynamic>) {
              productsList.add({
                'productName': value["NAME"] ?? "",
                'category': value["CATEGORY"] ?? "",
                'price': (value["PRICE"] ?? 0).toDouble(),
                'qty': (value["QUANTITY"] ?? 0).toDouble(),
                'foc': (value["FOC"] ?? 0).toInt(),
                'agreementType': value["AGREEMENT_TYPE"] ?? "",
                'plan': value["PLAN"] ?? "",
                'productId': value["PRODUCT_ID"] ?? "",
                'returnProductId': value["RETURN_PRODUCT_ID"] ?? "",
                'imageUrl': value["IMAGE_URL"] ?? "",
                'productVatTotal': value["PRODUCT_VAT_AMOUNT_TOTAL"] ?? "",

              });
            }
          }
        }
      }


      // Handle COUPON_DATA
      Map<String, CouponModel> couponsList = {};
      if (map['COUPON_DATA'] != null) {
        try {
          final couponMap = map['COUPON_DATA'] as Map<String, dynamic>;
          couponMap.forEach((key, value) {
            couponsList[key] = CouponModel.fromMap(value as Map<String, dynamic>);
          });
        } catch (e) {
          print('Error parsing COUPON_DATA: $e');
        }
      }

      List<Map<String, dynamic>> couponDetailsList = [];

      if (map['COUPON_DETAILS'] != null) {
        var detailsData = map['COUPON_DETAILS'];

        if (detailsData is List) {
          for (var value in detailsData) {
            if (value is Map<String, dynamic>) {
              couponDetailsList.add({
                'couponId': value['coupon_id'] ?? '',
                'couponName': value['coupon_name'] ?? '',
                'leafCount': (value['leaf_count'] ?? 0).toInt(),
                'leafPrice': (value['leaf_price'] ?? 0).toDouble(),
                'redeemedCount': (value['redeemed_count'] ?? 0).toInt(),
                'totalAmount': (value['total_amount'] ?? 0).toDouble(),
              });
            }
          }
        }
      }


      return SalesReportModelForSe(
        customerId: map["CUSTOMER_ID"] ?? "",
        customerCode: (map["CUSTOMER_CODE"] ??
                map["customer code"] ??
                map["customerCode"] ??
                map["customer_code"] ??
                map["CUSTOMER_NUMBER"] ??
                map["CUST_CODE"] ??
                "")
            .toString(),
        customerName: map["CUSTOMER_NAME"] ?? "",
        customerType: map["CUSTOMER_CATEGORY"] ?? "",
        buildingName: map["BUILDING_NAME"] ?? "",
        invoiceId: map["INVOICE_NUMBER"] ?? "",
        phone: map["CUSTOMER_PHONE"] ?? "",
        floorNumber: map["FLOOR"] ?? "",
        roomNumber: map["ROOM_NUMBER"] ?? "",
        bottleCount: map["DSR_BOTTLES"] ?? 0,
        paymentType: map["PAYMENT_TYPE"] is List
            ? map["PAYMENT_TYPE"]
            : [map["PAYMENT_TYPE"]],
        agreements: map["AGREEMENTS"] is List
            ? map["AGREEMENTS"]
            : [map["AGREEMENTS"]],
        saleDate: saleDate,
        totalAmount: (map["GRAND_TOTAL"] ?? 0).toDouble(),
        totalBillAmount: (map["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
        totalPrice: (map["TOTAL_PRICE"] ?? 0).toDouble(),
        couponAmount: (map["COUPON_AMOUNT"] ?? 0).toDouble(),
        isExpandedList: false,
        coupons: couponNames,
        waterQuantity: map["FILLED_FIVE_GALLON_BOTTLE"] ?? 0,
        products: products,
        productsList: productsList, // ✅ now parsed
        couponDataList: couponsList,
        agreementType: map["AGREEMENT_TYPE"] ?? '',
        fiveGallonBottle: fiveGallonBottle,
        approvedCreditCustomer: map["APPROVED_CREDIT_CUSTOMER"] ?? '',
        depositReturnAmount: (map["RETURN_AMOUNT"] ?? 0).toDouble(),
        cash: (map["CASH"] ?? 0).toDouble(),
        card: (map["CARD"] ?? 0).toDouble(),
        coupon: (map["COUPON"] ?? 0).toDouble(),
        bankAmount: (map["BANK_AMOUNT"] ?? 0).toDouble(),
        bankType: _safeString(map["BANK_TYPE"]),
        cardType: _safeString(map["CARD_TYPE"]),
        couponCount: (map["NUMBER_OF_COUPONS"] ?? 0).toInt(),
        credit: (map["CREDIT"] ?? 0).toDouble(),
        couponBook: (map["COUPON"] ?? 0).toDouble(),
        couponAmountBook: (map["COUPON_AMOUNT"] ?? 0).toDouble(),
        couponData: map["COUPON_DATA"] ?? {},
        taxCategory: _parseTaxCategory(map["TAX_CATEGORY"]),
        vatAmount: (map["VAT_AMOUNT"] ?? 0).toDouble(),
        focBottles: (map["FOC_BOTTLES"] ?? 0).toInt() ,
        mfocBottles: (map["M_FOC_BOTTLES"] ?? 0).toInt() ,
        petBottleFocCount: (map["PET_BOTTLE_FOC_COUNT"] ?? 0).toInt() ,
        couponDetails: couponDetailsList,
        addedByName: map["ADDED_BY_NAME"] ?? "",
        petBottleTotalAmount: (map["PETBOTTLE_TOTAL_AMOUNT"] ?? 0).toDouble(),
      );
    }

    static String _parseTaxCategory(dynamic value) {
      if (value == null) return 'INCLUDING';
      final raw = value.toString().trim().toUpperCase();
      if (raw.isEmpty) return 'INCLUDING';
      return raw;
    }
  }

