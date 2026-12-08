enum Turno {
  manha('café da manhã', 7, 9),
  tarde('lanche da tarde', 15, 17);

  const Turno(this.refeicao, this.inicio, this.fim);
  final String refeicao;
  final int inicio;
  final int fim;

  static Turno? daHora(int hora) {
    for (final t in values) {
      if (hora >= t.inicio && hora < t.fim) return t;
    }
    return null;
  }
}
Turno? turnoDe(String texto) {
  final t = texto.trim().toLowerCase()
      .replaceAll('ã', 'a');
  for (final turno in Turno.values) {
    if (turno.name == t) return turno;
  }
  return null;
}
void main() {
  print([turnoDe('manha'), turnoDe(' Manhã '), turnoDe('MANHA'), turnoDe('tarde'), turnoDe('noite')]);
  print([Turno.daHora(8), Turno.daHora(12)]);
}
