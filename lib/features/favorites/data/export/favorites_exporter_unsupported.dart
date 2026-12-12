import 'package:kriptan/features/favorites/data/export/export_result.dart';
import 'package:kriptan/features/favorites/data/export/favorites_exporter.dart';

FavoritesExporter createPlatformExporter() =>
    const UnsupportedFavoritesExporter();

final class UnsupportedFavoritesExporter implements FavoritesExporter {
  const UnsupportedFavoritesExporter();

  @override
  Future<ExportResult> export({
    required String content,
    required String fileName,
    required String mimeType,
  }) async => const ExportUnsupported();
}
