import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:invest_suite/src/common_widgets/exceptions/error_logger.dart';

/// Error logger class to keep track of all AsyncError states that are set
/// by the controllers in the app
base class AsyncErrorLogger extends ProviderObserver {
  @override
  void didUpdateProvider(
    ProviderBase provider,
    Object? previousValue,
    Object? newValue,
    ProviderContainer container,
  ) {
    final errorLogger = container.read(errorLoggerProvider);

    final error = _findError(newValue);
    if (error != null) {
      if (error.error is Exception) {
        errorLogger.logAppException(error.error as Exception);
      } else {
        errorLogger.logError(error.error, error.stackTrace);
      }
    }
  }

  AsyncError<dynamic>? _findError(Object? value) {
    if (value is AsyncError) {
      return value;
    } else {
      return null;
    }
  }
}
