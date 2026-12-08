import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../core/localization/locale_cubit.dart';
import '../../../../l10n/app_localizations.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton.icon(
                  onPressed: () => context.read<LocaleCubit>().toggle(),
                  icon: const Icon(LucideIcons.languages, size: 18),
                  label: Text(l10n.switchLanguage),
                ),
              ),
              const Spacer(),
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Icon(
                  LucideIcons.userRound,
                  size: 34,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              verticalSpace(24),
              Text(
                l10n.loginTitle,
                style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              verticalSpace(8),
              Text(
                l10n.loginSubtitle,
                style: textTheme.bodyLarge?.copyWith(color: colorScheme.onSurfaceVariant),
              ),
              verticalSpace(24),
              Text(
                l10n.phasePlaceholder,
                style: textTheme.bodyMedium?.copyWith(color: colorScheme.outline),
              ),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
