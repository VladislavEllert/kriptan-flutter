import 'package:kriptan/common/storage/storage_keys.dart';
import 'package:kriptan/features/coin/data/dto/stored_coin_codec.dart';
import 'package:kriptan/features/coin/domain/coin_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Favorites keep the whole coin record, so the section works without the network.
final class FavoriteRepository {
  const FavoriteRepository(this._prefs);

  final SharedPreferencesAsync _prefs;

  Future<List<CoinModel>> read() async =>
      decodeCoins(await _prefs.getString(StorageKeys.favoriteCoins));

  Future<void> write(List<CoinModel> coins) =>
      _prefs.setString(StorageKeys.favoriteCoins, encodeCoins(coins));
}
