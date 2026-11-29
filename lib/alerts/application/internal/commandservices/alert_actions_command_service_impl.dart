import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mobile/core/failure.dart';
import 'package:mobile/alerts/domain/model/commands/record_alert_action.command.dart';
import 'package:mobile/alerts/domain/services/alert_actions.command-service.dart';
import 'package:mobile/alerts/infrastructure/api/gateways/alerts.gateway.dart';

class AlertActionsCommandServiceImpl implements AlertActionsCommandService {
  final AlertsGateway _gateway;

  AlertActionsCommandServiceImpl(this._gateway);

  @override
  Future<Either<Failure, String>> handleRecordAlertAction(
    RecordAlertActionCommand command,
  ) async {
    try {
      final resource = await _gateway.recordAlertAction(alertId: command.alertId.value);
      return Right(resource.recordedAt);
    } on DioException catch (e) {
      final data = e.response?.data;
      final message = data is Map && data['message'] != null
          ? data['message'].toString()
          : e.message ?? 'An unexpected error occurred';
      return Left(Failure(message, statusCode: e.response?.statusCode));
    } catch (_) {
      return const Left(Failure('An unexpected error occurred'));
    }
  }
}
