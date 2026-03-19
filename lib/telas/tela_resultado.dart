import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/calculadora_viewmodel.dart';

class TelaResultado extends StatelessWidget {
  const TelaResultado({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CalculadoraViewModel>();
    final resultado = viewModel.resultado;

    if (resultado == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Resultado')),
        body: const Center(child: Text('Erro: Nenhum resultado calculado.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Seu Resultado'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Text(
              resultado.classificacao.toUpperCase(),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: _getCorPorClassificacao(resultado.classificacao),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              resultado.imc.toStringAsFixed(1),
              style: const TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Você está com ${resultado.percentualDiferenca.toStringAsFixed(1)}% de diferença em relação ao peso ${resultado.imc < 18.5 ? 'ideal mínimo' : 'ideal máximo'}.',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 32),
            Container(
              height: 350,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.grey.shade100,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  resultado.caminhoImagem,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image_not_supported, size: 100, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
              ),
              child: const Text('RECALCULAR', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Color _getCorPorClassificacao(String classificacao) {
    if (classificacao == 'Peso normal') return Colors.green;
    if (classificacao == 'Abaixo do peso') return Colors.blue;
    if (classificacao == 'Sobrepeso') return Colors.orange;
    return Colors.red;
  }
}
