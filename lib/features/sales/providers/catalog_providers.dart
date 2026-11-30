import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../ledger/data/ledger_repository.dart';
import '../../master/models/product.dart';

/// Catalog query: text and category (null = all).
typedef CatalogQuery = ({String query, int? categoryId});

final catalogProductsProvider = StreamProvider.autoDispose.family<List<Product>, CatalogQuery>(
  (ref, q) => ref.watch(masterRepositoryProvider).watchProducts(query: q.query, categoryId: q.categoryId, limit: 5000),
);

/// What this customer bought before, newest first (favourites, preferred UoM and return prices).
final soldToProvider = StreamProvider.family<List<SoldItem>, int>((ref, partnerId) => ref.watch(ledgerRepositoryProvider).watchSoldTo(partnerId));
