import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:space_warrior/state/state_draw_member.dart';

class PageDrawStart extends StatelessWidget {
  const PageDrawStart({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 500,
      child: Padding(
        padding: const .all(32),
        child: Column(
          mainAxisSize: .min,
          children: [Text("是否開始抽選？"), _DialogActions()],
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
            ref.read(drawResultStateProvider.notifier).draw();
          },
          child: Text("確定"),
        ),
      ],
    );
  }
}
