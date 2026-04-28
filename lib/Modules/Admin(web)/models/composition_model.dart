import 'package:cloud_firestore/cloud_firestore.dart';

class CompositionModel {
  String id;
  String en;
  String ar;
  String value;

  CompositionModel({
    required this.id,
    required this.en,
    required this.ar,
    required this.value,
  });

  factory CompositionModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CompositionModel(
      id: doc.id,
      en: data["COMPOSITION_ENGLISH"] ?? "",
      ar: data["COMPOSITION_ARABIC"] ?? "",
      value: data["COMPOSITION_VALUE"] ?? "",
    );
  }
}