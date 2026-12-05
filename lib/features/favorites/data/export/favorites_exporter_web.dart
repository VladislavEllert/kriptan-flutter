import 'dart:js_interop';

import 'package:kriptan/features/favorites/data/export/export_result.dart';
import 'package:kriptan/features/favorites/data/export/favorites_exporter.dart';
import 'package:web/web.dart' as web;

FavoritesExporter createPlatformExporter() => const WebFavoritesExporter();

final class WebFavoritesExporter implements FavoritesExporter {
  const WebFavoritesExporter();

  @override
  Future<ExportResult> export({
    required String content,
    required String fileName,
    required String mimeType,
  }) async {
    try {
      final blob = web.Blob(
        <JSAny>[content.toJS].toJS,
        web.BlobPropertyBag(type: mimeType),
      );
      final url = web.URL.createObjectURL(blob);
      final anchor = web.HTMLAnchorElement()
        ..href = url
        ..download = fileName;
      anchor.click();
      web.URL.revokeObjectURL(url);
      return const ExportSuccess();
    } catch (_) {
      return const ExportFailure();
    }
  }
}
