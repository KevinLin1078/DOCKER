from http.server import HTTPServer, BaseHTTPRequestHandler
import logging
import os 
from flask import Flask
import pymysql
import redis

app = Flask(__name__)

log_filename = '/app/logs/log.txt'
logging.basicConfig(filename=log_filename, level=logging.DEBUG)
logging.debug('This is a debug message')


@app.route('/')
def hello():
    try:
        conn = pymysql.connect(
            host='db',  # or use the container's IP address
            port=3306,  # or the port number you specified when starting the container
            user='root',  # or your MySQL user
            password='root1234',  # or your MySQL password
            db='first'  # or your MySQL database name
        )
        cursor = conn.cursor()
        cursor.close()
        conn.close()

    # Create a connection to the Redis server
    r = redis.Redis(host='redis_server', port=6379, db=0)

    except Exception as e :
        logging.error(e)
        return f"ERROR conecting to DB: {e}"
    
    v = os.environ.get('POKE')
    logging.info(v)
    return f'Hello, ME IP! {v}'


if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)























# class MyRequestHandler(BaseHTTPRequestHandler):
#     def do_GET(self):
#         self.send_response(200)
#         self.send_header('Content-type', 'text/html')
#         self.end_headers()
#         v = os.environ.get('POKE')
#         message = f"Hello, world! {v}"
#         logging.info(message)
#         self.wfile.write(message.encode())
#         logging.log('Here')

# if __name__ == '__main__':
#     server_address = ('', 27017)
#     httpd = HTTPServer(server_address, MyRequestHandler)
#     print('Go to : http://localhost:8000/ ')
#     httpd.serve_forever()

'''


docker build -t app:3 .
docker-compose -f docker-compose.yml up -d 

docker exec -it 850e0dd62b5b /bin/sh



docker run -d  app:3
docker ps -a


'''

