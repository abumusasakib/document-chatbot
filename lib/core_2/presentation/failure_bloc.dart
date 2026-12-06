import 'package:bloc/bloc.dart';
import 'failure_bloc_state.dart';
import 'package:common/common.dart';

/// GenericFailureBloc used by widgets and tests. Tests mock this
/// class (via a mock cubit parameterized with FailureBlocState) so the
/// implementation here may remain lightweight.
class GenericFailureBloc extends Cubit<FailureBlocState> {
  GenericFailureBloc() : super(const FailureBlocState.initial());

  /// Called by UI code to forward failures into the shared failure bloc.
  /// Tests typically verify this method was called
  void set({required Failure failure}) {
    // Emit a state carrying the failure so UI listeners can react to it.
    emit(FailureBlocState.withPayload(failure));
  }
}
