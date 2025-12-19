abstract class Failure {
  final String message;
  final StackTrace? stackTrace;
  const Failure(this.message, [this.stackTrace]);
}

class ServerFailure extends Failure {
  final int? statusCode;
  const ServerFailure(super.message, {this.statusCode});
}

class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message);
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure(super.message, [super.stackTrace]);
}
