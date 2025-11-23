import 'dart:io';
import 'dart:isolate';

import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:space_warrior/enum/enum_file_targets.dart';

part 'state_file_path.g.dart';

const String applicationSubDirectory = "space warrior";

@riverpod
Future<String> applicationDocumentsPath(Ref ref) async {
  final directory = await getApplicationDocumentsDirectory();
  return directory.path;
}

@riverpod
Future<File> jsonFile(Ref ref, EnumFileTargets target) async {
  final documentsPath = await ref.watch(applicationDocumentsPathProvider.future);
  return File('$documentsPath/$applicationSubDirectory/${target.fileName}');
}

@riverpod
Future<String> jsonFileToString(Ref ref, EnumFileTargets target) async {
  final file = await ref.watch(
    jsonFileProvider(target).future,
  );
  return Isolate.run(() async{

    if (await file.exists()) {
    return file.readAsString();
    }
    await file.create(recursive: true);
    return file.readAsString();
  });
}