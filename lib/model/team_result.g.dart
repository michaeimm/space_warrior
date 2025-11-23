// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeamResult _$TeamResultFromJson(Map<String, dynamic> json) => _TeamResult(
  home: Team.fromJson(json['home'] as Map<String, dynamic>),
  away: Team.fromJson(json['away'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TeamResultToJson(_TeamResult instance) =>
    <String, dynamic>{'home': instance.home, 'away': instance.away};

_Team _$TeamFromJson(Map<String, dynamic> json) => _Team(
  leaderName: json['leaderName'] as String,
  pitcher: (json['pitcher'] as List<dynamic>)
      .map((e) => TeamMember.fromJson(e as Map<String, dynamic>))
      .toList(),
  catcher: json['catcher'] == null
      ? null
      : TeamMember.fromJson(json['catcher'] as Map<String, dynamic>),
  firstBase: json['firstBase'] == null
      ? null
      : TeamMember.fromJson(json['firstBase'] as Map<String, dynamic>),
  secondBase: json['secondBase'] == null
      ? null
      : TeamMember.fromJson(json['secondBase'] as Map<String, dynamic>),
  thirdBase: json['thirdBase'] == null
      ? null
      : TeamMember.fromJson(json['thirdBase'] as Map<String, dynamic>),
  shortStop: json['shortStop'] == null
      ? null
      : TeamMember.fromJson(json['shortStop'] as Map<String, dynamic>),
  leftFielder: json['leftFielder'] == null
      ? null
      : TeamMember.fromJson(json['leftFielder'] as Map<String, dynamic>),
  centerFielder: json['centerFielder'] == null
      ? null
      : TeamMember.fromJson(json['centerFielder'] as Map<String, dynamic>),
  rightFielder: json['rightFielder'] == null
      ? null
      : TeamMember.fromJson(json['rightFielder'] as Map<String, dynamic>),
  benchMembers: (json['benchMembers'] as List<dynamic>)
      .map((e) => TeamMember.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TeamToJson(_Team instance) => <String, dynamic>{
  'leaderName': instance.leaderName,
  'pitcher': instance.pitcher,
  'catcher': instance.catcher,
  'firstBase': instance.firstBase,
  'secondBase': instance.secondBase,
  'thirdBase': instance.thirdBase,
  'shortStop': instance.shortStop,
  'leftFielder': instance.leftFielder,
  'centerFielder': instance.centerFielder,
  'rightFielder': instance.rightFielder,
  'benchMembers': instance.benchMembers,
};
