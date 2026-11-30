import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../../../core/utils/money.dart';
import '../../master/data/master_repository.dart';
import '../../sync/data/outbox_repository.dart';
import '../../sync/models/outbox_op.dart';

/// What the salesman found in the van for one load line.
class ReceivedLine {
  const ReceivedLine({required this.productId, required this.uomId, required this.expected, required this.received});
  final int productId;
  final int uomId;
  final double expected;
  final double received;

  bool get differs => (expected - received).abs() > 1e-9;
}

/// Accepts a loading document (`load_accept`): the van stock shows the received quantities at once, the server confirms later.
class LoadService {
  LoadService({required this.db, required this.outbox, required this.master, DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final AppDatabase db;
  final OutboxRepository outbox;
  final MasterRepository master;
  final DateTime Function() _clock;

  /// Returns the state the load gets locally: `accepted`, or `disputed` when any quantity differs.
  Future<String> accept(VanLoad load, List<ReceivedLine> lines, {String? signaturePath, String note = ''}) async {
    final disputed = lines.any((l) => l.differs);
    final state = disputed ? 'disputed' : 'accepted';
    final products = {for (final p in await master.productsByIds(lines.map((l) => l.productId))) p.id: p};
    final received = <Map<String, dynamic>>[];
    for (final l in lines) {
      final factor = products[l.productId]?.uomById(l.uomId)?.factor ?? 1.0;
      received.add({
        'product_id': l.productId,
        'uom_id': l.uomId,
        'qty_received': l.received,
        'qty_base': roundHalfUp(l.received * factor, 6),
      });
    }
    await db.transaction(() async {
      await outbox.enqueue(
        type: OpType.loadAccept,
        refUuid: '${load.id}',
        deviceTime: _clock(),
        payload: {
          'load_id': load.id,
          'lines': [
            for (final l in lines) {'product_id': l.productId, 'uom_id': l.uomId, 'qty_received': l.received}
          ],
          if (signaturePath != null) 'signature_file': signaturePath,
          if (note.isNotEmpty) 'note': note,
        },
      );
      await master.markLoadAccepted(load.id, state: state, received: received, note: note);
    });
    return state;
  }

  static String newKey() => const Uuid().v4();
}
