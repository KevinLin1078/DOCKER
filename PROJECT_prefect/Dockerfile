FROM python:3.8-alpine3.16

ENV MYNAME='PREFECT_PROJECT'

RUN mkdir -p /app
RUN mkdir -p /app/logs
RUN touch /app/logs/log.txt

WORKDIR /app
COPY . /app/package
COPY main_prefect.py /app
RUN pip install --no-cache-dir -e /app/package/prefect

# CMD ["python", "main.py"]

# CMD ["prefect", "server", "start"]

