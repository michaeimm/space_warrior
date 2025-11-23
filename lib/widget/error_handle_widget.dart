import 'package:flutter/material.dart';

class ErrorHandleWidget extends StatelessWidget {
  final Object error;
  final StackTrace stackTrace;

  const ErrorHandleWidget({
    super.key,
    required this.error,
    required this.stackTrace,
  });

  @override
  Widget build(BuildContext context) {
    debugPrintStack(label: error.toString(), stackTrace: stackTrace);
    return Text("發生錯誤");
  }
}
