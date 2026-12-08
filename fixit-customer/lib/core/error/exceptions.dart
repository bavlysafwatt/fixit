import 'package:equatable/equatable.dart';

class GenericException extends Equatable implements Exception {
  const GenericException({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}

class FetchDataException extends GenericException {
  const FetchDataException([String? message])
      : super(message: message ?? 'Could not fetch data. Please try again.');
}

class BadRequestException extends GenericException {
  const BadRequestException({String? message})
      : super(message: message ?? 'Bad request.');
}

class UnauthorizedException extends GenericException {
  const UnauthorizedException({String? message})
      : super(message: message ?? 'Unauthorized. Please log in again.');
}

class NotFoundException extends GenericException {
  const NotFoundException({String? message})
      : super(message: message ?? 'The requested resource was not found.');
}

class ConflictException extends GenericException {
  const ConflictException({String? message})
      : super(message: message ?? 'The request conflicts with the current state.');
}

class InternalServerErrorException extends GenericException {
  const InternalServerErrorException([String? message])
      : super(message: message ?? 'Something went wrong on the server.');
}

class NoInternetConnectionException extends GenericException {
  const NoInternetConnectionException([String? message])
      : super(message: message ?? 'No internet connection.');
}

class CacheException extends GenericException {
  const CacheException([String? message])
      : super(message: message ?? 'Could not read local data.');
}

class TooManyRequestsException extends GenericException {
  const TooManyRequestsException([String? message])
      : super(message: message ?? 'Too many requests. Please try again later.');
}
