import 'package:flutter/material.dart';
import 'package:gnxtach/provider/api_service_provider.dart';
import 'package:gnxtach/provider/password_toggle_provider.dart';
import 'package:gnxtach/routing/routing_page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PasswordToggleProvider()),
        ChangeNotifierProvider(create: (_) => ApiServiceProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
