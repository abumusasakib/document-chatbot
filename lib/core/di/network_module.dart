import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/io_client.dart';
import 'package:injectable/injectable.dart';
import 'package:document_chatbot/core/http_client/api_client.dart';
import 'package:document_chatbot/core/http_client/api_config.dart';
import 'package:document_chatbot/core/network/connection_checker.dart';
import 'package:document_chatbot/features/common/presentation/progress_indicator/progress_indicator_listener_widget.dart';

@module
abstract class NetworkModule {
  @lazySingleton
  Connectivity get connectivity => Connectivity();

  @lazySingleton
  ConnectionChecker connectionChecker(Connectivity connectivity) =>
      ConnectionCheckerImpl(connectivity);

  @lazySingleton
  IOClient get ioClient => IOClient();

  @lazySingleton
  APIConfig get apiConfig => APIConfig();

  @lazySingleton
  ApiClient apiClient(APIConfig config, IOClient client) =>
      ApiClient(config: config, client: client);

  @lazySingleton
  ProgressIndicatorListenerCubit get progressIndicatorListenerCubit =>
      ProgressIndicatorListenerCubit();
}
