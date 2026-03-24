# ZamID – Digital National Identity Prototype

This repository contains a prototype digital identity system that complements Zambia's National Registration Card (NRC) process.

## Project Structure

```text
.
├── backend/
│   ├── package.json
│   └── src/
│       ├── app.js
│       ├── server.js
│       ├── config/
│       ├── controllers/
│       ├── middleware/
│       ├── models/
│       ├── routes/
│       ├── services/
│       ├── utils/
│       ├── uploads/
│       └── views/public/
└── flutter_example/
    └── lib/
        ├── main.dart
        ├── models/
        ├── screens/
        ├── services/
        └── widgets/
```

## Backend Features (Node.js + Express + MongoDB)

### 1) Citizen Registration API
**Endpoint:** `POST /api/citizens/register`

Accepts multipart form data:
- `name`
- `nrc`
- `dateOfBirth` (ISO date)
- `portrait` (image)
- `nrcFront` (image)
- `nrcBack` (image)

Behavior:
- Validates required fields and formats.
- Rejects duplicate NRC numbers.
- Saves images to local upload storage.
- Stores public file paths in MongoDB.
- Generates QR code from the NRC and returns a digital ID object.

### 2) Digital Identity Generation
During registration, backend generates:
- Digital ID record from the user object
- QR Code data URI with the NRC encoded

Response includes:
- Name
- NRC number
- Portrait URL
- QR code data URI

### 3) Identity Verification API
**Endpoint:** `GET /api/citizens/verify/:nrc`

Returns:
- `VERIFIED` + identity payload when found
- `NOT_FOUND` if NRC is not registered

### 4) Institution Verification Portal
Open `http://localhost:4000/`.

Functions:
- Enter NRC number
- View identity info (name, NRC, portrait, verification status)

### 5) Admin Dashboard
Open `http://localhost:4000/admin`.

Protected by HTTP Basic Auth. Displays:
- All registered users
- Duplicate NRC registration attempts
- Registration statistics (total, recent 7-day registrations, duplicate count)

## MongoDB Schema

### User
- `id`
- `name`
- `nrc` (unique)
- `dateOfBirth`
- `portraitImage`
- `nrcFrontImage`
- `nrcBackImage`
- `qrCode`
- `createdAt`

### DuplicateAttempt (supporting admin analytics)
- `nrc`
- `attemptedName`
- `sourceIp`
- `createdAt`

## Security
- Basic authentication middleware for admin APIs/pages.
- Express validator for input checks.
- Unique index + duplicate checks for NRC enforcement.
- MIME type and size validation on image uploads.

## Run Locally

### Prerequisites
- Node.js 18+
- MongoDB running locally (or remote URI)

### Backend setup
```bash
cd backend
cp .env.example .env
npm install
npm run dev
```

Server starts on `http://localhost:4000` by default.

### Default basic auth credentials
From `.env`:
- Username: `admin`
- Password: `supersecret`

## API Quick Test (cURL)

```bash
curl -X POST http://localhost:4000/api/citizens/register \
  -F "name=Jane Citizen" \
  -F "nrc=123456/78/9" \
  -F "dateOfBirth=1996-04-18" \
  -F "portrait=@/path/to/portrait.jpg" \
  -F "nrcFront=@/path/to/front.jpg" \
  -F "nrcBack=@/path/to/back.jpg"
```

```bash
curl http://localhost:4000/api/citizens/verify/123456/78/9
```

## Flutter Example Screens
The `flutter_example/` folder provides sample UI flow:
1. Registration form screen
2. NRC image upload screen
3. Digital ID display screen (portrait + QR)

Run with:
```bash
cd flutter_example
flutter pub get
flutter run
```

> Update backend base URL in `flutter_example/lib/main.dart` for your emulator/device network.
