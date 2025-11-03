// Copyright 2022 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

// IMPORTS NECESARIOS QUE FALTABAN ANTES
import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myartist/src/shared/playback/bloc/bloc.dart'; // Asegúrate que la ruta sea correcta
import 'package:myartist/src/shared/providers/theme.dart';  // Asegúrate que la ruta sea correcta
import 'package:myartist/src/shared/router.dart';          // Asegúrate que la ruta sea correcta

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final settings = ValueNotifier(ThemeSettings(
    sourceColor: Colors.pink,
    themeMode: ThemeMode.system,
  ));
  
  @override
  Widget build(BuildContext context) {
    return BlocProvider<PlaybackBloc>(
      create: (context) => PlaybackBloc(),
      child: DynamicColorBuilder(
        builder: (lightDynamic, darkDynamic) => ThemeProvider(
              lightDynamic: lightDynamic,
              darkDynamic: darkDynamic,
              settings: settings,
              child: NotificationListener<ThemeSettingChange>(
                onNotification: (notification) {
                  settings.value = notification.settings;
                  return true;
                },
                child: ValueListenableBuilder<ThemeSettings>(
                  valueListenable: settings,
                  builder: (context, value, _) {
                    final theme = ThemeProvider.of(context);
                    
                    // --- INICIO DE LAS 2 ÚNICAS MODIFICACIONES NECESARIAS ---

                    // 1. Se envuelve el MaterialApp.router en un RestorationScope
                    return RestorationScope(
                      restorationId: 'root',
                      child: MaterialApp.router(
                        debugShowCheckedModeBanner: false,
                        title: 'Flutter Demo',
                        theme: theme.light(settings.value.sourceColor),
                        darkTheme: theme.dark(settings.value.sourceColor), // Add this line
                        themeMode: theme.themeMode(),

                        // 2. Se reemplazan las 2 propiedades antiguas por la propiedad moderna 'routerConfig'
                        // routeInformationParser: appRouter.routeInformationParser, // Se va
                        // routerDelegate: appRouter.routerDelegate,             // Se va
                        routerConfig: appRouter, // Se queda
                      ),
                    );
                    // --- FIN DE LAS MODIFICACIONES ---
                  },
                ),
              ),
            ),
      ),
    );
  }
}