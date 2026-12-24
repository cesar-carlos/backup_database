abstract interface class IOAuthConfigStore {
  Future<Map<String, dynamic>?> readForUi();
  Future<void> write(Map<String, dynamic> data);
  Future<void> remove();
}
