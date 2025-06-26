
class SalesReportModelForSe {
  String customerId;
  String customerName;
  String customerType;
  String buildingName;
  String invoiceId;
  String phone;
  String floorNumber;
  String roomNumber;
  int bottleCount;
  List<dynamic> paymentType;
  DateTime saleDate;
  bool  isExpandedList;
  double totalAmount;
  double couponAmount;
  List<String>coupons;
  SalesReportModelForSe(
      this.customerId,
      this.customerName,
      this.customerType,
      this.buildingName,
      this.invoiceId,
      this.phone,
      this.floorNumber,
      this.roomNumber,
      this.bottleCount,
      this.paymentType,
      this.saleDate,
      this.totalAmount,
      this.couponAmount,
      this.isExpandedList,
      this.coupons,
      );
}