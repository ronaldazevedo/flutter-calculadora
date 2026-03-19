import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_calculadora/viewmodels/calculadora_viewmodel.dart';
import 'package:flutter_calculadora/modelos/pessoa_model.dart';

void main() {
  group('CalculadoraViewModel Tests', () {
    test('Calcula IMC Peso Normal Masculino', () {
      final viewModel = CalculadoraViewModel();
      viewModel.atualizarPeso(70);
      viewModel.atualizarAltura(1.70);
      viewModel.atualizarIdade(25);
      viewModel.atualizarGenero(Genero.masculino);

      viewModel.calcularImc();

      expect(viewModel.resultado?.classificacao, 'Peso normal');
      expect(viewModel.resultado?.imc, closeTo(24.22, 0.01));
      expect(viewModel.resultado?.caminhoImagem, 'assets/imagens/masculino_normal.png');
    });

    test('Calcula IMC Abaixo do peso Feminino', () {
      final viewModel = CalculadoraViewModel();
      viewModel.atualizarPeso(40);
      viewModel.atualizarAltura(1.60);
      viewModel.atualizarIdade(25);
      viewModel.atualizarGenero(Genero.feminino);

      viewModel.calcularImc();

      expect(viewModel.resultado?.classificacao, 'Abaixo do peso');
      expect(viewModel.resultado?.caminhoImagem, 'assets/imagens/feminino_abaixo.png');
    });

    test('Calcula IMC Sobrepeso', () {
      final viewModel = CalculadoraViewModel();
      viewModel.atualizarPeso(85);
      viewModel.atualizarAltura(1.75);
      viewModel.calcularImc();

      expect(viewModel.resultado?.classificacao, 'Sobrepeso');
    });

    test('Calcula IMC Obesidade', () {
      final viewModel = CalculadoraViewModel();
      viewModel.atualizarPeso(100);
      viewModel.atualizarAltura(1.60);
      viewModel.calcularImc();

      expect(viewModel.resultado?.classificacao, 'Obesidade');
    });
  });
}
