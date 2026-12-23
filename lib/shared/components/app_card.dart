import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/utils/formatters.dart';
import '../../data/models/store_models.dart';
import 'app_icon.dart';
import 'liquid_glass.dart';

/// Featured hero card used in the Home screen horizontal carousel.
class FeaturedAppCard extends StatelessWidget {
  const FeaturedAppCard({
    super.key,
    required this.app,
    required this.onTap,
  });

  final StoreApp app;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final screenshot = app.screenshots.isNotEmpty ? app.screenshots.first : null;

    return GlassCard(
      borderRadius: 22,
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: SizedBox(
          width: 300,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Banner image or sleek tonal header
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (screenshot != null)
                      CachedNetworkImage(
                        imageUrl: screenshot,
                        fit: BoxFit.cover,
                        memCacheWidth: 640,
                        errorWidget: (_, __, ___) => _tonalHeader(scheme),
                        placeholder: (_, __) => _tonalHeader(scheme),
                      )
                    else
                      _tonalHeader(scheme),
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.45),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          app.repoName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    AppIcon(name: app.name, iconUrl: app.iconUrl, size: 46),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            app.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            app.summary.isNotEmpty
                                ? app.summary
                                : app.developer,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: scheme.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tonalHeader(ColorScheme scheme) {
    return Container(
      color: scheme.primaryContainer.withValues(alpha: 0.6),
      alignment: Alignment.center,
      child: Icon(
        Icons.apps_rounded,
        size: 48,
        color: scheme.primary.withValues(alpha: 0.35),
      ),
    );
  }
}

/// Compact vertical card for horizontal carousels on Home.
class CompactAppCard extends StatelessWidget {
  const CompactAppCard({
    super.key,
    required this.app,
    required this.onTap,
  });

  final StoreApp app;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return SizedBox(
      width: 112,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: AppIcon(
                  name: app.name,
                  iconUrl: app.iconUrl,
                  size: 72,
                  borderRadius: 18,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                app.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelLarge?.copyWith(fontSize: 13),
              ),
              const SizedBox(height: 2),
              Text(
                app.categories.isNotEmpty
                    ? app.categories.first
                    : Formatters.bytes(app.latestSizeBytes),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Full-width app row used in Explore, Search, Updates, and Favorites.
class AppListTile extends StatelessWidget {
  const AppListTile({
    super.key,
    required this.app,
    required this.onTap,
    this.trailing,
    this.subtitleOverride,
    this.showRepoBadge = true,
  });

  final StoreApp app;
  final VoidCallback onTap;
  final Widget? trailing;
  final String? subtitleOverride;
  final bool showRepoBadge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            AppIcon(name: app.name, iconUrl: app.iconUrl, size: 54),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          app.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      if (showRepoBadge) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: scheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            app.repoName,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitleOverride ??
                        (app.summary.isNotEmpty ? app.summary : app.developer),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontSize: 12.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        'v${app.latestVersionName}',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: scheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        Formatters.bytes(app.latestSizeBytes),
                        style: TextStyle(
                          fontSize: 11.5,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      if (app.lastUpdatedAt > 0) ...[
                        const SizedBox(width: 8),
                        Text(
                          Formatters.relativeTime(app.lastUpdatedAt),
                          style: TextStyle(
                            fontSize: 11.5,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 10),
              trailing!,
            ],
          ],
        ),
      ),
    );
  }
}
