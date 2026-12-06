import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:common/common.dart';
import 'package:document_chatbot/core_2/presentation/failure_bloc.dart';
import 'package:document_chatbot/core_2/presentation/failure_bloc_state.dart';
import 'package:document_chatbot/src/resources/snackbar_service/snackbar_service.dart';
import 'package:document_chatbot/features/common/presentation/widgets/alert/general_alert.dart';

class GenericFailureHandler extends StatelessWidget {
  final Widget child;

  const GenericFailureHandler({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocListener<GenericFailureBloc, FailureBlocState>(
      bloc: Dependency.sl.get<GenericFailureBloc>(),
      listener: (context, state) {
        final payload = state.payload;
        if (payload is Failure) {
          payload.maybeWhen(
            noInternet: (msg) {
              Dependency.sl.get<SnackbarService>().showSnackbar(
                context,
                msg ?? 'No internet connection',
                backgroundColor: Colors.red,
              );
            },
            orElse: () {
              showAlertWidget(
                context,
                'Error',
                payload.when(
                  parsing: (msg) => msg ?? 'Parsing failed',
                  serverFailed: (msg) => msg ?? 'Server error',
                  serverTimeout: (msg) => msg ?? 'Server timeout',
                  noInternet: (msg) => msg ?? 'No internet connection',
                  unHandled: (msg) => msg ?? 'An unexpected error occurred',
                  otpNotSent: (msg) => msg ?? 'OTP not sent',
                ),
              );
            },
          );
        }
      },
      child: child,
    );
  }
}
