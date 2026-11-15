FROM python:3.10-slim
WORKDIR /app
COPY . /app

RUN apt update -y && apt install awscli -y
RUN pip install --default-timeout=1000 -r requirements.txt
CMD ["python3","application.py"]