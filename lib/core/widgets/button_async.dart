import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger_client/logger_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part '../../generated/core/widgets/button_async.g.dart';

enum ButtonAsyncState { idle, loading, success, error }

@riverpod
class ButtonAsync extends _$ButtonAsync with LoggerMixin {
  @override
  ButtonAsyncState build(String id) => ButtonAsyncState.idle;

  Future<void> run(Future<void> Function() action) async {
    if (state == ButtonAsyncState.loading) return;

    state = ButtonAsyncState.loading;
    logger.info('$id | state: loading');

    try {
      await action();
      state = ButtonAsyncState.success;
      logger.info('$id | state: success');
    } catch (e) {
      state = ButtonAsyncState.error;
      logger.info('$id | state: error');
    }

    await Future.delayed(const Duration(milliseconds: 300));
    state = ButtonAsyncState.idle;
    logger.info('$id | state: idle');
  }
}

class AsyncActionButton extends ConsumerWidget {
  const AsyncActionButton({
    required this.id,
    required this.onPressed,
    required this.builder,
    super.key,
  });
  final String id;
  final Future<void> Function() onPressed;
  final Widget Function(
    BuildContext context,
    VoidCallback? onTap,
    bool isLoading,
  ) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(buttonAsyncProvider(id));
    //print(state.toString());
    final controller = ref.read(buttonAsyncProvider(id).notifier);

    final isLoading = state == ButtonAsyncState.loading;

    return builder(
      context,
      isLoading ? null : () => controller.run(onPressed),
      isLoading,
    );
  }
}
