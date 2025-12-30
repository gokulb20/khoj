# Jarvis Quick Start Guide

Your personal AI assistant running locally on M4 Mac.

---

## First Time Setup

### Option A: Automatic (Recommended)

Open Terminal and run:

```bash
cd /path/to/khoj
./scripts/setup-jarvis-mac.sh
```

This will:
1. Install Docker Desktop (if needed)
2. Install Ollama (if needed)
3. Download the AI model
4. Start Jarvis

### Option B: Manual

1. **Install Docker Desktop**
   ```bash
   brew install --cask docker
   ```
   Open Docker Desktop and wait for it to start.

2. **Install Ollama**
   ```bash
   brew install ollama
   ```

3. **Download AI Model**
   ```bash
   ollama pull llama3.2
   ```

4. **Start Ollama**
   ```bash
   ollama serve
   ```
   (Keep this terminal open, or run in background)

5. **Start Jarvis**
   ```bash
   cd /path/to/khoj
   docker compose -f docker-compose.jarvis.yml up -d
   ```

6. **Open Jarvis**

   Go to: http://localhost:42110

---

## Daily Use

### Start Jarvis

```bash
# Start Ollama (if not running)
ollama serve &

# Start Jarvis containers
docker compose -f docker-compose.jarvis.yml up -d
```

Then open: http://localhost:42110

### Stop Jarvis

```bash
docker compose -f docker-compose.jarvis.yml down
```

### View Logs

```bash
docker compose -f docker-compose.jarvis.yml logs -f server
```

---

## Airplane Test (Offline Verification)

1. Turn OFF WiFi
2. Open http://localhost:42110
3. Ask Jarvis a question
4. Upload a document
5. Search for something in that document

If all steps work: Jarvis is fully offline-capable.

---

## Admin Access

- **URL:** http://localhost:42110/server/admin
- **Email:** admin@jarvis.local
- **Password:** jarvis_admin_2024

---

## Troubleshooting

### "Cannot connect to Docker"
Open Docker Desktop app and wait for it to start.

### "Ollama not responding"
```bash
# Check if Ollama is running
pgrep ollama

# If not, start it
ollama serve
```

### "Model not found"
```bash
ollama pull llama3.2
```

### Jarvis is slow
Your M4 can handle 7B parameter models well. If using larger models, expect slower responses.

Recommended models for M4 Mac:
- `llama3.2` (default, good balance)
- `mistral` (fast, good quality)
- `phi4` (Microsoft, efficient)

To switch models:
```bash
ollama pull mistral
```
Then update `KHOJ_DEFAULT_CHAT_MODEL=mistral` in docker-compose.jarvis.yml

---

## What's Running

```
Your Mac
├── Browser (http://localhost:42110)
│
├── Docker
│   ├── Jarvis Server (port 42110)
│   ├── PostgreSQL Database
│   └── Code Sandbox
│
└── Ollama (port 11434)
    └── llama3.2 model
```

All data stays on your Mac. Nothing goes to the cloud.
