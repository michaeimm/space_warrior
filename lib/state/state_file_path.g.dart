// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state_file_path.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(applicationDocumentsPath)
const applicationDocumentsPathProvider = ApplicationDocumentsPathProvider._();

final class ApplicationDocumentsPathProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  const ApplicationDocumentsPathProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'applicationDocumentsPathProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$applicationDocumentsPathHash();

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    return applicationDocumentsPath(ref);
  }
}

String _$applicationDocumentsPathHash() =>
    r'dda6faab6e079e6e67ad4e3664f14b83b33fb645';

@ProviderFor(jsonFile)
const jsonFileProvider = JsonFileFamily._();

final class JsonFileProvider
    extends $FunctionalProvider<AsyncValue<File>, File, FutureOr<File>>
    with $FutureModifier<File>, $FutureProvider<File> {
  const JsonFileProvider._({
    required JsonFileFamily super.from,
    required EnumFileTargets super.argument,
  }) : super(
         retry: null,
         name: r'jsonFileProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$jsonFileHash();

  @override
  String toString() {
    return r'jsonFileProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<File> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<File> create(Ref ref) {
    final argument = this.argument as EnumFileTargets;
    return jsonFile(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is JsonFileProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$jsonFileHash() => r'8c502a804761ec9447491f779d75118bd8f450df';

final class JsonFileFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<File>, EnumFileTargets> {
  const JsonFileFamily._()
    : super(
        retry: null,
        name: r'jsonFileProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  JsonFileProvider call(EnumFileTargets target) =>
      JsonFileProvider._(argument: target, from: this);

  @override
  String toString() => r'jsonFileProvider';
}

@ProviderFor(jsonFileToString)
const jsonFileToStringProvider = JsonFileToStringFamily._();

final class JsonFileToStringProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  const JsonFileToStringProvider._({
    required JsonFileToStringFamily super.from,
    required EnumFileTargets super.argument,
  }) : super(
         retry: null,
         name: r'jsonFileToStringProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$jsonFileToStringHash();

  @override
  String toString() {
    return r'jsonFileToStringProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    final argument = this.argument as EnumFileTargets;
    return jsonFileToString(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is JsonFileToStringProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$jsonFileToStringHash() => r'e3fa65227ad03a5d29a7388dc896d128b8c3601b';

final class JsonFileToStringFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<String>, EnumFileTargets> {
  const JsonFileToStringFamily._()
    : super(
        retry: null,
        name: r'jsonFileToStringProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  JsonFileToStringProvider call(EnumFileTargets target) =>
      JsonFileToStringProvider._(argument: target, from: this);

  @override
  String toString() => r'jsonFileToStringProvider';
}
