# Neoplanet

Um navegador simples, no estilo do Brave, feito em Python com PyQt6 (QtWebEngine, o mesmo motor Chromium por baixo). Pensado para rodar no Windows (funciona também em Mac e Linux).

## Recursos

- Abas (abrir, fechar, reordenar, `Ctrl+Tab` para alternar)
- Barra de endereço inteligente: digitou um site, abre; digitou outra coisa, pesquisa no Brave Search
- Bloqueio de anúncios e rastreadores, com contador na barra de ferramentas (botão 🛡 liga/desliga)
- Upgrade automático de `http` para `https` (desligável no menu)
- Janela privada (`Ctrl+Shift+N`): nada é gravado em disco
- Favoritos e histórico
- Zoom, tela cheia em vídeos, download com escolha de local
- Tema escuro

## Atalhos

| Atalho | Ação |
|---|---|
| `Ctrl+T` / `Ctrl+W` | Nova aba / fechar aba |
| `Ctrl+L` | Ir para a barra de endereço |
| `Ctrl+D` | Favoritar a página |
| `Ctrl+H` | Histórico |
| `Ctrl+Shift+O` | Favoritos |
| `Ctrl+N` / `Ctrl+Shift+N` | Nova janela / janela privada |
| `F5` ou `Ctrl+R` | Recarregar |
| `Alt+←` / `Alt+→` | Voltar / avançar |
| `Ctrl++` / `Ctrl+-` / `Ctrl+0` | Zoom |

## Como rodar no Windows

1. Instale o Python 3.10 ou mais novo em https://www.python.org/downloads/ e **marque a opção "Add python.exe to PATH"** na primeira tela do instalador.
2. Extraia o projeto (ou clone do GitHub) e dê **duplo clique em `run.bat`**.
   Na primeira vez ele cria um ambiente virtual e instala o PyQt6 (download grande, pode levar alguns minutos). Nas próximas vezes abre direto.

Se preferir fazer manualmente, no PowerShell, dentro da pasta do projeto:

```powershell
py -m venv .venv
.venv\Scripts\python.exe -m pip install -r requirements.txt
.venv\Scripts\python.exe -m neoplanet
```

Dá para abrir sites direto: `run.bat exemplo.com outro-site.org`.

## Testes

A lógica que não depende de interface (URLs, lista de bloqueio, favoritos) tem testes:

```powershell
.venv\Scripts\python.exe -m unittest discover -s tests -v
```

## Personalização

- **Mecanismo de busca**: edite `SEARCH_ACTION` em `neoplanet/core.py`.
- **Mais bloqueio**: coloque arquivos `.txt` na pasta `C:\Users\SEU-NOME\.neoplanet\listas\`. Aceita lista de domínios, formato hosts (por exemplo a lista do StevenBlack) e o formato `||dominio^`.
- **Dados do usuário**: favoritos e histórico ficam em `C:\Users\SEU-NOME\.neoplanet\`.

## Como colocar no GitHub (começando do zero)

1. Crie uma conta em https://github.com.
2. Instale o Git para Windows: https://git-scm.com/download/win (pode deixar as opções padrão).
3. No GitHub, clique em **New repository**, dê o nome `neoplanet`, deixe o repositório vazio (sem README) e clique em **Create repository**.
4. Abra o PowerShell na pasta do projeto e rode:

```powershell
git init
git add .
git commit -m "Primeira versão do navegador"
git branch -M main
git remote add origin https://github.com/SEU-USUARIO/neoplanet.git
git push -u origin main
```

Troque `SEU-USUARIO` pelo seu nome de usuário do GitHub. Na primeira vez uma janela vai pedir o login no GitHub.

Se preferir uma interface gráfica em vez de comandos, o **GitHub Desktop** (https://desktop.github.com) faz o mesmo: *File → Add local repository* e depois *Publish repository*.

## Limitações atuais

- Sem extensões, sincronização, Brave Rewards ou carteira
- Sem DRM (Netflix, Spotify Web e similares podem não tocar), porque o QtWebEngine não inclui o Widevine
- Pedidos de câmera, microfone e localização são negados por padrão
- O bloqueio é por lista de domínios; não aplica regras cosméticas (esconder espaços vazios de anúncios) como o uBlock ou o Brave

## Ideias para evoluir

Gerenciador de downloads, regras cosméticas, busca na página (`Ctrl+F`), restaurar abas ao reabrir, permissões por site, gerar um `.exe` com PyInstaller.
