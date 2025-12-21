import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/features/sign_up/presentation/view_model/sign_up_cubit.dart';
import 'package:gradia/features/sign_up/presentation/view_model/sign_up_state.dart';

class LoadingOverlay extends StatelessWidget {
  const LoadingOverlay();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<SignUpCubit, SignUpState, bool>(
      selector: (state) =>
          state.maybeWhen(loading: () => true, orElse: () => false),
      builder: (_, isLoading) {
        if (!isLoading) return const SizedBox.shrink();

        return const ColoredBox(
          color: Colors.black26,
          child: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}
