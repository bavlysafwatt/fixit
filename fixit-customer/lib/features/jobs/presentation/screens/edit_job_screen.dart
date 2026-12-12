import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/error_localizer.dart';
import '../../../../core/helpers/date_time_picker.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/helpers/toast_helper.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_dropdown_field.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../dependency_injection.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../catalog/domain/entities/category.dart';
import '../../../catalog/domain/entities/district.dart';
import '../../domain/entities/job.dart';
import '../cubit/edit_job_cubit.dart';
import '../cubit/edit_job_state.dart';
import '../widgets/section_card.dart';

class EditJobScreen extends StatelessWidget {
  const EditJobScreen({super.key, required this.job});

  final Job job;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<EditJobCubit>()..init(job),
      child: _EditJobView(job: job),
    );
  }
}

class _EditJobView extends StatefulWidget {
  const _EditJobView({required this.job});

  final Job job;

  @override
  State<_EditJobView> createState() => _EditJobViewState();
}

class _EditJobViewState extends State<_EditJobView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _descriptionController;
  late final TextEditingController _detailsController;

  Category? _selectedCategory;
  District? _selectedDistrict;
  DateTime? _preferredTime;

  @override
  void initState() {
    super.initState();
    _descriptionController = TextEditingController(
      text: widget.job.description,
    );
    _detailsController = TextEditingController(text: widget.job.addressDetails);
    _preferredTime = widget.job.preferredTime;
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  Future<void> _pickPreferredTime() async {
    final picked = await pickFutureDateTime(context, initial: _preferredTime);

    if (picked != null && mounted) {
      setState(() => _preferredTime = picked);
    }
  }

  void _submit(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      return;
    }

    final categoryId = _selectedCategory?.id ?? widget.job.categoryId;
    if (categoryId == null) {
      showErrorToast(context, l10n.required);
      return;
    }

    FocusScope.of(context).unfocus();

    final preferredTimeChanged = _preferredTime != widget.job.preferredTime;

    context.read<EditJobCubit>().save(
      categoryId: categoryId,
      description: _descriptionController.text.trim(),
      preferredTime: preferredTimeChanged ? _preferredTime : null,
      districtId: _selectedDistrict?.id,
      addressDetails: _selectedDistrict != null
          ? _detailsController.text.trim()
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.editJob)),
      body: BlocConsumer<EditJobCubit, EditJobState>(
        listener: (context, state) {
          if (state.status == EditJobStatus.saved) {
            showSuccessToast(context, l10n.jobUpdated);
            context.pop(true);
          }

          if (state.status == EditJobStatus.failure && state.error != null) {
            showErrorToast(context, localizeError(state.error!, l10n));
          }
        },
        builder: (context, state) {
          if (state.status == EditJobStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          Category? currentCategory = _selectedCategory;
          final targetCategoryId =
              _selectedCategory?.id ?? widget.job.categoryId;
          for (final category in state.categories) {
            if (category.id == targetCategoryId) {
              currentCategory = category;
            }
          }

          // Preselect the job's district once its city's districts load.
          District? currentDistrict = _selectedDistrict;
          if (currentDistrict == null && widget.job.districtId != null) {
            for (final district in state.districts) {
              if (district.id == widget.job.districtId) {
                currentDistrict = district;
              }
            }
          }

          final isSaving = state.status == EditJobStatus.saving;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  SectionCard(
                    title: l10n.jobDetailsSection,
                    icon: LucideIcons.messageCircleText,
                    child: Column(
                      children: [
                        AppDropdownField<Category>(
                          label: l10n.categoryLabel,
                          hint: l10n.selectCategory,
                          prefixIcon: const Icon(LucideIcons.wrench),
                          items: state.categories,
                          itemLabel: (category) => category.name,
                          value: currentCategory,
                          enabled: !isSaving,
                          onChanged: (category) =>
                              setState(() => _selectedCategory = category),
                        ),
                        verticalSpace(16),
                        AppTextField(
                          controller: _descriptionController,
                          label: l10n.descriptionLabel,
                          maxLines: 4,
                          enabled: !isSaving,
                          validator: (value) =>
                              validateDescription(value, l10n),
                        ),
                      ],
                    ),
                  ),
                  verticalSpace(16),
                  SectionCard(
                    title: l10n.locationSection,
                    icon: LucideIcons.mapPin,
                    child: Column(
                      children: [
                        AppDropdownField(
                          label: l10n.cityLabel,
                          hint: l10n.selectCity,
                          prefixIcon: const Icon(LucideIcons.map),
                          items: state.cities,
                          itemLabel: (city) => city.name,
                          value: state.selectedCity,
                          enabled: !isSaving,
                          onChanged: (city) {
                            if (city == null) return;
                            setState(() => _selectedDistrict = null);
                            context.read<EditJobCubit>().selectCity(city);
                          },
                        ),
                        verticalSpace(16),
                        AppDropdownField<District>(
                          label: l10n.districtLabel,
                          hint: l10n.selectDistrict,
                          prefixIcon: const Icon(LucideIcons.mapPin),
                          items: state.districts,
                          itemLabel: (district) => district.name,
                          value: currentDistrict,
                          enabled: !isSaving,
                          onChanged: (district) =>
                              setState(() => _selectedDistrict = district),
                        ),
                        verticalSpace(16),
                        AppTextField(
                          controller: _detailsController,
                          label: l10n.addressDetailsField,
                          prefixIcon: const Icon(LucideIcons.house),
                          enabled: !isSaving,
                          validator: (value) => _selectedDistrict == null
                              ? null
                              : validateAddressDetails(value, l10n),
                        ),
                      ],
                    ),
                  ),
                  verticalSpace(16),
                  SectionCard(
                    title: l10n.preferredTimeLabel,
                    icon: LucideIcons.calendarClock,
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: isSaving ? null : _pickPreferredTime,
                            icon: const Icon(
                              LucideIcons.calendarClock,
                              size: 18,
                            ),
                            label: Text(
                              _preferredTime == null
                                  ? l10n.chooseDateTime
                                  : formatDateTime(_preferredTime!),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  verticalSpace(28),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: FilledButton(
                      onPressed: isSaving ? null : () => _submit(context),
                      child: isSaving
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                              ),
                            )
                          : Text(l10n.save),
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
