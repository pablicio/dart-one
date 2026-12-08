#!/bin/sh
F=/foto.sh; R=/rot; D=/fotos
DADOS=/root/.local/share/br.org.cantinasleste.bandeja
rm -rf $DADOS
sh $F /c/15/bandeja $D/16-antes.png 1280 800 $R/16.sh
rm -rf $DADOS
sh $F /c/16/bandeja $D/16-claro.png 1280 800 $R/16.sh
rm -rf $DADOS
ESCURO=1 sh $F /c/16/bandeja $D/16-escuro.png 1280 800 $R/16.sh
rm -rf $DADOS
sh $F /c/16/bandeja $D/16-lista.png 1280 800 $R/11a.sh
rm -rf $DADOS
sh $F /c/16/bandeja $D/16-parede.png 1280 800 $R/14.sh
sh $F /c/19/bandeja $D/26-celular.png 540 960 $R/16c.sh
sh $F /c/19/bandeja $D/27-ipad.png 1376 1032
rm -rf $DADOS
cp /c/19/bandeja/test/goldens/fila.png $D/19-fila.png
cp /c/19/bandeja/test/goldens/parede.png $D/19-parede.png
rm -rf /w/q && cp -r /c/19 /w/q && cd /w/q/bandeja && rm test/flutter_test_config.dart && rm -rf test/goldens && flutter test --update-goldens test/golden_test.dart > /dev/null 2>&1; cp test/goldens/fila.png $D/19-quadrados.png
echo PRONTO2
