import 'package:farm2fork_mobile/core/error/api_exception.dart';
import 'package:farm2fork_mobile/core/network/provider_retry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('retries a refused connection or server error twice, quickly', () {
    for (final kind in [ApiErrorKind.network, ApiErrorKind.server]) {
      final error = ApiException(kind);
      expect(appRetry(0, error), const Duration(milliseconds: 200));
      expect(appRetry(1, error), const Duration(milliseconds: 400));
      expect(appRetry(2, error), isNull);
    }
  });

  test('shows other failures at once', () {
    for (final error in <Object>[
      const ApiException(ApiErrorKind.timeout),
      const ApiException(ApiErrorKind.notFound),
      const ApiException(ApiErrorKind.unauthorized),
      const FormatException('bad response'),
    ]) {
      expect(appRetry(0, error), isNull, reason: '$error');
    }
  });
}
