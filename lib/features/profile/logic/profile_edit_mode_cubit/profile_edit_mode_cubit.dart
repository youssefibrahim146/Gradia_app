import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileEditModeCubit extends Cubit<bool> {
  ProfileEditModeCubit() : super(false);

  void toggleEditMode() => emit(!state);
}
