# Use an official Node.js runtime as a parent image
FROM node:22-alpine

# Set the working directory in the container
WORKDIR /src

# Copy package.json and install dependencies
COPY unifaq-backend/package.json ./
RUN npm install

# Copy the rest of the application code
COPY unifaq-backend/ .
# Command to run the application
CMD [ "npm", "start" ]

# Expose the container port to the host
EXPOSE $NODE_DOCKER_PORT