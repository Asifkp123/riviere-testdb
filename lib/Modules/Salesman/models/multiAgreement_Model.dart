import 'package:flutter/cupertino.dart';

class AgreementData {
  int dsrSaleCount;
  int dsrReturnCount;
  int numberOfCoupons;
  int fiveGallonReturnQuantity;
  int lostDepositQuantity;
  int extraFiveGallonDepositQty;
  int extraFiveGallonFacilityQty;
  TextEditingController returnDsrCt;

  AgreementData({
    this.dsrSaleCount = 0,
    this.dsrReturnCount = 0,
    this.numberOfCoupons = 0,
    this.fiveGallonReturnQuantity = 0,
    this.lostDepositQuantity = 0,
    this.extraFiveGallonDepositQty = 0,
    this.extraFiveGallonFacilityQty = 0,
    TextEditingController? returnDsrCt,
  }) : returnDsrCt = returnDsrCt ?? TextEditingController();
}
