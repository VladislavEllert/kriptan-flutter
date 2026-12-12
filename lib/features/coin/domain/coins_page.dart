import 'package:kriptan/features/coin/domain/coin_model.dart';

// A page of coins and where it came from, so the UI can show the offline notice.
final class CoinsPage {
  const CoinsPage({required this.coins, required this.fromCache});

  final List<CoinModel> coins;
  final bool fromCache;
}
