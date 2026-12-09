import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/error_localizer.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/helpers/toast_helper.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../dependency_injection.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/address.dart';
import '../cubit/addresses_cubit.dart';
import '../cubit/addresses_state.dart';
import '../widgets/address_card.dart';
import '../widgets/empty_addresses.dart';

class AddressesScreen extends StatelessWidget {
  const AddressesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AddressesCubit>()..load(),
      child: const _AddressesView(),
    );
  }
}

class _AddressesView extends StatelessWidget {
  const _AddressesView();

  Future<void> _openForm(BuildContext context, {Address? address}) async {
    await context.push(Routes.addressForm, extra: address);

    if (context.mounted) {
      context.read<AddressesCubit>().load();
    }
  }

  Future<void> _confirmDelete(BuildContext context, Address address) async {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.deleteAddress),
          content: Text(l10n.deleteAddressConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: colorScheme.error),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.deleteAddress),
            ),
          ],
        );
      },
    );

    if (confirmed == true && context.mounted) {
      await context.read<AddressesCubit>().deleteAddress(address.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.addressesTitle),
        actions: [
          IconButton(
            onPressed: () => _openForm(context),
            icon: const Icon(LucideIcons.plus),
            tooltip: l10n.addAddress,
          ),
        ],
      ),
      body: BlocConsumer<AddressesCubit, AddressesState>(
        listener: (context, state) {
          if (state.status == AddressesStatus.deleted) {
            showSuccessToast(context, l10n.addressDeleted);
          }

          if (state.status == AddressesStatus.failure && state.error != null) {
            showErrorToast(context, localizeError(state.error!, l10n));
          }
        },
        builder: (context, state) {
          if (state.status == AddressesStatus.loading && state.addresses.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == AddressesStatus.failure &&
              state.addresses.isEmpty &&
              state.error != null) {
            return ErrorView(
              message: localizeError(state.error!, l10n),
              onRetry: context.read<AddressesCubit>().load,
            );
          }

          if (state.addresses.isEmpty) {
            return EmptyAddresses(onAdd: () => _openForm(context));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(24),
            itemCount: state.addresses.length,
            separatorBuilder: (_, _) => verticalSpace(12),
            itemBuilder: (context, index) {
              final address = state.addresses[index];

              return AddressCard(
                address: address,
                onEdit: () => _openForm(context, address: address),
                onDelete: () => _confirmDelete(context, address),
              );
            },
          );
        },
      ),
    );
  }
}
