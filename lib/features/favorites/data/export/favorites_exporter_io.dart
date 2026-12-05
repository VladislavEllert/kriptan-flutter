import 'dart:io';

import 'package:kriptan/features/favorites/data/export/export_result.dart';
import 'package:kriptan/features/favorites/data/export/favorites_exporter.dart';
import 'package:path_provider/path_provider.dart';

FavoritesExporter createPlatformExporter() => const IoFavoritesExporter();

final class IoFavoritesExporter implements FavoritesExporter {
  const IoFavoritesExporter();

  @override
  Future<ExportResult> export({
    required String content,
    required String fileName,
    required String mimeType,
  }) async {
    if (!Platform.isMacOS) return const ExportUnsupported();
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/$fileName');
      await file.writeAsString(content);
      return ExportSuccess(path: file.path);
    } catch (_) {
      return const ExportFailure();
    }
  }
}
