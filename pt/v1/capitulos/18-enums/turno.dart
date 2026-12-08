enum Turno {
  manha('café da manhã', 7),
  tarde('lanche da tarde', 15);

  const Turno(this.refeicao, this.hora);

  final String refeicao;
  final int hora;

  String get rotulo => '$refeicao às ${hora}h';
}

enum Origem { tabletAntigo, tabletNovo }

String deOnde(Origem o) => switch (o) {
      Origem.tabletAntigo => 'código como número',
      Origem.tabletNovo => 'código como texto',
    };

void main() {
  print(Turno.manha);
  print(Turno.manha.name);
  print(Turno.manha.index);
  print(Turno.tarde.rotulo);
  print(Turno.values);
  print(Turno.values.byName('tarde').hora);
  print(Origem.values.map(deOnde).toList());
  print(Turno.manha == Turno.manha);
  for (final t in Turno.values) {
    print('${t.name}: ${t.rotulo}');
  }
  try {
    Turno.values.byName('noite');
  } catch (e) {
    print(e);
  }
}
