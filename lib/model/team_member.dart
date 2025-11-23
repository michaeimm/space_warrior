import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:space_warrior/enum/enum_position.dart';

part 'team_member.freezed.dart';
part 'team_member.g.dart';

@freezed
abstract class TeamMemberList with _$TeamMemberList {
  const factory TeamMemberList({
    required List<TeamMember> members,
  }) = _TeamMemberList;

  factory TeamMemberList.fromJson(Map<String, Object?> json) => _$TeamMemberListFromJson(json);
}

@freezed
abstract class TeamMember with _$TeamMember {
  const factory TeamMember({
    required String name,
    required EnumPosition position,
    required bool isNPC,
  }) = _TeamMember;

  factory TeamMember.fromJson(Map<String, Object?> json) => _$TeamMemberFromJson(json);
}