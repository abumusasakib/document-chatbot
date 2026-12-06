import 'package:document_chatbot/core_2/config/build_config.dart';

/// AppConfig
class AppConfig {
  final String environment;
  final String version;
  final BuildConfig buildConfig;

  const AppConfig._internal({
    required this.environment,
    required this.version,
    required this.buildConfig,
  });

  /// Test factory used in tests to construct a test AppConfig instance.
  factory AppConfig.test({
    required String version,
    required BuildConfig buildConfig,
  }) {
    return AppConfig._internal(
      environment: 'test',
      version: version,
      buildConfig: buildConfig,
    );
  }

  static AppConfig? _testInstance;

  static void setInstance(AppConfig cfg) => _testInstance = cfg;

  static AppConfig get instance =>
      _testInstance ??
      AppConfig._internal(
        environment: 'development',
        version: '0',
        buildConfig: BuildConfig.debug,
      );

  static const AppConfig development = AppConfig._internal(
    environment: 'development',
    version: '0',
    buildConfig: BuildConfig.debug,
  );

  static const AppConfig production = AppConfig._internal(
    environment: 'production',
    version: '1.0.0',
    buildConfig: BuildConfig.release,
  );
}
