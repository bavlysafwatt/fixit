import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/helpers/spacing.dart';

/// Skeleton of a job card, used while the jobs list is loading.
class JobCardShimmer extends StatelessWidget {
  const JobCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Shimmer.fromColors(
      baseColor: colorScheme.surfaceContainerHighest,
      highlightColor: colorScheme.surfaceContainerLow,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _block(width: 44, height: 44, radius: 14),
                horizontalSpace(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _block(width: 140, height: 14, radius: 6),
                      verticalSpace(6),
                      _block(width: 90, height: 10, radius: 6),
                    ],
                  ),
                ),
                _block(width: 64, height: 22, radius: 20),
              ],
            ),
            verticalSpace(14),
            _block(width: double.infinity, height: 12, radius: 6),
            verticalSpace(6),
            _block(width: 200, height: 12, radius: 6),
            verticalSpace(12),
            Row(
              children: [
                _block(width: 80, height: 10, radius: 6),
                const Spacer(),
                _block(width: 24, height: 10, radius: 6),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _block({required double width, required double height, required double radius}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
