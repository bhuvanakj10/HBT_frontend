# HBT Timesheet Application

A simple Employee Timesheet Management application built using Flutter for the frontend and FastAPI with SQLite for the backend.

## Technologies Used

### Frontend
- Flutter
- Dart

### Backend
- Python
- FastAPI
- SQLAlchemy
- Pydantic

### Database
- SQLite

---

# 1. Setup Steps

## Prerequisites

Make sure the following are installed:

- Flutter SDK
- Python 3.9 or above
- Git
- A web browser or Android emulator/device

---

## Backend Setup

### Step 1: Navigate to the backend folder

```bash
cd backend
Step 2: Create a virtual environment
Windows:
python -m venv venv
Activate it:
venv\Scripts\activate
For macOS/Linux:
python3 -m venv venv
source venv/bin/activate
Step 3: Install dependencies
pip install fastapi uvicorn sqlalchemy pydantic
Step 4: Start the FastAPI server
If the backend file is named main.py:
uvicorn main:app --reload
The API will be available at:
http://127.0.0.1:8000
FastAPI Swagger API documentation:
http://127.0.0.1:8000/docs
The SQLite database file timesheet.db will be created automatically when the backend starts.
2. Frontend Setup
Step 1: Navigate to the Flutter project
cd frontend
Step 2: Install Flutter dependencies
flutter pub get
Step 3: Run the application
For Chrome:
flutter run -d chrome
For Android:
flutter run
Make sure the backend server is running before using the application.
3. Architecture Overview
The application follows a simple client-server architecture.
+-----------------------+
|     Flutter UI        |
|      Frontend         |
+-----------+-----------+
            |
            | HTTP REST API
            |
+-----------v-----------+
|      FastAPI          |
|       Backend         |
+-----------+-----------+
            |
            | SQLAlchemy
            |
+-----------v-----------+
|       SQLite          |
|      Database         |
+-----------------------+
i.Frontend
The Flutter application provides the user interface for:
Viewing the weekly timesheet
Selecting dates
Selecting job codes
Entering working hours
Calculating weekly hours
Saving timesheet data
Filtering current and previous week timesheets
The frontend communicates with the backend through REST APIs.
ii.Backend
The FastAPI backend handles:
Job code management
Timesheet creation
Timesheet updates
Timesheet retrieval
Weekly date calculation
Current week / last week filtering
Daily working-hour validation
Database
SQLite is used as the database.
The database contains the following main tables:
Employees
Stores employee information.
  EmployeeID
  Name
  Jobs
Stores available job codes.
  JobID
  JobCode
  JobDescription
Timesheets
Stores weekly timesheet information.
TimesheetID
EmployeeID
WeekStartDate
Timesheet Entries
Stores individual daily working-hour entries.
EntryID
TimesheetID
JobID
Date
Hours
4. API Endpoints
Get Jobs
GET /jobs
Returns all available job codes.
Create Job
POST /jobs
Creates a new job code.
Calculate Week Dates
GET /week/{date}
Calculates the Monday start date and seven dates for the selected week.
Example:
GET /week/2026-08-13
Get Timesheet
GET /timesheet?employee_id=1&week_start_date=2026-08-10
Returns the timesheet entries for the selected employee and week.
Filter Timesheets
GET /timesheets/filter?filter_type=current_week&employee_id=1
Supported filters:
current_week
last_week
Save Timesheet
POST /timesheet
Creates or updates a timesheet.
The API validates that the total working hours for a single date do not exceed 24 hours.
Update Timesheet
PUT /timesheet
Updates an existing timesheet.
5. Assumptions

The following assumptions were made while implementing the application:
1.A default employee is created automatically when the backend starts for the first time.
2.The default employee ID is 1.
3.The application currently supports a single default employee.
4.Job codes are stored in the database and can be retrieved through the API.
5.Each timesheet belongs to one employee and one week.
6.Monday is considered the first day of the week.
7.A week contains seven days from Monday to Sunday.
8.Working hours for a single date cannot exceed 24 hours.
9.Hours can be entered as decimal values,such as 7.5 to 8.0
10.Saving a timesheet replaces the existing entries for that particular employee and week.
11.SQLite is used for simplicity and local development.
12.Authentication and authorization are not implemented because they were outside the scope of the assignment.
13.The backend currently uses CORS configuration that allows requests from all origins for development purposes.
14.The application is designed to work on Android and web platforms supported by Flutter.
