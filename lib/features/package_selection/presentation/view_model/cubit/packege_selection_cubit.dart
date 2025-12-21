import 'package:flutter_bloc/flutter_bloc.dart';
import 'packege_selection_state.dart';

class PackegeSelectionCubit extends Cubit<PackegeSelectionState> {
  PackegeSelectionCubit() : super(const PackegeSelectionState());

  void toggleSection(int index) {
    List<bool> updated = List.from(state.sections);
    updated[index] = !updated[index];

    bool allSelected = updated.every((e) => e);

    emit(state.copyWith(sections: updated, selectAll: allSelected));
  }

  void toggleSelectAll(bool value) {
    List<bool> updated = List<bool>.filled(state.sections.length, value);

    emit(state.copyWith(sections: updated, selectAll: value));
  }
}
