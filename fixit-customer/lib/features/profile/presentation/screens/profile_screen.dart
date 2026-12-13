import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/error_localizer.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/helpers/toast_helper.dart';
import '../../../../core/localization/locale_cubit.dart';
import '../../../../core/realtime/socket_service.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/theme/theme_state.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../dependency_injection.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/domain/usecases/logout_usecase.dart';
import '../../domain/entities/profile.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_state.dart';
import '../widgets/profile_header.dart';
import '../widgets/section_title.dart';
import '../widgets/settings_card.dart';
import '../widgets/settings_tile.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProfileCubit>()..load(),
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  Future<void> _editName(BuildContext context, Profile profile) async {
    final l10n = AppLocalizations.of(context);
    final controller = TextEditingController(text: profile.name);

    final newName = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.editName),
          content: AppTextField(
            controller: controller,
            label: l10n.nameLabel,
            prefixIcon: const Icon(LucideIcons.userRound),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(controller.text.trim()),
              child: Text(l10n.save),
            ),
          ],
        );
      },
    );

    if (newName != null && newName.isNotEmpty && context.mounted) {
      await context.read<ProfileCubit>().updateName(newName);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.profileTitle)),
      body: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state.status == ProfileStatus.updated) {
            showSuccessToast(context, l10n.nameUpdated);
          }

          if (state.status == ProfileStatus.failure && state.error != null) {
            showErrorToast(context, localizeError(state.error!, l10n));
          }
        },
        builder: (context, state) {
          final profile = state.profile;

          if (profile == null) {
            if (state.status == ProfileStatus.failure && state.error != null) {
              return ErrorView(
                message: localizeError(state.error!, l10n),
                onRetry: context.read<ProfileCubit>().load,
              );
            }
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              ProfileHeader(
                profile: profile,
                onEdit: () => _editName(context, profile),
              ),
              verticalSpace(28),
              SectionTitle(title: l10n.preferencesSection),
              verticalSpace(12),
              SettingsCard(
                children: [
                  SettingsTile(
                    icon: LucideIcons.languages,
                    title: l10n.languageLabel,
                    trailing: Text(l10n.switchLanguage),
                    onTap: () => context.read<LocaleCubit>().toggle(),
                  ),
                  SettingsTile(
                    icon: LucideIcons.moon,
                    title: l10n.themeLabel,
                    trailing: BlocBuilder<ThemeCubit, ThemeState>(
                      builder: (context, themeState) => Text(
                        themeState.themeMode == ThemeMode.dark
                            ? l10n.darkMode
                            : l10n.lightMode,
                      ),
                    ),
                    onTap: () => context.read<ThemeCubit>().toggleTheme(),
                  ),
                ],
              ),
              verticalSpace(24),
              SectionTitle(title: l10n.accountSection),
              verticalSpace(12),
              SettingsCard(
                children: [
                  SettingsTile(
                    icon: LucideIcons.house,
                    title: l10n.myAddresses,
                    onTap: () => context.push(Routes.addresses),
                  ),
                  SettingsTile(
                    icon: LucideIcons.logOut,
                    title: l10n.logout,
                    isDestructive: true,
                    onTap: () async {
                      await getIt<LogoutUseCase>()(const NoParams());
                      getIt<SocketService>().disconnect();
                      if (context.mounted) {
                        context.go(Routes.login);
                      }
                    },
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
