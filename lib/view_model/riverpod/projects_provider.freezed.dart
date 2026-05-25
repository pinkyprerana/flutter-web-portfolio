// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'projects_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ProjectsState {
  List<bool> get hovers => throw _privateConstructorUsedError;

  /// Create a copy of ProjectsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProjectsStateCopyWith<ProjectsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProjectsStateCopyWith<$Res> {
  factory $ProjectsStateCopyWith(
          ProjectsState value, $Res Function(ProjectsState) then) =
      _$ProjectsStateCopyWithImpl<$Res, ProjectsState>;
  @useResult
  $Res call({List<bool> hovers});
}

/// @nodoc
class _$ProjectsStateCopyWithImpl<$Res, $Val extends ProjectsState>
    implements $ProjectsStateCopyWith<$Res> {
  _$ProjectsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProjectsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hovers = null,
  }) {
    return _then(_value.copyWith(
      hovers: null == hovers
          ? _value.hovers
          : hovers // ignore: cast_nullable_to_non_nullable
              as List<bool>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProjectsStateImplCopyWith<$Res>
    implements $ProjectsStateCopyWith<$Res> {
  factory _$$ProjectsStateImplCopyWith(
          _$ProjectsStateImpl value, $Res Function(_$ProjectsStateImpl) then) =
      __$$ProjectsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<bool> hovers});
}

/// @nodoc
class __$$ProjectsStateImplCopyWithImpl<$Res>
    extends _$ProjectsStateCopyWithImpl<$Res, _$ProjectsStateImpl>
    implements _$$ProjectsStateImplCopyWith<$Res> {
  __$$ProjectsStateImplCopyWithImpl(
      _$ProjectsStateImpl _value, $Res Function(_$ProjectsStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProjectsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hovers = null,
  }) {
    return _then(_$ProjectsStateImpl(
      hovers: null == hovers
          ? _value._hovers
          : hovers // ignore: cast_nullable_to_non_nullable
              as List<bool>,
    ));
  }
}

/// @nodoc

class _$ProjectsStateImpl implements _ProjectsState {
  const _$ProjectsStateImpl({required final List<bool> hovers})
      : _hovers = hovers;

  final List<bool> _hovers;
  @override
  List<bool> get hovers {
    if (_hovers is EqualUnmodifiableListView) return _hovers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_hovers);
  }

  @override
  String toString() {
    return 'ProjectsState(hovers: $hovers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProjectsStateImpl &&
            const DeepCollectionEquality().equals(other._hovers, _hovers));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_hovers));

  /// Create a copy of ProjectsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProjectsStateImplCopyWith<_$ProjectsStateImpl> get copyWith =>
      __$$ProjectsStateImplCopyWithImpl<_$ProjectsStateImpl>(this, _$identity);
}

abstract class _ProjectsState implements ProjectsState {
  const factory _ProjectsState({required final List<bool> hovers}) =
      _$ProjectsStateImpl;

  @override
  List<bool> get hovers;

  /// Create a copy of ProjectsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProjectsStateImplCopyWith<_$ProjectsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
