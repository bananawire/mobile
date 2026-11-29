  import 'package:mobile/alerts/interfaces/rest/resources/alert_action.resource.dart';
  import 'package:mobile/alerts/interfaces/rest/resources/alert_page.resource.dart';
  import 'package:mobile/alerts/interfaces/rest/resources/daily_alert_summary.resource.dart';

  abstract class AlertsGateway {
    /// EXP-01: POST /alerts/{alertId}/actions (201, 404 or 409).
    Future<AlertActionResource> recordAlertAction({required String alertId});

    Future<AlertPageResource> getAlerts({
      required int page,
      required int size,
      List<String>? status,
    });

    Future<AlertPageResource> getAlertsByDevice({
      required String deviceId,
      required int page,
      required int size,
      List<String>? status,
    });

    Future<AlertPageResource> getAlertsBySpace({
      required String spaceId,
      required int page,
      required int size,
      List<String>? status,
    });

    Future<List<DailyAlertSummaryResource>> getCurrentUserDailyAlertSummary({
      required int days,
    });

    Future<List<DailyAlertSummaryResource>> getDailyAlertSummary({
      required String spaceId,
      required int days,
    });
  }
