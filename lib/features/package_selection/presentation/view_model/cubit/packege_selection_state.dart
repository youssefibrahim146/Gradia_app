import 'package:freezed_annotation/freezed_annotation.dart';

part 'packege_selection_state.freezed.dart';

@freezed
abstract class PackegeSelectionState with _$PackegeSelectionState {
  const factory PackegeSelectionState({
    @Default([false, false, false]) List<bool> sections,
    @Default(false) bool selectAll,
  }) = _PackegeSelectionState;

  const PackegeSelectionState._();

  int get total => sections.where((e) => e).length * 100;
}
