FROM python:3.10-slim

# Instalar dependencias del sistema para SQL Server y compilación
RUN apt-get update && apt-get install -y \
    unixodbc unixodbc-dev freetds-dev freetds-bin tdsodbc gcc g++ \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/dagster/app

# Instalar librerías de Python
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiar el código del pipeline
COPY . .

# Directorio de configuración de Dagster
ENV DAGSTER_HOME=/opt/dagster/dagster_home/
RUN mkdir -p $DAGSTER_HOME
COPY dagster.yaml $DAGSTER_HOME

EXPOSE 3000