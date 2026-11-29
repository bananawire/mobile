import 'package:mobile/alerts/domain/model/valueobjects/alert_id.valueobject.dart';

/// EXP-01: the account confirms it followed the recommendation of an alert.
class RecordAlertActionCommand {
  final AlertId alertId;

  const RecordAlertActionCommand({required this.alertId});
}
