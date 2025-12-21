import 'package:flutter_bloc/flutter_bloc.dart';

class BannerCubit extends Cubit<int> {
  BannerCubit() : super(0);

  void changeIndex(int index) {
    emit(index);
  }
}
