import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/service_providers.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/photo_field.dart';
import '../../../core/widgets/snack.dart';
import '../../route/providers/route_providers.dart';
import '../../session/providers/session_provider.dart';
import '../../tracking/domain/tracking_policy.dart';

/// Registers a new customer on the street: details, GPS position of the shop and a photo. Works offline.
class NewCustomerScreen extends ConsumerStatefulWidget {
  const NewCustomerScreen({super.key});

  @override
  ConsumerState<NewCustomerScreen> createState() => _NewCustomerScreenState();
}

class _NewCustomerScreenState extends ConsumerState<NewCustomerScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _street = TextEditingController();
  final _city = TextEditingController();
  final _note = TextEditingController();
  Fix? _fix;
  bool _locating = false;
  bool _saving = false;
  String? _photo;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _locate());
  }

  @override
  void dispose() {
    for (final c in [_name, _phone, _email, _street, _city, _note]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _locate() async {
    setState(() => _locating = true);
    final fix = await ref.read(positionProvider.notifier).refresh();
    if (mounted) {
      setState(() {
        _fix = fix;
        _locating = false;
      });
    }
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    if (!(_form.currentState?.validate() ?? false)) return;
    if (_fix == null) {
      showSnack(context, l10n.locationUnavailable, error: true);
      return;
    }
    setState(() => _saving = true);
    try {
      final p = await ref.read(customerServiceProvider).create(
            name: _name.text.trim(),
            phone: _phone.text.trim(),
            email: _email.text.trim(),
            street: _street.text.trim(),
            city: _city.text.trim(),
            lat: _fix!.lat,
            lng: _fix!.lng,
            note: _note.text.trim(),
            photoPath: _photo,
            pricelistId: ref.read(vanProvider)?.pricelistId,
          );
      ref.read(syncControllerProvider).requestSoon();
      if (mounted) {
        showSnack(context, l10n.customerCreatedLocally);
        context.pushReplacement('/outlet/${p.id}');
      }
    } catch (_) {
      if (mounted) {
        setState(() => _saving = false);
        showSnack(context, l10n.somethingWentWrong, error: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.newCustomer, style: const TextStyle(fontWeight: FontWeight.w800))),
      body: SafeArea(
        child: Form(
          key: _form,
          child: ListView(padding: const EdgeInsets.all(16), children: [
            TextFormField(controller: _name, textCapitalization: TextCapitalization.words, decoration: InputDecoration(labelText: '${l10n.customerName} *'), validator: (v) => (v ?? '').trim().isEmpty ? l10n.required : null),
            const SizedBox(height: 12),
            TextFormField(controller: _phone, keyboardType: TextInputType.phone, decoration: InputDecoration(labelText: l10n.phone)),
            const SizedBox(height: 12),
            TextFormField(controller: _email, keyboardType: TextInputType.emailAddress, decoration: InputDecoration(labelText: l10n.email)),
            const SizedBox(height: 12),
            TextFormField(controller: _street, textCapitalization: TextCapitalization.words, decoration: InputDecoration(labelText: l10n.street)),
            const SizedBox(height: 12),
            TextFormField(controller: _city, textCapitalization: TextCapitalization.words, decoration: InputDecoration(labelText: l10n.city)),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: Icon(_fix == null ? Icons.location_off_outlined : Icons.my_location, color: _fix == null ? theme.colorScheme.error : theme.colorScheme.primary),
                title: Text(_fix == null ? l10n.locationUnavailable : l10n.shopLocationCaptured),
                subtitle: _fix == null ? null : Text('${_fix!.lat.toStringAsFixed(5)}, ${_fix!.lng.toStringAsFixed(5)}  ±${(_fix!.accuracy ?? 0).round()} m'),
                trailing: _locating ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5)) : IconButton(onPressed: _locate, icon: const Icon(Icons.refresh)),
              ),
            ),
            const SizedBox(height: 12),
            PhotoField(path: _photo, onChanged: (p) => setState(() => _photo = p), label: l10n.shopPhoto),
            const SizedBox(height: 12),
            TextFormField(controller: _note, maxLines: 2, decoration: InputDecoration(labelText: l10n.noteOptional)),
            const SizedBox(height: 8),
            Text(l10n.newCustomerCashOnlyHint, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            const SizedBox(height: 20),
            BigButton(label: l10n.save, icon: Icons.check, busy: _saving, onPressed: _save),
          ]),
        ),
      ),
    );
  }
}
