import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../core/localization/locale_cubit.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/theme/theme_state.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../dependency_injection.dart';
import '../../../auth/domain/usecases/logout_usecase.dart';
import '../../../../l10n/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.homeTitle),
        actions: [
          IconButton(
            onPressed: () => context.read<ThemeCubit>().toggleTheme(),
            icon: BlocBuilder<ThemeCubit, ThemeState>(
              builder: (context, state) => Icon(
                state.themeMode == ThemeMode.dark
                    ? LucideIcons.sun
                    : LucideIcons.moon,
              ),
            ),
            tooltip: l10n.switchTheme,
          ),
          IconButton(
            onPressed: () => context.read<LocaleCubit>().toggle(),
            icon: const Icon(LucideIcons.languages),
            tooltip: l10n.switchLanguage,
          ),
          IconButton(
            onPressed: () async {
              await getIt<LogoutUseCase>()(const NoParams());
              if (!context.mounted) return;
              context.go(Routes.login);
            },
            icon: const Icon(LucideIcons.logOut),
            tooltip: l10n.logout,
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Icon(
                  LucideIcons.house,
                  size: 40,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              verticalSpace(20),
              Text(
                l10n.homePlaceholder,
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
