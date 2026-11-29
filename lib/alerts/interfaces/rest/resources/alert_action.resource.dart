class AlertActionResource {
  final String id;
  final String alertId;
  final int secondsSinceEmitted;
  final String recordedAt;

  const AlertActionResource({
    required this.id,
    required this.alertId,
    required this.secondsSinceEmitted,
    required this.recordedAt,
  });

  factory AlertActionResource.fromJson(Map<String, dynamic> json) {
    return AlertActionResource(
      id: (json['id'] ?? '').toString(),
      alertId: (json['alertId'] ?? '').toString(),
      secondsSinceEmitted: (json['secondsSinceEmitted'] as num?)?.toInt() ?? 0,
      recordedAt: (json['recordedAt'] ?? '').toString(),
    );
  }
}
