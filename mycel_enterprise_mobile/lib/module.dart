import 'package:flutter/material.dart';
import 'package:mycel_core_mobile/mycel_core_mobile.dart';
import 'package:provider/single_child_widget.dart';

import 'screens/home_screen.dart';

class MycelEnterpriseModule implements MycelModule {
  @override
  String get moduleId => 'enterprise';

  @override
  List<ModuleNavEntry> get navEntries => [
        ModuleNavEntry(
          id: 'enterprise_home',
          label: 'Mycel Enterprise',
          icon: Icons.dashboard,
          sortOrder: 100,
          rootBuilder: () => const MycelEnterpriseHomeNavigator(),
        ),
      ];

  @override
  List<SingleChildWidget> get providers => [];

  @override
  Future<void> initialize(ModuleContext context) async {
    // Module-specific imperative setup (warm caches, etc.)
  }

  @override
  void onForeground() {}

  @override
  void onBackground() {}

  @override
  void onLowMemory() {}
}
