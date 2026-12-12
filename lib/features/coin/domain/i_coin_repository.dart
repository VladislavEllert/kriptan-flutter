import 'package:kriptan/features/coin/domain/coin_model.dart';
import 'package:kriptan/features/coin/domain/coins_page.dart';

// Methods throw LoadException when data cannot be loaded and is not cached.
abstract interface class ICoinRepository {
  // Pages start at 1 and go in market cap order. An empty page means the end.
  Future<CoinsPage> getCoins({required int page, required int perPage});

  Future<CoinModel> getCoin(String id);
}
