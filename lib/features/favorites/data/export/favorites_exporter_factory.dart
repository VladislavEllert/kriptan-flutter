import 'package:kriptan/features/favorites/data/export/favorites_exporter.dart';
import 'package:kriptan/features/favorites/data/export/favorites_exporter_unsupported.dart'
    if (dart.library.io) 'package:kriptan/features/favorites/data/export/favorites_exporter_io.dart'
    if (dart.library.js_interop) 'package:kriptan/features/favorites/data/export/favorites_exporter_web.dart';

FavoritesExporter createFavoritesExporter() => createPlatformExporter();
