enum Genero { masculino, feminino }

class Pessoa {
  int idade;
  double altura;
  double peso;
  Genero genero;

  Pessoa({
    required this.idade,
    required this.altura,
    required this.peso,
    required this.genero,
  });
}
