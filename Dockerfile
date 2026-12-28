# Exact Node 24.24.0 per architecture from the official per-architecture images.
# Our images run on linux/arm64; the amd64 stage keeps the linux/amd64 build of
# build-push-docker.yml working. TARGETARCH is set by BuildKit (buildx).
FROM arm64v8/node:24.24.0-alpine AS node-arm64
FROM amd64/node:24.24.0-alpine AS node-amd64
FROM node-${TARGETARCH}

ARG COMMIT_HASH=public
ENV COMMIT_HASH=${COMMIT_HASH}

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