import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../mvi/dice_cubit.dart';
import '../mvi/dice_state.dart';

class DiceScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // El Scaffold establece el contenedor principal de la pantalla
    return Scaffold(
      appBar: AppBar(
        title: const Text('RPG Dice Roller (MVI)', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black, // Fondo oscuro para el AppBar
        elevation: 0, // Eliminar sombra
      ),
      backgroundColor: Colors.grey[900], // Fondo casi negro para el ambiente RPG
      body: BlocBuilder<DiceCubit, DiceState>(
        builder: (context, state) {
          return Column(
            children: [
              // 1. Selector de Dados (donde se despacha el Intent de Tirar)
              _buildDiceSelector(context, state.isRolling),

              // 2. Resultado Grande y Animación
              _buildCurrentRoll(state),

              const Divider(color: Colors.white54, thickness: 1.5, indent: 20, endIndent: 20),

              // 3. Historial (basado en state.history)
              Expanded(child: _buildHistory(context, state)),
            ],
          );
        },
      ),
    );
  }

  // --- Widgets de la Vista que Despachan Intents (Botones) ---

  Widget _buildDiceSelector(BuildContext context, bool isRolling) {
    final List<int> diceTypes = [4, 6, 8, 10, 12, 20];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: diceTypes.map((sides) {
          // Determinamos el color temático (Rojo para d20, Índigo para el resto)
          final isD20 = sides == 20;

          return SizedBox( // Usamos SizedBox para forzar un tamaño uniforme y cuadrado
            width: 60,
            height: 60,
            child: OutlinedButton(
              // INTENT: Despachar el Intent de Tirar Dados
              onPressed: isRolling
                  ? null // Deshabilitar si está rodando
                  : () => context.read<DiceCubit>().rollDice(count: 1, sides: sides),
              style: OutlinedButton.styleFrom(
                // Colores temáticos
                backgroundColor: (isD20 ? Colors.redAccent : Colors.indigo).withOpacity(0.3),
                side: BorderSide(
                  color: isD20 ? Colors.redAccent : Colors.indigo,
                  width: 2.0, // Borde más grueso
                ),
                // PROPIEDAD CLAVE: Borde rectangular con radio mínimo
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0)),
                padding: EdgeInsets.zero, // Eliminamos el padding interno
              ),
              child: Text(
                'd$sides', // Solo mostramos 'd4', 'd6', etc.
                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // --- Widgets de la Vista que Muestran el Estado (Resultado) ---

  Widget _buildCurrentRoll(DiceState state) {
    // Color especial para el 20 (Crítico)
    final displayColor = state.lastTotal == 20 ? Colors.greenAccent : Colors.white;

    return Container(
      width: double.infinity, // Asegura que ocupe todo el ancho para centrar
      padding: const EdgeInsets.symmetric(vertical: 40.0),
      child: state.isRolling
          ? const Center(child: CircularProgressIndicator(color: Colors.redAccent))
          : Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            state.lastTotal == null ? '¡A rodar!' : '${state.lastTotal}',
            textAlign: TextAlign.center, // Asegura que el texto esté centrado
            style: TextStyle(
              fontSize: 100, // Número grande e impactante
              fontWeight: FontWeight.bold,
              color: displayColor,
              fontFamily: 'monospace', // Estilo de fuente más RPG/digital
              shadows: [
                Shadow(color: displayColor.withOpacity(0.5), blurRadius: 10),
              ],
            ),
          ),
          if (state.lastTotal != null)
            Text(
              'Resultado de la tirada',
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
        ],
      ),
    );
  }

  // --- Widgets de la Vista que Muestran el Estado (Historial) ---

  Widget _buildHistory(BuildContext context, DiceState state) {
    if (state.history.isEmpty) {
      return const Center(
          child: Text(
            'No hay tiradas en el historial.',
            style: TextStyle(color: Colors.white70, fontStyle: FontStyle.italic),
          ));
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8.0, bottom: 4.0),
          child: Text('Últimas Tiradas:', style: TextStyle(color: Colors.white, fontSize: 16)),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: state.history.length,
            itemBuilder: (context, index) {
              final result = state.history[index];
              return ListTile(
                leading: Text(
                  '#${state.history.length - index}',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                title: Text(
                  '${result.formula} = ${result.totalResult}',
                  style: const TextStyle(color: Colors.yellow, fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  'Dados: ${result.displayRolls}',
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
                trailing: Text(
                  'TOTAL: ${result.totalResult}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.cyanAccent),
                ),
              );
            },
          ),
        ),
        // Botón de limpiar historial (Intent)
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: ElevatedButton(
            onPressed: () => context.read<DiceCubit>().clearHistory(), // Despacha el Intent
            style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[700]),
            child: const Text('Limpiar Historial', style: TextStyle(color: Colors.white)),
          ),
        ),
      ],
    );
  }
}