import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:space_warrior/model/team_member.dart';

part 'team_result.freezed.dart';
part 'team_result.g.dart';

@freezed
abstract class TeamResult with _$TeamResult {
  const factory TeamResult({required Team home, required Team away}) =
      _TeamResult;

  factory TeamResult.fromJson(Map<String, Object?> json) => _$TeamResultFromJson(json);
}

@freezed
abstract class Team with _$Team {
  const factory Team({
    required String leaderName,
    required List<TeamMember> pitcher,
    required TeamMember? catcher,
    required TeamMember? firstBase,
    required TeamMember? secondBase,
    required TeamMember? thirdBase,
    required TeamMember? shortStop,
    required TeamMember? leftFielder,
    required TeamMember? centerFielder,
    required TeamMember? rightFielder,
    required List<TeamMember> benchMembers,
  }) = _Team;

  factory Team.fromJson(Map<String, Object?> json) => _$TeamFromJson(json);
}
