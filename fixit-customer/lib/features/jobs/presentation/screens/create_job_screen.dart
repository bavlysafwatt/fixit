import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/error_localizer.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/helpers/toast_helper.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_dropdown_field.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../dependency_injection.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../catalog/domain/entities/category.dart';
import '../../../catalog/domain/entities/city.dart';
import '../../../catalog/domain/entities/district.dart';
import '../cubit/create_job_cubit.dart';
import '../cubit/create_job_state.dart';
import '../widgets/photo_picker_field.dart';
import '../widgets/saved_address_selector.dart';
import '../widgets/section_card.dart';

class CreateJobScreen extends StatelessWidget {
  const CreateJobScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<CreateJobCubit>()..init(),
      child: const _CreateJobView(),
    );
  }
}

class _CreateJobView extends StatefulWidget {
  const _CreateJobView();

  @override
  State<_CreateJobView> createState() => _CreateJobViewState();
}

class _CreateJobViewState extends State<_CreateJobView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _detailsController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();

  Category? _selectedCategory;
  DateTime? _preferredTime;
  final List<String> _photoPaths = [];

  String? _categoryError;
  String? _districtError;

  @override
  void dispose() {
    _descriptionController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  Future<void> _pickPreferredTime() async {
    final now = DateTime.now();

    final date = await showDatePicker(
      context: context,
      initialDate: _preferredTime ?? now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (date == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(
        _preferredTime ?? now.add(const Duration(hours: 1)),
      ),
    );
    if (time == null || !mounted) return;

    final picked = DateTime(date.year, date.month, date.day, time.hour, time.minute);

    if (!picked.isAfter(DateTime.now())) {
      showErrorToast(context, AppLocalizations.of(context).preferredTimeFuture);
      return;
    }

    setState(() => _preferredTime = picked);
  }

  Future<void> _pickPhotos() async {
    final l10n = AppLocalizations.of(context);

    if (_photoPaths.length >= maxJobPhotos) {
      showInfoToast(context, l10n.maxPhotosReached);
      return;
    }

    final files = await _imagePicker.pickMultiImage(imageQuality: 75);
    if (!mounted || files.isEmpty) return;

    for (final file in files) {
      if (!mounted) return;

      if (_photoPaths.length >= maxJobPhotos) {
        showInfoToast(context, l10n.maxPhotosReached);
        break;
      }

      final size = await File(file.path).length();
      if (!mounted) return;

      if (size > 5 * 1024 * 1024) {
        showErrorToast(context, l10n.photoTooLarge);
        continue;
      }

      _photoPaths.add(file.path);
    }

    setState(() {});
  }

  void _submit(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<CreateJobCubit>();
    final isValid = _formKey.currentState?.validate() ?? false;
    final district = cubit.state.selectedDistrict;

    setState(() {
      _categoryError = _selectedCategory == null ? l10n.required : null;
      _districtError = district == null ? l10n.required : null;
    });

    if (!isValid || _selectedCategory == null || district == null) {
      return;
    }

    FocusScope.of(context).unfocus();

    cubit.submit(
      categoryId: _selectedCategory!.id,
      districtId: district.id,
      addressDetails: _detailsController.text.trim(),
      description: _descriptionController.text.trim(),
      preferredTime: _preferredTime,
      photoPaths: List.of(_photoPaths),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.newJob)),
      body: BlocConsumer<CreateJobCubit, CreateJobState>(
        listener: (context, state) {
          if (state.status == CreateJobStatus.created) {
            if (state.failedPhotoCount > 0) {
              showErrorToast(context, l10n.jobCreatedPhotosFailed);
            } else {
              showSuccessToast(context, l10n.jobCreated);
            }
            context.go(Routes.home);
            return;
          }

          if (state.status == CreateJobStatus.failure && state.error != null) {
            showErrorToast(context, localizeError(state.error!, l10n));
          }
        },
        builder: (context, state) {
          if (state.status == CreateJobStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == CreateJobStatus.failure &&
              state.categories.isEmpty &&
              state.error != null) {
            return ErrorView(
              message: localizeError(state.error!, l10n),
              onRetry: context.read<CreateJobCubit>().init,
            );
          }

          final isSubmitting = state.status == CreateJobStatus.submitting;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  SectionCard(
                    title: l10n.categoryLabel,
                    icon: LucideIcons.toolCase,
                    child: AppDropdownField<Category>(
                      label: l10n.categoryLabel,
                      hint: l10n.selectCategory,
                      prefixIcon: const Icon(LucideIcons.wrench),
                      items: state.categories,
                      itemLabel: (category) => category.name,
                      value: _selectedCategory,
                      errorText: _categoryError,
                      enabled: !isSubmitting,
                      onChanged: (category) {
                        setState(() {
                          _selectedCategory = category;
                          _categoryError = null;
                        });
                      },
                    ),
                  ),
                  verticalSpace(16),
                  SectionCard(
                    title: l10n.locationSection,
                    icon: LucideIcons.mapPin,
                    child: Column(
                      children: [
                        SavedAddressSelector(
                          addresses: state.savedAddresses,
                          onSelected: (address) {
                            _detailsController.text = address.details;
                            context.read<CreateJobCubit>().selectSavedAddress(address);
                          },
                        ),
                        AppDropdownField<City>(
                          label: l10n.cityLabel,
                          hint: l10n.selectCity,
                          prefixIcon: const Icon(LucideIcons.map),
                          items: state.cities,
                          itemLabel: (city) => city.name,
                          value: state.selectedCity,
                          enabled: !isSubmitting,
                          onChanged: (city) {
                            if (city == null) return;
                            setState(() => _districtError = null);
                            context.read<CreateJobCubit>().selectCity(city);
                          },
                        ),
                        verticalSpace(16),
                        AppDropdownField<District>(
                          label: l10n.districtLabel,
                          hint: l10n.selectDistrict,
                          prefixIcon: const Icon(LucideIcons.mapPin),
                          items: state.districts,
                          itemLabel: (district) => district.name,
                          value: state.selectedDistrict,
                          errorText: _districtError,
                          enabled: !isSubmitting,
                          onChanged: (district) {
                            if (district == null) return;
                            setState(() => _districtError = null);
                            context.read<CreateJobCubit>().selectDistrict(district);
                          },
                        ),
                        verticalSpace(16),
                        AppTextField(
                          controller: _detailsController,
                          label: l10n.addressDetailsField,
                          prefixIcon: const Icon(LucideIcons.house),
                          enabled: !isSubmitting,
                          validator: (value) => validateAddressDetails(value, l10n),
                        ),
                      ],
                    ),
                  ),
                  verticalSpace(16),
                  SectionCard(
                    title: l10n.jobDetailsSection,
                    icon: LucideIcons.messageCircleText,
                    child: Column(
                      children: [
                        AppTextField(
                          controller: _descriptionController,
                          label: l10n.descriptionLabel,
                          maxLines: 4,
                          enabled: !isSubmitting,
                          validator: (value) => validateDescription(value, l10n),
                        ),
                        verticalSpace(16),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: isSubmitting ? null : _pickPreferredTime,
                                icon: const Icon(LucideIcons.calendarClock, size: 18),
                                label: Text(
                                  _preferredTime == null
                                      ? l10n.chooseDateTime
                                      : formatDateTime(_preferredTime!),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                            if (_preferredTime != null)
                              IconButton(
                                onPressed: isSubmitting
                                    ? null
                                    : () => setState(() => _preferredTime = null),
                                icon: const Icon(LucideIcons.x, size: 18),
                                tooltip: l10n.clear,
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  verticalSpace(16),
                  SectionCard(
                    title: l10n.photosLabel,
                    icon: LucideIcons.image,
                    child: PhotoPickerField(
                      photoPaths: _photoPaths,
                      onAdd: _pickPhotos,
                      onRemove: (index) => setState(() => _photoPaths.removeAt(index)),
                      addLabel: l10n.addPhoto,
                    ),
                  ),
                  verticalSpace(28),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: FilledButton(
                      onPressed: isSubmitting ? null : () => _submit(context),
                      child: isSubmitting
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(strokeWidth: 2.5),
                            )
                          : Text(l10n.createJobButton),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
