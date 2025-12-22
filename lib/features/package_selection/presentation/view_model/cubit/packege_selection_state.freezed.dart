// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'packege_selection_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$PackegeSelectionState {
  List<bool> get sections => throw _privateConstructorUsedError;
  bool get selectAll => throw _privateConstructorUsedError;

  /// Create a copy of PackegeSelectionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PackegeSelectionStateCopyWith<PackegeSelectionState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PackegeSelectionStateCopyWith<$Res> {
  factory $PackegeSelectionStateCopyWith(
    PackegeSelectionState value,
    $Res Function(PackegeSelectionState) then,
  ) = _$PackegeSelectionStateCopyWithImpl<$Res, PackegeSelectionState>;
  @useResult
  $Res call({List<bool> sections, bool selectAll});
}

/// @nodoc
class _$PackegeSelectionStateCopyWithImpl<
  $Res,
  $Val extends PackegeSelectionState
>
    implements $PackegeSelectionStateCopyWith<$Res> {
  _$PackegeSelectionStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PackegeSelectionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? sections = null, Object? selectAll = null}) {
    return _then(
      _value.copyWith(
            sections: null == sections
                ? _value.sections
                : sections // ignore: cast_nullable_to_non_nullable
                      as List<bool>,
            selectAll: null == selectAll
                ? _value.selectAll
                : selectAll // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PackegeSelectionStateImplCopyWith<$Res>
    implements $PackegeSelectionStateCopyWith<$Res> {
  factory _$$PackegeSelectionStateImplCopyWith(
    _$PackegeSelectionStateImpl value,
    $Res Function(_$PackegeSelectionStateImpl) then,
  ) = __$$PackegeSelectionStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<bool> sections, bool selectAll});
}

/// @nodoc
class __$$PackegeSelectionStateImplCopyWithImpl<$Res>
    extends
        _$PackegeSelectionStateCopyWithImpl<$Res, _$PackegeSelectionStateImpl>
    implements _$$PackegeSelectionStateImplCopyWith<$Res> {
  __$$PackegeSelectionStateImplCopyWithImpl(
    _$PackegeSelectionStateImpl _value,
    $Res Function(_$PackegeSelectionStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PackegeSelectionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? sections = null, Object? selectAll = null}) {
    return _then(
      _$PackegeSelectionStateImpl(
        sections: null == sections
            ? _value._sections
            : sections // ignore: cast_nullable_to_non_nullable
                  as List<bool>,
        selectAll: null == selectAll
            ? _value.selectAll
            : selectAll // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$PackegeSelectionStateImpl extends _PackegeSelectionState {
  const _$PackegeSelectionStateImpl({
    final List<bool> sections = const [false, false, false],
    this.selectAll = false,
  }) : _sections = sections,
       super._();

  final List<bool> _sections;
  @override
  @JsonKey()
  List<bool> get sections {
    if (_sections is EqualUnmodifiableListView) return _sections;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sections);
  }

  @override
  @JsonKey()
  final bool selectAll;

  @override
  String toString() {
    return 'PackegeSelectionState(sections: $sections, selectAll: $selectAll)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PackegeSelectionStateImpl &&
            const DeepCollectionEquality().equals(other._sections, _sections) &&
            (identical(other.selectAll, selectAll) ||
                other.selectAll == selectAll));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_sections),
    selectAll,
  );

  /// Create a copy of PackegeSelectionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PackegeSelectionStateImplCopyWith<_$PackegeSelectionStateImpl>
  get copyWith =>
      __$$PackegeSelectionStateImplCopyWithImpl<_$PackegeSelectionStateImpl>(
        this,
        _$identity,
      );
}

abstract class _PackegeSelectionState extends PackegeSelectionState {
  const factory _PackegeSelectionState({
    final List<bool> sections,
    final bool selectAll,
  }) = _$PackegeSelectionStateImpl;
  const _PackegeSelectionState._() : super._();

  @override
  List<bool> get sections;
  @override
  bool get selectAll;

  /// Create a copy of PackegeSelectionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PackegeSelectionStateImplCopyWith<_$PackegeSelectionStateImpl>
  get copyWith => throw _privateConstructorUsedError;
}
