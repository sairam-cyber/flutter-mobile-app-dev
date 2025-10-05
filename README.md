Calley App Clone - Flutter
A feature-rich Flutter clone of the Calley Automatic Call Dialer app. This project demonstrates a complete mobile application with a modern UI, state management, and integration with a mock REST API. It includes a full user authentication flow and a dynamic dashboard for call management.

✨ Features
User Authentication:

User Registration with Name, Email, and Password.

Email OTP Verification for new accounts.

Secure Login and Logout functionality.

Session Persistence (Auto-login) using shared_preferences.

Dynamic Dashboard:

Fetches and displays calling lists from the API.

Shows call statistics (Pending, Done, Scheduled) with an interactive pie chart.

Displays a welcoming empty state for new users.

Core App Screens:

Contacts: A screen to view and search contacts.

Call History: A list of recent incoming and outgoing calls.

Scheduling: A calendar view to see scheduled calls for any date.

Smooth Navigation:

A persistent Bottom Navigation Bar for easy access to main screens.

A comprehensive side Navigation Drawer for profile, settings, and other options.

Settings: A dedicated screen for user profile information and app settings.

📸 Screenshots
(You can add your own screenshots here. Below are suggested placeholders.)

Login Screen	Registration Screen	OTP Verification

Export to Sheets
Dashboard (with Data)	Schedule Screen	Navigation Drawer

Export to Sheets
🛠️ Tech Stack & Dependencies
Framework: Flutter

State Management: provider

HTTP Client: http

Local Storage: shared_preferences

UI Components:

pinput: For the pin input fields on the OTP screen.

fl_chart: For the beautiful pie chart on the dashboard.

table_calendar: For the interactive calendar on the schedule screen.

🚀 Getting Started
To get a local copy up and running, follow these simple steps.

Prerequisites
Ensure you have Flutter installed on your machine. For installation guides, see the official Flutter documentation.

An IDE like VS Code or Android Studio.

Installation
Clone the repository:

Bash

git clone https://github.com/your-username/your-repository-name.git
Navigate to the project directory:

Bash

cd your-repository-name
Install dependencies:

Bash

flutter pub get
Run the app:

Bash

flutter run