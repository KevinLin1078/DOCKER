# Use an official Ubuntu as a base image
FROM ubuntu:20.04

# Install necessary packages (including C++ compiler)
RUN apt-get update && apt-get install -y g++ && apt-get clean
RUN apt-get install -y autoconf 
RUN apt-get install -y automake 
RUN apt-get install -y libtool
RUN apt-get install -y curl
RUN apt-get install -y make
RUN apt-get install -y unzip

# Create a working directory
WORKDIR /app

# Copy your C++ source code into the container
COPY hello.cpp /app/
COPY protobuf-3.11.0 /app/protobuf-3.11.0

# Compile the C++ program
RUN g++ -o hello hello.cpp

# Run the C++ program when the container starts
# CMD ["./hello"]

# ls /usr/include/c++/9/