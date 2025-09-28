# Demo APK Application

A comprehensive prototype showcasing all key modules of a school management system without implementing full-scale production features.

## Features

This demo application includes:

1. **Role-based Access Control**
   - Admin (Super Admin / School Owner)
   - Teacher
   - Parent
   - Student

2. **Admin Panel**
   - Dashboard with analytics
   - Student enrollment & admission management
   - Teacher & staff management
   - Class & section creation
   - Timetable & scheduling
   - Circulars, notices, and announcements
   - Performance analytics

3. **Student Management**
   - Student profiles (personal, academic, attendance, fees, documents)
   - Attendance tracking
   - Grade book & report cards
   - Performance analytics
   - Certificates generation

4. **Teacher & Staff Management**
   - Teacher profiles & qualifications
   - Attendance & leave management
   - Workload & timetable assignment
   - Performance evaluation
   - Payroll & salary management

5. **Academics & Classes**
   - Curriculum & syllabus management
   - Class schedules & subject management
   - Digital lesson plans
   - Homework & assignments (upload, submit, evaluate)
   - Online examinations (MCQ, subjective, practical)
   - Auto grading & report generation

6. **Fees & Finance Management**
   - Online fee collection (UPI, Credit/Debit Card, Net Banking, Wallets)
   - Automated fee reminders via SMS/Email/WhatsApp
   - Fee structure
   - Expense tracking & financial reports
   - Receipt generation & digital invoices

7. **Parent Portal**
   - Parent login for real-time updates
   - Track student's attendance, grades & fees
   - Communication with teachers via chat/messages
   - Notifications for announcements, exams, events, holidays
   - Online fee payment access

8. **Student Portal**
   - Student login for timetable, homework, exams & results
   - Attendance record & progress reports
   - Communication with teachers
   - Access to study materials, e-library, and digital content
   - Online exam participation

9. **Communication & Notifications**
   - Automated SMS/Email/WhatsApp alerts
   - Notice board & push notifications
   - Direct messaging (Admin ↔ Teacher ↔ Parent ↔ Student)

10. **Extra Features**
    - Mobile App (Android & iOS) for parents, teachers, and students
    - Pricing plans display

## Technical Specifications

- **Framework**: Flutter
- **Platform**: Android (8.0+)
- **Authentication**: Role-based login with static credentials
- **Data Storage**: Local storage for demo purposes
- **UI Design**: Material Design

## Demo Credentials

- Admin: `admin` / `admin123`
- Teacher: `teacher` / `teacher123`
- Parent: `parent` / `parent123`
- Student: `student` / `student123`

## Project Structure

```
lib/
├── main.dart
├── screens/
│   ├── login_screen.dart
│   ├── dashboard_screen.dart
│   ├── admin_dashboard.dart
│   ├── teacher_dashboard.dart
│   ├── parent_dashboard.dart
│   ├── student_dashboard.dart
│   ├── analytics_dashboard.dart
│   ├── student_enrollment_screen.dart
│   ├── class_setup_screen.dart
│   ├── homework_screen.dart
│   ├── digital_library_screen.dart
│   ├── leave_management_screen.dart
│   ├── payroll_management_screen.dart
│   ├── report_card_screen.dart
│   └── [additional screens]
├── models/
│   ├── student.dart
│   ├── teacher.dart
│   ├── class_model.dart
│   ├── fee_structure.dart
│   ├── homework.dart
│   ├── attendance.dart
│   ├── exam.dart
│   ├── leave_request.dart
│   └── payroll.dart
├── services/
│   ├── auth_service.dart
│   └── sample_data_service.dart
├── widgets/
│   └── student_card.dart
└── utils/
    └── app_constants.dart
```

## Getting Started

1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Run `flutter run` to start the application

## Deployment

To generate a signed APK for demo testing:
```bash
flutter build apk --release
```

## Development Priorities

1. Navigation & UI Flow
2. Role-based Dashboards
3. Sample Data & Analytics
4. Core Functionalities Simulation
5. Notifications & Messaging

This ensures the demo is functional, visually appealing, and representative of the final product—without requiring full backend integration.