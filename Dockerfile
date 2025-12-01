FROM python:3.9-slim

WORKDIR /app

COPY . .

RUN pip install math numpy pandas

CMD ["python", "calculate.py"]