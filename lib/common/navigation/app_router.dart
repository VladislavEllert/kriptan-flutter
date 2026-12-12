import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kriptan/common/theme/app_theme.dart';
import 'package:kriptan/common/widgets/app_scaffold.dart';
import 'package:kriptan/features/coin/presentation/view/coin_detail_screen.dart';
import 'package:kriptan/features/coin/presentation/view/coin_list_screen.dart';
import 'package:kriptan/features/favorites/presentation/favorites_screen.dart';
import 'package:kriptan/l10n/app_localizations.dart';

abstract final class AppRoutes {
  static const String list = '/';
  static const String favorites = '/favorites';

  static String detail(String coinId) => '/coin/$coinId';
}

abstract final class AppRouter {
  static final GoRouter router = _create();

  static GoRouter _create() {
    // Without this flag push() leaves the browser address bar on "/".
    GoRouter.optionURLReflectsImperativeAPIs = true;
    return GoRouter(
      initialLocation: AppRoutes.list,
      routes: [
        ShellRoute(
          builder: (context, state, child) => _BrowserShell(
            showPlaceholder: state.uri.path == AppRoutes.list,
            child: child,
          ),
          routes: [
            GoRoute(
              path: AppRoutes.list,
              builder: (context, state) => const CoinListScreen(),
              routes: [
                GoRoute(
                  path: 'coin/:id',
                  builder: (context, state) =>
                      CoinDetailScreen(coinId: state.pathParameters['id']!),
                ),
                GoRoute(
                  path: 'favorites',
                  builder: (context, state) => const FavoritesScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
      errorBuilder: (context, state) => const _PageNotFoundScreen(),
    );
  }
}

// On a wide window the shell keeps the list mounted on the left while the
// detail route changes on the right. On a narrow window it just shows the page.
class _BrowserShell extends StatelessWidget {
  const _BrowserShell({required this.child, required this.showPlaceholder});

  final Widget child;
  final bool showPlaceholder;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= AppTheme.wideBreakpoint;
    if (!isWide) return child;
    return Row(
      children: [
        SizedBox(
          width: AppTheme.masterPaneWidth,
          child: const CoinListScreen(),
        ),
        const VerticalDivider(width: 1),
        Expanded(
          child: showPlaceholder ? const _SelectCoinPlaceholder() : child,
        ),
      ],
    );
  }
}

class _SelectCoinPlaceholder extends StatelessWidget {
  const _SelectCoinPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text(AppLocalizations.of(context).selectCoin)),
    );
  }
}

class _PageNotFoundScreen extends StatelessWidget {
  const _PageNotFoundScreen();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppScaffold(
      title: l10n.appTitle,
      body: Center(child: Text(l10n.pageNotFound)),
    );
  }
}
