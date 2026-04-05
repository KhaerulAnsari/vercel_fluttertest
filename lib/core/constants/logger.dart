import 'package:logger/logger.dart';

class AppLogger {
  final _logger = Logger();

  void loggerInfo(String message, {String? tag, Object? data}) {
    _logger.i("SUCCESS [${tag ?? "SUCCESS"}] $message, ${data ?? ""} ");
  }

  void loggerSuccess(String message, {String? tag, Object? data}) {
    _logger.d("SUCCESS [${tag ?? "SUCCESS"}] $message, ${data ?? ""} ");
  }

  void loggerFailure(String message, {String? tag, Object? data}) {
    _logger.e("FAILURE [${tag ?? "Failure"}] $message, ${data ?? ""} ");
  }
}
