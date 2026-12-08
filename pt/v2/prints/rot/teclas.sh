# Posições, em pontos, das teclas e dos botões da fila.
# LAYOUT: cheio (cap. 7 e 8), lado (cap. 9 e 10), trilho (11 em diante)
case "$LAYOUT" in
  cheio) X1=124; X2=324; X3=524; B0=806; B1=1106 ;;
  lado) X1=84; X2=204; X3=324; B0=505; B1=685 ;;
  *) X1=212; X2=396; X3=580; B0=842; B1=1118 ;;
esac
Y1=311; Y2=444; Y3=577; Y4=710; BY0=247; BY1=501; SY=663
tecla() {
  case $1 in
    1) toque $X1 $Y1 0.3;; 2) toque $X2 $Y1 0.3;; 3) toque $X3 $Y1 0.3;;
    4) toque $X1 $Y2 0.3;; 5) toque $X2 $Y2 0.3;; 6) toque $X3 $Y2 0.3;;
    7) toque $X1 $Y3 0.3;; 8) toque $X2 $Y3 0.3;; 9) toque $X3 $Y3 0.3;;
    0) toque $X2 $Y4 0.3;;
  esac
}
digita() { for d in $(echo $1 | sed 's/./& /g'); do tecla $d; done; }
bandeja() {
  case $1 in
    0) toque $B0 $BY0;; 1) toque $B1 $BY0;;
    2) toque $B0 $BY1;; 3) toque $B1 $BY1;;
    s) toque $(( (B0+B1)/2 )) $SY;;
  esac
}
registra() { digita $1; bandeja $2; }
manha() {
  registra 1042 1; registra 2077 1; registra 3150 s
  registra 0999 2; registra 4001 0; registra 1188 1
  registra 2210 s; registra 3305 1; registra 1042 2
}
trilho() {
  case $1 in
    fila) toque 48 78 1;; lista) toque 48 143 1;;
    papel) toque 48 207 1;; pendencias) toque 48 271 1;;
  esac
}
parede() { toque 1252 28 2; }
