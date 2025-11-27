// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'packege_selection_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PackegeSelectionState {

 List<bool> get sections; bool get selectAll;
/// Create a copy of PackegeSelectionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PackegeSelectionStateCopyWith<PackegeSelectionState> get copyWith => _$PackegeSelectionStateCopyWithImpl<PackegeSelectionState>(this as PackegeSelectionState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PackegeSelectionState&&const DeepCollectionEquality().equals(other.sections, sections)&&(identical(other.selectAll, selectAll) || other.selectAll == selectAll));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(sections),selectAll);

@override
String toString() {
  return 'PackegeSelectionState(sections: $sections, selectAll: $selectAll)';
}


}

/// @nodoc
abstract mixin class $PackegeSelectionStateCopyWith<$Res>  {
  factory $PackegeSelectionStateCopyWith(PackegeSelectionState value, $Res Function(PackegeSelectionState) _then) = _$PackegeSelectionStateCopyWithImpl;
@useResult
$Res call({
 List<bool> sections, bool selectAll
});




}
/// @nodoc
class _$PackegeSelectionStateCopyWithImpl<$Res>
    implements $PackegeSelectionStateCopyWith<$Res> {
  _$PackegeSelectionStateCopyWithImpl(this._self, this._then);

  final PackegeSelectionState _self;
  final $Res Function(PackegeSelectionState) _then;

/// Create a copy of PackegeSelectionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sections = null,Object? selectAll = null,}) {
  return _then(_self.copyWith(
sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<bool>,selectAll: null == selectAll ? _self.selectAll : selectAll // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PackegeSelectionState].
extension PackegeSelectionStatePatterns on PackegeSelectionState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PackegeSelectionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PackegeSelectionState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PackegeSelectionState value)  $default,){
final _that = this;
switch (_that) {
case _PackegeSelectionState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PackegeSelectionState value)?  $default,){
final _that = this;
switch (_that) {
case _PackegeSelectionState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<bool> sections,  bool selectAll)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PackegeSelectionState() when $default != null:
return $default(_that.sections,_that.selectAll);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<bool> sections,  bool selectAll)  $default,) {final _that = this;
switch (_that) {
case _PackegeSelectionState():
return $default(_that.sections,_that.selectAll);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<bool> sections,  bool selectAll)?  $default,) {final _that = this;
switch (_that) {
case _PackegeSelectionState() when $default != null:
return $default(_that.sections,_that.selectAll);case _:
  return null;

}
}

}

/// @nodoc


class _PackegeSelectionState extends PackegeSelectionState {
  const _PackegeSelectionState({final  List<bool> sections = const [false, false, false], this.selectAll = false}): _sections = sections,super._();
  

 final  List<bool> _sections;
@override@JsonKey() List<bool> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}

@override@JsonKey() final  bool selectAll;

/// Create a copy of PackegeSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PackegeSelectionStateCopyWith<_PackegeSelectionState> get copyWith => __$PackegeSelectionStateCopyWithImpl<_PackegeSelectionState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PackegeSelectionState&&const DeepCollectionEquality().equals(other._sections, _sections)&&(identical(other.selectAll, selectAll) || other.selectAll == selectAll));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_sections),selectAll);

@override
String toString() {
  return 'PackegeSelectionState(sections: $sections, selectAll: $selectAll)';
}


}

/// @nodoc
abstract mixin class _$PackegeSelectionStateCopyWith<$Res> implements $PackegeSelectionStateCopyWith<$Res> {
  factory _$PackegeSelectionStateCopyWith(_PackegeSelectionState value, $Res Function(_PackegeSelectionState) _then) = __$PackegeSelectionStateCopyWithImpl;
@override @useResult
$Res call({
 List<bool> sections, bool selectAll
});




}
/// @nodoc
class __$PackegeSelectionStateCopyWithImpl<$Res>
    implements _$PackegeSelectionStateCopyWith<$Res> {
  __$PackegeSelectionStateCopyWithImpl(this._self, this._then);

  final _PackegeSelectionState _self;
  final $Res Function(_PackegeSelectionState) _then;

/// Create a copy of PackegeSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sections = null,Object? selectAll = null,}) {
  return _then(_PackegeSelectionState(
sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<bool>,selectAll: null == selectAll ? _self.selectAll : selectAll // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
