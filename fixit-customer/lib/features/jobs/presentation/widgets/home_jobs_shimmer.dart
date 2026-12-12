import 'package:material_ui/material_ui.dart';

import '../../../../core/helpers/spacing.dart';
import 'job_card_shimmer.dart';

/// Shimmering list shown while the jobs are loading.
class HomeJobsShimmer extends StatelessWidget {
  const HomeJobsShimmer({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      itemCount: itemCount,
      separatorBuilder: (_, _) => verticalSpace(12),
      itemBuilder: (_, _) => const JobCardShimmer(),
    );
  }
}
