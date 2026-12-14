import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/shared_pref_helper.dart';
import '../utils/constants.dart';
import 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(const ThemeState(themeMode: ThemeMode.system)) {
    _loadSavedTheme();
  }

  static final ThemeData lightTheme = FlexThemeData.light(
    scheme: FlexScheme.tealM3,
    fontFamily: Constants.fontFamily,
    appBarStyle: FlexAppBarStyle.background,
    subThemesData: const FlexSubThemesData(
      inputDecoratorRadius: 14,
      filledButtonRadius: 14,
      elevatedButtonRadius: 14,
    ),
  );

  static final ThemeData darkTheme = FlexThemeData.dark(
    scheme: FlexScheme.tealM3,
    fontFamily: Constants.fontFamily,
    appBarStyle: FlexAppBarStyle.background,
    subThemesData: const FlexSubThemesData(
      inputDecoratorRadius: 14,
      filledButtonRadius: 14,
      elevatedButtonRadius: 14,
    ),
  );

  void _loadSavedTheme() {
    final savedMode =
        SharedPrefHelper.getString(key: Constants.themeKey) ??
        ThemeMode.light.name;

    for (final mode in ThemeMode.values) {
      if (mode.name == savedMode) {
        emit(ThemeState(themeMode: mode));
        return;
      }
    }
  }

  void setThemeMode(ThemeMode mode) {
    emit(ThemeState(themeMode: mode));
    SharedPrefHelper.setData(key: Constants.themeKey, value: mode.name);
  }

  void toggleTheme() {
    final isDark = state.themeMode == ThemeMode.dark;
    setThemeMode(isDark ? ThemeMode.light : ThemeMode.dark);
  }
}
