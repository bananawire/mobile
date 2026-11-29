import 'package:fpdart/fpdart.dart';
import 'package:mobile/core/failure.dart';
import 'package:mobile/alerts/domain/model/commands/record_alert_action.command.dart';

abstract class AlertActionsCommandService {
  /// Returns the time the action was recorded. A [Failure] with status 409 means the alert
  /// already had an action; 404 means it does not exist or belongs to another account.
  Future<Either<Failure, String>> handleRecordAlertAction(
    RecordAlertActionCommand command,
  );
}
