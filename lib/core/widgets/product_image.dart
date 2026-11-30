import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers.dart';

/// Tests switch product pictures off (no network, no cache directory).
final productImagesEnabledProvider = Provider<bool>((ref) => true);

/// A product picture from the server (authenticated, cached on the phone). Offline or without a picture it shows a
/// coloured tile with the first letter of the name.
class ProductImage extends ConsumerWidget {
  const ProductImage({super.key, required this.url, required this.name, this.size = 52});

  final String url;
  final String name;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final letter = name.trim().isEmpty ? '?' : name.trim().characters.first.toUpperCase();
    final placeholder = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: scheme.secondaryContainer, borderRadius: BorderRadius.circular(12)),
      child: Text(letter, style: TextStyle(fontSize: size * 0.4, fontWeight: FontWeight.w800, color: scheme.onSecondaryContainer)),
    );
    if (url.isEmpty || !ref.watch(productImagesEnabledProvider)) return placeholder;
    final api = ref.watch(apiClientProvider);
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: CachedNetworkImage(
        imageUrl: api.absoluteUrl(url),
        httpHeaders: api.authHeaders,
        width: size,
        height: size,
        fit: BoxFit.cover,
        placeholder: (_, _) => placeholder,
        errorWidget: (_, _, _) => placeholder,
        fadeInDuration: const Duration(milliseconds: 120),
      ),
    );
  }
}
