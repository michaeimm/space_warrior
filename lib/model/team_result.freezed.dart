// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'team_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TeamResult {

 Team get home; Team get away;
/// Create a copy of TeamResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamResultCopyWith<TeamResult> get copyWith => _$TeamResultCopyWithImpl<TeamResult>(this as TeamResult, _$identity);

  /// Serializes this TeamResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamResult&&(identical(other.home, home) || other.home == home)&&(identical(other.away, away) || other.away == away));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,home,away);

@override
String toString() {
  return 'TeamResult(home: $home, away: $away)';
}


}

/// @nodoc
abstract mixin class $TeamResultCopyWith<$Res>  {
  factory $TeamResultCopyWith(TeamResult value, $Res Function(TeamResult) _then) = _$TeamResultCopyWithImpl;
@useResult
$Res call({
 Team home, Team away
});


$TeamCopyWith<$Res> get home;$TeamCopyWith<$Res> get away;

}
/// @nodoc
class _$TeamResultCopyWithImpl<$Res>
    implements $TeamResultCopyWith<$Res> {
  _$TeamResultCopyWithImpl(this._self, this._then);

  final TeamResult _self;
  final $Res Function(TeamResult) _then;

/// Create a copy of TeamResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? home = null,Object? away = null,}) {
  return _then(_self.copyWith(
home: null == home ? _self.home : home // ignore: cast_nullable_to_non_nullable
as Team,away: null == away ? _self.away : away // ignore: cast_nullable_to_non_nullable
as Team,
  ));
}
/// Create a copy of TeamResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamCopyWith<$Res> get home {
  
  return $TeamCopyWith<$Res>(_self.home, (value) {
    return _then(_self.copyWith(home: value));
  });
}/// Create a copy of TeamResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamCopyWith<$Res> get away {
  
  return $TeamCopyWith<$Res>(_self.away, (value) {
    return _then(_self.copyWith(away: value));
  });
}
}


/// Adds pattern-matching-related methods to [TeamResult].
extension TeamResultPatterns on TeamResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamResult value)  $default,){
final _that = this;
switch (_that) {
case _TeamResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamResult value)?  $default,){
final _that = this;
switch (_that) {
case _TeamResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Team home,  Team away)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamResult() when $default != null:
return $default(_that.home,_that.away);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Team home,  Team away)  $default,) {final _that = this;
switch (_that) {
case _TeamResult():
return $default(_that.home,_that.away);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Team home,  Team away)?  $default,) {final _that = this;
switch (_that) {
case _TeamResult() when $default != null:
return $default(_that.home,_that.away);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeamResult implements TeamResult {
  const _TeamResult({required this.home, required this.away});
  factory _TeamResult.fromJson(Map<String, dynamic> json) => _$TeamResultFromJson(json);

@override final  Team home;
@override final  Team away;

/// Create a copy of TeamResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamResultCopyWith<_TeamResult> get copyWith => __$TeamResultCopyWithImpl<_TeamResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeamResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamResult&&(identical(other.home, home) || other.home == home)&&(identical(other.away, away) || other.away == away));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,home,away);

@override
String toString() {
  return 'TeamResult(home: $home, away: $away)';
}


}

/// @nodoc
abstract mixin class _$TeamResultCopyWith<$Res> implements $TeamResultCopyWith<$Res> {
  factory _$TeamResultCopyWith(_TeamResult value, $Res Function(_TeamResult) _then) = __$TeamResultCopyWithImpl;
@override @useResult
$Res call({
 Team home, Team away
});


@override $TeamCopyWith<$Res> get home;@override $TeamCopyWith<$Res> get away;

}
/// @nodoc
class __$TeamResultCopyWithImpl<$Res>
    implements _$TeamResultCopyWith<$Res> {
  __$TeamResultCopyWithImpl(this._self, this._then);

  final _TeamResult _self;
  final $Res Function(_TeamResult) _then;

/// Create a copy of TeamResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? home = null,Object? away = null,}) {
  return _then(_TeamResult(
home: null == home ? _self.home : home // ignore: cast_nullable_to_non_nullable
as Team,away: null == away ? _self.away : away // ignore: cast_nullable_to_non_nullable
as Team,
  ));
}

/// Create a copy of TeamResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamCopyWith<$Res> get home {
  
  return $TeamCopyWith<$Res>(_self.home, (value) {
    return _then(_self.copyWith(home: value));
  });
}/// Create a copy of TeamResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamCopyWith<$Res> get away {
  
  return $TeamCopyWith<$Res>(_self.away, (value) {
    return _then(_self.copyWith(away: value));
  });
}
}


/// @nodoc
mixin _$Team {

 String get leaderName; List<TeamMember> get pitcher; TeamMember? get catcher; TeamMember? get firstBase; TeamMember? get secondBase; TeamMember? get thirdBase; TeamMember? get shortStop; TeamMember? get leftFielder; TeamMember? get centerFielder; TeamMember? get rightFielder; List<TeamMember> get benchMembers;
/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamCopyWith<Team> get copyWith => _$TeamCopyWithImpl<Team>(this as Team, _$identity);

  /// Serializes this Team to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Team&&(identical(other.leaderName, leaderName) || other.leaderName == leaderName)&&const DeepCollectionEquality().equals(other.pitcher, pitcher)&&(identical(other.catcher, catcher) || other.catcher == catcher)&&(identical(other.firstBase, firstBase) || other.firstBase == firstBase)&&(identical(other.secondBase, secondBase) || other.secondBase == secondBase)&&(identical(other.thirdBase, thirdBase) || other.thirdBase == thirdBase)&&(identical(other.shortStop, shortStop) || other.shortStop == shortStop)&&(identical(other.leftFielder, leftFielder) || other.leftFielder == leftFielder)&&(identical(other.centerFielder, centerFielder) || other.centerFielder == centerFielder)&&(identical(other.rightFielder, rightFielder) || other.rightFielder == rightFielder)&&const DeepCollectionEquality().equals(other.benchMembers, benchMembers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,leaderName,const DeepCollectionEquality().hash(pitcher),catcher,firstBase,secondBase,thirdBase,shortStop,leftFielder,centerFielder,rightFielder,const DeepCollectionEquality().hash(benchMembers));

@override
String toString() {
  return 'Team(leaderName: $leaderName, pitcher: $pitcher, catcher: $catcher, firstBase: $firstBase, secondBase: $secondBase, thirdBase: $thirdBase, shortStop: $shortStop, leftFielder: $leftFielder, centerFielder: $centerFielder, rightFielder: $rightFielder, benchMembers: $benchMembers)';
}


}

/// @nodoc
abstract mixin class $TeamCopyWith<$Res>  {
  factory $TeamCopyWith(Team value, $Res Function(Team) _then) = _$TeamCopyWithImpl;
@useResult
$Res call({
 String leaderName, List<TeamMember> pitcher, TeamMember? catcher, TeamMember? firstBase, TeamMember? secondBase, TeamMember? thirdBase, TeamMember? shortStop, TeamMember? leftFielder, TeamMember? centerFielder, TeamMember? rightFielder, List<TeamMember> benchMembers
});


$TeamMemberCopyWith<$Res>? get catcher;$TeamMemberCopyWith<$Res>? get firstBase;$TeamMemberCopyWith<$Res>? get secondBase;$TeamMemberCopyWith<$Res>? get thirdBase;$TeamMemberCopyWith<$Res>? get shortStop;$TeamMemberCopyWith<$Res>? get leftFielder;$TeamMemberCopyWith<$Res>? get centerFielder;$TeamMemberCopyWith<$Res>? get rightFielder;

}
/// @nodoc
class _$TeamCopyWithImpl<$Res>
    implements $TeamCopyWith<$Res> {
  _$TeamCopyWithImpl(this._self, this._then);

  final Team _self;
  final $Res Function(Team) _then;

/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? leaderName = null,Object? pitcher = null,Object? catcher = freezed,Object? firstBase = freezed,Object? secondBase = freezed,Object? thirdBase = freezed,Object? shortStop = freezed,Object? leftFielder = freezed,Object? centerFielder = freezed,Object? rightFielder = freezed,Object? benchMembers = null,}) {
  return _then(_self.copyWith(
leaderName: null == leaderName ? _self.leaderName : leaderName // ignore: cast_nullable_to_non_nullable
as String,pitcher: null == pitcher ? _self.pitcher : pitcher // ignore: cast_nullable_to_non_nullable
as List<TeamMember>,catcher: freezed == catcher ? _self.catcher : catcher // ignore: cast_nullable_to_non_nullable
as TeamMember?,firstBase: freezed == firstBase ? _self.firstBase : firstBase // ignore: cast_nullable_to_non_nullable
as TeamMember?,secondBase: freezed == secondBase ? _self.secondBase : secondBase // ignore: cast_nullable_to_non_nullable
as TeamMember?,thirdBase: freezed == thirdBase ? _self.thirdBase : thirdBase // ignore: cast_nullable_to_non_nullable
as TeamMember?,shortStop: freezed == shortStop ? _self.shortStop : shortStop // ignore: cast_nullable_to_non_nullable
as TeamMember?,leftFielder: freezed == leftFielder ? _self.leftFielder : leftFielder // ignore: cast_nullable_to_non_nullable
as TeamMember?,centerFielder: freezed == centerFielder ? _self.centerFielder : centerFielder // ignore: cast_nullable_to_non_nullable
as TeamMember?,rightFielder: freezed == rightFielder ? _self.rightFielder : rightFielder // ignore: cast_nullable_to_non_nullable
as TeamMember?,benchMembers: null == benchMembers ? _self.benchMembers : benchMembers // ignore: cast_nullable_to_non_nullable
as List<TeamMember>,
  ));
}
/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamMemberCopyWith<$Res>? get catcher {
    if (_self.catcher == null) {
    return null;
  }

  return $TeamMemberCopyWith<$Res>(_self.catcher!, (value) {
    return _then(_self.copyWith(catcher: value));
  });
}/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamMemberCopyWith<$Res>? get firstBase {
    if (_self.firstBase == null) {
    return null;
  }

  return $TeamMemberCopyWith<$Res>(_self.firstBase!, (value) {
    return _then(_self.copyWith(firstBase: value));
  });
}/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamMemberCopyWith<$Res>? get secondBase {
    if (_self.secondBase == null) {
    return null;
  }

  return $TeamMemberCopyWith<$Res>(_self.secondBase!, (value) {
    return _then(_self.copyWith(secondBase: value));
  });
}/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamMemberCopyWith<$Res>? get thirdBase {
    if (_self.thirdBase == null) {
    return null;
  }

  return $TeamMemberCopyWith<$Res>(_self.thirdBase!, (value) {
    return _then(_self.copyWith(thirdBase: value));
  });
}/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamMemberCopyWith<$Res>? get shortStop {
    if (_self.shortStop == null) {
    return null;
  }

  return $TeamMemberCopyWith<$Res>(_self.shortStop!, (value) {
    return _then(_self.copyWith(shortStop: value));
  });
}/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamMemberCopyWith<$Res>? get leftFielder {
    if (_self.leftFielder == null) {
    return null;
  }

  return $TeamMemberCopyWith<$Res>(_self.leftFielder!, (value) {
    return _then(_self.copyWith(leftFielder: value));
  });
}/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamMemberCopyWith<$Res>? get centerFielder {
    if (_self.centerFielder == null) {
    return null;
  }

  return $TeamMemberCopyWith<$Res>(_self.centerFielder!, (value) {
    return _then(_self.copyWith(centerFielder: value));
  });
}/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamMemberCopyWith<$Res>? get rightFielder {
    if (_self.rightFielder == null) {
    return null;
  }

  return $TeamMemberCopyWith<$Res>(_self.rightFielder!, (value) {
    return _then(_self.copyWith(rightFielder: value));
  });
}
}


/// Adds pattern-matching-related methods to [Team].
extension TeamPatterns on Team {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Team value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Team() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Team value)  $default,){
final _that = this;
switch (_that) {
case _Team():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Team value)?  $default,){
final _that = this;
switch (_that) {
case _Team() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String leaderName,  List<TeamMember> pitcher,  TeamMember? catcher,  TeamMember? firstBase,  TeamMember? secondBase,  TeamMember? thirdBase,  TeamMember? shortStop,  TeamMember? leftFielder,  TeamMember? centerFielder,  TeamMember? rightFielder,  List<TeamMember> benchMembers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Team() when $default != null:
return $default(_that.leaderName,_that.pitcher,_that.catcher,_that.firstBase,_that.secondBase,_that.thirdBase,_that.shortStop,_that.leftFielder,_that.centerFielder,_that.rightFielder,_that.benchMembers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String leaderName,  List<TeamMember> pitcher,  TeamMember? catcher,  TeamMember? firstBase,  TeamMember? secondBase,  TeamMember? thirdBase,  TeamMember? shortStop,  TeamMember? leftFielder,  TeamMember? centerFielder,  TeamMember? rightFielder,  List<TeamMember> benchMembers)  $default,) {final _that = this;
switch (_that) {
case _Team():
return $default(_that.leaderName,_that.pitcher,_that.catcher,_that.firstBase,_that.secondBase,_that.thirdBase,_that.shortStop,_that.leftFielder,_that.centerFielder,_that.rightFielder,_that.benchMembers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String leaderName,  List<TeamMember> pitcher,  TeamMember? catcher,  TeamMember? firstBase,  TeamMember? secondBase,  TeamMember? thirdBase,  TeamMember? shortStop,  TeamMember? leftFielder,  TeamMember? centerFielder,  TeamMember? rightFielder,  List<TeamMember> benchMembers)?  $default,) {final _that = this;
switch (_that) {
case _Team() when $default != null:
return $default(_that.leaderName,_that.pitcher,_that.catcher,_that.firstBase,_that.secondBase,_that.thirdBase,_that.shortStop,_that.leftFielder,_that.centerFielder,_that.rightFielder,_that.benchMembers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Team implements Team {
  const _Team({required this.leaderName, required final  List<TeamMember> pitcher, required this.catcher, required this.firstBase, required this.secondBase, required this.thirdBase, required this.shortStop, required this.leftFielder, required this.centerFielder, required this.rightFielder, required final  List<TeamMember> benchMembers}): _pitcher = pitcher,_benchMembers = benchMembers;
  factory _Team.fromJson(Map<String, dynamic> json) => _$TeamFromJson(json);

@override final  String leaderName;
 final  List<TeamMember> _pitcher;
@override List<TeamMember> get pitcher {
  if (_pitcher is EqualUnmodifiableListView) return _pitcher;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pitcher);
}

@override final  TeamMember? catcher;
@override final  TeamMember? firstBase;
@override final  TeamMember? secondBase;
@override final  TeamMember? thirdBase;
@override final  TeamMember? shortStop;
@override final  TeamMember? leftFielder;
@override final  TeamMember? centerFielder;
@override final  TeamMember? rightFielder;
 final  List<TeamMember> _benchMembers;
@override List<TeamMember> get benchMembers {
  if (_benchMembers is EqualUnmodifiableListView) return _benchMembers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_benchMembers);
}


/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamCopyWith<_Team> get copyWith => __$TeamCopyWithImpl<_Team>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeamToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Team&&(identical(other.leaderName, leaderName) || other.leaderName == leaderName)&&const DeepCollectionEquality().equals(other._pitcher, _pitcher)&&(identical(other.catcher, catcher) || other.catcher == catcher)&&(identical(other.firstBase, firstBase) || other.firstBase == firstBase)&&(identical(other.secondBase, secondBase) || other.secondBase == secondBase)&&(identical(other.thirdBase, thirdBase) || other.thirdBase == thirdBase)&&(identical(other.shortStop, shortStop) || other.shortStop == shortStop)&&(identical(other.leftFielder, leftFielder) || other.leftFielder == leftFielder)&&(identical(other.centerFielder, centerFielder) || other.centerFielder == centerFielder)&&(identical(other.rightFielder, rightFielder) || other.rightFielder == rightFielder)&&const DeepCollectionEquality().equals(other._benchMembers, _benchMembers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,leaderName,const DeepCollectionEquality().hash(_pitcher),catcher,firstBase,secondBase,thirdBase,shortStop,leftFielder,centerFielder,rightFielder,const DeepCollectionEquality().hash(_benchMembers));

@override
String toString() {
  return 'Team(leaderName: $leaderName, pitcher: $pitcher, catcher: $catcher, firstBase: $firstBase, secondBase: $secondBase, thirdBase: $thirdBase, shortStop: $shortStop, leftFielder: $leftFielder, centerFielder: $centerFielder, rightFielder: $rightFielder, benchMembers: $benchMembers)';
}


}

/// @nodoc
abstract mixin class _$TeamCopyWith<$Res> implements $TeamCopyWith<$Res> {
  factory _$TeamCopyWith(_Team value, $Res Function(_Team) _then) = __$TeamCopyWithImpl;
@override @useResult
$Res call({
 String leaderName, List<TeamMember> pitcher, TeamMember? catcher, TeamMember? firstBase, TeamMember? secondBase, TeamMember? thirdBase, TeamMember? shortStop, TeamMember? leftFielder, TeamMember? centerFielder, TeamMember? rightFielder, List<TeamMember> benchMembers
});


@override $TeamMemberCopyWith<$Res>? get catcher;@override $TeamMemberCopyWith<$Res>? get firstBase;@override $TeamMemberCopyWith<$Res>? get secondBase;@override $TeamMemberCopyWith<$Res>? get thirdBase;@override $TeamMemberCopyWith<$Res>? get shortStop;@override $TeamMemberCopyWith<$Res>? get leftFielder;@override $TeamMemberCopyWith<$Res>? get centerFielder;@override $TeamMemberCopyWith<$Res>? get rightFielder;

}
/// @nodoc
class __$TeamCopyWithImpl<$Res>
    implements _$TeamCopyWith<$Res> {
  __$TeamCopyWithImpl(this._self, this._then);

  final _Team _self;
  final $Res Function(_Team) _then;

/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? leaderName = null,Object? pitcher = null,Object? catcher = freezed,Object? firstBase = freezed,Object? secondBase = freezed,Object? thirdBase = freezed,Object? shortStop = freezed,Object? leftFielder = freezed,Object? centerFielder = freezed,Object? rightFielder = freezed,Object? benchMembers = null,}) {
  return _then(_Team(
leaderName: null == leaderName ? _self.leaderName : leaderName // ignore: cast_nullable_to_non_nullable
as String,pitcher: null == pitcher ? _self._pitcher : pitcher // ignore: cast_nullable_to_non_nullable
as List<TeamMember>,catcher: freezed == catcher ? _self.catcher : catcher // ignore: cast_nullable_to_non_nullable
as TeamMember?,firstBase: freezed == firstBase ? _self.firstBase : firstBase // ignore: cast_nullable_to_non_nullable
as TeamMember?,secondBase: freezed == secondBase ? _self.secondBase : secondBase // ignore: cast_nullable_to_non_nullable
as TeamMember?,thirdBase: freezed == thirdBase ? _self.thirdBase : thirdBase // ignore: cast_nullable_to_non_nullable
as TeamMember?,shortStop: freezed == shortStop ? _self.shortStop : shortStop // ignore: cast_nullable_to_non_nullable
as TeamMember?,leftFielder: freezed == leftFielder ? _self.leftFielder : leftFielder // ignore: cast_nullable_to_non_nullable
as TeamMember?,centerFielder: freezed == centerFielder ? _self.centerFielder : centerFielder // ignore: cast_nullable_to_non_nullable
as TeamMember?,rightFielder: freezed == rightFielder ? _self.rightFielder : rightFielder // ignore: cast_nullable_to_non_nullable
as TeamMember?,benchMembers: null == benchMembers ? _self._benchMembers : benchMembers // ignore: cast_nullable_to_non_nullable
as List<TeamMember>,
  ));
}

/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamMemberCopyWith<$Res>? get catcher {
    if (_self.catcher == null) {
    return null;
  }

  return $TeamMemberCopyWith<$Res>(_self.catcher!, (value) {
    return _then(_self.copyWith(catcher: value));
  });
}/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamMemberCopyWith<$Res>? get firstBase {
    if (_self.firstBase == null) {
    return null;
  }

  return $TeamMemberCopyWith<$Res>(_self.firstBase!, (value) {
    return _then(_self.copyWith(firstBase: value));
  });
}/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamMemberCopyWith<$Res>? get secondBase {
    if (_self.secondBase == null) {
    return null;
  }

  return $TeamMemberCopyWith<$Res>(_self.secondBase!, (value) {
    return _then(_self.copyWith(secondBase: value));
  });
}/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamMemberCopyWith<$Res>? get thirdBase {
    if (_self.thirdBase == null) {
    return null;
  }

  return $TeamMemberCopyWith<$Res>(_self.thirdBase!, (value) {
    return _then(_self.copyWith(thirdBase: value));
  });
}/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamMemberCopyWith<$Res>? get shortStop {
    if (_self.shortStop == null) {
    return null;
  }

  return $TeamMemberCopyWith<$Res>(_self.shortStop!, (value) {
    return _then(_self.copyWith(shortStop: value));
  });
}/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamMemberCopyWith<$Res>? get leftFielder {
    if (_self.leftFielder == null) {
    return null;
  }

  return $TeamMemberCopyWith<$Res>(_self.leftFielder!, (value) {
    return _then(_self.copyWith(leftFielder: value));
  });
}/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamMemberCopyWith<$Res>? get centerFielder {
    if (_self.centerFielder == null) {
    return null;
  }

  return $TeamMemberCopyWith<$Res>(_self.centerFielder!, (value) {
    return _then(_self.copyWith(centerFielder: value));
  });
}/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamMemberCopyWith<$Res>? get rightFielder {
    if (_self.rightFielder == null) {
    return null;
  }

  return $TeamMemberCopyWith<$Res>(_self.rightFielder!, (value) {
    return _then(_self.copyWith(rightFielder: value));
  });
}
}

// dart format on
