import 'package:flutter/material.dart';
import 'package:pendaftaran_app/widgets/app_footer.dart';

class AppMainLayout extends StatelessWidget {
  final Widget? body;
  final Widget? appBar;
  final Widget? floatingActionButton;

  const AppMainLayout({
    super.key,
    required this.body,
    this.appBar,
    this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(child: body!),
          Divider(),
          AppFooter(),
        ],
      ),
      floatingActionButton: floatingActionButton,
    );
  }
}