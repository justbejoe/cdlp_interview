# cdlp_interview

A new Flutter project.

## Getting Started

Clean Flutter REST App

A Flutter mobile application demonstrating clean architecture, state management, and REST API integration.
The app includes authentication, dashboard listing, item details, and create/update functionality, following professional Flutter development best practices.

📌 App Overview

This project showcases a real-world Flutter application structure with:

Authentication flow (mock API)

API-driven dashboard

Item details view

Create & update functionality

Proper state management using Bloc

Clean separation of concerns

Reusable UI components

Error handling and loading states

The goal of this project is to demonstrate scalable architecture, maintainable code, and professional Flutter development standards.

🧱 Tech Stack

Flutter (Latest Stable)

Dart

REST API (Mock / Public API)

State Management: Bloc (flutter_bloc)

Local Storage: SharedPreferences

Architecture: Clean Architecture

Version Control: Git (GitHub)

🗂 Project Structure
lib/
├── models          # Data models
├── services        # API & local storage services
├── blocs           # Business logic & state management
├── screens         # App screens
├── widgets         # Reusable UI components
├── main.dart       # App entry point

🔐 Authentication

Login using email and password

Input validation

Mock authentication logic

Persistent login state using SharedPreferences

Automatic navigation after successful login

📊 Dashboard

Displays user profile summary (mock data)

Fetches a list of items from REST API

Each item shows:

Title

Short description

Category / status

Date

Pull-to-refresh support

Error and loading state handling

📄 Item Details

Tap on an item to view full details

Displays all item information

Handles loading and error states

Clean navigation back to dashboard

✏️ Create / Update Item

Add new items

Update existing items

Form validation

Success and error feedback

Dashboard automatically refreshes after changes

⚙️ State Management Approach

The app uses Bloc (flutter_bloc) for predictable and scalable state management.

Why Bloc?

Clear separation of UI and business logic

Event-driven architecture

Easy to test and maintain

Ideal for medium to large applications

Example Flow:

UI dispatches events

Bloc handles API calls and business logic

Bloc emits states (Loading, Success, Error)

UI rebuilds based on state

🎨 UI & UX

Clean and minimal UI

Responsive layouts

Reusable widgets

Dark mode support

Loading indicators

Error messages and feedback

🧪 Bonus Features

Dark Mode support

Pull-to-refresh

Mocked API ready for real integration

Clean architecture ready for scaling

Animation-ready navigation structure
