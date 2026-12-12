import 'dart:convert';

import 'package:kriptan/features/coin/data/mappers/coin_mapper.dart';
import 'package:kriptan/features/coin/domain/coin_model.dart';

enum ExportFormat {
  csv('csv', 'text/csv;charset=utf-8'),
  json('json', 'application/json;charset=utf-8'),
  text('txt', 'text/plain;charset=utf-8');

  const ExportFormat(this.extension, this.mimeType);

  final String extension;
  final String mimeType;
}

String exportFileName(ExportFormat format) =>
    'kriptan-favorites.${format.extension}';

String buildExportContent(ExportFormat format, List<CoinModel> coins) =>
    switch (format) {
      ExportFormat.csv => _csv(coins),
      ExportFormat.json => const JsonEncoder.withIndent(
        '  ',
      ).convert([for (final coin in coins) coin.toStored().toJson()]),
      ExportFormat.text => [
        for (final coin in coins)
          '${coin.symbol.toUpperCase()} - ${coin.name} - '
              '${coin.currentPrice?.toStringAsFixed(2) ?? '-'} USD',
      ].join('\n'),
    };

String _csv(List<CoinModel> coins) => [
  'id,symbol,name,price_usd,change_24h',
  for (final coin in coins)
    '${coin.id},${coin.symbol},${_cell(coin.name)},'
        '${coin.currentPrice ?? ''},${coin.priceChangePercentage24h ?? ''}',
].join('\n');

String _cell(String value) => value.contains(RegExp('[",\n]'))
    ? '"${value.replaceAll('"', '""')}"'
    : value;
