# SETAP-B

[![Documentation Status](https://readthedocs.org/projects/tutorial1-team7b/badge/?version=latest)](https://tutorial1-team7b.readthedocs.io/en/latest/)

A comprehensive pet health and wellness management system featuring a FastAPI backend and Flutter mobile frontend.

## Documentation

📚 **[Read the Documentation](https://tutorial1-team7b.readthedocs.io/en/latest/)**

## Quick Start

Run all backend commands from the **repository root**, not from inside `petsync_backend/`. The backend imports itself as the `petsync_backend` package, and the SQLite database (`petsync.db`) is created in whichever folder you run from.

### 1. Backend setup (first time only)

```bash
python3 -m venv petsync_backend/venv
source petsync_backend/venv/bin/activate
pip install -r petsync_backend/requirements.txt
```

The venv is not committed to git. Each developer creates their own.

### 2. Seed the database

```bash
source petsync_backend/venv/bin/activate
python -m petsync_backend.seed.seed_data
```

This creates a test account with four pets and two months of sample data:

- **Email:** `test@petsync.com`
- **Password:** `password123`

To reset to fresh data, delete the database and seed again:

```bash
rm -f petsync.db petsync.db-wal petsync.db-shm
python -m petsync_backend.seed.seed_data
```

### 3. Start the backend

```bash
source petsync_backend/venv/bin/activate
uvicorn petsync_backend.main:app --reload
```

The API runs at http://localhost:8000, and its interactive docs are at http://localhost:8000/docs. Leave this terminal open.

### 4. Start the frontend

In a second terminal:

```bash
cd frontend/maincode
flutter pub get
flutter run -d chrome
```

Use **Chrome** or an **Android emulator**. Web builds reach the backend at `localhost:8000`. All other builds use `10.0.2.2:8000`, which only works inside an Android emulator, so the macOS desktop build cannot log in.

### Troubleshooting

- **`command not found: python`**: the venv isn't active. Run `source petsync_backend/venv/bin/activate`. Your prompt should start with `(venv)`.
- **Login returns 401 / no data shows**: the database is empty or was seeded from a different folder. Re-run the seed step from the repository root.
- **Pasting commands with `#` comments fails in zsh**: run `setopt interactive_comments`, or paste the commands without the comments.

## Project Structure

- **petsync_backend/** - FastAPI REST API
- **frontend/maincode/** - Flutter mobile application
- **docs/** - Sphinx documentation

## Features

- User authentication and management
- Pet profile management
- Health record tracking
- Feeding schedule management
- Health reports and analytics
- Veterinarian contact management

## Contributing

See [Contributing Guide](docs/contributing.rst) for guidelines.

