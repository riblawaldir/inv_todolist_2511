// lib/mvi/dice_cubit.dart

import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/roll_result.dart';
import 'dice_state.dart';

class DiceCubit extends Cubit<DiceState> {
  DiceCubit() : super(const DiceState());

  final _rng = Random();

  // INTENT: Tirar Dados
  void rollDice({required int count, required int sides, int modifier = 0}) async {
    // 1. Iniciar estado 'rolling'
    emit(state.copyWith(isRolling: true));

    // Simular retraso de tirada
    await Future.delayed(const Duration(milliseconds: 500));

    // 2. Calcular los resultados
    final individualRolls = List.generate(count, (_) => _rng.nextInt(sides) + 1);
    final baseTotal = individualRolls.fold(0, (sum, roll) => sum + roll);
    final totalResult = baseTotal + modifier;

    // 3. Crear nuevo resultado de historial
    final newRoll = RollResult(
      timestamp: DateTime.now(),
      formula: '${count}d$sides + $modifier',
      totalResult: totalResult,
      individualRolls: individualRolls,
    );

    // 4. Actualizar el historial (Mantener solo las últimas 10)
    final updatedHistory = [newRoll, ...state.history].take(10).toList();

    // 5. EMITIR un NUEVO ESTADO con los resultados
    emit(state.copyWith(
      isRolling: false,
      lastTotal: totalResult,
      history: updatedHistory,
    ));
  }

  // INTENT: Limpiar Historial
  void clearHistory() {
    emit(state.copyWith(history: const []));
  }
}