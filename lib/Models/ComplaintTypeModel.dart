import 'package:cloud_firestore/cloud_firestore.dart';


// Model for Complaint Type
class ComplaintType {
  final String id;
  final String name;
  final List<String> subOptions;
  final Map<String, List<String>> subOptionDetails;
  final bool requiresBottleCount;
  final bool requiresTextInput;

  ComplaintType({
    required this.id,
    required this.name,
    required this.subOptions,
    required this.subOptionDetails,
    required this.requiresBottleCount,
    required this.requiresTextInput,
  });

  factory ComplaintType.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

    if (data == null) {
      return ComplaintType(
        id: doc.id,
        name: '',
        subOptions: [],
        subOptionDetails: {},
        requiresBottleCount: false,
        requiresTextInput: false,
      );
    }

    String name = data['name'] is String ? data['name'] as String : '';
    List<String> subOptions = data['subOptions'] is List
        ? List<String>.from(data['subOptions'].map((e) => e.toString()))
        : [];
    Map<String, List<String>> subOptionDetails = {};
    if (data['subOptionDetails'] is Map) {
      (data['subOptionDetails'] as Map).forEach((key, value) {
        if (key is String && value is List) {
          subOptionDetails[key] = List<String>.from(value.map((e) => e.toString()));
        }
      });
    }

    Map<String, dynamic> metadata = data['metadata'] is Map ? data['metadata'] as Map<String, dynamic> : {};
    bool requiresBottleCount = metadata['requiresBottleCount'] is bool ? metadata['requiresBottleCount'] as bool : false;
    bool requiresTextInput = metadata['requiresTextInput'] is bool ? metadata['requiresTextInput'] as bool : false;

    return ComplaintType(
      id: doc.id,
      name: name,
      subOptions: subOptions,
      subOptionDetails: subOptionDetails,
      requiresBottleCount: requiresBottleCount,
      requiresTextInput: requiresTextInput,
    );
  }


}
