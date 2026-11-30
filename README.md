# Chat App

A cross-platform real-time messaging application built with Flutter and Firebase.

Chat App allows users to create an account, find other users, start conversations, and exchange messages through a responsive Material Design interface.

## Features

- Email and password authentication
- User registration and profile information
- User search
- One-to-one chat-room creation
- Real-time message synchronization
- Chat history with message pagination
- Chat-room list with the latest message
- Pull-to-refresh for chat rooms
- Online and last-seen status tracking
- Local caching of the authenticated user
- Responsive Android and iOS UI

## Technologies

- **Flutter** - Cross-platform mobile UI
- **Dart** - Application development language
- **Firebase Authentication** - User account and session management
- **Cloud Firestore** - Real-time database for users, chat rooms, and messages
- **Flutter Bloc / Cubit** - State management
- **Get_it** - Dependency injection
- **SharedPreferences** - Local user caching
- **RxDart** - Reactive stream operations
- **Flutter SVG** - SVG asset rendering
- **Image Picker** - Local image selection
- **Material Design** - Application UI components

## Architecture

The project follows a feature-based, layered architecture:

```text
lib/
|-- core/
|   |-- di/                  # Get_it service registration
|   `-- services/            # Firebase and cache integrations
|-- features/
|   |-- auth/                # Authentication and user models
|   |-- chat/                # Chat rooms and messaging
|   `-- home/                # Search and main navigation
|-- providers/               # Additional Riverpod providers
|-- screens/                 # Legacy application screens
`-- widgets/                 # Shared reusable widgets
```

Each feature is separated into presentation, repository, data source, and model layers. Bloc/Cubit components manage UI state, while repositories provide an abstraction over Firebase and local data operations.

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- An Android or iOS development environment
- A Firebase project

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/TalaatMohamed2911/chat_app.git
   cd chat_app
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Configure Firebase:

   - Create a Firebase project.
   - Enable **Email/Password** under Firebase Authentication.
   - Create a Cloud Firestore database.
   - Register the Android and/or iOS application.
   - Download the platform configuration files.

4. For Android, place `google-services.json` in:

   ```text
   android/app/google-services.json
   ```

5. Configure the Flutter Firebase options in `lib/firebase_options.dart`.

6. Run the application:

   ```bash
   flutter run
   ```

## Firestore Data Structure

The application currently organizes data as follows:

```text
users/
  <userId>/
    id
    fullname
    email
    isOnline
    lastSeen

chatRooms/
  <chatRoomId>/
    id
    participantIds
    participants
    lastMessage
    createdAt
    updatedAt
    messages/
      <messageId>/
        id
        senderId
        recieverId
        content
        timeStamp
        isRead
```

## Testing

Run the existing Flutter test suite with:

```bash
flutter test
```

## Possible Improvements

- Add Firebase Security Rules
- Implement push notifications
- Add profile pictures and media messaging
- Complete read and delivery status
- Add group chats
- Implement voice and video calls
- Improve search to support partial-name queries
- Add integration and unit tests
- Add offline support and conflict handling

## Author

Talaat Mohamed

## License

This project is available for educational and portfolio use.
