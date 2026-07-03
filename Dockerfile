FROM ubuntu:22.04

# Install Java 8 and X11 libraries
RUN apt-get update && apt-get install -y \
    openjdk-8-jdk \
    openjdk-8-jre \
    libx11-6 \
    libxext6 \
    libxrender1 \
    && rm -rf /var/lib/apt/lists/*

# Set Java 8 as default and UTF-8 encoding
ENV JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8

WORKDIR /androrat

# Copy the project
COPY . .

# Build the project
RUN cd src/AndroratServer && \
    apt-get update && apt-get install -y ant && \
    apt-get clean && \
    ant clean && ant compile

# Expose default port
EXPOSE 9999

# Run the server directly
ENTRYPOINT ["/usr/lib/jvm/java-8-openjdk-amd64/bin/java"]
CMD ["-cp", "src/AndroratServer/bin:src/api/*:src/InOut/bin", "server.Server"]
