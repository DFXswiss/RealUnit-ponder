FROM node:24.24.0-alpine

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci

# Set after the install so a new commit keeps the cached dependency layer
ARG COMMIT_HASH=public
ENV COMMIT_HASH=${COMMIT_HASH}

# Copy source code
COPY . .

# Expose port
EXPOSE 42069

# Start ponder
CMD ["sh", "-c", "npx ponder start --schema schema-${COMMIT_HASH}"]