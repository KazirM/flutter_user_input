# Boys Room 101 - Attendance Sheet

A beautiful Flutter web application for managing attendance for "Boys Room 101". This app provides an intuitive interface for tutors to track the attendance of 10 boys of various ages.

## Features

- ✅ **Beautiful Material Design 3 UI** - Modern and clean interface
- 👥 **Student Management** - Pre-loaded with 10 boys and their ages
- ✏️ **Easy Attendance Tracking** - Simple checkbox interface for marking present/absent
- 📊 **Real-time Statistics** - Shows present count, absent count, and attendance percentage
- 🎯 **Bulk Actions** - Mark all present or all absent with one click
- 💾 **Save Functionality** - Save attendance records (ready for backend integration)
- 📱 **Responsive Design** - Works on desktop, tablet, and mobile

## Student List

The app comes pre-configured with the following students:

1. Alex Johnson (Age 8)
2. Ben Miller (Age 9)
3. Charlie Davis (Age 7)
4. David Wilson (Age 10)
5. Ethan Brown (Age 8)
6. Felix Garcia (Age 9)
7. George Taylor (Age 7)
8. Henry Anderson (Age 10)
9. Ian Thomas (Age 8)
10. Jack Martinez (Age 9)

## How to Use

1. **Mark Attendance**: Tap the checkbox next to each student's name to mark them present or absent
2. **View Summary**: See real-time statistics at the top of the screen
3. **Bulk Actions**: Use the menu (⋮) in the top-right to mark all students present or absent at once
4. **Save Records**: Tap the "Save Attendance" button to store the current attendance data

## Getting Started

### Prerequisites

- Flutter SDK 3.24.3 or later
- Dart SDK 3.5.0 or later
- Web browser (Chrome, Firefox, Safari, Edge)

### Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Enable web support:
   ```bash
   flutter config --enable-web
   ```
4. Run the app:
   ```bash
   flutter run -d web
   ```

### Building for Production

```bash
flutter build web
```

The built files will be available in the `build/web` directory.

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/                      # Data models
│   ├── student.dart            # Student model
│   └── attendance_data.dart    # Attendance management
├── screens/                     # App screens
│   └── attendance_screen.dart  # Main attendance interface
└── widgets/                     # Reusable UI components
    ├── student_attendance_card.dart  # Individual student card
    └── attendance_summary.dart       # Statistics summary
```

## Features in Detail

### Student Cards
Each student is displayed in a beautiful card showing:
- Student number and name
- Age with cake icon
- Present/Absent status badge
- Large, easy-to-tap checkbox

### Summary Dashboard
Real-time statistics showing:
- Number of students present (green)
- Number of students absent (red)
- Overall attendance percentage (blue)

### Modern UI Design
- Material Design 3 components
- Blue color scheme (#1976D2)
- Smooth animations and transitions
- Responsive layout for all screen sizes
- Elegant shadows and rounded corners

## Future Enhancements

- 📅 **Date Selection** - Choose different dates for attendance
- 💾 **Local Storage** - Persist data in browser
- 📤 **Export Features** - PDF/Excel export functionality
- 🔐 **Authentication** - Tutor login system
- 📊 **Analytics** - Attendance trends and reports
- 🎨 **Themes** - Dark mode and custom themes

## Contributing

This project was created as a demonstration of Flutter's web capabilities for educational attendance management. Feel free to fork and enhance!

## License

This project is licensed under the MIT License.
