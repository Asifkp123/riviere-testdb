import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class DatabaseFunctionController with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final TextEditingController addNewRouteController = TextEditingController();
  final CollectionReference Routes =
      FirebaseFirestore.instance.collection('Routes');
  // final CollectionReference Region =
  // FirebaseFirestore.instance.collection('ADD_REGION');

  Future<void> addRoute(
      String regionId, String routeId, String routeName) async {
    Map<String, String> routeData = {routeId: routeName};
    await db.collection('REGIONS').doc(regionId).set({
      'routes': routeData,
    });
  }

  void deleteRoute(docId) {
    Routes.doc(docId).delete();
  }
}
