/// A forma do código da criança na leste: quatro dígitos.
final quatroDigitos = RegExp(r'^\d{4}$');

/// Leva um código bruto, número ou texto, à forma da leste.
/// Devolve null se ele não tiver a forma.
String? chave(Object? bruto) {
  final String texto;
  if (bruto is int) {
    texto = bruto.toString().padLeft(4, '0');
  } else if (bruto is String) {
    texto = bruto.trim();
  } else {
    return null;
  }
  return quatroDigitos.hasMatch(texto) ? texto : null;
}
