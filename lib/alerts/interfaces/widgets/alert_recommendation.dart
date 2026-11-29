import 'package:flutter/material.dart';

import '../../domain/model/valueobjects/alert.valueobject.dart';

/// EXP-01 treatment: recommendation of an alert and the "Ya lo hice" action (TB-MA-US-01).
/// Only rendered when the backend sent a recommendation, which happens for variant B.
class AlertRecommendation extends StatelessWidget {
  final Alert alert;
  final ValueChanged<Alert>? onActionDone;

  const AlertRecommendation({
    super.key,
    required this.alert,
    this.onActionDone,
  });

  @override
  Widget build(BuildContext context) {
    final recordedAt = alert.actionRecordedAt;

    // Fixed width: the table scrolls horizontally, so the Row gets no width bound of its own.
    // 852 = the six header cells (820) plus the 16 px side padding of each row.
    return Container(
      key: Key('alert-recommendation-${alert.id.value}'),
      width: 852,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      child: Row(
        children: [
          const Icon(Icons.tips_and_updates, color: Color(0xFFF59E0B), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'QUÉ HACER AHORA',
                  style: TextStyle(
                    color: Color(0xFF9CA3AF),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  alert.recommendation ?? '',
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          if (recordedAt != null)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.check_circle, color: Color(0xFF10B981), size: 18),
                const SizedBox(width: 6),
                Text(
                  'Acción registrada ${_time(recordedAt)}',
                  style: const TextStyle(color: Color(0xFF10B981), fontSize: 12),
                ),
              ],
            )
          else
            FilledButton(
              key: Key('alert-action-${alert.id.value}'),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF10B981),
                foregroundColor: const Color(0xFF04120C),
                shape: const StadiumBorder(),
              ),
              onPressed: onActionDone == null ? null : () => onActionDone!(alert),
              child: const Text('Ya lo hice', style: TextStyle(fontWeight: FontWeight.w700)),
            ),
        ],
      ),
    );
  }

  static String _time(String iso) {
    final parsed = DateTime.tryParse(iso)?.toLocal();
    if (parsed == null) return '';
    final h = parsed.hour.toString().padLeft(2, '0');
    final m = parsed.minute.toString().padLeft(2, '0');
    return 'a las $h:$m';
  }
}
