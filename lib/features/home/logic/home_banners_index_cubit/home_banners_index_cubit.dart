import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBannersIndexCubit extends Cubit<int> {
  HomeBannersIndexCubit() : super(0);

  void changeIndex(int index) => emit(index);
}
