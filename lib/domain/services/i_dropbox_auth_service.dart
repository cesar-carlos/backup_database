import 'package:backup_database/domain/services/i_oauth_config_store.dart';
import 'package:result_dart/result_dart.dart' as rd;

class DropboxAuthResult {
  const DropboxAuthResult({
    required this.accessToken,
    required this.email,
    this.refreshToken,
    this.expirationDate,
  });

  factory DropboxAuthResult.fromJson(Map<String, dynamic> json) {
    return DropboxAuthResult(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String?,
      email: json['email'] as String,
      expirationDate: json['expirationDate'] != null
          ? DateTime.parse(json['expirationDate'] as String)
          : null,
    );
  }
  final String accessToken;
  final String? refreshToken;
  final String email;
  final DateTime? expirationDate;

  Map<String, dynamic> toJson() => {
    'accessToken': accessToken,
    'refreshToken': refreshToken,
    'email': email,
    'expirationDate': expirationDate?.toIso8601String(),
  };
}

abstract interface class IDropboxAuthService {
  IOAuthConfigStore? get configurationStore;
  Future<void> initialize({
    required String clientId,
    String? clientSecret,
  });
  Future<rd.Result<DropboxAuthResult>> signIn();
  Future<rd.Result<DropboxAuthResult>> signInSilently({
    bool forceRefresh = false,
  });
  Future<void> signOut();
  bool get isSignedIn;
  String? get currentUserEmail;
  String? get accessToken;
}
