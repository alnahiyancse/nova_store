import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

/// Displays an application icon from a repository URL (cached), raw Android
/// PNG bytes, or a clean Material 3 monogram fallback.
class AppIcon extends StatelessWidget {
  const AppIcon({
    super.key,
    required this.name,
    this.iconUrl,
    this.iconBytes,
    this.size = 52,
    this.borderRadius,
  });

  final String name;
  final String? iconUrl;
  final Uint8List? iconBytes;
  final double size;
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final radius = borderRadius ?? (size * 0.24);

    Widget child;
    if (iconBytes != null && iconBytes!.isNotEmpty) {
      child = Image.memory(
        iconBytes!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        errorBuilder: (_, __, ___) => _fallback(scheme),
      );
    } else if (iconUrl != null && iconUrl!.isNotEmpty) {
      child = CachedNetworkImage(
        imageUrl: iconUrl!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        memCacheWidth: (size * 2.5).round(),
        memCacheHeight: (size * 2.5).round(),
        fadeInDuration: const Duration(milliseconds: 160),
        placeholder: (_, __) => _placeholder(scheme),
        errorWidget: (_, __, ___) => _fallback(scheme),
      );
    } else {
      child = _fallback(scheme);
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: scheme.outlineVariant.withValues(alpha: 0.4),
          width: 0.7,
        ),
        color: scheme.surfaceContainerHigh,
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }

  Widget _placeholder(ColorScheme scheme) {
    return Container(
      color: scheme.surfaceContainerHighest.withValues(alpha: 0.6),
    );
  }

  Widget _fallback(ColorScheme scheme) {
    final letter = name.trim().isNotEmpty ? name.trim()[0].toUpperCase() : '?';
    final hash = name.codeUnits.fold<int>(0, (a, b) => a + b);
    final colors = [
      scheme.primaryContainer,
      scheme.secondaryContainer,
      scheme.tertiaryContainer,
    ];
    final onColors = [
      scheme.onPrimaryContainer,
      scheme.onSecondaryContainer,
      scheme.onTertiaryContainer,
    ];
    final idx = hash % colors.length;
    return Container(
      color: colors[idx],
      alignment: Alignment.center,
      child: Text(
        letter,
        style: TextStyle(
          fontSize: size * 0.42,
          fontWeight: FontWeight.w700,
          color: onColors[idx],
        ),
      ),
    );
  }
}
