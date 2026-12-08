final quatroDigitos = RegExp(r'^\d{4}$');
class Refeicao {
  final String crianca;
  final int? bandejas;
  const Refeicao(this.crianca, this.bandejas);
  const Refeicao.pendente(this.crianca) : bandejas = null;
  Refeicao.contada(this.crianca, int this.bandejas) {
    if (bandejas! < 0 || bandejas! > 3) {
      throw ArgumentError.value(
          bandejas, 'bandejas', 'fora de 0 a 3');
    }
  }
  factory Refeicao.doRegistro(Object codigo, Object? b) {
    final texto = codigo is int
        ? codigo.toString().padLeft(4, '0')
        : '$codigo'.trim();
    if (!quatroDigitos.hasMatch(texto)) {
      throw FormatException('código inválido: $codigo');
    }
    return b is int ? Refeicao.contada(texto, b) : Refeicao.pendente(texto);
  }
  @override
  String toString() => 'Refeicao($crianca, $bandejas)';
}
void main() {
  print(Refeicao.doRegistro(42, 0));
  print(Refeicao.doRegistro(1042, 5));
}
