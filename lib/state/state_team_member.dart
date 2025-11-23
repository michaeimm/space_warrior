import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:space_warrior/enum/enum_file_targets.dart';
import 'package:space_warrior/model/team_member.dart';
import 'package:space_warrior/state/state_file_path.dart';

part 'state_team_member.g.dart';

@riverpod
class IsTeamMemberChanged extends _$IsTeamMemberChanged {
  @override
  bool build() {
    return false;
  }

  void update(bool value) {
    state = value;
  }
}

@riverpod
class TeamMemberState extends _$TeamMemberState {
  @override
  FutureOr<List<TeamMember>> build() async {

    final fileContent = await ref.watch(
      jsonFileToStringProvider(EnumFileTargets.members).future,
    );
    if (fileContent.isEmpty) {
      return [];
    }
    return TeamMemberList.fromJson(jsonDecode(fileContent)).members;
  }

  void add(TeamMember member) {
    var data = state.asData?.value;
    if (data != null) {
      state = AsyncValue.data([...data, member]);
      ref.read(isTeamMemberChangedProvider.notifier).update(true);
      sortAndRefresh();
    }
  }

  void remove(TeamMember member) {
    var data = state.asData?.value;
    if (data != null) {
      state = AsyncValue.data(data.where((e) => e != member).toList());
      ref.read(isTeamMemberChangedProvider.notifier).update(true);
      sortAndRefresh();
    }
  }

  void sortAndRefresh() {
    var data = state.asData?.value;
    if (data != null) {
      var result = [...data];
      result.sort((a, b) {
        if (a.isNPC && !b.isNPC) {
          return 1;
        }
        if (!a.isNPC && b.isNPC) {
          return -1;
        }
        if (a.position.index == b.position.index) {
          return a.name.compareTo(b.name);
        }

        return a.position.index.compareTo(b.position.index);
      });
      state = AsyncValue.data(result);
    }
  }

  void save() async {
    final file = await ref.watch(
      jsonFileProvider(EnumFileTargets.members).future,
    );
    final data = state.asData?.value;
    if (data != null) {
      await file.writeAsString(
        jsonEncode(TeamMemberList(members: data).toJson()),
      );
      ref.read(isTeamMemberChangedProvider.notifier).update(false);
    } else {
      throw Exception("data is null");
    }
  }
}
