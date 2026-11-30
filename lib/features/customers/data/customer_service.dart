import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../../master/data/master_repository.dart';
import '../../master/models/partner.dart';
import '../../sync/data/outbox_repository.dart';
import '../../sync/models/outbox_op.dart';

/// Creates a new customer on the street (`customer_create`). The customer exists locally at once with a negative id and
/// the cash-only credit mode; the server confirms it (and flags it for approval) at the next sync.
class CustomerService {
  CustomerService({required this.db, required this.outbox, required this.master, DateTime Function()? clock, Uuid? uuid})
      : _clock = clock ?? DateTime.now,
        _uuid = uuid ?? const Uuid();

  final AppDatabase db;
  final OutboxRepository outbox;
  final MasterRepository master;
  final DateTime Function() _clock;
  final Uuid _uuid;

  Future<Partner> create({
    required String name,
    String phone = '',
    String email = '',
    String street = '',
    String city = '',
    required double lat,
    required double lng,
    String note = '',
    String? photoPath,
    int? pricelistId,
  }) async {
    final uuid = _uuid.v4();
    return db.transaction(() async {
      final seq = await outbox.reserveSeq();
      final localId = -seq;
      await outbox.enqueue(
        type: OpType.customerCreate,
        partnerId: localId,
        refUuid: '$localId',
        deviceTime: _clock(),
        localSeq: seq,
        payload: {
          'customer_uuid': uuid,
          'name': name,
          if (phone.isNotEmpty) 'phone': phone,
          if (email.isNotEmpty) 'email': email,
          if (street.isNotEmpty) 'street': street,
          if (city.isNotEmpty) 'city': city,
          'lat': lat,
          'lng': lng,
          if (note.isNotEmpty) 'note': note,
          if (photoPath != null) 'photo_file': photoPath,
        },
      );
      await master.insertLocalPartner(PartnersCompanion.insert(
        id: Value(localId),
        name: name,
        phone: Value(phone),
        email: Value(email),
        street: Value(street),
        city: Value(city),
        latitude: Value(lat),
        longitude: Value(lng),
        pricelistId: Value(pricelistId),
        creditMode: const Value('none'),
        searchText: Value(Partner.searchTextOf(name, '', phone, city)),
      ));
      return (await master.getPartner(localId))!;
    });
  }
}
