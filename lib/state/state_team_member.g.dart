// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state_team_member.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(IsTeamMemberChanged)
const isTeamMemberChangedProvider = IsTeamMemberChangedProvider._();

final class IsTeamMemberChangedProvider
    extends $NotifierProvider<IsTeamMemberChanged, bool> {
  const IsTeamMemberChangedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isTeamMemberChangedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isTeamMemberChangedHash();

  @$internal
  @override
  IsTeamMemberChanged create() => IsTeamMemberChanged();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isTeamMemberChangedHash() =>
    r'6df3b11afd7ba68015af3a61a38c132e46d72699';

abstract class _$IsTeamMemberChanged extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(TeamMemberState)
const teamMemberStateProvider = TeamMemberStateProvider._();

final class TeamMemberStateProvider
    extends $AsyncNotifierProvider<TeamMemberState, List<TeamMember>> {
  const TeamMemberStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'teamMemberStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$teamMemberStateHash();

  @$internal
  @override
  TeamMemberState create() => TeamMemberState();
}

String _$teamMemberStateHash() => r'fc0e3cbc1f211874594decb834890ca47eea7157';

abstract class _$TeamMemberState extends $AsyncNotifier<List<TeamMember>> {
  FutureOr<List<TeamMember>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<List<TeamMember>>, List<TeamMember>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<TeamMember>>, List<TeamMember>>,
              AsyncValue<List<TeamMember>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
