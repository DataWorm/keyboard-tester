FROM node:18

# Install Wine for Windows builds (optional, comment out if only building for Linux)
RUN dpkg --add-architecture i386 && \
    apt-get update && \
    apt-get install -y wine wine32 wine64

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy source files
COPY . .

# Build the app
CMD ["npm", "run", "build:all"]
