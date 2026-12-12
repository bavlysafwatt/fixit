import 'package:cached_network_image/cached_network_image.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/job_photo.dart';

class JobPhotosGallery extends StatelessWidget {
  const JobPhotosGallery({super.key, required this.photos});

  final List<JobPhoto> photos;

  void _openImage(BuildContext context, JobPhoto photo) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(16),
          child: Stack(
            alignment: AlignmentDirectional.topEnd,
            children: [
              InteractiveViewer(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: CachedNetworkImage(
                    imageUrl: photo.url,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                icon: const Icon(LucideIcons.x, color: Colors.white),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 120,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: photos.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final photo = photos[index];

          return GestureDetector(
            onTap: () => _openImage(context, photo),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CachedNetworkImage(
                imageUrl: photo.url,
                width: 120,
                height: 120,
                fit: BoxFit.cover,
                placeholder: (_, _) => Container(
                  width: 120,
                  height: 120,
                  color: colorScheme.surfaceContainerHighest,
                ),
                errorWidget: (_, _, _) => Container(
                  width: 120,
                  height: 120,
                  color: colorScheme.surfaceContainerHighest,
                  child: Icon(LucideIcons.imageOff, color: colorScheme.onSurfaceVariant),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
