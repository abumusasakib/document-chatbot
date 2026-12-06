import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Progress indicator state containing visibility and progress information.
class ProgressIndicatorListenerState {
  final bool visible;
  final double progress; // Range: 0.0 to 1.0
  final String message;

  const ProgressIndicatorListenerState._(this.visible, this.progress, this.message);
  const ProgressIndicatorListenerState.initial() : this._(false, 0.0, '');
  const ProgressIndicatorListenerState.visible({double progress = 0.0, String message = ''})
      : this._(true, progress, message);
}

/// Cubit that drives the global progress indicator overlay.
class ProgressIndicatorListenerCubit
    extends Cubit<ProgressIndicatorListenerState> {
  ProgressIndicatorListenerCubit()
    : super(const ProgressIndicatorListenerState.initial());

  void show({String message = ''}) => emit(ProgressIndicatorListenerState.visible(progress: 0.0, message: message));

  void updateProgress(double progress, {String message = ''}) {
    emit(ProgressIndicatorListenerState.visible(progress: progress, message: message));
  }

  void hide() => emit(const ProgressIndicatorListenerState.initial());
}

/// Widget that listens to [ProgressIndicatorListenerCubit] and renders a
/// CircularProgressIndicator or LinearProgressIndicator overlay when visible.
class ProgressIndicatorListenerWidget extends StatelessWidget {
  final Widget child;
  const ProgressIndicatorListenerWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
      ProgressIndicatorListenerCubit,
      ProgressIndicatorListenerState
    >(
      builder: (context, state) {
        if (state.visible) {
          return Container(
            color: Colors.black54,
            alignment: Alignment.center,
            child: SizedBox(
              width: 260,
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: 20),
                      Text(
                        state.message.isNotEmpty ? state.message : 'Downloading model components...',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                      ),
                      if (state.progress > 0.0) ...[
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(value: state.progress, minHeight: 6),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${(state.progress * 100).toStringAsFixed(0)}%',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        }
        return child;
      },
    );
  }
}
