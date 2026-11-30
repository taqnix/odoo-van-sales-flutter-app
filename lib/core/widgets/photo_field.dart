import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/session/providers/session_provider.dart';
import '../l10n/l10n.dart';
import '../service_providers.dart';
import '../services/image_compressor.dart';
import '../services/image_picker_service.dart';

/// Takes a photo (camera or gallery), compresses it with the server's `sync.photo_*` settings and stores it in the app
/// folder. Returns the file path or null when cancelled.
Future<String?> capturePhoto(WidgetRef ref, PickSource source) async {
  final bytes = await ref.read(imagePickerServiceProvider).pick(source);
  if (bytes == null) return null;
  final sync = ref.read(configProvider).sync;
  final jpeg = await ImageCompressor.compress(bytes, maxPx: sync.photoMaxPx, quality: sync.photoQuality);
  return ref.read(attachmentStoreProvider).savePhoto(jpeg);
}

/// A photo slot: thumbnail, "Take photo" and "Gallery" buttons. [required] shows a marker.
class PhotoField extends ConsumerWidget {
  const PhotoField({super.key, required this.path, required this.onChanged, this.label, this.required = false});

  final String? path;
  final ValueChanged<String?> onChanged;
  final String? label;
  final bool required;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    Future<void> pick(PickSource s) async {
      final p = await capturePhoto(ref, s);
      if (p != null) onChanged(p);
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: required && path == null ? theme.colorScheme.error : theme.colorScheme.outlineVariant),
      ),
      child: Row(children: [
        GestureDetector(
          onTap: path == null ? () => pick(PickSource.camera) : null,
          child: Container(
            width: 72,
            height: 72,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(color: theme.colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(12)),
            child: path == null
                ? Icon(Icons.add_a_photo_outlined, color: theme.colorScheme.onSurfaceVariant)
                : Image.file(File(path!), fit: BoxFit.cover, errorBuilder: (_, _, _) => const Icon(Icons.broken_image_outlined)),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text((label ?? l10n.photo) + (required ? ' *' : ''), style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Wrap(spacing: 8, runSpacing: 4, children: [
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(minimumSize: const Size(0, 40), padding: const EdgeInsets.symmetric(horizontal: 12)),
                onPressed: () => pick(PickSource.camera),
                icon: const Icon(Icons.photo_camera_outlined, size: 18),
                label: Text(l10n.takePhoto),
              ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(minimumSize: const Size(0, 40), padding: const EdgeInsets.symmetric(horizontal: 12)),
                onPressed: () => pick(PickSource.gallery),
                icon: const Icon(Icons.photo_library_outlined, size: 18),
                label: Text(l10n.chooseFromGallery),
              ),
              if (path != null) IconButton(onPressed: () => onChanged(null), icon: const Icon(Icons.delete_outline)),
            ]),
          ]),
        ),
      ]),
    );
  }
}
