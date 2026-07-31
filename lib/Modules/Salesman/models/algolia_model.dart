/// Model for the Firestore document at:
///   collection: "Algolia"
///   doc id:     "CUSTOMERS"
///
/// This document just stores the Algolia credentials/config used to query
/// the actual Algolia index — it does NOT contain customer records itself.
class AlgoliaConfigModel {
  final String appId;
  final String apiKey;
  final String index;

  const AlgoliaConfigModel({
    required this.appId,
    required this.apiKey,
    required this.index,
  });

  factory AlgoliaConfigModel.fromMap(Map<String, dynamic> map) {
    return AlgoliaConfigModel(
      appId: map['AppId']?.toString() ?? '',
      apiKey: map['apiKey']?.toString() ?? '',
      index: map['index']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
    'AppId': appId,
    'apiKey': apiKey,
    'index': index,
  };

  @override
  String toString() => 'AlgoliaConfigModel(appId: $appId, index: $index)';
}