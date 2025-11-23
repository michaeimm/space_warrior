import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:space_warrior/page/page_draw.dart';
import 'package:space_warrior/page/page_team_member.dart';
import 'package:space_warrior/widget/base_page.dart';
import 'package:space_warrior/widget/menu_card.dart';

class PageMenu extends StatelessWidget {
  const PageMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return BasePage(
      title: "棒球抽選",
      child: Center(
        child: Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: [
            MenuCard(
              title: PageTeamMember.title,
              onTap: () {
                context.go("/team_member");
              },
            ),
            MenuCard(
              title: PageDraw.title,
              onTap: () {
                context.go("/draw");
              },
            ),
          ],
        ),
      ),
    );
  }
}
