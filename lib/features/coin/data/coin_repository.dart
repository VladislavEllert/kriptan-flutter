import 'package:kriptan/common/network/load_exception.dart';
import 'package:kriptan/features/coin/data/data_sources/i_coin_data_source.dart';
import 'package:kriptan/features/coin/data/data_sources/i_local_coin_data_source.dart';
import 'package:kriptan/features/coin/data/mappers/coin_mapper.dart';
import 'package:kriptan/features/coin/domain/coin_model.dart';
import 'package:kriptan/features/coin/domain/coins_page.dart';
import 'package:kriptan/features/coin/domain/i_coin_repository.dart';

final class CoinRepository implements ICoinRepository {
  const CoinRepository(this._network, this._local);

  final ICoinDataSource _network;
  final ILocalCoinDataSource _local;

  @override
  Future<CoinsPage> getCoins({required int page, required int perPage}) async {
    try {
      final dtos = await _network.getMarkets(page: page, perPage: perPage);
      final coins = dtos.map((dto) => dto.toModel()).toList();
      // Saved right after a successful response, page by page.
      await _remember(coins);
      return CoinsPage(coins: coins, fromCache: false);
    } on NoConnectionException catch (error) {
      return _cachedPage(page, perPage, error);
    } on TimeoutLoadException catch (error) {
      return _cachedPage(page, perPage, error);
    }
  }

  @override
  Future<CoinModel> getCoin(String id) async {
    try {
      return (await _network.getCoin(id)).toModel();
    } on NoConnectionException catch (error) {
      return _cachedCoin(id, error);
    } on TimeoutLoadException catch (error) {
      return _cachedCoin(id, error);
    }
  }

  // Only no connection and timeouts fall back to the cache: HTTP errors and
  // bad responses still reach the screen.
  Future<CoinsPage> _cachedPage(
    int page,
    int perPage,
    LoadException error,
  ) async {
    final cached = await _readCache(error);
    if (cached.isEmpty) throw error;
    final start = (page - 1) * perPage;
    final coins = start >= cached.length
        ? <CoinModel>[]
        : cached.skip(start).take(perPage).toList();
    return CoinsPage(coins: coins, fromCache: true);
  }

  Future<CoinModel> _cachedCoin(String id, LoadException error) async {
    final cached = await _readCache(error);
    for (final coin in cached) {
      if (coin.id == id) return coin;
    }
    throw error;
  }

  Future<List<CoinModel>> _readCache(LoadException error) async {
    try {
      return await _local.readCoins();
    } catch (_) {
      throw error;
    }
  }

  // The cache is best effort: a write failure must not hide a good response.
  Future<void> _remember(List<CoinModel> fresh) async {
    try {
      final cached = await _local.readCoins();
      final byId = {for (final coin in cached) coin.id: coin};
      for (final coin in fresh) {
        byId[coin.id] = coin;
      }
      await _local.writeCoins(byId.values.toList());
    } catch (_) {}
  }
}
