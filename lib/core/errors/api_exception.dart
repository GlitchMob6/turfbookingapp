sealed class ApiException implements Exception {
  const ApiException({required this.message, this.code, this.statusCode});

  final String message;
  final String? code;
  final int? statusCode;

  @override
  String toString() => message;
}

class NetworkException extends ApiException {
  const NetworkException({
    super.message = 'No internet connection. Please check your network.',
  }) : super(code: 'NETWORK_ERROR');
}

class UnauthorizedException extends ApiException {
  const UnauthorizedException({required super.message, super.code})
    : super(statusCode: 401);
}

class ForbiddenException extends ApiException {
  const ForbiddenException({required super.message, super.code})
    : super(statusCode: 403);
}

class ConflictException extends ApiException {
  const ConflictException({
    required super.message,
    super.code = 'RESOURCE_CONFLICT',
    this.blockingBookings = const [],
  }) : super(statusCode: 409);

  final List<Map<String, dynamic>> blockingBookings;
}

class ValidationException extends ApiException {
  const ValidationException({
    required super.message,
    super.code = 'VALIDATION_ERROR',
    super.statusCode = 400,
  });
}

class RateLimitException extends ApiException {
  const RateLimitException({required super.message})
    : super(code: 'RATE_LIMITED', statusCode: 429);
}

class ServerException extends ApiException {
  const ServerException({required super.message, super.code, super.statusCode});
}
