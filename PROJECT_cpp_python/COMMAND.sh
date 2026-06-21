

docker images && docker ps -a


# '-d' flag will run both "docker pull" and "docker start" in one command detach mode and name the container "cpp_container"

docker build -t cpp-app:0 .
docker run -d --name cpp_container -it cpp-app:0 /bin/bash 
docker stop cpp_container && docker rm cpp_container && docker rmi cpp-app:0


docker run --name cpp_container -d cpp-app:0
docker logs cpp_container





RUN wget https://github.com/protocolbuffers/protobuf/releases/download/v3.11.0/protobuf-cpp-3.11.0.tar.gz
tar -xvzf protobuf-cpp-3.11.0.tar.gz
cd protobuf-cpp-3.11.0
./configure 
make 
make install

pkg-config --list-all


echo '
syntax = "proto3";

package candy;

message Person 
{  
  string name=1;
  int32 id=2;
}'  > hello.proto

protoc --cpp_out=. hello.proto


echo '
#include <iostream>
#include "hello.pb.h"
 
using namespace std;

int main(){

    candy::Person p;
    p.set_name("kevin");
    p.set_id(123); 

} ' > hi.cpp


g++ -o hi hi.cpp
g++ -std=c++17 hi.cpp hello.pb.cc -o abc `pkg-config --cflags --libs protobuf`