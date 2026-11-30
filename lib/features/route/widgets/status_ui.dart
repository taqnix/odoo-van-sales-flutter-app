import 'package:flutter/material.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../visits/data/visit_service.dart';

extension VisitStatusUi on VisitStatus {
  Color get color => switch (this) {
        VisitStatus.toVisit => StatusColors.toVisit,
        VisitStatus.visiting => StatusColors.visiting,
        VisitStatus.visited => StatusColors.visited,
        VisitStatus.noSale => StatusColors.noSale,
        VisitStatus.closed => StatusColors.closed,
        VisitStatus.skipped => StatusColors.skipped,
      };

  IconData get icon => switch (this) {
        VisitStatus.toVisit => Icons.schedule,
        VisitStatus.visiting => Icons.directions_walk,
        VisitStatus.visited => Icons.check_circle,
        VisitStatus.noSale => Icons.remove_shopping_cart_outlined,
        VisitStatus.closed => Icons.storefront_outlined,
        VisitStatus.skipped => Icons.skip_next,
      };

  String label(AppLocalizations l10n) => switch (this) {
        VisitStatus.toVisit => l10n.statusToVisit,
        VisitStatus.visiting => l10n.statusVisiting,
        VisitStatus.visited => l10n.statusVisited,
        VisitStatus.noSale => l10n.statusNoSale,
        VisitStatus.closed => l10n.statusClosed,
        VisitStatus.skipped => l10n.statusSkipped,
      };
}
