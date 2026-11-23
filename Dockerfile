FROM python:3.11-slim
WORKDIR /app
COPY simple_backend.py .
RUN pip install flask
EXPOSE 8000
CMD ["python3", "simple_backend.py"]
