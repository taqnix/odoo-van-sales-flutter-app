import 'package:flutter/material.dart';

/// Name of the outlet route (see `app_router.dart`): documents are created from it and return to it.
const outletRouteName = 'outlet';

/// Pops everything above the outlet screen (catalog, basket, checkout, receipt ...).
void popToOutlet(BuildContext context) {
  Navigator.of(context).popUntil((route) => route.settings.name == outletRouteName || route.isFirst);
}
