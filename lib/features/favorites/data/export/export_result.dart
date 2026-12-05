sealed class ExportResult {
  const ExportResult();
}

final class ExportSuccess extends ExportResult {
  const ExportSuccess({this.path});

  // Null on the web: the browser downloads the file without giving a path.
  final String? path;
}

final class ExportFailure extends ExportResult {
  const ExportFailure();
}

final class ExportUnsupported extends ExportResult {
  const ExportUnsupported();
}
