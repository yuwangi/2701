FROM node:18-slim

# Set working directory
WORKDIR /app

# Configure npm mirror for speed
RUN npm config set registry https://registry.npmmirror.com

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy application code
COPY . .

# Environment variables
# Use a non-standard port as per manual requirement (32701)
ENV PORT=32701
ENV DB_PATH=/app/database.sqlite
ENV NODE_ENV=production

# Expose port
EXPOSE 32701

# The application automatically syncs the SQLite database on startup
# via sequelize.sync() in src/app.js

# Start command
CMD ["npm", "start"]
