import 'package:flutter_bloc/flutter_bloc.dart';

class BannersCubit extends Cubit<int> {
  BannersCubit() : super(0);

  void changeIndex(int index) => emit(index);
}
