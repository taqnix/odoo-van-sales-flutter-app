import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../master/data/master_repository.dart';

final loadsProvider = StreamProvider<List<VanLoad>>((ref) => ref.watch(masterRepositoryProvider).watchLoads());

final loadProvider = StreamProvider.family<VanLoad?, int>((ref, id) => ref.watch(masterRepositoryProvider).watchLoad(id));

/// Loads waiting for the salesman's acceptance.
final pendingLoadsProvider = Provider<List<VanLoad>>((ref) => (ref.watch(loadsProvider).value ?? const <VanLoad>[]).where((l) => l.isPending).toList());
