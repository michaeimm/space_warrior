enum EnumFileTargets {
  members("members.json"),
  result("team_result.json");

  final String fileName;

  const EnumFileTargets(this.fileName);
}