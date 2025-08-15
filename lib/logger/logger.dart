import 'package:logger/logger.dart';

class LockboxLogger {
  factory LockboxLogger() {
    return _instance;
  }

  LockboxLogger._internal();

  static final LockboxLogger _instance = LockboxLogger._internal();
  static LockboxLogger get instance => _instance;

  final Logger _logger = Logger();

  void log(String message, {LogLevel level = LogLevel.info}) {
    switch (level) {
      case LogLevel.debug:
        _logger.d(message);
        break;
      case LogLevel.warning:
        _logger.w(message);
        break;
      case LogLevel.error:
        _logger.e(message);
        break;
      case LogLevel.critical:
        _logger.f(message);
        break;
      default:
        _logger.i(message);
    }
  }
}

enum LogLevel { debug, info, warning, error, critical }
