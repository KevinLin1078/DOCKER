FROM python:3.8-alpine3.16

ENV MYNAME='kevin'

RUN pip install requests   # RUN only executes INSIDE docker
RUN pip install Flask
RUN pip install pymysql
#RUN pip install celery
RUN pip install redis

# RUN apt-get update
# RUN apt-get install redis


RUN mkdir -p /app
RUN mkdir -p /app/logs
RUN touch /app/logs/log.txt
WORKDIR /app
COPY main.py /app

# CMD ["python", "main.py"]


