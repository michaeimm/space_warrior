import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:space_warrior/enum/enum_file_targets.dart';
import 'package:space_warrior/model/team_member.dart';
import 'package:space_warrior/page/page_add_member.dart';
import 'package:space_warrior/page/page_delete_member.dart';
import 'package:space_warrior/state/state_file_path.dart';
import 'package:space_warrior/state/state_team_member.dart';
import 'package:space_warrior/widget/base_page.dart';
import 'package:space_warrior/widget/error_handle_widget.dart';
import 'package:space_warrior/widget/member_card.dart';

class PageTeamMember extends StatelessWidget {
  const PageTeamMember({super.key});

  static String get title => "隊員設定";

  @override
  Widget build(BuildContext context) {
    return _PopScopeWrapper(
      child: BasePage(
        title: title,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // 這會觸發 PopScope 的檢查機制
            Navigator.maybePop(context);
          },
        ),
        actions: const [_RefreshButton(), _SaveButton()],
        child: _ContentWidget(),
      ),
    );
  }
}

class _PopScopeWrapper extends ConsumerWidget {
  final Widget child;

  const _PopScopeWrapper({required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isChanged = ref.watch(isTeamMemberChangedProvider);
    return PopScope(
      canPop: !isChanged,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          return;
        }
        showDialog(
          context: context,
          barrierLabel: "leave check",
          builder: (context) => AlertDialog(
            content: const Text("尚未存檔，確定要離開嗎？"),
            actions: [
              TextButton(
                onPressed: () {
                  ref.read(isTeamMemberChangedProvider.notifier).update(false);
                  context.go("/");
                },
                child: const Text("確定"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("取消"),
              ),
            ],
          ),
        );
      },
      child: child,
    );
  }
}

class _ContentWidget extends HookConsumerWidget {
  const _ContentWidget();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teamMembers = ref.watch(teamMemberStateProvider);
    return teamMembers.when(
      skipLoadingOnReload: true,
      data: (data) {
        if (data.isEmpty) {
          return _FloatingActionButtonWrapper(
            child: const Center(child: Text("沒有隊員")),
          );
        }
        return _FloatingActionButtonWrapper(
          child: SizedBox(
            width: .infinity,
            child: Wrap(
              alignment: .center,
              spacing: 16,
              runSpacing: 16,
              children: data.map((e) => _MemberCardWrapper(e)).toList(),
            ),
          ),
        );
      },
      error: (error, stackTrace) => Center(
        child: ErrorHandleWidget(error: error, stackTrace: stackTrace),
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
    );
  }
}

class _MemberCardWrapper extends ConsumerWidget {
  final TeamMember member;

  const _MemberCardWrapper(this.member);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MemberCard(
      member: member,
      onTap: () {
        showDialog(
          context: context,
          barrierLabel: "delete member",
          builder: (context) => Dialog(child: PageDeleteMember(member: member)),
        );
      },
    );
  }
}

class _FloatingActionButtonWrapper extends StatelessWidget {
  final Widget child;

  const _FloatingActionButtonWrapper({required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.passthrough,
      children: [
        child,
        Positioned(
          bottom: 16,
          right: 16,
          child: Ink(
            decoration: ShapeDecoration(
              color: Theme.of(
                context,
              ).colorScheme.primary, // Set your desired background color here
              shape: CircleBorder(), // Define the shape of the background
            ),
            child: IconButton(
              iconSize: 40,
              color: Theme.of(context).colorScheme.onPrimary,
              onPressed: () {
                showDialog(
                  context: context,
                  barrierLabel: "page add member",
                  builder: (context) => Dialog(child: PageAddMember()),
                );
              },
              icon: Icon(Icons.add),
            ),
          ),
        ),
      ],
    );
  }
}

class _SaveButton extends ConsumerWidget {
  const _SaveButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      onPressed: () {
        try {
          ref.read(teamMemberStateProvider.notifier).save();
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('已存檔')));
        } catch (e, s) {
          debugPrintStack(label: e.toString(), stackTrace: s);
        }
      },
      icon: const Icon(Icons.save),
    );
  }
}

class _RefreshButton extends ConsumerWidget {
  const _RefreshButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      onPressed: () {
        ref.invalidate(jsonFileToStringProvider(EnumFileTargets.members));
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('已重新載入')));
      },
      icon: const Icon(Icons.refresh),
    );
  }
}
