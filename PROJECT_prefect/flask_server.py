from http.server import HTTPServer, BaseHTTPRequestHandler
import logging
import os 
from flask import Flask


app = Flask(__name__)

logging.debug('This is a debug message')


@app.route('/home')
def hello():
    from flow import first_flow

    return first_flow('AAn')    

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5002)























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

