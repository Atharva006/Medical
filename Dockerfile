# Use Node.js official image
FROM node:18-alpine

# Set working directory
WORKDIR /app

# Copy package.json if you have it (optional)
# COPY package*.json ./
# RUN npm install

# Install json-server globally
RUN npm install -g json-server

# Copy all files into container
COPY . .

# Expose port 3000
EXPOSE 3000

# Run json-server with db.json and static files
CMD ["json-server", "--watch", "db.json", "--static", "."]
