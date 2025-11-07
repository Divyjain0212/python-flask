#!/bin/bash

# Build the Docker image
docker build -t my-flask-image .

# Run the Docker container based on the image
docker run -d -p 5000:5000 --name flask-app my-flask-image

echo "Wait 20s for application up!"
sleep 20

# Verify result
curl localhost:5000