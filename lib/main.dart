// lib/main.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'mvi/dice_cubit.dart';       // Importa el Procesador/Lógica MVI
import 'screens/dice_screen.dart';   // Importa la Vista MVI

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Envolvemos la aplicación con el BlocProvider 
    //    para que el DiceCubit esté disponible.
    return BlocProvider(
      create: (context) => DiceCubit(), // Aquí se inicializa el Cubit
      child: MaterialApp(
        title: 'MVI RPG Dice Roller',
        theme: ThemeData(
          // Cambiamos el tema para que coincida con el estilo RPG/Dados
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          useMaterial3: true,
        ),
        // 2. Establecemos la Vista MVI como la página de inicio
        home: DiceScreen(),
      ),
    );
  }
}
// Las clases MyHomePage y _MyHomePageState deben ser eliminadas.