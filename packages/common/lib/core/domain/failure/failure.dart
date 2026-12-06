import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

/// Failure type used in domain. Converted to a Freezed union for clarity
/// and to provide convenient pattern matching APIs like `when`/`maybeWhen`.
@freezed
class Failure with _$Failure {
  const Failure._();

  const factory Failure.parsing({String? message}) = _Parsing;
  const factory Failure.serverFailed({String? message}) = _ServerFailed;
  const factory Failure.serverTimeout({String? message}) = _ServerTimeout;
  const factory Failure.noInternet({String? message}) = _NoInternet;
  const factory Failure.unHandled({String? message}) = _UnHandled;
  const factory Failure.otpNotSent({String? message}) = _OtpNotSent;

  /// Convenience getter returning a string identifying the active variant
  String get debugType => when(
    parsing: (_) => 'parsing',
    serverFailed: (_) => 'serverFailed',
    serverTimeout: (_) => 'serverTimeout',
    noInternet: (_) => 'noInternet',
    unHandled: (_) => 'unHandled',
    otpNotSent: (_) => 'otpNotSent',
  );
}
