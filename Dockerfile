# Imagem com Python já instalado (Debian enxuto)
FROM python:3.13-slim

WORKDIR /app

# Dependências primeiro: assim o Docker reaproveita essa etapa
# quando só o código muda
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY main.py .

# Os mp3 vão para /app/downloads; monte uma pasta sua aqui com -v
VOLUME /app/downloads

ENTRYPOINT ["python", "main.py"]
