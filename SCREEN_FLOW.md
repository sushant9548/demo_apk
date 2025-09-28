# Demo APK Application - Screen Flow

```mermaid
graph TD
    A[Launch App] --> B[Login Screen]
    B --> C{Valid Credentials?}
    C -->|Yes| D[Role-based Dashboard]
    C -->|No| B
    D --> E[Admin Dashboard]
    D --> F[Teacher Dashboard]
    D --> G[Parent Dashboard]
    D --> H[Student Dashboard]
    
    E --> E1[Student Management]
    E --> E2[Teacher Management]
    E --> E3[Class Setup]
    E --> E4[Timetable Creation]
    E --> E5[Circulars/Notices]
    E --> E6[Analytics]
    
    F --> F1[My Classes]
    F --> F2[Attendance]
    F --> F3[Homework]
    F --> F4[Exams]
    F --> F5[Leave Request]
    F --> F6[Payroll]
    
    G --> G1[Student Profile]
    G --> G2[Attendance]
    G --> G3[Grades]
    G --> G4[Fees]
    G --> G5[Messaging]
    G --> G6[Notifications]
    
    H --> H1[Timetable]
    H --> H2[Homework]
    H --> H3[Exams]
    H --> H4[Attendance]
    H --> H5[Grades]
    H --> H6[Study Materials]
    
    D --> I[Logout]
    I --> B
```