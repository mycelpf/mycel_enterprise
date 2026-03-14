import 'package:flutter/material.dart';

class MycelEnterpriseHomeNavigator extends StatelessWidget {
  const MycelEnterpriseHomeNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return Navigator(
      onGenerateRoute: (_) => MaterialPageRoute(
        builder: (_) => const MycelEnterpriseHomeScreen(),
      ),
    );
  }
}

class MycelEnterpriseHomeScreen extends StatelessWidget {
  const MycelEnterpriseHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mycel Enterprise')),
      body: const Center(
        child: Text('Mycel Enterprise module home'),
      ),
    );
  }
}
