import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Owns the app's light/dark preference. The Account screen's "Dark Mode"
/// switch drives it.
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.light);

  bool get isDark => state == ThemeMode.dark;

  void setDark(bool value) => emit(value ? ThemeMode.dark : ThemeMode.light);
}
