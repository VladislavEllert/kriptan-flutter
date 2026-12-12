import 'package:json_annotation/json_annotation.dart';

part 'stored_coin_dto.g.dart';

// The full coin record kept on disk for the offline catalog and favorites.
@JsonSerializable()
class StoredCoinDto {
  const StoredCoinDto({
    required this.id,
    required this.symbol,
    required this.name,
    required this.image,
    required this.currentPrice,
    required this.marketCap,
    required this.marketCapRank,
    required this.totalVolume,
    required this.high24h,
    required this.low24h,
    required this.priceChangePercentage24h,
    required this.circulatingSupply,
    required this.totalSupply,
    required this.maxSupply,
    required this.ath,
    required this.athDate,
    required this.lastUpdated,
  });

  factory StoredCoinDto.fromJson(Map<String, dynamic> json) =>
      _$StoredCoinDtoFromJson(json);

  final String id;
  final String symbol;
  final String name;
  final String image;
  final double? currentPrice;
  final int marketCap;
  final int? marketCapRank;
  final double totalVolume;
  final double? high24h;
  final double? low24h;
  final double? priceChangePercentage24h;
  final double? circulatingSupply;
  final double? totalSupply;
  final double? maxSupply;
  final double? ath;
  final String? athDate;
  final String lastUpdated;

  Map<String, dynamic> toJson() => _$StoredCoinDtoToJson(this);
}
