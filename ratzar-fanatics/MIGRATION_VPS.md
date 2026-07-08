# Guide de Migration VPS (Node.js & PostgreSQL natif)

Ce projet est entièrement compatible avec un hébergement sur un **VPS (Virtual Private Server)** avec une base de données **PostgreSQL** standard (auto-hébergée ou gérée), sans aucune dépendance obligatoire à Supabase.

---

## 🚀 Fonctionnalités prêtes pour le VPS

1. **Base de données PostgreSQL standard** : Connectez l'application directement à n'importe quelle instance PostgreSQL via la variable `DATABASE_URL`.
2. **Stockage Local des Images** : En mode VPS, les fichiers images téléchargés (logos, bannières, images produits) sont enregistrés localement dans un dossier `/uploads` persistant sur votre VPS et servis de manière optimale de façon statique via l'application.
3. **Temps Réel natif (SSE)** : Les notifications de commande en temps réel sur la partie d'administration fonctionnent grâce à un système performant de Server-Sent Events (SSE) géré de manière autonome par le serveur Express, sans avoir besoin d'un service WebSocket tiers externe.

---

## 🛠️ Option 1 : Déploiement Manuel sur le VPS

### 1. Prérequis
- Un serveur VPS (Ubuntu / Debian de préférence)
- **Node.js v18+** et **npm** installés
- **PostgreSQL 14+** installé et configuré

### 2. Configuration de la base de données
1. Connectez-vous à votre instance PostgreSQL.
2. Créez une nouvelle base de données (ex: `boutique_db`).
3. Exécutez le script SQL d'initialisation fourni dans le fichier `/supabase_schema.sql` sur cette nouvelle base de données pour créer toutes les tables, contraintes et index requis.

### 3. Installation et Configuration
Clonez le code du projet sur votre VPS, puis créez un fichier `.env` à la racine :

```env
# URL de connexion directe à votre PostgreSQL VPS
DATABASE_URL="postgresql://utilisateur:motdepasse@localhost:5432/boutique_db"

# Token du bot Telegram obtenu auprès de @BotFather
TELEGRAM_BOT_TOKEN="votre-token-de-bot"

# Votre identifiant numérique Telegram (ex: 12345678)
ADMIN_TELEGRAM_ID="votre-id-telegram"

# Identifiant gérant (sans le @) pour rediriger les clients
VITE_ORDER_MANAGER_USERNAME="nom_utilisateur_gerant"

# URL de l'application (requise pour les webhooks Telegram si configuré)
APP_URL="https://votre-domaine.com"
```

*Remarque : Les variables `SUPABASE_URL` et `SUPABASE_ANON_KEY` ne sont plus nécessaires lorsque `DATABASE_URL` est renseigné.*

### 4. Build et Lancement de l'application
Exécutez les commandes suivantes dans le dossier du projet :

```bash
# 1. Installer les dépendances
npm install

# 2. Compiler l'application React
npm run build

# 3. Démarrer le serveur Node.js en production
NODE_ENV=production npm run dev
```

Pour s'assurer que l'application tourne en tâche de fond, il est fortement conseillé d'utiliser un gestionnaire de processus comme **PM2** :
```bash
# Installer PM2 globalement
npm install -g pm2

# Lancer l'application avec PM2
pm2 start server.ts --interpreter npx --name "telegram-shop-bot"

# Enregistrer PM2 pour qu'il redémarre au reboot du serveur
pm2 save
pm2 startup
```

---

## 🐳 Option 2 : Déploiement ultra-rapide avec Docker (Recommandé)

Si Docker et Docker Compose sont installés sur votre VPS, vous pouvez lancer l'intégralité du système (Serveur d'application + base de données PostgreSQL) en une seule commande.

### 1. Créez un fichier `Dockerfile` à la racine du projet :
```dockerfile
FROM node:20-slim AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM node:20-slim
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/server.ts ./server.ts
COPY --from=builder /app/tsconfig.json ./tsconfig.json
# Installer tsx globalement ou comme dépendance de production pour lancer server.ts
RUN npm install -g tsx

EXPOSE 3000
CMD ["tsx", "server.ts"]
```

### 2. Créez un fichier `docker-compose.yml` à la racine :
```yaml
version: '3.8'

services:
  app:
    build: .
    ports:
      - "3000:3000"
    environment:
      - DATABASE_URL=postgresql://postgres:mysecurepassword@db:5432/boutique_db
      - TELEGRAM_BOT_TOKEN=votre_token_bot_ici
      - ADMIN_TELEGRAM_ID=votre_id_telegram_ici
      - VITE_ORDER_MANAGER_USERNAME=nom_utilisateur_gerant
      - APP_URL=https://votre-domaine.com
      - NODE_ENV=production
    volumes:
      - uploads_data:/app/uploads
    depends_on:
      db:
        condition: service_healthy

  db:
    image: postgres:15-alpine
    environment:
      - POSTGRES_USER=postgres
      - POSTGRES_PASSWORD=mysecurepassword
      - POSTGRES_DB=boutique_db
    ports:
      - "5432:5432"
    volumes:
      - pg_data:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U postgres"]
      interval: 10s
      timeout: 5s
      retries: 5

volumes:
  pg_data:
  uploads_data:
```

### 3. Lancez le tout :
```bash
docker-compose up -d --build
```
*Le dossier `/app/uploads` est automatiquement persisté dans un volume Docker nommé `uploads_data`, garantissant que vos images produits et bannières ne sont jamais perdues lors des mises à jour du conteneur.*

---

## 🔒 Configuration Reverse Proxy Nginx (Essentiel)

Si vous utilisez un serveur **Nginx** en amont comme reverse proxy sur votre VPS (avec ou sans SSL), vous devez configurer Nginx pour autoriser le streaming en temps réel (SSE) sans mémoire tampon (buffering), sinon le panneau d'administration restera bloqué en chargement.

Ajoutez cette configuration dans votre bloc `location` de Nginx :

```nginx
server {
    listen 80;
    server_name votre-domaine.com;

    # Configuration standard
    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
        
        # ⚠️ CRUCIAL POUR LE TEMPS RÉEL (SSE) SUR VPS :
        # Désactive la mise en mémoire tampon de Nginx pour permettre le streaming instantané
        proxy_buffering off;
        proxy_read_timeout 24h;
        proxy_send_timeout 24h;
    }
}
```
