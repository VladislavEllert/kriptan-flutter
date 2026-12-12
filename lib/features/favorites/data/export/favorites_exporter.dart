import 'package:kriptan/features/favorites/data/export/export_result.dart';

abstract interface class FavoritesExporter {
  Future<ExportResult> export({
    required String content,
    required String fileName,
    required String mimeType,
  });
}
