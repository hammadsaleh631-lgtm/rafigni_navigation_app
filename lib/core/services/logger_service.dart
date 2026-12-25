import 'dart:developer' as developer;

enum LogLevel { info, warning, error, critical }

class LoggerService {
  void log(String message, {LogLevel level = LogLevel.info, Object? error, StackTrace? stackTrace}) {
    final name = 'Rafigni.${level.name.toUpperCase()}';
    
    switch (level) {
      case LogLevel.info:
        developer.log(message, name: name);
        break;
      case LogLevel.warning:
        developer.log('⚠️ $message', name: name);
        break;
      case LogLevel.error:
        developer.log('❌ $message', name: name, error: error, stackTrace: stackTrace);
        break;
      case LogLevel.critical:
        developer.log('🚨 CRITICAL: $message', name: name, error: error, stackTrace: stackTrace);
        // Here you would typically send to Sentry or Firebase Crashlytics
        break;
    }
  }

  void info(String message) => log(message, level: LogLevel.info);
  void warning(String message) => log(message, level: LogLevel.warning);
  void error(String message, {Object? error, StackTrace? stackTrace}) => 
      log(message, level: LogLevel.error, error: error, stackTrace: stackTrace);
  void critical(String message, {Object? error, StackTrace? stackTrace}) => 
      log(message, level: LogLevel.critical, error: error, stackTrace: stackTrace);
}
