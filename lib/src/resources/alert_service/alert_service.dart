import 'package:common/common.dart';

AlertServiceSystemBackInterceptionAwareImpl get alertService {
  try {
    final dep = Dependency.sl;
    if (dep.isRegistered<AlertServiceSystemBackInterceptionAwareImpl>()) {
      return dep.get<AlertServiceSystemBackInterceptionAwareImpl>();
    }
  } catch (_) {
    // ignore and fall through to default
  }
  return Dependency.alertService!;
}
