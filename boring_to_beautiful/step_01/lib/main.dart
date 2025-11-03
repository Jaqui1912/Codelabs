// Copyright 2022 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:desktop_window/desktop_window.dart';
import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/material.dart';
import 'package:universal_platform/universal_platform.dart';

import 'src/shared/app.dart';
import 'src/shared/providers/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (UniversalPlatform.isDesktop) {
    await DesktopWindow.setMinWindowSize(const Size(400, 400));
    await DesktopWindow.setWindowSize(const Size(1300, 900));
  }

  final lightDynamic = await DynamicColorPlugin.getCorePalette()
      .then((core) => core?.toColorScheme());
  final darkDynamic = await DynamicColorPlugin.getCorePalette()
      .then((core) => core?.toColorScheme(brightness: Brightness.dark));

  final settings = ValueNotifier(ThemeSettings(
    sourceColor: const Color.fromARGB(255, 0, 0, 0), // <-- ÚNICO CAMBIO
    themeMode: ThemeMode.system,
  ));

  runApp(
    ThemeProvider(
      settings: settings,
      lightDynamic: lightDynamic,
      darkDynamic: darkDynamic,
      child: const MyApp(),
    ),
  );
}