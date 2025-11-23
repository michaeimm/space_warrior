import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:space_warrior/enum/enum_position.dart';

part 'state_add_member.g.dart';

@riverpod
class MemberName extends _$MemberName {
  @override
  String build() {
    return "";
  }

  void update(String value) {
    state = value;
  }
}

@riverpod
class MemberPosition extends _$MemberPosition {
  @override
  EnumPosition build() {
    return EnumPosition.pitcher;
  }

  void update(EnumPosition value) {
    state = value;
  }
}

@riverpod
class IsNPC extends _$IsNPC {
  @override
  bool build() {
    return false;
  }

  void update(bool value) {
    state = value;
  }
}
