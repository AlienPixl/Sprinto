FROM node:22-alpine AS base

LABEL org.opencontainers.image.title="Sprinto" \
      org.opencontainers.image.description="Self-hosted planning poker with Jira Cloud, Active Directory and Microsoft Entra support" \
      org.opencontainers.image.url="https://github.com/AlienPixl/Sprinto" \
      org.opencontainers.image.source="https://github.com/AlienPixl/Sprinto" \
      org.opencontainers.image.vendor="AlienPixl"

WORKDIR /app

COPY app/package.json app/package-lock.json* ./
RUN npm install

COPY app/ ./
COPY assets ./assets
RUN npm run build

EXPOSE 3000

CMD ["npm", "start"]
