// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state_draw_member.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TeamDashboardState)
const teamDashboardStateProvider = TeamDashboardStateProvider._();

final class TeamDashboardStateProvider
    extends $AsyncNotifierProvider<TeamDashboardState, TeamDashboard> {
  const TeamDashboardStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'teamDashboardStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$teamDashboardStateHash();

  @$internal
  @override
  TeamDashboardState create() => TeamDashboardState();
}

String _$teamDashboardStateHash() =>
    r'2391b6a5acdf25880389c2f43d5e1ac9911a3ed5';

abstract class _$TeamDashboardState extends $AsyncNotifier<TeamDashboard> {
  FutureOr<TeamDashboard> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<TeamDashboard>, TeamDashboard>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<TeamDashboard>, TeamDashboard>,
              AsyncValue<TeamDashboard>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(DrawResultState)
const drawResultStateProvider = DrawResultStateProvider._();

final class DrawResultStateProvider
    extends $AsyncNotifierProvider<DrawResultState, TeamResult?> {
  const DrawResultStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'drawResultStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$drawResultStateHash();

  @$internal
  @override
  DrawResultState create() => DrawResultState();
}

String _$drawResultStateHash() => r'5954b602981ae7326a8f2c939f08420d7e43a22e';

abstract class _$DrawResultState extends $AsyncNotifier<TeamResult?> {
  FutureOr<TeamResult?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<TeamResult?>, TeamResult?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<TeamResult?>, TeamResult?>,
              AsyncValue<TeamResult?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
