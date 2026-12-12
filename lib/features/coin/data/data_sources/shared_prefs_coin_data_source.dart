import 'package:kriptan/common/storage/storage_keys.dart';
import 'package:kriptan/features/coin/data/data_sources/i_local_coin_data_source.dart';
import 'package:kriptan/features/coin/data/dto/stored_coin_codec.dart';
import 'package:kriptan/features/coin/domain/coin_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class SharedPrefsCoinDataSource implements ILocalCoinDataSource {
  const SharedPrefsCoinDataSource(this._prefs);

  final SharedPreferencesAsync _prefs;

  @override
  Future<List<CoinModel>> readCoins() async =>
      decodeCoins(await _prefs.getString(StorageKeys.cachedCoins));

  @override
  Future<void> writeCoins(List<CoinModel> coins) =>
      _prefs.setString(StorageKeys.cachedCoins, encodeCoins(coins));
}
