# Use official Node.js image
FROM node:18-alpine

# Set working directory inside container
WORKDIR /app

# Copy package files first (best practice for caching)
COPY app/package*.json ./

# Install dependencies
RUN npm install

# Copy application source code
COPY app/ .

# Expose application port
EXPOSE 3000

# Start the application
CMD ["node", "app.js"]

