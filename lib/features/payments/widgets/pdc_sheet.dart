import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/utils/dates.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/photo_field.dart';

/// The details of a post-dated check.
class PdcDetails {
  const PdcDetails({required this.checkNo, required this.bank, required this.checkDate, this.photoPath});
  final String checkNo;
  final String bank;

  /// `YYYY-MM-DD`.
  final String checkDate;
  final String? photoPath;
}

/// Bottom sheet that captures a post-dated check: number, bank, date and the photo of the check.
Future<PdcDetails?> showPdcSheet(BuildContext context, {PdcDetails? initial, required bool photoRequired}) {
  return showModalBottomSheet<PdcDetails>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _PdcSheet(initial: initial, photoRequired: photoRequired),
  );
}

class _PdcSheet extends ConsumerStatefulWidget {
  const _PdcSheet({this.initial, required this.photoRequired});
  final PdcDetails? initial;
  final bool photoRequired;

  @override
  ConsumerState<_PdcSheet> createState() => _PdcSheetState();
}

class _PdcSheetState extends ConsumerState<_PdcSheet> {
  late final TextEditingController _no = TextEditingController(text: widget.initial?.checkNo ?? '');
  late final TextEditingController _bank = TextEditingController(text: widget.initial?.bank ?? '');
  late DateTime _date = parseDateKey(widget.initial?.checkDate ?? '') ?? DateTime.now().add(const Duration(days: 30));
  String? _photo;
  String? _error;

  @override
  void initState() {
    super.initState();
    _photo = widget.initial?.photoPath;
  }

  @override
  void dispose() {
    _no.dispose();
    _bank.dispose();
    super.dispose();
  }

  void _save() {
    final l10n = context.l10n;
    if (_no.text.trim().isEmpty) {
      setState(() => _error = l10n.pdcCheckNumberRequired);
      return;
    }
    if (widget.photoRequired && _photo == null) {
      setState(() => _error = l10n.pdcPhotoRequired);
      return;
    }
    Navigator.pop(context, PdcDetails(checkNo: _no.text.trim(), bank: _bank.text.trim(), checkDate: dateKey(_date), photoPath: _photo));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 16 + MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(l10n.pdcTitle, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(l10n.pdcExplain, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 16),
          TextField(controller: _no, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: '${l10n.checkNumber} *', prefixIcon: const Icon(Icons.pin_outlined))),
          const SizedBox(height: 12),
          TextField(controller: _bank, textCapitalization: TextCapitalization.words, decoration: InputDecoration(labelText: l10n.bankName, prefixIcon: const Icon(Icons.account_balance_outlined))),
          const SizedBox(height: 12),
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () async {
              final picked = await showDatePicker(context: context, initialDate: _date, firstDate: DateTime.now().subtract(const Duration(days: 1)), lastDate: DateTime.now().add(const Duration(days: 730)));
              if (picked != null) setState(() => _date = picked);
            },
            child: InputDecorator(
              decoration: InputDecoration(labelText: '${l10n.checkDate} *', prefixIcon: const Icon(Icons.event_outlined)),
              child: Text(dateKey(_date), style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(height: 12),
          PhotoField(path: _photo, onChanged: (p) => setState(() => _photo = p), label: l10n.checkPhoto, required: widget.photoRequired),
          if (_error != null) Padding(padding: const EdgeInsets.only(top: 10), child: Text(_error!, style: TextStyle(color: theme.colorScheme.error, fontWeight: FontWeight.w700))),
          const SizedBox(height: 16),
          BigButton(label: l10n.save, icon: Icons.check, onPressed: _save),
        ]),
      ),
    );
  }
}
