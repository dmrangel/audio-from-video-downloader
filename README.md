# audio-from-video-downloader

App simples em Python pra baixar música/áudio do YouTube e de centenas de outros sites, convertendo direto pra mp3.

## Requisitos

- Python 3.9+
- Não precisa instalar ffmpeg no sistema — ele já vem embutido via `imageio-ffmpeg`.

### Instalando o Python

**Windows**

1. Baixe o instalador em [python.org/downloads](https://www.python.org/downloads/).
2. Ao abrir o instalador, marque a opção **"Add python.exe to PATH"** antes de clicar em Install.
3. Confirme a instalação abrindo um novo terminal (PowerShell) e rodando:

```powershell
python --version
```

**Linux**

A maioria das distribuições já vem com Python. Se precisar instalar/atualizar:

```bash
# Debian/Ubuntu
sudo apt update && sudo apt install python3 python3-pip

# Fedora
sudo dnf install python3 python3-pip

# Arch
sudo pacman -S python python-pip
```

Confirme com:

```bash
python3 --version
```

> Nos exemplos de uso abaixo, no Linux use `python3` no lugar de `python`.

## Instalação

```bash
git clone <url-do-repo>
cd python-video-downloader
pip install -r requirements.txt
```

## Uso

Passando o link direto:

```bash
python main.py "https://www.youtube.com/watch?v=..."
```

Ou rodando sem argumento (ele pede o link):

```bash
python main.py
```

O mp3 é salvo em `downloads/`, na raiz do projeto.

## Usando com Docker

Se preferir não instalar Python, dá pra rodar tudo num container. Precisa do [Docker](https://docs.docker.com/engine/install/) instalado.

Crie a imagem (só na primeira vez, ou depois de mudar o código):

```bash
docker build -t audio-dl .
```

Baixe passando o link. O `-v` liga a pasta `downloads/` do projeto à pasta onde o container salva o mp3:

```bash
docker run --rm -v "$PWD/downloads:/app/downloads" audio-dl "https://www.youtube.com/watch?v=..."
```

Pra digitar o link depois que ele abrir, troque `--rm` por `--rm -it` e não passe o link. No PowerShell do Windows, use `${PWD}` no lugar de `$PWD`.

## Sites suportados

Qualquer site suportado pelo [yt-dlp](https://github.com/yt-dlp/yt-dlp/blob/master/supportedsites.md) (YouTube, SoundCloud, Instagram, TikTok, Vimeo, etc).

## Observações

- Sem instalação de runtime JS (Deno/Node/Bun): o app funciona normalmente, mas o yt-dlp pode ocasionalmente avisar que alguns formatos do YouTube ficaram indisponíveis por não conseguir resolver o desafio de JS do site. Não é necessário pra uso normal.
- Playlists: o app baixa só o vídeo/música do link informado, não a playlist inteira.
