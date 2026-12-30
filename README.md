# SISTEMA MANEJAMENTU VEIKULU SECOMS

Sistema web ofisiál ba Sekretaria de Estadu Komunikasaun Sosiál (SECOMS) - Repúblika Demokrátika de Timor-Leste, hodi maneja, rejista, no monitoriza movimentu kareta estadu nian, pedidu utilizasaun husi funsionáriu, no manutensaun ofisina.

---

## 1. Vizaun Jerál & Rekizitu Prinsipál

- **Lian & Interface**: 100% uza lian Tetun ne'ebé naturál no konsistente.
- **Títulu Ofisiál**: `SISTEMA MANEJAMENTU VEIKULU SECOMS`
- **Design & Visual**: Estilu eskritóriu governu ne'ebé moos, profisionál, la uza emoji ka animasaun arbiru, no responsivu ba laptop no telemovel.
- **Página Entrada**: `index.html` maka odamatan entrada; vizitadór ne'ebé seidauk halo login sei automatikamente enkaminha ba pájina `/login`.
- **Login Úniku & Hak Akses**: Formuláriu login ida de'it ba Administrador no Funsionáriu. Papél (role) la hili husi formuláriu, maibé determina direta husi servidór no database.
- **Arkitetura S.O.L.I.D**: Separasaun klaru entre Route/Controller, Service, Repository, no Database Client.

---

## 2. Arkitetura & Teknolojia

- **Frontend**: React 18 + TypeScript + Vite + Tailwind CSS.
- **Backend**: Node.js + Express + TypeScript.
- **Database & ORM**: Prisma ORM (suporta SQLite ba ambiente dezenvolvimentu no PostgreSQL ba produsaun server).
- **Seguransa**:
  - Hash password uza `bcryptjs`.
  - Autentikasaun uza JWT (JSON Web Token) ho tempu expira.
  - Rate limiting ba login atu prevene brute-force attack.
  - Xave konta temporáriu se sala password to'o dala 5.
  - Audit Trail (Rastreiu Atividade) ne'ebé grava sé maka halo mudansa dadus, oras, no IP.

---

## 3. Estrutura Pasta Projetu

```text
SISTEMA AUTOCAR SECOMS/
├── client/                     # Frontend React + TypeScript + Vite
│   ├── index.html              # Entrada prinsipal HTML
│   ├── src/
│   │   ├── api/client.ts       # HTTP client ho JWT token
│   │   ├── components/         # Komponente UI (Navbar, Sidebar, StatCard, StatusBadge, Modal, Alert)
│   │   ├── context/AuthContext # Estatus login & autorizasaun
│   │   ├── pages/              # Dashboard, Kareta, Pedidu, Manutensaun, Utilizadór, Audit
│   │   └── types/              # TypeScript interfaces
│   └── vite.config.ts
├── prisma/
│   ├── schema.prisma           # Prisma Database Schema
│   └── seed.ts                 # Script seed inicial ho admin no dadus demo
├── scripts/
│   ├── create-admin.ts         # Bootstrap admin account via CLI
│   ├── backup-db.ts            # Backup báziku database
│   └── clear-demo.ts           # Hamoos dadus ezemplu (demo)
├── src/                        # Backend Node.js + TypeScript
│   ├── config/                 # Database Prisma & Env configuration
│   ├── controllers/            # Controller layer (HTTP handling)
│   ├── middlewares/            # Auth JWT, Admin Guard, Rate Limiter, Error Handler
│   ├── repositories/           # Data access layer (S.O.L.I.D)
│   ├── routes/                 # API Routes (/api/auth, /api/kareta, /api/pedidu, etc.)
│   ├── services/               # Business logic & conflict detection
│   └── index.ts                # Express Server & Static File Server
├── .env.example                # Ezemplu variavel ambiente
├── package.json                # Root scripts & dependencies
└── tsconfig.server.json
```

---

## 4. Pasu atu Instala & Hala'o Sistema

### Rekizitu Pré-Instalasaun
- **Node.js**: Versaun LTS v20.x ka v22.x (la presiza Python).
- **npm**: Versaun 10.x ka liu.

### Pasu 1: Instala Dependénsia
Iha pasta raiz projetu:
```bash
npm install
npm --prefix client install
```

### Pasu 2: Konfigura Variavél Ambiente (.env)
Kopia ficheiru `.env.example` sai `.env`:
```bash
cp .env.example .env
```
Ajusta valor sira tuir presiza (ezemplu: `PORT=5000`, `JWT_SECRET`, etc.).

### Pasu 3: Sincroniza Database (Prisma)
Gera Prisma Client no sincroniza tabela sira ba database:
```bash
npm run db:push
```

### Pasu 4: Inisializa Konta Administrador
Ita-boot bele uza komandu CLI interativu atu kria admin ho seguru:
```bash
npm run create-admin
```
Ka bele hala'o seeding padraun:
```bash
npm run db:seed
```

---

## 5. Kredensiál Inisiál ba Teste

Bainhira hala'o `npm run db:seed`:
- **Administrador**:
  - Username: `admin.secoms`
  - Password: `SecOmsAdmin#2026!`
  - Papél: `admin` (Direitu tomak atu rejista kareta, aprova pedidu, maneja utilizadór, haree audit trail).
- **Funsionáriu Padraun**:
  - Username: `funsionariu.secoms`
  - Password: `Funsionariu#2026!`
  - Papél: `user` (Bele haree lista kareta no submete pedidu utilizasaun).

---

## 6. Komandu atu Hala'o Sistema

### A. Modo Dezenvolvimentu (Development)
Hala'o backend no frontend hamutuk ho live-reload:
```bash
npm run dev
```
- Frontend ativu iha: `http://localhost:5173`
- Backend API ativu iha: `http://localhost:5000`

### B. Modo Produsaun (Production Build & Run)
Kria build otimizadu ba frontend no backend, no hala'o servidór unifikadu:
```bash
npm run build
npm start
```
- Sistema kompletu sei ativu iha: `http://localhost:5000`
- Abertura direta ba `http://localhost:5000/` sei loke kedas pájina Login se utilizadór seidauk tama.

---

## 7. Funsionalidade Prinsipál

### 1. Painél Prinsipál (Dashboard)
- Títulu: **SISTEMA MANEJAMENTU VEIKULU SECOMS**
- Kontajen bazeia ba dadus loloos iha database:
  1. **Total Kareta Ativu**
  2. **Kareta Nebe Free** (Disponível)
  3. **Kareta Nebe Uja Hela**
  4. **Kareta Nebe Manutensaun Hela**
- Balansu Matemátika: `Total Kareta Ativu = Free + Uza Hela + Manutensaun`.
- Kareta arkivadu la konta iha kareta ativu.
- Lista kareta foun no mudansa estadu foun (istóriku).

### 2. Dadus Kareta
- Formuláriu **"Rejista Kareta Foun"** (Plaka úniku & obrigatóriu, Marka, Modelu, Tinan, Kilometrajen, Estadu inisiál, Nota).
- Buka tuir plaka, marka, modelu.
- Filtru tuir estadu (Disponível, Uza Hela, Iha Manutensaun).
- Muda estadu kareta ho nota justifikasaun.
- **Arkiva Kareta**: Kareta ne'ebé iha ona istóriku utilizasaun ka manutensaun labele hamos permanente atu mantein integridade dadus; uza asaun Arkiva.

### 3. Pedidu Utilizasaun & Detesaun Konflitu (Overlap)
- Funsionáriu submete pedidu ho data/oras hahú no remata, destinu, no objetivu.
- **Detesaun Konflitu**: Sistema impede automatikamente pedidu ba kareta ne'ebé oráriu xoke (overlap) ho pedidu seluk ne'ebé hetan ona aprovasaun.
- Administrador bele Aprova ka Rejeita (ho razaun klaru).
- Asaun **"Sai"**: bainhira kareta hahú viajen, rejista kilometrajen sai no estadu kareta automatikamente muda ba **"Uza Hela"**.
- Asaun **"Tama"**: bainhira kareta fila fali, rejista kilometrajen fila no nota entrega, no estadu kareta automatikamente fila ba **"Disponível"**.

### 4. Manutensaun & Reparasaun
- Rejista manutensaun (data, tipu hanesan troka mina, troka pneu, ofisina, kustu, no deskrisaun).
- Estadu kareta automatikamente muda ba **"Iha Manutensaun"**.
- Konklui manutensaun: rejista data remata no kareta automatikamente disponivel fali.

### 5. Maneja Utilizadór & Hak Akses
- Admin bele kria konta foun, edita dadus, troka password, no ativa/desativa konta.
- Seguransa atu prevene admin desativa nia an rasik.

### 6. Rastreiu & Audit Trail
- Grava automatikamente atividade hotu: sé maka halo login, rejista kareta, aprova pedidu, muda estadu, no oráriu loloos.

---

## 8. Hamoos Dadus Ezemplu (DEMO)

Dadus ezemplu hotu ne'ebé kria husi seeder marka ho `[DADOS DEMO]`. Bainhira atu halo utilizasaun ofisiál iha eskritóriu SECOMS, hamoos dadus demo ho fasil liuhusi komandu:
```bash
npm run db:clear-demo
```

---

## 9. Backup Database

Halo backup seguru ba database dev.db ho timestamp iha pasta `backups/`:
```bash
npm run backup-db
```

---

## 10. Matadalan Deployment ba Servidór SECOMS

### Opsaun 1: Uza SQLite
1. Kopia projetu ba servidór (Linux Ubuntu/Debian ka Windows Server).
2. Instala Node.js LTS.
3. Exekuta `npm install && npm run build`.
4. Uza **PM2** atu asegura servidór la'o nafatin iha background:
   ```bash
   npm install -g pm2
   pm2 start dist-server/index.js --name "secoms-autocar"
   pm2 save
   pm2 startup
   ```

### Opsaun 2: Uza PostgreSQL ba Servidór Sentrál
1. Iha `prisma/schema.prisma`, troka datasource provider:
   ```prisma
   datasource db {
     provider = "postgresql"
     url      = env("DATABASE_URL")
   }
   ```
2. Iha `.env`, preenxe URL koneksaun PostgreSQL:
   ```env
   DATABASE_URL="postgresql://utilizador:password@localhost:5432/secoms_autocar?schema=public"
   ```
3. Exekuta migrasaun:
   ```bash
   npx prisma migrate deploy
   ```

### Konfigurasaun Nginx Reverse Proxy (Ezemplu)
```nginx
server {
    listen 80;
    server_name autocar.secoms.gov.tl;

    location / {
        proxy_pass http://127.0.0.1:5000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
```

---
*Dezenvolvidu ba Sekretaria de Estadu Komunikasaun Sosiál (SECOMS) - Timor-Leste.*
