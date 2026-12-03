import 'package:sui_dart/grpc/types.dart' show ExecutionError;

class FaucetRateLimitError extends Error {}

/// Check [digest] before retrying: the payout may already be on chain.
class FaucetError implements Exception {
  FaucetError(this.message, {required this.status, this.code, this.digest});

  final String message;
  final int status;
  final String? code;
  final String? digest;

  @override
  String toString() => 'FaucetError($status): $message';
}

/// [cause] is the original error.
class SuiClientError implements Exception {
  const SuiClientError(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => '$runtimeType: $message';
}

enum RetryReason {
  /// The server could not be reached, the connection dropped, or a live feed
  /// ended.
  unavailable,

  rateLimited,

  /// Any other failure that may clear on retry.
  serverError,
}

/// 429 is rate limited, 503 unavailable, 408 and other 5xx except 501 a
/// server error; anything else is not retryable.
RetryReason? httpStatusReason(int status) {
  if (status == 429) return RetryReason.rateLimited;
  if (status == 503) return RetryReason.unavailable;
  if (status == 501) return null;
  if (status == 408 || status >= 500) return RetryReason.serverError;
  return null;
}

/// A transaction failed to resolve. [executionError] is set when the node ran
/// it and it aborted; [cause] is the transport error otherwise.
class SimulationError extends SuiClientError {
  const SimulationError(super.message, {this.executionError, super.cause});

  final ExecutionError? executionError;
}
