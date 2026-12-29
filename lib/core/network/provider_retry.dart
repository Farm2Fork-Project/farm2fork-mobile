import 'package:farm2fork_mobile/core/error/api_exception.dart';

/// Automatic retries for providers that fail to load.
///
/// Riverpod's default retries any failure ten times over 38 seconds, showing a
/// spinner all along. Screens have their own Retry button, so only ride out a
/// brief blip (refused connection or 5xx) before showing it. Timeouts have
/// already made the user wait, and other errors will not fix themselves.
Duration? appRetry(int retryCount, Object error) {
  final transient =
      error is ApiException &&
      (error.kind == ApiErrorKind.network || error.kind == ApiErrorKind.server);
  if (!transient || retryCount >= 2) return null;
  return Duration(milliseconds: 200 << retryCount);
}
