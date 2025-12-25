import 'failures.dart';

Failure mapExceptionToFailure(Object error) {
  final message = error.toString();

  if (message.contains('429') || message.contains('RESOURCE_EXHAUSTED')) {
    return const QuotaFailure('Too many requests. Please wait a bit ⏳');
  }

  if (message.contains('404')) {
    return const ServerFailure('AI model not found or not supported.');
  }

  if (message.contains('SocketException')) {
    return const NetworkFailure('No internet connection.');
  }

  return const UnknownFailure('Something went wrong. Please try again.');
}
