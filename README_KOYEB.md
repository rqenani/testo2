# Koyeb Monolith (FE + BE në një container)

- **Çfarë bën**: Ngre FastAPI dhe shërben frontend-in (folderi `static`) nga i njëjti app.
- **Hapat**:
  1. Repo në GitHub (me këtë `Dockerfile` në rrënjë, krah `qenani_client_db_app/`).
  2. Koyeb → Create Service → From Git → Deploy.
  3. Shto environment vars sipas nevojës (`CLIENTS_DB_PATH`, `SECRET`, etj.).

> Koyeb free instance: 512MB RAM/0.1 vCPU. Përdoret mirë për monolith të vogla.
