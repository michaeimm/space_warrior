// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state_add_member.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MemberName)
const memberNameProvider = MemberNameProvider._();

final class MemberNameProvider extends $NotifierProvider<MemberName, String> {
  const MemberNameProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'memberNameProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$memberNameHash();

  @$internal
  @override
  MemberName create() => MemberName();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$memberNameHash() => r'f5426c6c6594b07d202be5f128da10c0327c8103';

abstract class _$MemberName extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(MemberPosition)
const memberPositionProvider = MemberPositionProvider._();

final class MemberPositionProvider
    extends $NotifierProvider<MemberPosition, EnumPosition> {
  const MemberPositionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'memberPositionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$memberPositionHash();

  @$internal
  @override
  MemberPosition create() => MemberPosition();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EnumPosition value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EnumPosition>(value),
    );
  }
}

String _$memberPositionHash() => r'420bf5147f85bb3f7255917aa2f36b78980d4476';

abstract class _$MemberPosition extends $Notifier<EnumPosition> {
  EnumPosition build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<EnumPosition, EnumPosition>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<EnumPosition, EnumPosition>,
              EnumPosition,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(IsNPC)
const isNPCProvider = IsNPCProvider._();

final class IsNPCProvider extends $NotifierProvider<IsNPC, bool> {
  const IsNPCProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isNPCProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isNPCHash();

  @$internal
  @override
  IsNPC create() => IsNPC();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isNPCHash() => r'fd2e3a0ccc9984feb960ce9bea8f5a58fdeaca39';

abstract class _$IsNPC extends $Notifier<bool> {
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
