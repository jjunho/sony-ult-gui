# Sony ULT WEAR GUI

Interface GTK4/libadwaita para controlar o fone Sony ULT WEAR (WH-ULT900N)
pelo computador: cancelamento de ruído (ANC/Ambiente/Voz/Desligado), ULT Sound
(Desligado/1/2), codec de conexão e bateria.

A interface é só uma casca: todo o protocolo Bluetooth vem do projeto público
[pats01/sony-ult-wear-omarchy](https://github.com/pats01/sony-ult-wear-omarchy),
clonado em `~/Projetos/_externos/sony-ult-wear-omarchy`. Este app conversa com
ele pelo contrato `sony-ult serve --address <MAC>` (JSON por linha), mantendo a
sessão RFCOMM viva — por isso responde rápido e reflete mudanças feitas nos
botões do fone em tempo real.

## Executar

```sh
sony-ult-gui            # ou pelo menu de aplicativos: "Sony ULT WEAR"
```

O endereço do fone é descoberto automaticamente via `bluetoothctl devices
Connected` (nome `ULT WEAR`/`WH-ULT900N`). Para sobrescrever:

```sh
SONY_ULT_ADDRESS=00:A4:1C:EC:18:99 sony-ult-gui
```

## Detalhes

- Requer o backend em `~/Projetos/_externos/sony-ult-wear-omarchy` (ou defina
  `SONY_ULT_BACKEND=/caminho`).
- Enquanto a janela está aberta ela segura a conexão de controle do fone; o CLI
  `sony-ult` e o app do celular não conseguem conectar ao mesmo tempo.
- Atualiza o estado a cada 3 s (descoberta do fone) e recebe notificações do
  protocolo quando os botões físicos mudam o modo.
- Launcher: `~/.local/share/applications/org.jjunho.SonyUltGui.desktop`;
  ícone: `~/.local/share/icons/hicolor/scalable/apps/org.jjunho.SonyUltGui.svg`.

## Desenvolvimento

```sh
./sony-ult-gui --screenshot /tmp/shot.png   # renderiza a janela para um PNG e fecha
```
