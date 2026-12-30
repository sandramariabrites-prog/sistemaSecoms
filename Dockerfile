FROM node:22-bookworm-slim

WORKDIR /app

RUN apt-get update \
  && apt-get install -y --no-install-recommends openssl ca-certificates \
  && rm -rf /var/lib/apt/lists/*

COPY package*.json ./
RUN npm ci

COPY client/package*.json ./client/
RUN npm --prefix client ci

COPY . .

# Prisma needs a datasource URL while generating the client during the image build.
ENV DATABASE_URL=file:/tmp/secoms-generate.db
RUN npm run db:generate && npm run build

RUN mkdir -p /data /app/uploads

ENV NODE_ENV=production
ENV PORT=5000

EXPOSE 5000

CMD ["sh", "-c", "npx prisma db push && npm run bootstrap-admin && npm start"]
