// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_coin_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredCoinDto _$StoredCoinDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'StoredCoinDto',
      json,
      ($checkedConvert) {
        final val = StoredCoinDto(
          id: $checkedConvert('id', (v) => v as String),
          symbol: $checkedConvert('symbol', (v) => v as String),
          name: $checkedConvert('name', (v) => v as String),
          image: $checkedConvert('image', (v) => v as String),
          currentPrice: $checkedConvert(
            'current_price',
            (v) => (v as num?)?.toDouble(),
          ),
          marketCap: $checkedConvert('market_cap', (v) => (v as num).toInt()),
          marketCapRank: $checkedConvert(
            'market_cap_rank',
            (v) => (v as num?)?.toInt(),
          ),
          totalVolume: $checkedConvert(
            'total_volume',
            (v) => (v as num).toDouble(),
          ),
          high24h: $checkedConvert('high24h', (v) => (v as num?)?.toDouble()),
          low24h: $checkedConvert('low24h', (v) => (v as num?)?.toDouble()),
          priceChangePercentage24h: $checkedConvert(
            'price_change_percentage24h',
            (v) => (v as num?)?.toDouble(),
          ),
          circulatingSupply: $checkedConvert(
            'circulating_supply',
            (v) => (v as num?)?.toDouble(),
          ),
          totalSupply: $checkedConvert(
            'total_supply',
            (v) => (v as num?)?.toDouble(),
          ),
          maxSupply: $checkedConvert(
            'max_supply',
            (v) => (v as num?)?.toDouble(),
          ),
          ath: $checkedConvert('ath', (v) => (v as num?)?.toDouble()),
          athDate: $checkedConvert('ath_date', (v) => v as String?),
          lastUpdated: $checkedConvert('last_updated', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {
        'currentPrice': 'current_price',
        'marketCap': 'market_cap',
        'marketCapRank': 'market_cap_rank',
        'totalVolume': 'total_volume',
        'priceChangePercentage24h': 'price_change_percentage24h',
        'circulatingSupply': 'circulating_supply',
        'totalSupply': 'total_supply',
        'maxSupply': 'max_supply',
        'athDate': 'ath_date',
        'lastUpdated': 'last_updated',
      },
    );

Map<String, dynamic> _$StoredCoinDtoToJson(StoredCoinDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'symbol': instance.symbol,
      'name': instance.name,
      'image': instance.image,
      'current_price': instance.currentPrice,
      'market_cap': instance.marketCap,
      'market_cap_rank': instance.marketCapRank,
      'total_volume': instance.totalVolume,
      'high24h': instance.high24h,
      'low24h': instance.low24h,
      'price_change_percentage24h': instance.priceChangePercentage24h,
      'circulating_supply': instance.circulatingSupply,
      'total_supply': instance.totalSupply,
      'max_supply': instance.maxSupply,
      'ath': instance.ath,
      'ath_date': instance.athDate,
      'last_updated': instance.lastUpdated,
    };
