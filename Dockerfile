# Usamos una imagen base con Python
FROM python:3.12-slim

# Copiamos los archivos del proyecto al contenedor
WORKDIR /app
COPY . /app

# Instalamos las dependencias
RUN pip install --no-cache-dir -r requirements.txt

# Exponemos el puerto 5000
EXPOSE 5000

# Comando que se ejecuta al iniciar el contenedor
CMD ["python", "app.py"]
