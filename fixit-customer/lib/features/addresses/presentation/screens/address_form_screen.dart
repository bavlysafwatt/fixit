import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/error_localizer.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/helpers/toast_helper.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_dropdown_field.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../dependency_injection.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../catalog/domain/entities/city.dart';
import '../../../catalog/domain/entities/district.dart';
import '../../domain/entities/address.dart';
import '../cubit/address_form_cubit.dart';
import '../cubit/address_form_state.dart';

class AddressFormScreen extends StatelessWidget {
  const AddressFormScreen({super.key, this.address});

  final Address? address;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AddressFormCubit>()..init(address: address),
      child: _AddressFormView(address: address),
    );
  }
}

class _AddressFormView extends StatefulWidget {
  const _AddressFormView({this.address});

  final Address? address;

  @override
  State<_AddressFormView> createState() => _AddressFormViewState();
}

class _AddressFormViewState extends State<_AddressFormView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _labelController = TextEditingController();
  final TextEditingController _detailsController = TextEditingController();
  District? _selectedDistrict;
  String? _districtError;

  @override
  void initState() {
    super.initState();
    final address = widget.address;
    if (address != null) {
      _labelController.text = address.label;
      _detailsController.text = address.details;
    }
  }

  @override
  void dispose() {
    _labelController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  void _submit(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isValid = _formKey.currentState?.validate() ?? false;

    setState(() {
      _districtError = _selectedDistrict == null ? l10n.required : null;
    });

    if (!isValid || _selectedDistrict == null) {
      return;
    }

    FocusScope.of(context).unfocus();

    context.read<AddressFormCubit>().submit(
          label: _labelController.text.trim(),
          districtId: _selectedDistrict!.id,
          details: _detailsController.text.trim(),
          editing: widget.address,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.address == null ? l10n.addAddress : l10n.editAddress),
      ),
      body: BlocConsumer<AddressFormCubit, AddressFormState>(
        listener: (context, state) {
          if (state.status == AddressFormStatus.saved) {
            showSuccessToast(context, l10n.addressSaved);
            context.pop();
          }

          if (state.status == AddressFormStatus.failure && state.error != null) {
            showErrorToast(context, localizeError(state.error!, l10n));
          }
        },
        builder: (context, state) {
          if (state.status == AddressFormStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          // When editing, preselect the district once its city's districts load.
          if (_selectedDistrict == null && widget.address != null) {
            for (final district in state.districts) {
              if (district.id == widget.address!.districtId) {
                _selectedDistrict = district;
              }
            }
          }

          final isSaving = state.status == AddressFormStatus.saving;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  AppTextField(
                    controller: _labelController,
                    label: l10n.addressLabelField,
                    prefixIcon: const Icon(LucideIcons.house),
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    enabled: !isSaving,
                    validator: (value) => validateAddressLabel(value, l10n),
                  ),
                  verticalSpace(16),
                  AppDropdownField<City>(
                    label: l10n.cityLabel,
                    hint: l10n.selectCity,
                    prefixIcon: const Icon(LucideIcons.map),
                    items: state.cities,
                    itemLabel: (city) => city.name,
                    value: state.selectedCity,
                    onChanged: (city) {
                      if (city == null) return;
                      setState(() {
                        _selectedDistrict = null;
                        _districtError = null;
                      });
                      context.read<AddressFormCubit>().selectCity(city);
                    },
                  ),
                  verticalSpace(16),
                  AppDropdownField<District>(
                    label: l10n.districtLabel,
                    hint: l10n.selectDistrict,
                    prefixIcon: const Icon(LucideIcons.mapPin),
                    items: state.districts,
                    itemLabel: (district) => district.name,
                    value: _selectedDistrict,
                    errorText: _districtError,
                    onChanged: (district) {
                      setState(() {
                        _selectedDistrict = district;
                        _districtError = null;
                      });
                    },
                  ),
                  verticalSpace(16),
                  AppTextField(
                    controller: _detailsController,
                    label: l10n.addressDetailsField,
                    prefixIcon: const Icon(LucideIcons.mapPin),
                    maxLines: 3,
                    enabled: !isSaving,
                    validator: (value) => validateAddressDetails(value, l10n),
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
                              child: CircularProgressIndicator(strokeWidth: 2.5),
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
