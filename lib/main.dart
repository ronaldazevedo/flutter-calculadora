import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/calculadora_viewmodel.dart';
import 'telas/tela_inicial.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CalculadoraViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de IMC',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const TelaInicial(),
      debugShowCheckedModeBanner: false,
    );
  }
}
