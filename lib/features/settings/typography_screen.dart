import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/font_manager.dart';
import '../../core/theme/theme_provider.dart';
import '../../core/utils/formatters.dart';
import '../../shared/components/liquid_glass.dart';

class TypographyScreen extends ConsumerStatefulWidget {
  const TypographyScreen({super.key});

  @override
  ConsumerState<TypographyScreen> createState() => _TypographyScreenState();
}

class _TypographyScreenState extends ConsumerState<TypographyScreen> {
  String? _previewFontId;
  bool _importing = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final fontState = ref.watch(fontManagerProvider);
    final notifier = ref.read(fontManagerProvider.notifier);
    final isGlass = ref.watch(themeSettingsProvider).isLiquidGlass;

    final previewId = _previewFontId ?? fontState.selectedFontId;
    final previewIsApplied = previewId == fontState.selectedFontId;
    final previewName =
        FontManager.displayNameFor(previewId, fontState.importedFonts);
    final custom = fontState.customization;
    final supportedWeights = fontState.activeSupportedWeights;

    TextStyle previewStyle({
      required double size,
      FontWeight? weight,
      double? letterSpacing,
      Color? color,
    }) {
      return FontManager.styleForFont(
        fontId: previewId,
        imported: fontState.importedFonts,
        base: TextStyle(
          fontSize: size,
          fontWeight: weight ?? custom.baseWeight,
          letterSpacing: (letterSpacing ?? 0.0) + custom.letterSpacing,
          color: color ?? scheme.onSurface,
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Typography & Fonts'),
        actions: [
          TextButton.icon(
            onPressed: () async {
              await notifier.resetToDefault();
              setState(() => _previewFontId = null);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Reset typography to default (Inter).'),
                  ),
                );
              }
            },
            icon: const Icon(Icons.restart_alt_rounded, size: 18),
            label: const Text('Reset'),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(16, 8, 16, isGlass ? 48 : 32),
        children: [
          // ---------------- Live Font Preview Card ----------------
          GlassCard(
            useBackdropBlur: true,
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        previewIsApplied ? 'ACTIVE' : 'PREVIEW',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: scheme.onPrimaryContainer,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        previewName,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (!previewIsApplied)
                      FilledButton(
                        onPressed: () async {
                          await notifier.selectFont(previewId);
                          setState(() => _previewFontId = null);
                        },
                        child: const Text('Apply'),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'Nova Store',
                  style: previewStyle(
                    size: 28 * custom.sizeScale * custom.headingScale,
                    weight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Signal Private Messenger',
                  style: previewStyle(
                    size: 16 * custom.sizeScale * custom.headingScale,
                    weight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Discover verified open-source Android apps from F-Droid and IzzyOnDroid with crisp offline browsing and SHA-256 verification.',
                  style: previewStyle(
                    size: 13.5 * custom.sizeScale * custom.bodyScale,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    FilledButton(
                      onPressed: () {},
                      child: Text(
                        'Install',
                        style: previewStyle(
                          size: 13.5 * custom.sizeScale,
                          weight: FontWeight.w600,
                          color: scheme.onPrimary,
                        ),
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () {},
                      child: Text(
                        'Details',
                        style: previewStyle(
                          size: 13.5 * custom.sizeScale,
                          weight: FontWeight.w600,
                          color: scheme.primary,
                        ),
                      ),
                    ),
                    Text(
                      'Home  •  Explore  •  Updates',
                      style: previewStyle(
                        size: 11.5 * custom.sizeScale,
                        weight: FontWeight.w600,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ---------------- Built-in Fonts ----------------
          const SizedBox(height: 22),
          const _Header(title: 'Built-in fonts'),
          GlassCard(
            child: Column(
              children: [
                for (var i = 0; i < FontManager.builtInFonts.length; i++) ...[
                  if (i > 0) const Divider(indent: 16, endIndent: 16),
                  _BuiltInFontTile(
                    spec: FontManager.builtInFonts[i],
                    isActive:
                        fontState.selectedFontId == FontManager.builtInFonts[i].id,
                    isPreviewing: previewId == FontManager.builtInFonts[i].id,
                    onTap: () => setState(
                      () => _previewFontId = FontManager.builtInFonts[i].id,
                    ),
                    onApply: () async {
                      await notifier.selectFont(FontManager.builtInFonts[i].id);
                      setState(() => _previewFontId = null);
                    },
                  ),
                ],
              ],
            ),
          ),

          // ---------------- Custom Imported Fonts ----------------
          const SizedBox(height: 22),
          _Header(
            title: 'Custom fonts (.ttf / .otf)',
            trailing: TextButton.icon(
              onPressed: _importing
                  ? null
                  : () async {
                      setState(() => _importing = true);
                      final res = await notifier.importFontFile();
                      if (mounted) {
                        setState(() => _importing = false);
                        if (res.success && res.font != null) {
                          setState(() => _previewFontId = null);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Imported & applied "${res.font!.label}".',
                              ),
                            ),
                          );
                        } else if (res.error != null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(res.error!)),
                          );
                        }
                      }
                    },
              icon: _importing
                  ? const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.upload_file_rounded, size: 18),
              label: const Text('Import'),
            ),
          ),
          GlassCard(
            child: fontState.importedFonts.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      children: [
                        Icon(
                          Icons.font_download_outlined,
                          color: scheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'No custom fonts imported yet. Tap Import to load a .ttf or .otf file.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : Column(
                    children: [
                      for (var i = 0; i < fontState.importedFonts.length; i++) ...[
                        if (i > 0) const Divider(indent: 16, endIndent: 16),
                        _ImportedFontTile(
                          font: fontState.importedFonts[i],
                          isActive: fontState.selectedFontId ==
                              fontState.importedFonts[i].id,
                          onTap: () => setState(
                            () => _previewFontId = fontState.importedFonts[i].id,
                          ),
                          onApply: () async {
                            await notifier
                                .selectFont(fontState.importedFonts[i].id);
                            setState(() => _previewFontId = null);
                          },
                          onRename: () => _showRenameDialog(
                            context,
                            fontState.importedFonts[i],
                          ),
                          onDelete: () async {
                            await notifier
                                .deleteImportedFont(fontState.importedFonts[i].id);
                            if (_previewFontId == fontState.importedFonts[i].id) {
                              setState(() => _previewFontId = null);
                            }
                          },
                        ),
                      ],
                    ],
                  ),
          ),

          // ---------------- Typography Customization ----------------
          const SizedBox(height: 22),
          const _Header(title: 'Typography customization'),
          GlassCard(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _CustomSlider(
                  label: 'Font size scaling',
                  valueLabel: '${(custom.sizeScale * 100).round()}%',
                  value: custom.sizeScale,
                  min: 0.85,
                  max: 1.30,
                  onChanged: (v) => notifier.updateCustomization(
                    custom.copyWith(sizeScale: v),
                  ),
                ),
                _CustomSlider(
                  label: 'Heading size',
                  valueLabel: '${(custom.headingScale * 100).round()}%',
                  value: custom.headingScale,
                  min: 0.85,
                  max: 1.35,
                  onChanged: (v) => notifier.updateCustomization(
                    custom.copyWith(headingScale: v),
                  ),
                ),
                _CustomSlider(
                  label: 'Body text size',
                  valueLabel: '${(custom.bodyScale * 100).round()}%',
                  value: custom.bodyScale,
                  min: 0.85,
                  max: 1.30,
                  onChanged: (v) => notifier.updateCustomization(
                    custom.copyWith(bodyScale: v),
                  ),
                ),
                _CustomSlider(
                  label: 'Letter spacing',
                  valueLabel: custom.letterSpacing.toStringAsFixed(2),
                  value: custom.letterSpacing,
                  min: -0.5,
                  max: 2.0,
                  onChanged: (v) => notifier.updateCustomization(
                    custom.copyWith(letterSpacing: v),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Font weight (${supportedWeights.length} supported)',
                  style: theme.textTheme.labelMedium,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: supportedWeights.map((w) {
                    return ChoiceChip(
                      label: Text(
                        FontCustomization.weightLabel(w),
                        style: TextStyle(fontWeight: w),
                      ),
                      selected: custom.baseWeightValue == w.value,
                      onSelected: (_) => notifier.updateCustomization(
                        custom.copyWith(baseWeightValue: w.value),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showRenameDialog(
    BuildContext context,
    ImportedFont font,
  ) async {
    final ctrl = TextEditingController(text: font.label);
    await showGlassDialog<void>(
      context: context,
      ref: ref,
      builder: (ctx) => AlertDialog(
        title: const Text('Rename font'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Font label'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              await ref
                  .read(fontManagerProvider.notifier)
                  .renameImportedFont(font.id, ctrl.text);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}

class _BuiltInFontTile extends StatelessWidget {
  const _BuiltInFontTile({
    required this.spec,
    required this.isActive,
    required this.isPreviewing,
    required this.onTap,
    required this.onApply,
  });

  final BuiltInFontSpec spec;
  final bool isActive;
  final bool isPreviewing;
  final VoidCallback onTap;
  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListTile(
      onTap: onTap,
      title: Text(
        spec.label,
        style: FontManager.styleForFont(
          fontId: spec.id,
          imported: const [],
          base: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      subtitle: Text(
        '${spec.subtitle} • ${spec.supportedWeights.length} weights',
        style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
      ),
      trailing: isActive
          ? Icon(Icons.check_circle_rounded, color: scheme.primary)
          : TextButton(
              onPressed: onApply,
              child: Text(isPreviewing ? 'Apply' : 'Use'),
            ),
    );
  }
}

class _ImportedFontTile extends StatelessWidget {
  const _ImportedFontTile({
    required this.font,
    required this.isActive,
    required this.onTap,
    required this.onApply,
    required this.onRename,
    required this.onDelete,
  });

  final ImportedFont font;
  final bool isActive;
  final VoidCallback onTap;
  final VoidCallback onApply;
  final VoidCallback onRename;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListTile(
      onTap: onTap,
      title: Text(
        font.label,
        style: TextStyle(
          fontFamily: font.familyName,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        '${font.extension.toUpperCase()} • ${Formatters.bytes(font.sizeBytes)}',
        style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isActive)
            Icon(Icons.check_circle_rounded, color: scheme.primary, size: 20)
          else
            TextButton(onPressed: onApply, child: const Text('Use')),
          PopupMenuButton<String>(
            onSelected: (v) {
              if (v == 'rename') onRename();
              if (v == 'delete') onDelete();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'rename', child: Text('Rename')),
              PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ],
      ),
    );
  }
}

class _CustomSlider extends StatelessWidget {
  const _CustomSlider({
    required this.label,
    required this.valueLabel,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  final String label;
  final String valueLabel;
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: theme.textTheme.labelMedium),
            Text(
              valueLabel,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        Slider(
          value: value.clamp(min, max),
          min: min,
          max: max,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Row(
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const Spacer(),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
