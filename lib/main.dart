import 'package:flutter/material.dart';
import 'package:mundial_app/vistas/ventanaLogin.dart';
import 'package:mundial_app/vistas/ventanaPrincipal.dart';
import 'package:mundial_app/vistas/ventanaRegistro.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Mundial App",
      initialRoute: '/',
      routes: {
        '/': (context) => const MyHomePageVentanaLogin(),
        'principal': (context) => const MyHomePageVentanaPrincipal(),
        'registro': (context) => const MyHomePageVentanaRegistro(),
      },
    );
  }
}
