class NoVaultFoundException implements Exception {
  final String message;

  NoVaultFoundException([this.message = 'No vault found.']);

  @override
  String toString() {
    return 'NoVaultFoundException: $message';
  }
}
