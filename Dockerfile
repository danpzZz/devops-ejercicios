    #1 Imagen Base
    FROM python:3.14.5-alpine   

    #2 Crear un directorio de trabajo
    WORKDIR /app

    #3 Copiar las dependencias del proyecto
    COPY requirements.txt .

    #4 Instalar las dependencias
    RUN pip install --no-cache-dir -r requirements.txt

    #5 Copiar todo hacia el directorio
    COPY . /app 

    #6 Ejecutar la aplicación
    CMD ["python", "app.py"]