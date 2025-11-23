import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:space_warrior/enum/enum_position.dart';
import 'package:space_warrior/model/team_member.dart';
import 'package:space_warrior/state/state_add_member.dart';
import 'package:space_warrior/state/state_team_member.dart';

class PageAddMember extends StatelessWidget {
  const PageAddMember({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 500,
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16,
          children: [
            _MemberNameWidget(),
            _MemberPositionWidget(),
            _IsNPCWidget(),
            _DialogActions(),
          ],
        ),
      ),
    );
  }
}

class _DialogActions extends ConsumerWidget {
  const _DialogActions();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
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
            ref
                .read(teamMemberStateProvider.notifier)
                .add(
                  TeamMember(
                    name: ref.read(memberNameProvider),
                    position: ref.read(memberPositionProvider),
                    isNPC: ref.read(isNPCProvider),
                  ),
                );
            Navigator.pop(context);
          },
          child: Text("確定"),
        ),
      ],
    );
  }
}

class _MemberNameWidget extends HookConsumerWidget {
  const _MemberNameWidget();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(memberNameProvider);
    final controller = useTextEditingController.fromValue(
      TextEditingValue(text: name),
    );
    controller.addListener(() {
      ref.read(memberNameProvider.notifier).update(controller.text);
    });
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: '選手名稱',
      ),
    );
  }
}

class _MemberPositionWidget extends ConsumerWidget {
  const _MemberPositionWidget();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final position = ref.watch(memberPositionProvider);
    return DropdownButtonFormField<EnumPosition>(
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: '守備位置',
      ),
      items: EnumPosition.values.map((position) {
        return DropdownMenuItem<EnumPosition>(
          value: position,
          child: Text(position.displayName),
        );
      }).toList(),
      initialValue: position,
      onChanged: (value) {
        if (value != null) {
          ref.read(memberPositionProvider.notifier).update(value);
        }
      },
    );
  }
}

class _IsNPCWidget extends ConsumerWidget {
  const _IsNPCWidget();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isNPC = ref.watch(isNPCProvider);
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text("NPC 角色"),
        Checkbox(
          value: isNPC,
          onChanged: (value) {
            if (value != null) {
              ref.read(isNPCProvider.notifier).update(value);
            }
          },
        ),
      ],
    );
  }
}