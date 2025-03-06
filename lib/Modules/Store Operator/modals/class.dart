import 'package:ant_design_flutter/ant_design_flutter.dart';


class LoadedClass {
  String productId;
  String productName;
  TextEditingController controller;
  String productCategory;
  int quantity;

  LoadedClass({
    this.productId = '',
    this.productName = '',
    this.productCategory = '',
    this.quantity = 0,
  }) : controller = TextEditingController(text: "0");
}


class UnloadedClass {
  String productId;
  String productName;
  TextEditingController controller;
  String productCategory;
  int quantity;

  UnloadedClass({
    this.productId = '',
    this.productName = '',
    this.productCategory = '',
    this.quantity = 0,
  }) : controller = TextEditingController(text: "0");
}
