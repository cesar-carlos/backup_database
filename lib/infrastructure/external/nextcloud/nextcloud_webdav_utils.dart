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
    bool strict = false,
  }) {
    const invalid = FormatException('Listagem WebDAV incompleta ou ambígua.');
    final root = xml.XmlDocument.parse(xmlStr).rootElement;
    if (root.localName != 'multistatus' || root.namespaceUri != 'DAV:') {
      throw invalid;
    }
    List<String> pathOf(String raw) {
      final parts = Uri.parse(raw).pathSegments
          .where((p) => p.isNotEmpty)
          .toList();
      if (parts.any(
        (p) => p == '.' || p == '..' || p.contains('/') || p.contains(r'\'),
      )) {
        throw invalid;
      }
      return parts;
    }

    final requested = pathOf(requestedPath);
    final children = <NextcloudPropfindChild>[];
    final names = <String>{};
    var foundSelf = false;
    for (final res in root.findElements('response', namespaceUri: 'DAV:')) {
      final href = res
          .findElements('href', namespaceUri: 'DAV:')
          .single
          .innerText
          .trim();
      if (href.isEmpty) throw invalid;
      final parts = pathOf(href);
      if (parts.length < requested.length ||
          parts.length > requested.length + 1) {
        throw invalid;
      }
      for (var i = 0; i < requested.length; i++) {
        if (parts[i] != requested[i]) throw invalid;
      }
      final statuses = res.findAllElements('status', namespaceUri: 'DAV:');
      if ((strict && statuses.isEmpty) ||
          statuses.any(
            (element) =>
                !RegExp(r'^HTTP/\S+\s+2\d\d(?:\s|$)')
                    .hasMatch(element.innerText.trim()),
          )) {
        throw invalid;
      }
      final type = res
          .findAllElements('resourcetype', namespaceUri: 'DAV:')
          .single;
      final isCollection = type
          .findElements('collection', namespaceUri: 'DAV:')
          .isNotEmpty;
      if (parts.length == requested.length) {
        if (foundSelf || !isCollection) throw invalid;
        foundSelf = true;
        continue;
      }
      if (!names.add(parts.last)) throw invalid;
      children.add(
        NextcloudPropfindChild(name: parts.last, isCollection: isCollection),
      );
    }
    if (!foundSelf) throw invalid;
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
