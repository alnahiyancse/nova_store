import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/theme_provider.dart';

/// Ambient layered backdrop rendered behind all routes when Liquid Glass is active.
/// Wrapped in [RepaintBoundary] so scrolling glass cards never repaint the orbs.
class LiquidGlassBackdrop extends ConsumerWidget {
  const LiquidGlassBackdrop({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(themeSettingsProvider);
    if (!settings.isLiquidGlass) return child;

    final config = settings.glass;
    final isLight = config.isLightGlass;
    final palette = isLight
        ? config.backgroundPreset.lightColors()
        : config.backgroundPreset.colors;

    final orbAlpha = isLight ? 0.42 : 0.34;
    final reduceMotion = MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          child: AnimatedContainer(
            duration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 420),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: palette,
              ),
            ),
            child: Stack(
              children: [
                // Top-left luminous refraction orb
                Positioned(
                  top: -90,
                  left: -70,
                  child: _GlowOrb(
                    size: 320,
                    color: (isLight
                            ? const Color(0xFF818CF8)
                            : const Color(0xFF6366F1))
                        .withValues(alpha: orbAlpha),
                  ),
                ),
                // Mid-right cyan caustic orb
                Positioned(
                  top: 220,
                  right: -95,
                  child: _GlowOrb(
                    size: 300,
                    color: (isLight
                            ? const Color(0xFF38BDF8)
                            : const Color(0xFF0EA5E9))
                        .withValues(alpha: orbAlpha * 0.9),
                  ),
                ),
                // Bottom-left teal depth orb
                Positioned(
                  bottom: -110,
                  left: 30,
                  child: _GlowOrb(
                    size: 340,
                    color: (isLight
                            ? const Color(0xFF34D399)
                            : const Color(0xFF14B8A6))
                        .withValues(alpha: orbAlpha * 0.78),
                  ),
                ),
              ],
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color,
            color.withValues(alpha: 0.0),
          ],
        ),
      ),
    );
  }
}

/// Real Liquid Glass container using [ClipRRect] + [BackdropFilter]
/// (`ImageFilter.blur`) + specular refraction border + soft depth shadow.
class LiquidGlassSurface extends ConsumerWidget {
  const LiquidGlassSurface({
    super.key,
    required this.child,
    this.borderRadius = 22,
    this.padding,
    this.margin,
    this.enableBlur = true,
    this.blurMultiplier = 1.0,
    this.opacityBoost = 0.0,
    this.onTap,
  });

  final Widget child;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final bool enableBlur;
  final double blurMultiplier;
  final double opacityBoost;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(themeSettingsProvider);
    final config = settings.glass;
    final isLight = config.isLightGlass;
    final reduceMotion = MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    final effectiveBlur = enableBlur
        ? (config.blurSigma * blurMultiplier * (reduceMotion ? 0.55 : 1.0))
            .clamp(0.0, 28.0)
        : 0.0;

    final baseAlpha = (config.opacity + opacityBoost + (isLight ? 0.14 : 0.0))
        .clamp(0.08, 0.78);

    final fillTop = isLight
        ? Colors.white.withValues(alpha: (baseAlpha + 0.12).clamp(0.16, 0.85))
        : Colors.white.withValues(alpha: (baseAlpha * 0.42 + config.brightness * 0.14).clamp(0.08, 0.36));

    final fillBottom = isLight
        ? Colors.white.withValues(alpha: (baseAlpha - 0.04).clamp(0.12, 0.70))
        : Color.lerp(
            const Color(0xFF0F172A),
            const Color(0xFF475569),
            config.brightness,
          )!
            .withValues(alpha: baseAlpha);

    final borderTopColor =
        Colors.white.withValues(alpha: isLight ? 0.86 : 0.38);
    final borderBottomColor =
        Colors.white.withValues(alpha: isLight ? 0.32 : 0.10);

    final radius = BorderRadius.circular(borderRadius);

    Widget content = Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [fillTop, fillBottom],
        ),
        border: Border.all(
          color: borderTopColor.withValues(
            alpha: (borderTopColor.a + borderBottomColor.a) * 0.55,
          ),
          width: 1.05,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isLight ? 0.06 : 0.24),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Subtle top specular highlight band for authentic glass depth
          Positioned(
            top: 0,
            left: borderRadius * 0.5,
            right: borderRadius * 0.5,
            height: 1.2,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Colors.white.withValues(alpha: isLight ? 0.9 : 0.48),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          child,
        ],
      ),
    );

    if (onTap != null) {
      content = Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: content,
        ),
      );
    }

    Widget clipped = ClipRRect(
      borderRadius: radius,
      child: effectiveBlur > 0.2
          ? BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: effectiveBlur,
                sigmaY: effectiveBlur,
              ),
              child: content,
            )
          : content,
    );

    if (margin != null) {
      clipped = Padding(padding: margin!, child: clipped);
    }
    return clipped;
  }
}

/// Drop-in card that renders a frosted [LiquidGlassSurface] in Liquid Glass
/// mode and a clean Material 3 [Card] in Light/Dark modes.
///
/// Inside scrolling lists, pass [useBackdropBlur]: `false` when many cards
/// appear simultaneously to maintain silky 60–120fps scrolling while keeping
/// the specular refraction gradient, borders, and depth shadows.
class GlassCard extends ConsumerWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.color,
    this.borderRadius = 22,
    this.useBackdropBlur = false,
    this.padding,
    this.margin,
    this.clipBehavior = Clip.antiAlias,
  });

  final Widget child;
  final Color? color;
  final double borderRadius;
  final bool useBackdropBlur;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Clip clipBehavior;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isGlass = ref.watch(themeSettingsProvider).isLiquidGlass;
    if (!isGlass) {
      return Card(
        color: color,
        margin: margin,
        clipBehavior: clipBehavior,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: BorderSide(
            color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.5),
            width: 0.8,
          ),
        ),
        child: padding != null ? Padding(padding: padding!, child: child) : child,
      );
    }

    return LiquidGlassSurface(
      borderRadius: borderRadius,
      enableBlur: useBackdropBlur,
      padding: padding,
      margin: margin,
      child: child,
    );
  }
}

/// Rounded floating frosted-glass bottom navigation bar used in Liquid Glass mode.
class GlassFloatingNavBar extends ConsumerWidget {
  const GlassFloatingNavBar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.updateCount,
  });

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final int updateCount;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final settings = ref.watch(themeSettingsProvider);
    final isLight = settings.glass.isLightGlass;
    final reduceMotion = MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    final items = [
      (icon: Icons.home_outlined, active: Icons.home_rounded, label: 'Home'),
      (icon: Icons.explore_outlined, active: Icons.explore_rounded, label: 'Explore'),
      (
        icon: Icons.system_update_outlined,
        active: Icons.system_update_rounded,
        label: 'Updates',
      ),
      (icon: Icons.apps_outlined, active: Icons.apps_rounded, label: 'Installed'),
      (
        icon: Icons.settings_outlined,
        active: Icons.settings_rounded,
        label: 'Settings',
      ),
    ];

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
        child: RepaintBoundary(
          child: LiquidGlassSurface(
            borderRadius: 28,
            blurMultiplier: 1.15,
            opacityBoost: 0.08,
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(items.length, (i) {
                final item = items[i];
                final selected = i == selectedIndex;
                final showBadge = i == 2 && updateCount > 0;

                return Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onDestinationSelected(i),
                    child: AnimatedContainer(
                      duration: reduceMotion
                          ? Duration.zero
                          : const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        color: selected
                            ? (isLight
                                ? Colors.white.withValues(alpha: 0.68)
                                : Colors.white.withValues(alpha: 0.18))
                            : Colors.transparent,
                        border: selected
                            ? Border.all(
                                color: Colors.white
                                    .withValues(alpha: isLight ? 0.9 : 0.32),
                                width: 0.9,
                              )
                            : null,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Badge(
                            isLabelVisible: showBadge,
                            label: Text('$updateCount'),
                            child: Icon(
                              selected ? item.active : item.icon,
                              size: 22,
                              color: selected
                                  ? scheme.primary
                                  : scheme.onSurface.withValues(alpha: 0.78),
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            item.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight:
                                  selected ? FontWeight.w700 : FontWeight.w500,
                              color: selected
                                  ? scheme.onSurface
                                  : scheme.onSurface.withValues(alpha: 0.74),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

/// Shows a blurred frosted-glass modal bottom sheet in Liquid Glass mode,
/// or a standard Material 3 sheet otherwise.
Future<T?> showGlassModalBottomSheet<T>({
  required BuildContext context,
  required WidgetRef ref,
  required WidgetBuilder builder,
}) {
  final settings = ref.read(themeSettingsProvider);
  if (!settings.isLiquidGlass) {
    return showModalBottomSheet<T>(context: context, builder: builder);
  }
  final sigma = settings.glass.blurSigma.clamp(0.0, 24.0);
  return showModalBottomSheet<T>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (ctx) => ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            color: (settings.glass.isLightGlass
                    ? Colors.white
                    : const Color(0xFF0F172A))
                .withValues(alpha: settings.glass.isLightGlass ? 0.72 : 0.62),
            border: Border(
              top: BorderSide(
                color: Colors.white
                    .withValues(alpha: settings.glass.isLightGlass ? 0.85 : 0.28),
              ),
            ),
          ),
          child: builder(ctx),
        ),
      ),
    ),
  );
}

/// Shows a blurred frosted-glass dialog in Liquid Glass mode,
/// or a standard Material 3 dialog otherwise.
Future<T?> showGlassDialog<T>({
  required BuildContext context,
  required WidgetRef ref,
  required WidgetBuilder builder,
}) {
  final settings = ref.read(themeSettingsProvider);
  if (!settings.isLiquidGlass) {
    return showDialog<T>(context: context, builder: builder);
  }
  final sigma = (settings.glass.blurSigma * 0.85).clamp(0.0, 20.0);
  return showDialog<T>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.36),
    builder: (ctx) => BackdropFilter(
      filter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
      child: builder(ctx),
    ),
  );
}
