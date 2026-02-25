# Dockerfile pentru Next.js (simplu pentru începători)
FROM node:20-alpine

WORKDIR /app

# Copiază package.json și instalează dependințe
COPY package*.json ./
RUN npm install

# Copiază tot codul
COPY . .

# Build aplicația
RUN npm run build

# Pornește în modul production
EXPOSE 3000
CMD ["npm", "start"]
