// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeamMemberList _$TeamMemberListFromJson(Map<String, dynamic> json) =>
    _TeamMemberList(
      members: (json['members'] as List<dynamic>)
          .map((e) => TeamMember.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TeamMemberListToJson(_TeamMemberList instance) =>
    <String, dynamic>{'members': instance.members};

_TeamMember _$TeamMemberFromJson(Map<String, dynamic> json) => _TeamMember(
  name: json['name'] as String,
  position: $enumDecode(_$EnumPositionEnumMap, json['position']),
  isNPC: json['isNPC'] as bool,
);

Map<String, dynamic> _$TeamMemberToJson(_TeamMember instance) =>
    <String, dynamic>{
      'name': instance.name,
      'position': _$EnumPositionEnumMap[instance.position]!,
      'isNPC': instance.isNPC,
    };

const _$EnumPositionEnumMap = {
  EnumPosition.pitcher: 'pitcher',
  EnumPosition.catcher: 'catcher',
  EnumPosition.firstBaseMan: 'firstBaseMan',
  EnumPosition.secondBaseMan: 'secondBaseMan',
  EnumPosition.thirdBaseMan: 'thirdBaseMan',
  EnumPosition.shortStop: 'shortStop',
  EnumPosition.fielder: 'fielder',
  EnumPosition.unknown: 'unknown',
};
