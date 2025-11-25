// lib/mvi/dice_state.dart

import 'package:equatable/equatable.dart';
import '../models/roll_result.dart';

class DiceState extends Equatable {
  final List<RollResult> history;
  final int? lastTotal;
  final bool isRolling;

  const DiceState({
    this.history = const [],
    this.lastTotal,
    this.isRolling = false,
  });

  // Método para crear una copia inmutable del estado con cambios
  DiceState copyWith({
    List<RollResult>? history,
    int? lastTotal,
    bool? isRolling,
  }) {
    return DiceState(
      history: history ?? this.history,
      lastTotal: lastTotal ?? this.lastTotal,
      isRolling: isRolling ?? this.isRolling,
    );
  }

  @override
  List<Object?> get props => [history, lastTotal, isRolling];
}