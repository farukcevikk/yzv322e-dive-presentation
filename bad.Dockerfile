FROM ubuntu:latest
RUN apt-get update
RUN apt-get install -y python3
COPY app.py /app.py
CMD ["python3", "/app.py"]
