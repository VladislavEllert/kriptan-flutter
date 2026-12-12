import 'dart:convert';

import 'package:kriptan/features/coin/data/dto/stored_coin_dto.dart';
import 'package:kriptan/features/coin/data/mappers/coin_mapper.dart';
import 'package:kriptan/features/coin/domain/coin_model.dart';

// Old or broken storage is treated as no data, so the app can load fresh.
List<CoinModel> decodeCoins(String? raw) {
  if (raw == null) return const [];
  try {
    final items = jsonDecode(raw) as List<dynamic>;
    return [
      for (final item in items)
        StoredCoinDto.fromJson(item as Map<String, dynamic>).toModel(),
    ];
  } catch (_) {
    return const [];
  }
}

String encodeCoins(List<CoinModel> coins) =>
    jsonEncode([for (final coin in coins) coin.toStored().toJson()]);
