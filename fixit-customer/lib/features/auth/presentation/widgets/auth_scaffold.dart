import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/localization/locale_cubit.dart';
import '../../../../l10n/app_localizations.dart';

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.child,
    this.showBackButton = false,
  });

  final Widget child;
  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              colorScheme.primary.withValues(alpha: 0.07),
              colorScheme.surface,
            ],
            stops: const [0, 0.6],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (showBackButton)
                      IconButton(
                        onPressed: () => context.pop(),
                        tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                        icon: Icon(
                          isRtl
                              ? LucideIcons.arrowRight
                              : LucideIcons.arrowLeft,
                        ),
                      )
                    else
                      const SizedBox(height: 48),
                    const Spacer(),
                    TextButton.icon(
                      onPressed: () => context.read<LocaleCubit>().toggle(),
                      icon: const Icon(LucideIcons.languages, size: 18),
                      label: Text(l10n.switchLanguage),
                    ),
                  ],
                ),
                child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
