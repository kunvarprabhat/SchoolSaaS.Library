# SchoolSaaS Library

Books catalogue, issue/return, fines & inventory

- **Package**: `school_saas_library`
- **Allowed Roles**: `librarian, schoolAdmin`
- **Shared Core**: `../packages/school_core`
- **Backend API**: `SchoolWeb_Api` (configured via `.env` → `API_BASE_URL`)

## Included Modules
- **Books** — Books catalogue management (`ApiEndpoints.libraryBooks`)
- **Issue / Return** — Issued books & returns (`ApiEndpoints.libraryIssuedBooks`)
- **Fines** — Overdue fine management (`ApiEndpoints.libraryFines`)
- **Inventory** — RFID kiosk & stock status (`ApiEndpoints.libraryKiosk`)

## Run Commands
```bash
flutter create --platforms=android,ios .
flutter pub get
flutter run
```
