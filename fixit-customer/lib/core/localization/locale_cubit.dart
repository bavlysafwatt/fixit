import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/shared_pref_helper.dart';
import '../utils/constants.dart';

/// Holds the app locale. `null` follows the device locale.
class LocaleCubit extends Cubit<Locale?> {
  LocaleCubit() : super(null) {
    final savedLocale = SharedPrefHelper.getString(key: Constants.localeKey);

    if (savedLocale != null && savedLocale.isNotEmpty) {
      emit(Locale(savedLocale));
    }

    Intl.defaultLocale =
        (state ?? WidgetsBinding.instance.platformDispatcher.locale)
            .toLanguageTag();
  }

  void setLocale(Locale? locale) {
    emit(locale);
    Intl.defaultLocale =
        (locale ?? WidgetsBinding.instance.platformDispatcher.locale)
            .toLanguageTag();

    if (locale == null) {
      SharedPrefHelper.remove(key: Constants.localeKey);
    } else {
      SharedPrefHelper.setData(
        key: Constants.localeKey,
        value: locale.languageCode,
      );
    }
  }

  void toggle() {
    final current = state ?? WidgetsBinding.instance.platformDispatcher.locale;
    final isArabic = current.languageCode == 'ar';
    setLocale(isArabic ? const Locale('en') : const Locale('ar'));
  }
}
