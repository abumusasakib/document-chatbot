import 'dart:io';

abstract class ConnectionChecker {
  Future<bool> hasConnection();
}

class ConnectionCheckerImpl implements ConnectionChecker {
  const ConnectionCheckerImpl();

  @override
  Future<bool> hasConnection() async {
    final res = await InternetAddress.lookup('google.com');
    return res.isNotEmpty && res[0].rawAddress.isNotEmpty;
  }
}
