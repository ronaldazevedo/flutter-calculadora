import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/calculadora_viewmodel.dart';
import '../modelos/pessoa_model.dart';
import 'tela_resultado.dart';

class TelaInicial extends StatelessWidget {
  const TelaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CalculadoraViewModel>();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de IMC'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildGenderCard(context, viewModel, Genero.masculino, Icons.male, 'Masculino'),
                const SizedBox(width: 16),
                _buildGenderCard(context, viewModel, Genero.feminino, Icons.female, 'Feminino'),
              ],
            ),
            const SizedBox(height: 24),
            _buildSliderCard('Altura (m)', viewModel.pessoa.altura, 1.0, 2.5, (val) => viewModel.atualizarAltura(val)),
            const SizedBox(height: 16),
            _buildSliderCard('Peso (kg)', viewModel.pessoa.peso, 30.0, 200.0, (val) => viewModel.atualizarPeso(val)),
            const SizedBox(height: 16),
            _buildSliderCard('Idade', viewModel.pessoa.idade.toDouble(), 1.0, 120.0, (val) => viewModel.atualizarIdade(val.toInt())),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                viewModel.calcularImc();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TelaResultado()),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
              ),
              child: const Text('CALCULAR', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGenderCard(BuildContext context, CalculadoraViewModel viewModel, Genero genero, IconData icon, String label) {
    bool isSelected = viewModel.pessoa.genero == genero;
    return GestureDetector(
      onTap: () => viewModel.atualizarGenero(genero),
      child: Container(
        width: 130,
        height: 130,
        decoration: BoxDecoration(
          color: isSelected ? Theme.of(context).colorScheme.primaryContainer : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey.shade300, width: 2),
          boxShadow: [
            if (!isSelected) BoxShadow(color: Colors.grey.shade200, blurRadius: 5, spreadRadius: 1)
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey),
            const SizedBox(height: 8),
            Text(label, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildSliderCard(String title, double value, double min, double max, Function(double) onChanged) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 18, color: Colors.grey)),
            Text(title == 'Idade' ? value.toInt().toString() : value.toStringAsFixed(2), style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
            Slider(
              value: value,
              min: min,
              max: max,
              onChanged: onChanged,
            )
          ],
        ),
      ),
    );
  }
}
