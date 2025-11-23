// GoRouter configuration
import 'package:go_router/go_router.dart';
import 'package:space_warrior/page/page_draw.dart';
import 'package:space_warrior/page/page_menu.dart';
import 'package:space_warrior/page/page_team_member.dart';

final routerSettings = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => PageMenu(),
      routes: [
        GoRoute(
          path: 'team_member',
          builder: (context, state) => PageTeamMember(),
        ),
        GoRoute(path: 'draw', builder: (context, state) => PageDraw()),
      ],
    ),
  ],
);
