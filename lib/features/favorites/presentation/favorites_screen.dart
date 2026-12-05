import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kriptan/common/theme/app_theme.dart';
import 'package:kriptan/common/widgets/app_scaffold.dart';
import 'package:kriptan/features/coin/domain/coin_model.dart';
import 'package:kriptan/features/coin/presentation/view/widgets/coin_row.dart';
import 'package:kriptan/features/favorites/data/export/export_result.dart';
import 'package:kriptan/features/favorites/data/export/favorites_export_content.dart';
import 'package:kriptan/features/favorites/data/export/favorites_exporter_factory.dart';
import 'package:kriptan/features/favorites/presentation/favorites_cubit.dart';
import 'package:kriptan/l10n/app_localizations.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppScaffold(
      title: l10n.favoritesTitle,
      actions: [
        PopupMenuButton<ExportFormat>(
          tooltip: l10n.actionExport,
          icon: const Icon(Icons.download),
          onSelected: (format) => _export(context, format),
          itemBuilder: (context) => [
            PopupMenuItem(value: ExportFormat.csv, child: Text(l10n.exportCsv)),
            PopupMenuItem(
              value: ExportFormat.json,
              child: Text(l10n.exportJson),
            ),
            PopupMenuItem(
              value: ExportFormat.text,
              child: Text(l10n.exportText),
            ),
          ],
        ),
      ],
      body: BlocBuilder<FavoritesCubit, List<CoinModel>>(
        builder: (context, coins) {
          if (coins.isEmpty) {
            return Center(child: Text(l10n.favoritesEmpty));
          }
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppTheme.contentMaxWidth,
              ),
              child: ListView.builder(
                itemCount: coins.length,
                itemBuilder: (context, index) => CoinRow(coin: coins[index]),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _export(BuildContext context, ExportFormat format) async {
    final coins = context.read<FavoritesCubit>().state;
    final result = await createFavoritesExporter().export(
      content: buildExportContent(format, coins),
      fileName: exportFileName(format),
      mimeType: format.mimeType,
    );
    if (!context.mounted) return;
    final l10n = AppLocalizations.of(context);
    final message = switch (result) {
      ExportSuccess(:final path) when path != null => l10n.exportSavedTo(path),
      ExportSuccess() => l10n.exportDownloaded,
      ExportFailure() => l10n.exportFailed,
      ExportUnsupported() => l10n.exportUnsupported,
    };
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}
