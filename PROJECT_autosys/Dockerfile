# Autosys Agent Dockerfile
	 
# Base Image
FROM ubuntu:18.04
 
# Maintainer
LABEL maintainer="John Doe <john.doe@example.com>"
 
# Environment Variables
ENV AUTOSYS_AGENT_HOME=/opt/autosys_agent
ENV AUTOSYS_AGENT_VERSION=4.5.1
 
# Install Dependencies
RUN apt-get update && apt-get install -y wget unzip
RUN apt-get install -y libaio1 libaio-dev libstdc++6 libstdc++


# Download Autosys Agent
RUN wget -O /tmp/autosys_agent.zip \
    http://example.com/autosys_agent_${AUTOSYS_AGENT_VERSION}.zip
 
# Create Autosys Agent Home
RUN mkdir -p ${AUTOSYS_AGENT_HOME}
 
# Unzip Autosys Agent
RUN unzip /tmp/autosys_agent.zip -d ${AUTOSYS_AGENT_HOME}
 
# Install Autosys Agent
RUN ${AUTOSYS_AGENT_HOME}/install.sh
 
# Cleanup
RUN rm -rf /tmp/autosys_agent.zip
 
# Expose Ports
EXPOSE 5309
 
# Entrypoint
ENTRYPOINT ["/opt/autosys_agent/bin/autosys_agent"]