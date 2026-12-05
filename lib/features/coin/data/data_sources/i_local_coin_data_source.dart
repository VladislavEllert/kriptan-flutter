import 'package:kriptan/features/coin/domain/coin_model.dart';

// Keeps the coins from pages that were already loaded while the network worked.
abstract interface class ILocalCoinDataSource {
  Future<List<CoinModel>> readCoins();

  Future<void> writeCoins(List<CoinModel> coins);
}
