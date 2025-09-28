# Demo APK Application - Documentation

## Login Credentials

For demonstration purposes, the application uses static credentials for different roles:

| Role | Username | Password |
|------|----------|----------|
| Administrator | admin | admin123 |
| Teacher | teacher | teacher123 |
| Parent | parent | parent123 |
| Student | student | student123 |

## Modules Overview

### 1. Admin Panel
- Dashboard with analytics
- Student management
- Teacher management
- Class setup
- Timetable creation
- Circulars and announcements

### 2. Student Management
- Student profiles with personal and academic information
- Attendance tracking (Present/Absent/Late)
- Report cards and performance analytics
- Certificate generator preview

### 3. Teacher & Staff Management
- Teacher profiles with qualifications and subjects
- Leave request/approval flow
- Workload assignment with timetable
- Payroll information and salary slips

### 4. Academics & Classes
- Subject and class schedule module
- Interactive timetable view
- Homework/assignments management
- Online exam feature with MCQ quizzes
- Report card auto-generation

### 5. Fees & Finance Management
- Fee payment flow (UI only)
- Invoice and receipt generation
- Fee structure and reports
- Notification system for fee reminders

### 6. Parent Portal
- Student dashboard (attendance, grades, fees)
- Messaging system with teachers
- Real-time notifications
- Online payment option (UI only)

### 7. Student Portal
- Personal dashboard
- Timetable, homework, and exam schedule
- Attendance history with graphical view
- Messaging/communication with teachers
- Study materials access
- Online exam participation

## Technical Information

### Framework
- Flutter for cross-platform development

### Supported Platforms
- Android 8.0 and above
- Responsive layouts for both mobile and tablet

### Data Storage
- Local storage for demo purposes
- Sample/dummy data for all modules

### UI Design
- Material Design components
- Modern flat UI
- Consistent design across all modules

## Building the Application

To generate a signed APK for demo testing:
```bash
flutter build apk --release
```

The generated APK will be located in `build/app/outputs/flutter-apk/app-release.apk`.