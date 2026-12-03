import 'package:xml/xml.dart' as xml;

class NextcloudPropfindChild {
  const NextcloudPropfindChild({
    required this.name,
    required this.isCollection,
  });

  final String name;
  final bool isCollection;
}

class NextcloudWebdavUtils {
  static Uri buildDavUrl({
    required String serverUrl,
    required String username,
    required String path,
  }) {
    final base = Uri.parse(serverUrl.trim());
    final basePath = base.path.endsWith('/')
        ? base.path.substring(0, base.path.length - 1)
        : base.path;

    final davBase = base.replace(
      path: '$basePath/remote.php/dav/files/$username',
    );

    final normalizedPath = normalizeRemotePath(path);
    final encodedPath = encodeWebDavPath(normalizedPath);

    return davBase.replace(path: '${davBase.path}$encodedPath');
  }

  static String normalizeRemotePath(String path) {
    final trimmed = path.trim();
    if (trimmed.isEmpty) return '/';
    if (!trimmed.startsWith('/')) return '/$trimmed';
    return trimmed;
  }

  static String joinRemote(String left, String right) {
    final l = left.endsWith('/') ? left.substring(0, left.length - 1) : left;
    final r = right.startsWith('/') ? right.substring(1) : right;
    if (l.isEmpty) return '/$r';
    if (r.isEmpty) return l;
    return '$l/$r';
  }

  static String buildBaseFolderPath({
    required String remotePath,
    required String folderName,
  }) {
    final normalizedRemote = normalizeRemotePath(remotePath);
    if (normalizedRemote == '/') {
      return '/$folderName';
    }
    return joinRemote(normalizedRemote, folderName);
  }

  static String encodeWebDavPath(String path) {
    final segments = path.split('/').where((s) => s.isNotEmpty).toList();
    final encoded = segments.map(Uri.encodeComponent).join('/');
    return '/$encoded';
  }

  static List<NextcloudPropfindChild> parseChildrenFromPropfind({
    required String xmlStr,
    required String requestedPath,
  }) {
    if (xmlStr.trim().isEmpty) return const [];

    final requestedName = extractLastSegment(requestedPath);
    final document = xml.XmlDocument.parse(xmlStr);
    final responses = document.findAllElements(
      'response',
      namespaceUri: 'DAV:',
    );

    final children = <NextcloudPropfindChild>[];
    for (final res in responses) {
      final href = res
          .findElements('href', namespaceUri: 'DAV:')
          .firstOrNull
          ?.innerText;
      if (href == null || href.isEmpty) continue;

      final name = extractLastSegment(href);
      if (name.isEmpty) continue;
      if (requestedName.isNotEmpty && name == requestedName) continue;

      final isCollection = res
          .findAllElements('collection', namespaceUri: 'DAV:')
          .isNotEmpty;
      children.add(
        NextcloudPropfindChild(name: name, isCollection: isCollection),
      );
    }

    return children;
  }

  static List<String> parseCollectionNamesFromPropfind({
    required String xmlStr,
    required String requestedPath,
  }) {
    return parseChildrenFromPropfind(
      xmlStr: xmlStr,
      requestedPath: requestedPath,
    ).where((child) => child.isCollection).map((child) => child.name).toList();
  }

  static List<String> parseDirectChildNamesFromPropfind({
    required String xmlStr,
    required String requestedPath,
  }) {
    return parseChildrenFromPropfind(
      xmlStr: xmlStr,
      requestedPath: requestedPath,
    ).map((child) => child.name).toList();
  }

  static List<String> parseFileNamesFromPropfind({
    required String xmlStr,
    required String requestedPath,
  }) {
    return parseChildrenFromPropfind(
      xmlStr: xmlStr,
      requestedPath: requestedPath,
    ).where((child) => !child.isCollection).map((child) => child.name).toList();
  }

  static String extractLastSegment(String hrefOrPath) {
    final cleaned = hrefOrPath.endsWith('/')
        ? hrefOrPath.substring(0, hrefOrPath.length - 1)
        : hrefOrPath;
    final uri = Uri.tryParse(cleaned);
    final path = uri?.path ?? cleaned;
    final segments = path.split('/').where((s) => s.isNotEmpty).toList();
    if (segments.isEmpty) return '';
    return Uri.decodeComponent(segments.last);
  }
}

extension _FirstOrNull<E> on Iterable<E> {
  E? get firstOrNull => isEmpty ? null : first;
}
