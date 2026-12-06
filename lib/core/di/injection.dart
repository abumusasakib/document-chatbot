import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:common/common.dart';
import 'package:document_chatbot/core_2/config/app_config.dart';
import 'package:document_chatbot/core_2/presentation/failure_bloc.dart';
import 'package:document_chatbot/features/common/presentation/widgets/alert/general_alert.dart';
import 'package:document_chatbot/src/blocs/shared_bloc.dart' as app_bloc;
import 'package:document_chatbot/src/resources/bottomsheet_service/bottomsheet_service.dart';
import 'package:document_chatbot/src/resources/dialog_service/dialog_service.dart';
import 'package:document_chatbot/src/resources/snackbar_service/snackbar_service.dart';

import 'injection.config.dart';

final GetIt getIt = Dependency.sl.getIt;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
Future<void> configureDependencies({
  required app_bloc.Environment environment,
}) async {
  // Set AppConfig active instance based on environment
  if (environment == app_bloc.Environment.prod) {
    AppConfig.setInstance(AppConfig.production);
  } else {
    AppConfig.setInstance(AppConfig.development);
  }

  // Initialize app-specific alert service dependency
  Dependency.alertService = DefaultAlertService();

  // Register AppConfig singleton
  if (!getIt.isRegistered<AppConfig>()) {
    getIt.registerSingleton<AppConfig>(AppConfig.instance);
  }

  // Register GenericFailureBloc singleton
  if (!getIt.isRegistered<GenericFailureBloc>()) {
    getIt.registerSingleton<GenericFailureBloc>(GenericFailureBloc());
  }

  // Common dependencies
  if (!getIt.isRegistered<NavigationService>()) {
    getIt.registerSingleton<NavigationService>(NavigationService());
  }

  if (!getIt.isRegistered<SnackbarService>()) {
    getIt.registerLazySingleton<SnackbarService>(
      () => DefaultSnackbarService(),
    );
  }

  if (!getIt.isRegistered<DialogService>()) {
    getIt.registerLazySingleton<DialogService>(
      () => DefaultDialogService(),
    );
  }

  if (!getIt.isRegistered<BottomSheetService>()) {
    getIt.registerLazySingleton<BottomSheetService>(
      () => DefaultBottomSheetService(),
    );
  }

  final sharedBloc = app_bloc.SharedBloc()..setEnvironment(environment);
  if (!getIt.isRegistered<app_bloc.SharedBloc>()) {
    getIt.registerSingleton<app_bloc.SharedBloc>(sharedBloc);
  }

  // Initialize Injectable generated dependencies
  await getIt.init(
    environment: environment == app_bloc.Environment.prod
        ? Environment.prod
        : Environment.dev,
  );
}
