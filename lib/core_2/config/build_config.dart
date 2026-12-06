/// BuildConfig
class BuildConfig {
  final bool isRelease;
  const BuildConfig({required this.isRelease});

  static const BuildConfig debug = BuildConfig(isRelease: false);
  static const BuildConfig release = BuildConfig(isRelease: true);
  static const BuildConfig sprint = BuildConfig(isRelease: false);
}
