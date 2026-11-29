import 'package:mobile/alerts/domain/model/valueobjects/alert_id.valueobject.dart';
import 'package:mobile/alerts/domain/model/valueobjects/alert_severity.valueobject.dart';
import 'package:mobile/alerts/domain/model/valueobjects/alert_status.valueobject.dart';
import 'package:mobile/alerts/domain/model/valueobjects/metric_type.valueobject.dart';

class Alert {
  final AlertId id;
  final String deviceId;

  final String? spaceId;
  final String? spaceName;
  final String? deviceName;

  final MetricType metric;

  final String metricLabel;
  final String metricUnit;

  final double thresholdValue;
  final double actualValue;

  final String message;

  final AlertStatus status;
  final AlertSeverity severity;

  final String occurredAt;
  final String? resolvedAt;
  final String createdAt;

  /// EXP-01: recommendation sent only to accounts in variant B.
  final String? recommendation;

  /// When the account confirmed it acted on the recommendation.
  final String? actionRecordedAt;

  const Alert({
    required this.id,
    required this.deviceId,
    this.spaceId,
    this.spaceName,
    this.deviceName,
    required this.metric,
    required this.metricLabel,
    required this.metricUnit,
    required this.thresholdValue,
    required this.actualValue,
    required this.message,
    required this.status,
    required this.severity,
    required this.occurredAt,
    this.resolvedAt,
    required this.createdAt,
    this.recommendation,
    this.actionRecordedAt,
  });
}

extension AlertActionCopy on Alert {
  /// Same alert with the time the action was recorded.
  Alert withActionRecordedAt(String recordedAt) => Alert(
        id: id,
        deviceId: deviceId,
        spaceId: spaceId,
        spaceName: spaceName,
        deviceName: deviceName,
        metric: metric,
        metricLabel: metricLabel,
        metricUnit: metricUnit,
        thresholdValue: thresholdValue,
        actualValue: actualValue,
        message: message,
        status: status,
        severity: severity,
        occurredAt: occurredAt,
        resolvedAt: resolvedAt,
        createdAt: createdAt,
        recommendation: recommendation,
        actionRecordedAt: recordedAt,
      );
}
