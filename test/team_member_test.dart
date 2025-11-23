import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:space_warrior/enum/enum_file_targets.dart';
import 'package:space_warrior/enum/enum_position.dart';
import 'package:space_warrior/model/team_member.dart';
import 'package:space_warrior/state/state_file_path.dart';
import 'package:space_warrior/state/state_team_member.dart';

void main() {
  test("File of team members contain to provider", () async {
    final container = ProviderContainer(
      overrides: [
        jsonFileToStringProvider(EnumFileTargets.members).overrideWith((ref) {
          final data = TeamMemberList(
            members: [
              TeamMember(
                name: "夜想",
                position: EnumPosition.pitcher,
                isNPC: false,
              ),
            ],
          );
          return jsonEncode(data.toJson());
        }),
      ],
    );

    final teamMembers = await container.read(teamMemberStateProvider.future);
    final member = teamMembers.first;
    expect(member.name, "夜想");
    expect(member.position, EnumPosition.pitcher);
    expect(member.isNPC, false);
  });

  test("File of team members not exist", () async {
    final container = ProviderContainer(
      overrides: [
        jsonFileToStringProvider(EnumFileTargets.members).overrideWith((ref) {
          return "";
        }),
      ],
    );

    final teamMembers = await container.read(teamMemberStateProvider.future);
    expect(teamMembers, []);
  });
}
