#!/bin/sh
# Tira todos os prints do livro. Saída em /fotos.
F=/foto.sh; R=/rot; D=/fotos; mkdir -p $D
DADOS=/root/.local/share/br.org.cantinasleste.bandeja
for n in 03 04 05 06 07 08 09 10 11 12 13 15 16; do
  [ -d /c/$n ] || sh /monta.sh $n > /dev/null 2>&1
done
sh $F /w/b $D/03-exemplo.png 1280 800
sh $F /c/03/bandeja $D/03-primeiro.png 1280 800
sh $F /c/04/bandeja $D/04-lista.png 1280 800
sh $F /c/05/bandeja $D/05-casa.png 1280 800
sh $F /c/06/bandeja $D/06-fila.png 1280 800
sh $F /c/07/bandeja $D/07-digitando.png 1280 800 $R/07a.sh
sh $F /c/07/bandeja $D/07-aviso.png 1280 800 $R/07b.sh
sh $F /c/08/bandeja $D/08-voltou.png 1280 800 $R/08a.sh
sh $F /c/08/bandeja $D/08-chegou.png 1280 800 $R/08b.sh
sh $F /c/09/bandeja $D/09-lado-a-lado.png 1280 800
sh $F /c/09/bandeja $D/09-problema.png 1280 800 $R/09b.sh
sh $F /c/10/bandeja $D/10-escutando.png 1280 800 $R/10.sh
sh $F /c/11/bandeja $D/11-trilho.png 1280 800 $R/11a.sh
sh $F /c/11/bandeja $D/11-parede.png 1280 800 $R/11b.sh
sh $F /c/12/bandeja $D/12-papel.png 1280 800 $R/12.sh
sh $F /c/13/bandeja $D/13-pendencias.png 1280 800 $R/13a.sh
sh $F /c/14/bandeja $D/14-parede.png 1280 800 $R/14.sh
sh $F /c/14/bandeja $D/14-de-pe.png 800 1280
rm -rf $DADOS
sh $F /c/15/bandeja $D/15-antes.png 1280 800 $R/15a.sh
sh $F /c/15/bandeja $D/15-reaberto.png 1280 800 $R/15b.sh
ls $DADOS/registros > $D/arquivo.txt; cat $DADOS/registros/*.json >> $D/arquivo.txt
sh $F /c/16/bandeja $D/16-claro.png 1280 800 $R/16.sh
ESCURO=1 sh $F /c/16/bandeja $D/16-escuro.png 1280 800 $R/16.sh
sh $F /c/19/bandeja $D/26-celular.png 540 960
sh $F /c/19/bandeja $D/27-ipad.png 1376 1032
cp /c/19/bandeja/test/goldens/fila.png $D/19-fila.png
cp /c/19/bandeja/test/goldens/parede.png $D/19-parede.png
rm -rf /w/q && cp -r /c/19 /w/q && cd /w/q/bandeja && rm test/flutter_test_config.dart && rm -rf test/goldens && flutter test --update-goldens test/golden_test.dart > /dev/null 2>&1; cp test/goldens/fila.png $D/19-quadrados.png
echo PRONTO
