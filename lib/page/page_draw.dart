import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:space_warrior/enum/enum_position.dart';
import 'package:space_warrior/model/team_dashboard.dart';
import 'package:space_warrior/model/team_member.dart';
import 'package:space_warrior/model/team_result.dart';
import 'package:space_warrior/state/state_draw_member.dart';
import 'package:space_warrior/widget/base_page.dart';
import 'package:space_warrior/widget/error_handle_widget.dart';
import 'package:space_warrior/widget/member_card.dart';
import 'package:space_warrior/widget/section_widget.dart';

import 'page_draw_start.dart';

class PageDraw extends StatelessWidget {
  const PageDraw({super.key});

  static String get title => "隊伍抽選";

  @override
  Widget build(BuildContext context) {
    return BasePage(
      title: title,
      actions: [
        IconButton(
          icon: Icon(Icons.play_circle),
          onPressed: () {
            showDialog(
              context: context,
              barrierLabel: "page draw start",
              builder: (context) => Dialog(child: PageDrawStart()),
            );
          },
        ),
      ],
      child: const Column(
        mainAxisSize: .min,
        spacing: 16,
        children: [_DashboardWidget(), _DrawResultWidget()],
      ),
    );
  }
}

class _DashboardWidget extends ConsumerWidget {
  const _DashboardWidget();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SectionWidget(title: "人數總覽", child: const _DashboardContain());
  }
}

class _DashboardContain extends ConsumerWidget {
  const _DashboardContain();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboard = ref.watch(teamDashboardStateProvider);
    return dashboard.when(
      data: (data) {
        return Wrap(
          spacing: 8,
          runSpacing: 4,
          children: EnumPosition.values
              .where((element) => element != EnumPosition.unknown)
              .map((e) {
                switch (e) {
                  case EnumPosition.pitcher:
                    return _MemberCountWidget(
                      position: e,
                      memberCount: data.pitcher,
                    );
                  case EnumPosition.catcher:
                    return _MemberCountWidget(
                      position: e,
                      memberCount: data.catcher,
                    );
                  case EnumPosition.firstBaseMan:
                    return _MemberCountWidget(
                      position: e,
                      memberCount: data.firstBase,
                    );
                  case EnumPosition.secondBaseMan:
                    return _MemberCountWidget(
                      position: e,
                      memberCount: data.secondBase,
                    );
                  case EnumPosition.thirdBaseMan:
                    return _MemberCountWidget(
                      position: e,
                      memberCount: data.thirdBase,
                    );
                  case EnumPosition.shortStop:
                    return _MemberCountWidget(
                      position: e,
                      memberCount: data.shortStop,
                    );
                  case EnumPosition.fielder:
                    return _MemberCountWidget(
                      position: e,
                      memberCount: data.fielder,
                    );
                  case EnumPosition.unknown:
                    // TODO: Handle this case.
                    throw UnimplementedError();
                }
              })
              .toList(),
        );
      },
      error: (error, stackTrace) => Center(
        child: ErrorHandleWidget(error: error, stackTrace: stackTrace),
      ),
      loading: () => Center(child: CircularProgressIndicator()),
    );
  }
}

class _MemberCountWidget extends StatelessWidget {
  final EnumPosition position;
  final MemberCount memberCount;

  const _MemberCountWidget({required this.position, required this.memberCount});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Theme.of(context).colorScheme.secondaryContainer,
        boxShadow: [
          BoxShadow(color: Colors.black, offset: Offset(2, 2), blurRadius: 2),
        ],
      ),
      padding: .all(8),
      child: Column(
        mainAxisSize: .min,
        spacing: 8,
        children: [
          Text(
            position.displayName,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSecondaryContainer,
            ),
          ),
          Row(
            mainAxisSize: .min,
            spacing: 8,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Theme.of(context).colorScheme.primaryContainer,
                  border: Border.all(
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                padding: .symmetric(vertical: 4, horizontal: 8),
                child: Text(
                  memberCount.normalCount.toString(),
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Theme.of(context).colorScheme.tertiaryContainer,
                  border: Border.all(
                    color: Theme.of(context).colorScheme.onTertiaryContainer,
                  ),
                ),
                padding: .symmetric(vertical: 4, horizontal: 8),
                child: Text(
                  memberCount.npcCount.toString(),
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onTertiaryContainer,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DrawResultWidget extends ConsumerWidget {
  const _DrawResultWidget();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SectionWidget(
      title: "抽選結果",
      child: const _DrawResultContainWidget(),
    );
  }
}

class _DrawResultContainWidget extends ConsumerWidget {
  const _DrawResultContainWidget();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(drawResultStateProvider);
    return result.when(
      data: (data) {
        if (data == null) {
          return Text("尚無抽選資料");
        }
        return Row(
          crossAxisAlignment: .start,
          spacing: 16,
          children: [
            Expanded(
              child: _TeamWidget(team: data.home, crossAxisAlignment: .start),
            ),
            Expanded(
              child: _TeamWidget(team: data.away, crossAxisAlignment: .end),
            ),
          ],
        );
      },
      error: (error, stackTrace) => Center(
        child: ErrorHandleWidget(error: error, stackTrace: stackTrace),
      ),
      loading: () => Center(child: CircularProgressIndicator()),
    );
  }
}

class _TeamWidget extends StatelessWidget {
  final Team team;

  final CrossAxisAlignment crossAxisAlignment;

  const _TeamWidget({required this.team, required this.crossAxisAlignment});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: crossAxisAlignment,
      spacing: 8,
      children: [
        Text(
          "隊長：${team.leaderName}",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        Divider(color: Theme.of(context).colorScheme.onSecondaryContainer),
        Text("先發", style: TextStyle(color: Theme.of(context).colorScheme.onSecondaryContainer)),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Wrap(
            alignment: crossAxisAlignment == CrossAxisAlignment.start ? .start : .end,
            spacing: 8,
            runSpacing: 8,
            children: [
              ...team.pitcher.map((element) => MemberCard(member: element)),
              _MemberCardWrapper(member: team.catcher),
              _MemberCardWrapper(member: team.firstBase),
              _MemberCardWrapper(member: team.secondBase),
              _MemberCardWrapper(member: team.thirdBase),
              _MemberCardWrapper(member: team.shortStop),
              _MemberCardWrapper(member: team.leftFielder),
              _MemberCardWrapper(member: team.centerFielder),
              _MemberCardWrapper(member: team.rightFielder),
            ],
          ),
        ),
        Text("替補", style: TextStyle(color: Theme.of(context).colorScheme.onSecondaryContainer)),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Wrap(
            alignment: crossAxisAlignment == CrossAxisAlignment.start ? .start : .end,
            spacing: 8,
            runSpacing: 8,
            children: [
              ...team.benchMembers.map(
                (element) => MemberCard(member: element),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MemberCardWrapper extends StatelessWidget {
  final TeamMember? member;

  const _MemberCardWrapper({required this.member});

  @override
  Widget build(BuildContext context) {
    if (member == null) {
      return MemberCard(
        member: TeamMember(
          name: "從缺",
          position: EnumPosition.unknown,
          isNPC: false,
        ),
      );
    }
    return MemberCard(member: member!);
  }
}
