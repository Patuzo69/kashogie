FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
ENV FLASK_APP=app.py
CMD ["gunicorn","--worker-class","eventlet","-w","1","-b","0.0.0.0:8000","app:create_app()"]
