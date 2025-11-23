import 'package:flutter/material.dart';

class BasePage extends StatelessWidget {
  final String title;
  final EdgeInsetsGeometry padding;
  final List<Widget>? actions;
  final Widget? leading;
  final Widget child;

  const BasePage({
    super.key,
    required this.title,
    this.leading,
    this.padding = const EdgeInsets.all(10),
    this.actions,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: actions,
        actionsPadding: EdgeInsets.only(right: 16),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
        leading: leading,
        automaticallyImplyLeading: leading == null,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: padding,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - padding.vertical,
              ),
              child: child,
            ),
          );
        },
      ),
    );
  }
}
