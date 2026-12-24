import 'package:backup_database/domain/entities/sybase_tools_status.dart';
import 'package:result_dart/result_dart.dart' as rd;

abstract interface class IToolVerificationService {
  Future<rd.Result<bool>> verifySqlCmd();
  Future<rd.Result<bool>> verifySybaseTools();
  Future<rd.Result<SybaseToolsStatus>> verifySybaseToolsDetailed();
  Future<rd.Result<bool>> verifyPostgresTools();
  Future<rd.Result<bool>> verifyFirebirdCliTools();
}
