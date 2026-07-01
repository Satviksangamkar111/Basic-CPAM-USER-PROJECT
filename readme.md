# User Capture App

A simple SAP CAP (CAPM) project that captures basic user details and passes them to the service (`srv`) layer.

## Structure

File or Folder | Purpose
---------|----------
`db/schema.cds` | `Users` entity: `firstName`, `lastName`, `email`, `phone`
`db/data/` | seed data (CSV) loaded on first deploy
`db/user-capture.db` | persistent SQLite database (generated, not source)
`srv/user-service.cds` | exposes `Users` at `/user/Users`, plus UI annotations for the Fiori preview
`srv/user-service.js` | service handler — logs each captured user on `CREATE`

## Getting Started

```bash
npm install
npx cds watch
```

This starts the service at `http://localhost:4004`. The database persists to `db/user-capture.db`, so data survives restarts. If you ever delete that file, run `npx cds deploy` once to recreate it from the seed CSV.

## Testing the service

Sample requests are in [`srv/user-service.http`](srv/user-service.http) (use the VS Code REST Client extension, or the commands below).

**Get all users**
```powershell
Invoke-RestMethod -Uri "http://localhost:4004/user/Users"
```

**Create a user**
```powershell
Invoke-RestMethod -Method Post -Uri "http://localhost:4004/user/Users" -ContentType "application/json" -Body '{"firstName":"Jane","lastName":"Doe","email":"jane@example.com","phone":"555-1234"}'
```

**Update a user** (replace `<ID>` with a value from the GET response)
```powershell
Invoke-RestMethod -Method Put -Uri "http://localhost:4004/user/Users(<ID>)" -ContentType "application/json" -Body '{"firstName":"Jane","lastName":"Doe","email":"jane@example.com","phone":"555-9999"}'
```

A successful `CREATE` also logs `User captured: <firstName> <lastName> <email>` in the `cds watch` terminal, confirming the request passed through the `srv` handler.

## Fiori Preview

Open `http://localhost:4004/$fiori-preview/UserService/Users` in a browser to see a generated list UI of captured users.

## Learn More

<https://cap.cloud.sap>
