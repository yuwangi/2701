FROM node:18-alpine

WORKDIR /app

# Configure npm registry for speed in China
RUN npm config set registry https://registry.npmmirror.com

# Copy project files from repo/ directory
COPY repo/package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the source code
COPY repo/ .

# The application uses the PORT environment variable
ENV PORT=32701

# Expose the non-standard port
EXPOSE 32701

# Start the application
CMD ["npm", "start"]
