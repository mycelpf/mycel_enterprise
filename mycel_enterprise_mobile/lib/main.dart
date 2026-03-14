import 'package:flutter/material.dart';
import 'package:mycel_core_mobile/mycel_core_mobile.dart';

import 'module.dart';

void main() => runApp(const MycelEnterpriseApp());

class MycelEnterpriseApp extends StatelessWidget {
  const MycelEnterpriseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: MycelTheme.light(),
      darkTheme: MycelTheme.dark(),
      home: MycelShell(
        authToken: 'dev_token',
        modules: [MycelEnterpriseModule()],
      ),
    );
  }
}
