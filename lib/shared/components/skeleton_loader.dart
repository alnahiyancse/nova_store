import 'package:material_ui/material_ui.dart';

/// Subtle animated loading skeleton box without external dependencies.
class SkeletonBox extends StatefulWidget {
  const SkeletonBox({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 12,
  });

  final double width;
  final double height;
  final double borderRadius;

  @override
  State<SkeletonBox> createState() => _SkeletonBoxState();
}

class _SkeletonBoxState extends State<SkeletonBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final base = scheme.surfaceContainerHigh;
    final highlight = scheme.surfaceContainerHighest;

    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            color: Color.lerp(base, highlight, _controller.value),
          ),
        );
      },
    );
  }
}

/// Skeleton list row mimicking an app catalog tile.
class AppListSkeleton extends StatelessWidget {
  const AppListSkeleton({super.key, this.count = 6});

  final int count;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: count,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (_, __) {
        return const Padding(
          padding: EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              SkeletonBox(width: 56, height: 56, borderRadius: 14),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SkeletonBox(width: 150, height: 15, borderRadius: 6),
                    SizedBox(height: 8),
                    SkeletonBox(width: double.infinity, height: 12, borderRadius: 6),
                    SizedBox(height: 6),
                    SkeletonBox(width: 96, height: 11, borderRadius: 6),
                  ],
                ),
              ),
              SizedBox(width: 12),
              SkeletonBox(width: 72, height: 34, borderRadius: 14),
            ],
          ),
        );
      },
    );
  }
}
