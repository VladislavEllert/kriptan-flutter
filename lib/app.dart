import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kriptan/common/locale/locale_cubit.dart';
import 'package:kriptan/common/navigation/app_router.dart';
import 'package:kriptan/common/storage/settings_storage.dart';
import 'package:kriptan/common/theme/app_theme.dart';
import 'package:kriptan/common/theme/theme_cubit.dart';
import 'package:kriptan/features/coin/data/api/coin_api.dart';
import 'package:kriptan/features/coin/data/coin_repository.dart';
import 'package:kriptan/features/coin/data/data_sources/network_coin_data_source.dart';
import 'package:kriptan/features/coin/data/data_sources/shared_prefs_coin_data_source.dart';
import 'package:kriptan/features/coin/domain/i_coin_repository.dart';
import 'package:kriptan/features/coin/presentation/bloc/list/coin_list_cubit.dart';
import 'package:kriptan/features/favorites/data/favorite_repository.dart';
import 'package:kriptan/features/favorites/presentation/favorites_cubit.dart';
import 'package:kriptan/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class App extends StatelessWidget {
  const App({
    super.key,
    required this.settings,
    required this.prefs,
    required this.dio,
  });

  final SettingsStorage settings;
  final SharedPreferencesAsync prefs;

  // Created once in main(): one connection pool and one base URL for the app.
  final Dio dio;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ICoinRepository>(
          create: (context) => CoinRepository(
            NetworkCoinDataSource(CoinApi(dio)),
            SharedPrefsCoinDataSource(prefs),
          ),
        ),
        RepositoryProvider(create: (context) => FavoriteRepository(prefs)),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                CoinListCubit(context.read<ICoinRepository>())..load(),
          ),
          BlocProvider(
            create: (context) =>
                FavoritesCubit(context.read<FavoriteRepository>())..load(),
          ),
          BlocProvider(create: (context) => ThemeCubit(settings)),
          BlocProvider(create: (context) => LocaleCubit(settings)),
        ],
        child: const _AppView(),
      ),
    );
  }
}

class _AppView extends StatelessWidget {
  const _AppView();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: context.watch<ThemeCubit>().state,
      locale: context.watch<LocaleCubit>().state,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
