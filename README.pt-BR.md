# Sony ULT WEAR GUI

Aplicativo GTK4 / libadwaita para controlar o fone **Sony ULT WEAR (WH-ULT900N)**
pelo Linux — sem celular.

![Captura de tela](docs/screenshot-pt_BR.png)

## Recursos

- **Cancelamento de ruído**: Desligado, ANC, Ambiente, Voz (Focus on Voice)
- **ULT Sound**: Desligado, ULT 1, ULT 2
- **Qualidade da conexão**: troca entre os codecs anunciados para a conexão
  atual (AAC, SBC, SBC XQ, LDAC)
- **Bateria** e resumo ao vivo dos modos ativos
- **Sincronização ao vivo**: mudanças feitas nos botões físicos do fone
  aparecem na janela sozinhas
- Segue o tema claro/escuro do sistema
- Traduções em arquivos gettext `.po` (inglês e português inclusos)

## Como funciona

O protocolo Bluetooth não é implementado aqui. O app é uma interface gráfica
sobre o backend MIT [pats01/sony-ult-wear-omarchy](https://github.com/pats01/sony-ult-wear-omarchy),
fixado em um commit conhecido pelo instalador. A interface fala com o contrato
JSON-lines `sony-ult serve --address <MAC>` do backend, mantendo a sessão
RFCOMM aberta para respostas rápidas e notificações de estado.

## Instalação

Requisitos: Linux com BlueZ (`bluetoothctl`), Git, Python 3 com PyGObject,
GTK 4 e libadwaita (no Ubuntu: `python3-gi gir1.2-gtk-4.0 gir1.2-adw-1`).

```sh
git clone https://github.com/jjunho/sony-ult-gui.git
cd sony-ult-gui
./install.sh
```

O instalador:

- clona o backend fixado em `~/.local/share/sony-ult-gui/sony-ult-wear-omarchy`
- copia o app e as traduções para `~/.local/share/sony-ult-gui`
- cria o link `~/.local/bin/sony-ult-gui` e instala o atalho + ícone

Depois abra **Sony ULT WEAR** no menu de aplicativos ou rode `sony-ult-gui`.

## Notas

- O fone aceita uma conexão de controle por vez: com a janela aberta, o CLI do
  backend e o app da Sony não conseguem conectar. Feche a janela para liberar.
- O endereço do fone é descoberto com `bluetoothctl devices Connected`
  (nomes `ULT WEAR` / `WH-ULT900N`). Sobrescreva com `SONY_ULT_ADDRESS=MAC`.
- Variáveis de ambiente: `SONY_ULT_BACKEND` (checkout do backend),
  `SONY_ULT_LANG` (`pt_BR`, `en`, …), `SONY_ULT_ADDRESS`.
- `./sony-ult-gui --screenshot saida.png` renderiza a janela em PNG e sai
  (útil para documentação).

## Traduções

Os catálogos ficam em `locale/<lang>/LC_MESSAGES/sony-ult-gui.po` (formato PO
do gettext, lido direto na inicialização — sem compilação). Para acrescentar
uma língua, copie `locale/pt_BR/LC_MESSAGES/sony-ult-gui.po` para
`locale/<lang>/LC_MESSAGES/sony-ult-gui.po`, traduza cada `msgstr` e rode
`./install.sh`. A interface segue `LANG`/`LC_MESSAGES`; `SONY_ULT_LANG`
sobrescreve para testes.

## Créditos e licença

- Backend e protocolo: [pats01/sony-ult-wear-omarchy](https://github.com/pats01/sony-ult-wear-omarchy) (MIT)
- Pesquisa do protocolo: [Leonard013/sony-ult-ctl](https://github.com/Leonard013/sony-ult-ctl) (MIT)
- Este app: MIT — veja [LICENSE](LICENSE) e [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)
