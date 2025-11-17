import 'dart:convert';
import 'dart:typed_data';

class BannerModel {
  final String id;
  final Uint8List imageBytes;

  BannerModel({
    required this.id,
    required this.imageBytes,
  });

  factory BannerModel.fromMap(Map<String, dynamic> map, String documentId) {
    return BannerModel(
      id: documentId,
      imageBytes: base64Decode(map["BANNER_IMAGE"]),
    );
  }
}
