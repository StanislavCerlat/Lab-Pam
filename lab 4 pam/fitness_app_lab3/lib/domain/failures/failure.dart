/// Erorile "înțelese" de aplicație. UI-ul afișează doar `message`.
sealed class Failure implements Exception {
  final String message;
  const Failure(this.message);

  @override
  String toString() => message;
}

class NetworkFailure extends Failure {
  const NetworkFailure()
      : super('No internet connection, or the server did not respond in time.');
}

class ServerFailure extends Failure {
  final int statusCode;
  ServerFailure(this.statusCode)
      : super('The server answered with an error ($statusCode).');
}

class ParsingFailure extends Failure {
  const ParsingFailure()
      : super('The server sent data in an unexpected format.');
}
