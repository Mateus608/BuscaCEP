import 'package:app_buscacep/src/pages/home_page.dart';
import 'package:flutter/material.dart';

class AppBuscacep extends StatelessWidget {
  const AppBuscacep({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Busca Cep",
      routes: {
        "/" : (_) => HomePage(),
      },
    );
  }
}