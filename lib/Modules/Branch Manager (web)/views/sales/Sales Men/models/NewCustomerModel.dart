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
  String customerCode;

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
    this.customerCode = '',
  ]);

  String get displayCustomerId {
    final code = customerCode.trim();
    if (code.isNotEmpty && code.toLowerCase() != 'null' && code != '-') {
      return code;
    }
    final id = customerID.trim();
    if (id.isNotEmpty && id.toLowerCase() != 'null' && id != '-') {
      return id;
    }
    return '-';
  }
}
