# Use a lightweight official Node.js base image (Alpine for smaller size)
FROM node:18-alpine

# Set the working directory inside the container
WORKDIR /app

# Copy package.json first (for caching dependencies during builds)
COPY package.json .

# Install production dependencies (skip dev deps for smaller image)
RUN npm install --production

# Copy the application code
COPY src/ ./src/

# Expose the port the app will run on
EXPOSE 3000

# Command to run when the container starts
CMD ["npm", "start"]