# This is Dockerfile. It consists of multiple stages
# Stage-1: Build Stage
FROM node:20-alpine AS builder
# Set the working directory
WORKDIR /app
# Copy the package files and install dependencies
COPY package.json package-lock.json ./
RUN npm install
# Copy the source application code
COPY . .
# Run the build command
RUN npm run build

# Stage-2: Production Stage
FROM node:20-alpine AS production
# Set working directory
WORKDIR /app
# Copy the files created in build stage
COPY --from=builder /app/package.json ./
COPY --from=builder /app/package-lock.json ./
COPY --from=builder /app/dist/index.js ./index.js
COPY --from=builder /app/node_modules ./node_modules
EXPOSE 3000
CMD ["node", "index.js"]
