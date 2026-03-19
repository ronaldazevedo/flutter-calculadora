import 'package:flutter/foundation.dart';
import '../modelos/pessoa_model.dart';
import '../modelos/resultado_imc_model.dart';

class CalculadoraViewModel extends ChangeNotifier {
  Pessoa pessoa = Pessoa(idade: 25, altura: 1.70, peso: 70.0, genero: Genero.masculino);
  ResultadoImc? resultado;

  void atualizarPeso(double valor) {
    pessoa.peso = valor;
    notifyListeners();
  }

  void atualizarAltura(double valor) {
    pessoa.altura = valor;
    notifyListeners();
  }

  void atualizarIdade(int valor) {
    pessoa.idade = valor;
    notifyListeners();
  }

  void atualizarGenero(Genero valor) {
    pessoa.genero = valor;
    notifyListeners();
  }

  void calcularImc() {
    if (pessoa.altura <= 0 || pessoa.peso <= 0) return;

    final imc = pessoa.peso / (pessoa.altura * pessoa.altura);
    
    String classificacao = '';
    String sufixoImagem = '';
    double percentualDiferenca = 0;

    // Calcular percentual
    if (imc < 18.5) {
      percentualDiferenca = ((18.5 - imc) / 18.5) * 100;
      classificacao = 'Abaixo do peso';
      sufixoImagem = 'abaixo';
    } else if (imc >= 18.5 && imc <= 24.9) {
      percentualDiferenca = 0;
      classificacao = 'Peso normal';
      sufixoImagem = 'normal';
    } else if (imc >= 25.0 && imc <= 29.9) {
      percentualDiferenca = ((imc - 24.9) / 24.9) * 100;
      classificacao = 'Sobrepeso';
      sufixoImagem = 'obeso'; // Usando a mesma imagem gerada para obesidade e sobrepeso
    } else {
      percentualDiferenca = ((imc - 24.9) / 24.9) * 100;
      classificacao = 'Obesidade';
      sufixoImagem = 'obeso';
    }

    // Prefixo da imagem por genero
    String prefixoImagem = pessoa.genero == Genero.masculino ? 'masculino' : 'feminino';
    String caminhoImagem = 'assets/imagens/${prefixoImagem}_$sufixoImagem.png';

    resultado = ResultadoImc(
      imc: imc,
      classificacao: classificacao,
      percentualDiferenca: percentualDiferenca,
      caminhoImagem: caminhoImagem,
    );

    notifyListeners();
  }
}
