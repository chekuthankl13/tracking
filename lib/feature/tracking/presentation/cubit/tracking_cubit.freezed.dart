// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tracking_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrackingState {

 bool get loading; bool get tracking; bool get syncing; TrackingSessionEntity? get activeSession; List<TrackingSessionEntity> get sessions; List<LocationPointEntity> get selectedPoints; String? get selectedSessionId; String? get message; String? get error;
/// Create a copy of TrackingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackingStateCopyWith<TrackingState> get copyWith => _$TrackingStateCopyWithImpl<TrackingState>(this as TrackingState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackingState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.tracking, tracking) || other.tracking == tracking)&&(identical(other.syncing, syncing) || other.syncing == syncing)&&(identical(other.activeSession, activeSession) || other.activeSession == activeSession)&&const DeepCollectionEquality().equals(other.sessions, sessions)&&const DeepCollectionEquality().equals(other.selectedPoints, selectedPoints)&&(identical(other.selectedSessionId, selectedSessionId) || other.selectedSessionId == selectedSessionId)&&(identical(other.message, message) || other.message == message)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,loading,tracking,syncing,activeSession,const DeepCollectionEquality().hash(sessions),const DeepCollectionEquality().hash(selectedPoints),selectedSessionId,message,error);

@override
String toString() {
  return 'TrackingState(loading: $loading, tracking: $tracking, syncing: $syncing, activeSession: $activeSession, sessions: $sessions, selectedPoints: $selectedPoints, selectedSessionId: $selectedSessionId, message: $message, error: $error)';
}


}

/// @nodoc
abstract mixin class $TrackingStateCopyWith<$Res>  {
  factory $TrackingStateCopyWith(TrackingState value, $Res Function(TrackingState) _then) = _$TrackingStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool tracking, bool syncing, TrackingSessionEntity? activeSession, List<TrackingSessionEntity> sessions, List<LocationPointEntity> selectedPoints, String? selectedSessionId, String? message, String? error
});




}
/// @nodoc
class _$TrackingStateCopyWithImpl<$Res>
    implements $TrackingStateCopyWith<$Res> {
  _$TrackingStateCopyWithImpl(this._self, this._then);

  final TrackingState _self;
  final $Res Function(TrackingState) _then;

/// Create a copy of TrackingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? tracking = null,Object? syncing = null,Object? activeSession = freezed,Object? sessions = null,Object? selectedPoints = null,Object? selectedSessionId = freezed,Object? message = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,tracking: null == tracking ? _self.tracking : tracking // ignore: cast_nullable_to_non_nullable
as bool,syncing: null == syncing ? _self.syncing : syncing // ignore: cast_nullable_to_non_nullable
as bool,activeSession: freezed == activeSession ? _self.activeSession : activeSession // ignore: cast_nullable_to_non_nullable
as TrackingSessionEntity?,sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<TrackingSessionEntity>,selectedPoints: null == selectedPoints ? _self.selectedPoints : selectedPoints // ignore: cast_nullable_to_non_nullable
as List<LocationPointEntity>,selectedSessionId: freezed == selectedSessionId ? _self.selectedSessionId : selectedSessionId // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackingState].
extension TrackingStatePatterns on TrackingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackingState value)  $default,){
final _that = this;
switch (_that) {
case _TrackingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackingState value)?  $default,){
final _that = this;
switch (_that) {
case _TrackingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool tracking,  bool syncing,  TrackingSessionEntity? activeSession,  List<TrackingSessionEntity> sessions,  List<LocationPointEntity> selectedPoints,  String? selectedSessionId,  String? message,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackingState() when $default != null:
return $default(_that.loading,_that.tracking,_that.syncing,_that.activeSession,_that.sessions,_that.selectedPoints,_that.selectedSessionId,_that.message,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool tracking,  bool syncing,  TrackingSessionEntity? activeSession,  List<TrackingSessionEntity> sessions,  List<LocationPointEntity> selectedPoints,  String? selectedSessionId,  String? message,  String? error)  $default,) {final _that = this;
switch (_that) {
case _TrackingState():
return $default(_that.loading,_that.tracking,_that.syncing,_that.activeSession,_that.sessions,_that.selectedPoints,_that.selectedSessionId,_that.message,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool tracking,  bool syncing,  TrackingSessionEntity? activeSession,  List<TrackingSessionEntity> sessions,  List<LocationPointEntity> selectedPoints,  String? selectedSessionId,  String? message,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _TrackingState() when $default != null:
return $default(_that.loading,_that.tracking,_that.syncing,_that.activeSession,_that.sessions,_that.selectedPoints,_that.selectedSessionId,_that.message,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _TrackingState implements TrackingState {
  const _TrackingState({this.loading = false, this.tracking = false, this.syncing = false, this.activeSession, final  List<TrackingSessionEntity> sessions = const <TrackingSessionEntity>[], final  List<LocationPointEntity> selectedPoints = const <LocationPointEntity>[], this.selectedSessionId, this.message, this.error}): _sessions = sessions,_selectedPoints = selectedPoints;
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool tracking;
@override@JsonKey() final  bool syncing;
@override final  TrackingSessionEntity? activeSession;
 final  List<TrackingSessionEntity> _sessions;
@override@JsonKey() List<TrackingSessionEntity> get sessions {
  if (_sessions is EqualUnmodifiableListView) return _sessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sessions);
}

 final  List<LocationPointEntity> _selectedPoints;
@override@JsonKey() List<LocationPointEntity> get selectedPoints {
  if (_selectedPoints is EqualUnmodifiableListView) return _selectedPoints;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedPoints);
}

@override final  String? selectedSessionId;
@override final  String? message;
@override final  String? error;

/// Create a copy of TrackingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackingStateCopyWith<_TrackingState> get copyWith => __$TrackingStateCopyWithImpl<_TrackingState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackingState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.tracking, tracking) || other.tracking == tracking)&&(identical(other.syncing, syncing) || other.syncing == syncing)&&(identical(other.activeSession, activeSession) || other.activeSession == activeSession)&&const DeepCollectionEquality().equals(other._sessions, _sessions)&&const DeepCollectionEquality().equals(other._selectedPoints, _selectedPoints)&&(identical(other.selectedSessionId, selectedSessionId) || other.selectedSessionId == selectedSessionId)&&(identical(other.message, message) || other.message == message)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,loading,tracking,syncing,activeSession,const DeepCollectionEquality().hash(_sessions),const DeepCollectionEquality().hash(_selectedPoints),selectedSessionId,message,error);

@override
String toString() {
  return 'TrackingState(loading: $loading, tracking: $tracking, syncing: $syncing, activeSession: $activeSession, sessions: $sessions, selectedPoints: $selectedPoints, selectedSessionId: $selectedSessionId, message: $message, error: $error)';
}


}

/// @nodoc
abstract mixin class _$TrackingStateCopyWith<$Res> implements $TrackingStateCopyWith<$Res> {
  factory _$TrackingStateCopyWith(_TrackingState value, $Res Function(_TrackingState) _then) = __$TrackingStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool tracking, bool syncing, TrackingSessionEntity? activeSession, List<TrackingSessionEntity> sessions, List<LocationPointEntity> selectedPoints, String? selectedSessionId, String? message, String? error
});




}
/// @nodoc
class __$TrackingStateCopyWithImpl<$Res>
    implements _$TrackingStateCopyWith<$Res> {
  __$TrackingStateCopyWithImpl(this._self, this._then);

  final _TrackingState _self;
  final $Res Function(_TrackingState) _then;

/// Create a copy of TrackingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? tracking = null,Object? syncing = null,Object? activeSession = freezed,Object? sessions = null,Object? selectedPoints = null,Object? selectedSessionId = freezed,Object? message = freezed,Object? error = freezed,}) {
  return _then(_TrackingState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,tracking: null == tracking ? _self.tracking : tracking // ignore: cast_nullable_to_non_nullable
as bool,syncing: null == syncing ? _self.syncing : syncing // ignore: cast_nullable_to_non_nullable
as bool,activeSession: freezed == activeSession ? _self.activeSession : activeSession // ignore: cast_nullable_to_non_nullable
as TrackingSessionEntity?,sessions: null == sessions ? _self._sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<TrackingSessionEntity>,selectedPoints: null == selectedPoints ? _self._selectedPoints : selectedPoints // ignore: cast_nullable_to_non_nullable
as List<LocationPointEntity>,selectedSessionId: freezed == selectedSessionId ? _self.selectedSessionId : selectedSessionId // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
