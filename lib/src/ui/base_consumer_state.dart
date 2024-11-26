import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/extensions/context_extensions.dart';

import 'view_model.dart';

abstract class BaseConsumerState<T extends ConsumerStatefulWidget,
    V extends ViewModel> extends ConsumerState<T> {
  late final V viewModel;

  V createViewModel();

  void onModelReady(V model) {}

  @override
  void initState() {
    viewModel = createViewModel();
    onModelReady(viewModel);
    super.initState();
  }

  void showMessage(String message) {
    context.showSnackBar(message: message);
  }

  void showErrorMessage(String message) {
    context.showErrorSnackBar(message: message);
  }
}
