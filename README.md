# 📄 Resume Generator App (Flutter)

A **Flutter-based Resume Generator** app to create professional resumes in PDF format. Input your personal, educational, and professional details and generate a ready-to-share resume in seconds. Perfect for job seekers!

---

## 🚀 Features

- 📝 **Dynamic Resume Creation** – Fill multiple sections like Personal Info, Education, Experience, Skills, and Projects.
- 📄 **PDF Generation** – Export your resume as a professional PDF file.
- 💾 **Offline Storage** – Save and manage your resume data locally.
- 🎨 **User-friendly UI** – Clean and responsive design suitable for mobile devices.
- ✏️ **Preview & Edit** – Check your resume before generating PDF and update details anytime.
- 🔗 **Easy Sharing** – Share your PDF resume via email, WhatsApp, or other platforms.
- 🎥 **Video Tutorial Available** – Watch [Demo on YouTube](https://youtube.com/shorts/0KkOFL1VecU?si=0HEfzJwzTxAL7152)

---

## 🛠 Tech Stack

- **Flutter** – Frontend framework  
- **Dart** – Programming language  
- **Provider / State Management** – For managing app state  
- **SQLite / Hive** – Local storage of user data  
- **PDF Package** – PDF generation from user input  

---

## 📂 Folder Structure
resume_generator/
│
├── android/
├── ios/
├── lib/
│ ├── main.dart
│ ├── models/
│ │ └── user_model.dart
│ ├── screens/
│ │ ├── home_screen.dart
│ │ ├── resume_form_screen.dart
│ │ └── preview_screen.dart
│ ├── providers/
│ │ └── resume_provider.dart
│ ├── utils/
│ │ └── pdf_generator.dart
│ └── widgets/
│ └── custom_text_field.dart
├── assets/
│ ├── images/
│ └── fonts/
├── pubspec.yaml
└── README.md


---

## ⚙️ Setup & Installation

1. **Clone the repository**

```bash
git clone https://github.com/your_username/resume_generator.git
cd resume_generator
flutter pub get
flutter run

