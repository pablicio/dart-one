/// O que se sabe da contagem de uma criança.
sealed class Contagem {
  const Contagem();
}

/// A contagem veio: quantas bandejas.
class Contada extends Contagem {
  final int bandejas;
  const Contada(this.bandejas);

  @override
  bool operator ==(Object other) =>
      other is Contada && other.bandejas == bandejas;

  @override
  int get hashCode => bandejas.hashCode;
}

/// A criança passou pela fila e a contagem não veio.
class Pendente extends Contagem {
  const Pendente();

  @override
  bool operator ==(Object other) => other is Pendente;

  @override
  int get hashCode => 0;
}

/// A frase que a Zezé lê ao lado do código.
String frase(Contagem c) => switch (c) {
      Contada(bandejas: 0) => 'contada: nenhuma bandeja',
      Contada(bandejas: 1) => 'contada: 1 refeição',
      Contada(:final bandejas) =>
        'contada: $bandejas refeições',
      Pendente() => 'contagem não veio',
    };
