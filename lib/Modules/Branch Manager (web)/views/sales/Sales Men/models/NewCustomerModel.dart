class NewCustomerModel {
  int slNo;
  String customerID;
  String name;
  String rountNo;
  DateTime? joinDate;
  String addedExcecutive;
  int intialBottles;
  int dsrBottles;
  String thisWeek;
  String lastWeek;
  String secondLastWeek;
  String region;
  String customerCategory;
  String customerType;
  String addedByType;

  NewCustomerModel(
    this.slNo,
    this.customerID,
    this.name,
    this.rountNo,
    this.joinDate,
    this.addedExcecutive,
    this.intialBottles,
    this.dsrBottles,
    this.thisWeek,
    this.lastWeek,
    this.secondLastWeek, [
    this.region = '-',
    this.customerCategory = '-',
    this.customerType = '-',
    this.addedByType = '-',
  ]);
}
