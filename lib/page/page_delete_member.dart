import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:space_warrior/model/team_member.dart';
import 'package:space_warrior/state/state_team_member.dart';

class PageDeleteMember extends StatelessWidget {
  const PageDeleteMember({super.key, required this.member});

  final TeamMember member;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 500,
      child: Padding(
        padding: const .all(32),
        child: Column(
          mainAxisSize: .min,
          children: [
            Text("是否刪除 ${member.name} ？"),
            _DialogActions(member: member),
          ],
        ),
      ),
    );
  }
}

class _DialogActions extends ConsumerWidget {
  const _DialogActions({required this.member});

  final TeamMember member;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      mainAxisAlignment: .end,
      spacing: 4,
      children: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text("取消"),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            ref.read(teamMemberStateProvider.notifier).remove(member);
          },
          child: Text("確定"),
        ),
      ],
    );
  }
}
