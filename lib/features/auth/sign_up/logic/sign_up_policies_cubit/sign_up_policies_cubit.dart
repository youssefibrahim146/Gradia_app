import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpPoliciesCubit extends Cubit<bool> {
  SignUpPoliciesCubit() : super(false);

  void changePoliciesState() => emit(!state);
}
