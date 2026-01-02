import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_model.dart';

class UserCubit extends Cubit<UserProfileResponseDataModel?> {
  UserCubit() : super(null);

  void updateUser(UserProfileResponseDataModel? user) => emit(user);
}
