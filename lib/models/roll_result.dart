// lib/models/roll_result.dart

import 'package:equatable/equatable.dart';

class RollResult extends Equatable {
  final DateTime timestamp;
  final String formula; // Ej: "2d6 + 5"
  final int totalResult;
  final List<int> individualRolls; // Ej: [4, 6]

  const RollResult({
    required this.timestamp,
    required this.formula,
    required this.totalResult,
    required this.individualRolls,
  });

  @override
  List<Object?> get props => [timestamp, formula, totalResult, individualRolls];

  String get displayRolls => '(${individualRolls.join(' + ')})';
}