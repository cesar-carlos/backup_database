import 'package:backup_database/domain/entities/backup_destination.dart';
import 'package:backup_database/infrastructure/external/nextcloud/nextcloud_webdav_utils.dart';
import 'package:dio/dio.dart';

const _propfindResourcetypeBody = '''
<?xml version="1.0" encoding="utf-8" ?>
<d:propfind xmlns:d="DAV:">
  <d:prop>
    <d:resourcetype />
  </d:prop>
</d:propfind>
''';

class NextcloudFolderOps {
  const NextcloudFolderOps();

  Future<void> ensureFolderExists({
    required Dio dio,
    required NextcloudDestinationConfig config,
    required String path,
    CancelToken? cancelToken,
  }) async {
    final segments = path.split('/').where((s) => s.isNotEmpty).toList();
    for (var i = 1; i <= segments.length; i++) {
      final current = '/${segments.take(i).join('/')}';
      final url = NextcloudWebdavUtils.buildDavUrl(
        serverUrl: config.serverUrl,
        username: config.username,
        path: current,
      );
      try {
        final response = await dio.requestUri(
          url,
          cancelToken: cancelToken,
          options: Options(method: 'MKCOL'),
        );
        if (response.statusCode != 201) {
          throw const FormatException(
            'Criação da pasta WebDAV não confirmada.',
          );
        }
      } on DioException catch (e) {
        if (e.response?.statusCode != 405) rethrow;
        // A resource already exists. Verify that it is a collection.
        await _list(dio, url, depth: '0', cancelToken: cancelToken);
      }
    }
  }

  Future<List<NextcloudPropfindChild>> listChildren({
    required Dio dio,
    required NextcloudDestinationConfig config,
    required String path,
  }) => _list(
    dio,
    NextcloudWebdavUtils.buildDavUrl(
      serverUrl: config.serverUrl,
      username: config.username,
      path: path,
    ),
    depth: '1',
  );

  Future<List<NextcloudPropfindChild>> _list(
    Dio dio,
    Uri url, {
    required String depth,
    CancelToken? cancelToken,
  }) async {
    final response = await dio.requestUri(
      url,
      data: _propfindResourcetypeBody,
      cancelToken: cancelToken,
      options: Options(
        method: 'PROPFIND',
        responseType: ResponseType.plain,
        headers: {'Depth': depth, 'Content-Type': 'application/xml'},
      ),
    );
    if (response.statusCode != 207 || response.data is! String) {
      throw const FormatException('Listagem WebDAV não confirmada.');
    }
    return NextcloudWebdavUtils.parseChildrenFromPropfind(
      xmlStr: response.data as String,
      requestedPath: url.path,
      strict: true,
    );
  }
}
