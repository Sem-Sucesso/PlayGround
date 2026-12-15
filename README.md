# FLECHA — Puzzle 3D

Um quebra-cabeça casual de setas, feito para jogar no navegador ou empacotar como aplicativo Android. O jogo não usa bibliotecas externas, anúncios, contas ou chamadas de rede durante a partida.

## Jogar

Abra `index.html` em um navegador moderno. Para instalar como PWA e ativar o cache offline, sirva a pasta por HTTPS ou por `localhost` (o service worker não é habilitado em `file://`). O progresso e a preferência de som ficam salvos localmente no dispositivo.

## Android / APK

O projeto nativo está em `android/`. Ele carrega a cópia local de `index.html` em uma WebView e não declara permissão de Internet. Com JDK, Gradle e Android SDK instalados:

```sh
cd android
gradle assembleDebug
```

O APK de depuração é gerado em `android/app/build/outputs/apk/debug/app-debug.apk`. O Gradle copia a versão atual do jogo para os assets do aplicativo antes de compilar.

## Conteúdo

- 10.000 fases geradas proceduralmente e reproduzíveis por número da fase.
- Tabuleiro isométrico desenhado em Canvas; controles por toque e mouse.
- Dicas, desfazer, reiniciar, progresso local, efeitos de som e suporte responsivo para celular.
- PWA com cache offline e wrapper Android sem dependências externas em runtime.
