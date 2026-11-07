/// Model class to store details about an agent handling a callback.
class Callbackmodel {
  /// The name of the agent.
  final String agentName;

  /// The unique ID of the agent.
  final String agentID;

  /// The phone number of the agent.
  final String agentPhone;

  /// The region of the staff/agent.
  final String staffRegion;

  /// The region ID of the staff/agent.
  final String staffRegionId;

  Callbackmodel({
    required this.agentName,
    required this.agentID,
    required this.agentPhone,
    this.staffRegion = '',
    this.staffRegionId = '',
  });

  /// Creates a [Callbackmodel] from a JSON map (e.g., from Firestore).
  factory Callbackmodel.fromJson(Map<String, dynamic> json) {
    return Callbackmodel(
      agentName: json['agentName'] ?? '',
      agentID: json['agentID'] ?? '',
      agentPhone: json['agentPhone'] ?? '',
      staffRegion: json['STAFF_REGION']?.toString() ??
          json['staffRegion']?.toString() ??
          '',
      staffRegionId: json['STAFF_REGION_ID']?.toString() ??
          json['staffRegionId']?.toString() ??
          '',
    );
  }

  /// Converts the [Callbackmodel] to a JSON map for storing in Firestore.
  Map<String, dynamic> toJson() {
    return {
      'agentName': agentName,
      'agentID': agentID,
      'agentPhone': agentPhone,
      'staffRegion': staffRegion,
      'staffRegionId': staffRegionId,
    };
  }

  @override
  String toString() {
    return 'Callbackmodel(agentName: $agentName, agentID: $agentID, agentPhone: $agentPhone, staffRegion: $staffRegion, staffRegionId: $staffRegionId)';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Callbackmodel &&
          runtimeType == other.runtimeType &&
          agentID == other.agentID;

  @override
  int get hashCode => agentID.hashCode;
}
