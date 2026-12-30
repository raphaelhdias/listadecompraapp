# Lista de compras

App de lista de compras que guarda as compras anteriores, o preço de cada item e o total de cada compra.

- **Lista:** adicione itens com quantidade e preço, marque o que já está no carrinho e veja o total.
- **Histórico:** cada compra finalizada fica salva com loja, data, itens e total, além do gasto por mês.
- **Preços:** último, menor, maior e média de preço pago por item, com variação.

## Arquivos

| Caminho | O que é |
|---|---|
| `ListaDeCompras.apk` | App para Android 8.0+ (instale permitindo apps desconhecidos) |
| `web/index.html` | O mesmo app em uma página, para abrir no navegador |
| `projeto-android/` | Código-fonte do app Android (WebView) |
| `projeto-android/build-apk.sh` | Gera o APK com o Android SDK, sem Gradle |

A chave de assinatura (`lista-compras.keystore`) não fica no repositório. Guarde-a em lugar seguro: as atualizações do app precisam dela.

Ilustrações: [Fluent Emoji](https://github.com/microsoft/fluentui-emoji) © Microsoft Corporation, licença MIT.
