# Use a lightweight Linux base image with wget and unzip installed
FROM alpine:latest

# Install required packages: wget, unzip, bash
RUN apk add --no-cache wget unzip bash

# Download ngrok ARM64 binary, unzip, and set permissions
RUN wget https://bin.equinox.io/c/4VmDzA7iaHb/ngrok-stable-linux-arm64.zip && \
    unzip ngrok-stable-linux-arm64.zip && \
    chmod +x ngrok && \
    rm ngrok-stable-linux-arm64.zip

# Set environment variable for ngrok authtoken
ENV NGROK_AUTHTOKEN=3GMKTcTBg5vjDRzQGwqS3dMIBi1_4q39ACj4wDpuAZ7Xw7hno

# Configure ngrok with authtoken
RUN ./ngrok authtoken $NGROK_AUTHTOKEN

# Expose port 3388 (optional, for clarity)
EXPOSE 3388

# Run ngrok TCP on port 3388
CMD ["./ngrok", "tcp", "3388"]
