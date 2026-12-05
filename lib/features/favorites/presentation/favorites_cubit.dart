import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kriptan/features/coin/domain/coin_model.dart';
import 'package:kriptan/features/favorites/data/favorite_repository.dart';

class FavoritesCubit extends Cubit<List<CoinModel>> {
  FavoritesCubit(this._repository) : super(const []);

  final FavoriteRepository _repository;

  Future<void> load() async {
    List<CoinModel> coins;
    try {
      coins = await _repository.read();
    } catch (_) {
      coins = const [];
    }
    if (isClosed) return;
    emit(coins);
  }

  bool contains(String coinId) => state.any((coin) => coin.id == coinId);

  Future<void> toggle(CoinModel coin) async {
    final next = contains(coin.id)
        ? state.where((item) => item.id != coin.id).toList()
        : [coin, ...state];
    emit(next);
    try {
      await _repository.write(next);
    } catch (_) {
      // The star still works for this session if the disk write fails.
    }
  }
}
