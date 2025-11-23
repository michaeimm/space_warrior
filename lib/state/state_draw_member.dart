import 'dart:convert';
import 'dart:isolate';
import 'dart:math';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:space_warrior/enum/enum_file_targets.dart';
import 'package:space_warrior/enum/enum_position.dart';
import 'package:space_warrior/model/team_dashboard.dart';
import 'package:space_warrior/model/team_member.dart';
import 'package:space_warrior/model/team_result.dart';
import 'package:space_warrior/state/state_file_path.dart';
import 'package:space_warrior/state/state_team_member.dart';

part 'state_draw_member.g.dart';

@riverpod
class TeamDashboardState extends _$TeamDashboardState {
  @override
  FutureOr<TeamDashboard> build() async {
    final teamMembers = await ref.watch(teamMemberStateProvider.future);
    var result = TeamDashboard(
      pitcher: _getMemberCount(teamMembers, EnumPosition.pitcher),
      catcher: _getMemberCount(teamMembers, EnumPosition.catcher),
      firstBase: _getMemberCount(teamMembers, EnumPosition.firstBaseMan),
      secondBase: _getMemberCount(teamMembers, EnumPosition.secondBaseMan),
      thirdBase: _getMemberCount(teamMembers, EnumPosition.thirdBaseMan),
      shortStop: _getMemberCount(teamMembers, EnumPosition.shortStop),
      fielder: _getMemberCount(teamMembers, EnumPosition.fielder),
    );
    return result;
  }

  MemberCount _getMemberCount(List<TeamMember> members, EnumPosition position) {
    return MemberCount(
      normalCount: members.where((element) {
        return element.position == position && !element.isNPC;
      }).length,
      npcCount: members.where((element) {
        return element.position == position && element.isNPC;
      }).length,
    );
  }
}

@riverpod
class DrawResultState extends _$DrawResultState {
  @override
  FutureOr<TeamResult?> build() async {
    final savedResult = await ref.watch(
      jsonFileToStringProvider(EnumFileTargets.result).future,
    );
    if (savedResult.isEmpty) {
      return null;
    }
    return TeamResult.fromJson(jsonDecode(savedResult));
  }

  void draw() async {
    state = AsyncLoading();
    final file = await ref.watch(
      jsonFileProvider(EnumFileTargets.result).future,
    );
    _progressDrawing()
        .onError((error, stackTrace) {
          state = AsyncError(error ?? Exception("Unknown error"), stackTrace);
          return null;
        })
        .then((data) async {
          if (data != null) {
            await file.writeAsString(jsonEncode(data.toJson()));
            state = AsyncData(data);
          }
        });
  }

  Future<TeamResult?> _progressDrawing() async {
    final members = [...await ref.watch(teamMemberStateProvider.future)];
    if (members.isEmpty) {
      throw Exception("members is empty");
    }
    Object? resultError;
    StackTrace? resultStackTrace;
    var progress =
        Isolate.run<TeamResult?>(() {
          TeamMember? drawSingleMember(
            Random random,
            List<TeamMember> members,
          ) {
            if (members.isEmpty) {
              return null;
            }
            if (members.length == 1) {
              return members[0];
            }
            return members[random.nextInt(members.length)];
          }

          var random = Random.secure();
          var homeMembers = <TeamMember>[];
          var awayMembers = <TeamMember>[];
          // 投手
          var pitchers = [
            ...members.where((element) {
              return element.position == EnumPosition.pitcher;
            }),
          ];
          var homePitchers = <TeamMember>[];
          var awayPitchers = <TeamMember>[];
          while (pitchers.isNotEmpty) {
            TeamMember randomPitcher;
            if (pitchers.length == 1 && awayPitchers.length < 5) {
              randomPitcher = pitchers.removeAt(0);
            } else {
              randomPitcher = pitchers.removeAt(
                random.nextInt(pitchers.length),
              );
            }
            if (homePitchers.length > awayPitchers.length) {
              awayPitchers.add(randomPitcher);
            } else {
              homePitchers.add(randomPitcher);
            }
          }
          members.removeWhere((element) {
            return homePitchers.contains(element) ||
                awayPitchers.contains(element);
          });
          homeMembers.addAll(homePitchers);
          awayMembers.addAll(awayPitchers);
          // 補手
          var homeCatcher = drawSingleMember(
            random,
            members.where((element) {
              return element.position == EnumPosition.catcher && !element.isNPC;
            }).toList(),
          );
          members.removeWhere((element) {
            return element == homeCatcher;
          });
          var awayCatcher = drawSingleMember(
            random,
            members.where((element) {
              return element.position == EnumPosition.catcher && !element.isNPC;
            }).toList(),
          );
          members.removeWhere((element) {
            return element == awayCatcher;
          });
          if (homeCatcher != null) {
            homeMembers.add(homeCatcher);
          }
          if (awayCatcher != null) {
            awayMembers.add(awayCatcher);
          }
          // 一壘手
          var homeFirstBaseMan = drawSingleMember(
            random,
            members.where((element) {
              return element.position == EnumPosition.firstBaseMan &&
                  !element.isNPC;
            }).toList(),
          );
          members.removeWhere((element) {
            return element == homeFirstBaseMan;
          });
          var awayFirstBaseMan = drawSingleMember(
            random,
            members.where((element) {
              return element.position == EnumPosition.firstBaseMan &&
                  !element.isNPC;
            }).toList(),
          );
          members.removeWhere((element) {
            return element == awayFirstBaseMan;
          });
          if (homeFirstBaseMan != null) {
            homeMembers.add(homeFirstBaseMan);
          }
          if (awayFirstBaseMan != null) {
            awayMembers.add(awayFirstBaseMan);
          }
          // 二壘手
          var homeSecondBaseMan = drawSingleMember(
            random,
            members.where((element) {
              return element.position == EnumPosition.secondBaseMan &&
                  !element.isNPC;
            }).toList(),
          );
          members.removeWhere((element) {
            return element == homeSecondBaseMan;
          });
          var awaySecondBaseMan = drawSingleMember(
            random,
            members.where((element) {
              return element.position == EnumPosition.secondBaseMan &&
                  !element.isNPC;
            }).toList(),
          );
          members.removeWhere((element) {
            return element == awaySecondBaseMan;
          });
          if (homeSecondBaseMan != null) {
            homeMembers.add(homeSecondBaseMan);
          }
          if (awaySecondBaseMan != null) {
            awayMembers.add(awaySecondBaseMan);
          }
          // 三壘手
          var homeThirdBaseMan = drawSingleMember(
            random,
            members.where((element) {
              return element.position == EnumPosition.thirdBaseMan &&
                  !element.isNPC;
            }).toList(),
          );
          members.removeWhere((element) {
            return element == homeThirdBaseMan;
          });
          var awayThirdBaseMan = drawSingleMember(
            random,
            members.where((element) {
              return element.position == EnumPosition.thirdBaseMan &&
                  !element.isNPC;
            }).toList(),
          );
          members.removeWhere((element) {
            return element == awayThirdBaseMan;
          });
          if (homeThirdBaseMan != null) {
            homeMembers.add(homeThirdBaseMan);
          }
          if (awayThirdBaseMan != null) {
            awayMembers.add(awayThirdBaseMan);
          }
          // 遊撃手
          var homeShortStop = drawSingleMember(
            random,
            members.where((element) {
              return element.position == EnumPosition.shortStop &&
                  !element.isNPC;
            }).toList(),
          );
          members.removeWhere((element) {
            return element == homeShortStop;
          });
          var awayShortStop = drawSingleMember(
            random,
            members.where((element) {
              return element.position == EnumPosition.shortStop &&
                  !element.isNPC;
            }).toList(),
          );
          members.removeWhere((element) {
            return element == awayShortStop;
          });
          if (homeShortStop != null) {
            homeMembers.add(homeShortStop);
          }
          if (awayShortStop != null) {
            awayMembers.add(awayShortStop);
          }
          // 左外野手
          var homeLeftFielder = drawSingleMember(
            random,
            members.where((element) {
              return element.position == EnumPosition.fielder;
            }).toList(),
          );
          members.removeWhere((element) {
            return element == homeLeftFielder;
          });
          var awayLeftFielder = drawSingleMember(
            random,
            members.where((element) {
              return element.position == EnumPosition.fielder;
            }).toList(),
          );
          members.removeWhere((element) {
            return element == awayLeftFielder;
          });
          if (homeLeftFielder != null) {
            homeMembers.add(homeLeftFielder);
          }
          if (awayLeftFielder != null) {
            awayMembers.add(awayLeftFielder);
          }
          // 中外野手
          var homeCenterFielder = drawSingleMember(
            random,
            members.where((element) {
              return element.position == EnumPosition.fielder;
            }).toList(),
          );
          members.removeWhere((element) {
            return element == homeCenterFielder;
          });
          var awayCenterFielder = drawSingleMember(
            random,
            members.where((element) {
              return element.position == EnumPosition.fielder;
            }).toList(),
          );
          members.removeWhere((element) {
            return element == awayCenterFielder;
          });
          if (homeCenterFielder != null) {
            homeMembers.add(homeCenterFielder);
          }
          if (awayCenterFielder != null) {
            awayMembers.add(awayCenterFielder);
          }
          // 右外野手
          var homeRightFielder = drawSingleMember(
            random,
            members.where((element) {
              return element.position == EnumPosition.fielder;
            }).toList(),
          );
          members.removeWhere((element) {
            return element == homeRightFielder;
          });
          var awayRightFielder = drawSingleMember(
            random,
            members.where((element) {
              return element.position == EnumPosition.fielder;
            }).toList(),
          );
          members.removeWhere((element) {
            return element == awayRightFielder;
          });
          if (homeRightFielder != null) {
            homeMembers.add(homeRightFielder);
          }
          if (awayRightFielder != null) {
            awayMembers.add(awayRightFielder);
          }
          // 替補
          var homeBenchMembers = <TeamMember>[];
          var awayBenchMembers = <TeamMember>[];
          while (members.isNotEmpty && awayBenchMembers.length < 5) {
            TeamMember randomMember;
            if (members.length == 1) {
              randomMember = members.removeAt(0);
            } else {
              randomMember = members.removeAt(random.nextInt(members.length));
            }
            if (homeBenchMembers.length > awayBenchMembers.length) {
              awayBenchMembers.add(randomMember);
            } else {
              homeBenchMembers.add(randomMember);
            }
          }
          homeMembers = homeMembers.where((element) => !element.isNPC).toList();
          awayMembers = awayMembers.where((element) => !element.isNPC).toList();
          return TeamResult(
            home: Team(
              leaderName: homeMembers[random.nextInt(homeMembers.length)].name,
              pitcher: homePitchers,
              catcher: homeCatcher,
              firstBase: homeFirstBaseMan,
              secondBase: homeSecondBaseMan,
              thirdBase: homeThirdBaseMan,
              shortStop: homeShortStop,
              leftFielder: homeLeftFielder,
              centerFielder: homeCenterFielder,
              rightFielder: homeRightFielder,
              benchMembers: homeBenchMembers,
            ),
            away: Team(
              leaderName: awayMembers[random.nextInt(awayMembers.length)].name,
              pitcher: awayPitchers,
              catcher: awayCatcher,
              firstBase: awayFirstBaseMan,
              secondBase: awaySecondBaseMan,
              thirdBase: awayThirdBaseMan,
              shortStop: awayShortStop,
              leftFielder: awayLeftFielder,
              centerFielder: awayCenterFielder,
              rightFielder: awayRightFielder,
              benchMembers: awayBenchMembers,
            ),
          );
        }).onError((error, stackTrace) {
          resultError = error;
          resultStackTrace = stackTrace;
          return null;
        });
    var result = await progress;
    if (result == null) {
      Error.throwWithStackTrace(
        resultError ?? Exception("Unknown error"),
        resultStackTrace ?? StackTrace.current,
      );
    }
    return result;
  }
}
