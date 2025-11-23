import 'package:freezed_annotation/freezed_annotation.dart';

part 'team_dashboard.freezed.dart';

@freezed
abstract class TeamDashboard with _$TeamDashboard {
  const factory TeamDashboard({
    required MemberCount pitcher,
    required MemberCount catcher,
    required MemberCount firstBase,
    required MemberCount secondBase,
    required MemberCount thirdBase,
    required MemberCount shortStop,
    required MemberCount fielder,
  }) = _TeamDashboard;
}

@freezed
abstract class MemberCount with _$MemberCount {
  const factory MemberCount({required int normalCount, required int npcCount}) =
      _MemberCount;
}
