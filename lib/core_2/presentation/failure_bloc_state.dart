// FailureBlocState used by tests and widgets.
class FailureBlocState {
  final Object? payload;

  const FailureBlocState._({this.payload});

  const FailureBlocState.initial() : this._();

  /// Public constructor to create a state carrying a payload (e.g. a
  /// `Failure` instance). This avoids referencing the private `_`
  /// constructor from other files.
  const FailureBlocState.withPayload(Object? payload)
    : this._(payload: payload);

  @override
  String toString() => 'FailureBlocState(payload: $payload)';
}
