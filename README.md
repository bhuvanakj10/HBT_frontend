# HBT Timesheet Application

A Flutter-based Employee Timesheet Management application with a FastAPI backend.

## 1. Setup Steps

### Prerequisites

- Flutter SDK
- Dart SDK
- Python 3.9+
- FastAPI backend

### Frontend Setup

1. Open the Flutter project folder.

2. Install dependencies:

```bash
flutter pub get
Make sure the FastAPI backend is running at:
http://127.0.0.1:8000
Run the Flutter application:
flutter run
For Chrome:
flutter run -d chrome
2. Architecture Overview
The application uses a simple Flutter + FastAPI architecture.
+----------------------+
|     Flutter UI       |
| Login / Timesheet    |
| Report / Navigation  |
+----------+-----------+
           |
           | HTTP REST API
           |
+----------v-----------+
|       FastAPI        |
|       Backend        |
+----------+-----------+
           |
           | SQLAlchemy
           |
+----------v-----------+
|       SQLite         |
|      Database        |
+----------------------+
i.Frontend
- Flutter handles:
- Login UI
- Timesheet entry
- Job code selection
- Weekly hours
- Timesheet report
- Navigation and UI validation
ii.Backend
- FastAPI handles:
- Job codes
- Timesheet data
- Weekly date calculation
- Saving and retrieving timesheets
- Working-hour validation
3. Assumptions

1.The application uses a default employee for the current implementation.

2.Login is currently a UI-level validation and does not use backend authentication.

3.The application uses predefined job codes for demonstration.

4. Monday is considered the first day of the week.

5.A maximum of 24 working hours is allowed per day.

6.The frontend is configured to communicate with the local FastAPI server at http://127.0.0.1:8000.

7.The application is intended to support Flutter Web and Android.
