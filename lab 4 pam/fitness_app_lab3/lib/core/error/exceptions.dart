/// Excepții aruncate de stratul Data (sursa de date). Nu ajung direct în UI:
/// repository-ul le transformă în Failure (vezi domain/failures).
class ServerException implements Exception {
  final int statusCode;
  const ServerException(this.statusCode);
}

class NetworkException implements Exception {
  final String message;
  const NetworkException(this.message);
}
