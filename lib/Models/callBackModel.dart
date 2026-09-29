/// Model class to store details about an agent handling a callback.
class Callbackmodel {
  /// The name of the agent.
  final String agentName;

  /// The unique ID of the agent.
  final String agentID;

  /// The phone number of the agent.
  final String agentPhone;

  Callbackmodel({
    required this.agentName,
    required this.agentID,
    required this.agentPhone,
  });

  /// Creates a [Callbackmodel] from a JSON map (e.g., from Firestore).
  factory Callbackmodel.fromJson(Map<String, dynamic> json) {
    return Callbackmodel(
      agentName: json['agentName'] ?? '',
      agentID: json['agentID'] ?? '',
      agentPhone: json['agentPhone'] ?? '',
    );
  }

  /// Converts the [Callbackmodel] to a JSON map for storing in Firestore.
  Map<String, dynamic> toJson() {
    return {
      'agentName': agentName,
      'agentID': agentID,
      'agentPhone': agentPhone,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Callbackmodel &&
          runtimeType == other.runtimeType &&
          (agentID.isNotEmpty ? agentID == other.agentID : agentName == other.agentName);

  @override
  int get hashCode => agentID.isNotEmpty ? agentID.hashCode : agentName.hashCode;

  @override
  String toString() {
    return 'Callbackmodel(agentName: $agentName, agentID: $agentID, agentPhone: $agentPhone)';
  }
}
