# Diamond-Aevum — Server

Cartella dedicata esclusivamente allo sviluppo del backend e della sincronizzazione lato **Server**, separata dall'app mobile (`../mobile`) e dal client desktop (`../desktop`).

## Stato
- **Versione:** `0.0.0` (predisposta)
- **Architettura consigliata (ispirata ai progetti precedenti):** Python + FastAPI + SQLite (o PostgreSQL), REST API `/api/v1/*`, autenticazione JWT e sync offline-first self-hosted.

> Questa directory è progettata per vivere comodamente sia in questo monorepo sia, un domani, come repository Git indipendente (es. tramite `git subtree split`).
