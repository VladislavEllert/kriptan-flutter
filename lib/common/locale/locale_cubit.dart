import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kriptan/common/storage/settings_storage.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._storage) : super(_storage.locale);

  static const Locale _russian = Locale('ru');
  static const Locale _english = Locale('en');

  final SettingsStorage _storage;

  void toggle() {
    final next = state.languageCode == _russian.languageCode
        ? _english
        : _russian;
    emit(next);
    _storage.saveLocale(next);
  }
}
