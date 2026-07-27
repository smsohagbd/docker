ARG PYTHON_VERSION=3.12

FROM python:${PYTHON_VERSION}

ENV APP_ENV=production

WORKDIR /app

COPY requirements.txt .

RUN pip install -r requirements.txt

COPY . .

CMD ["uvicorn" , "main:app" , "--host" , "0.0.0.0" , "--port" , "8000", "--reload"]