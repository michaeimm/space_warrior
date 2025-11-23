import 'package:flutter/material.dart';
import 'package:space_warrior/model/team_member.dart';

class MemberCard extends StatelessWidget {
  final TeamMember member;
  final VoidCallback? onTap;

  const MemberCard({super.key, required this.member, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: member.position.color.withAlpha(50),
      borderRadius: BorderRadius.circular(10),
      shadowColor: Colors.black,
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 40, 40, 40),
              child: Row(
                mainAxisSize: .min,
                spacing: 16,
                children: [
                  Icon(Icons.person, size: 30),
                  Column(
                    mainAxisSize: .min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: .min,
                        children: [
                          Text("選手名稱： "),
                          Text(member.name.isEmpty ? "從缺" : member.name),
                        ],
                      ),
                      Row(
                        mainAxisSize: .min,
                        children: [
                          Text("守備位置： "),
                          Text(member.position.displayName),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (member.isNPC)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.tertiary,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(10),
                      bottomLeft: Radius.circular(10),
                    ),
                  ),
                  padding: EdgeInsets.all(5),
                  child: Text(
                    "NPC",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onTertiary,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
