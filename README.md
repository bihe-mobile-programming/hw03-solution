# Telegram Clone - Flutter Homework Solution

This project is a student solution for a Flutter homework assignment based on Telegram screen designs. It brings the chat list, contacts, profile, and settings screens together in one app.

## What the app includes

- **Chats** shows a Telegram-style chat list with saved messages, private chats, and a bot chat. Rows can show avatars, message previews, unread counts, pinned and muted indicators, and read receipts.
- **Contacts** shows the sample users. Selecting a contact opens that person's profile.
- **Profile** shows profile details and actions. The profile checks whether the displayed user is the current sample user by comparing their IDs with `getMe()`. Other users also have Posts, Gifts, Media, Files, and Music tabs.
- **Settings** is a placeholder screen.
- **Bottom navigation** switches between Chats, Contacts, Settings, and the current user's Profile.

The chat list also has All Chats, Groups, Work, and Bots tabs. All Chats displays the sample chat rows. Groups, Work, and Bots currently display placeholder content.

## Run the app

From the project root, run:

```bash
flutter pub get
flutter run
```

`lib/main.dart` is the app entry point.

## Project files

- `lib/main.dart` starts the app.
- `lib/screens/tabs.dart` connects the main screens to the bottom navigation bar.
- `lib/screens/home.dart`, `contacts.dart`, `profile.dart`, and `settings.dart` contain the main screens.
- `lib/screens/widgets/` contains widgets used by the chat and contacts screens.
- `lib/widgets/` contains reusable UI widgets such as avatars, badges, tab bars, and the bottom navigation bar.
- `lib/models/` contains the `User` and `Chat` models.
- `lib/data/sample_data.dart` provides the sample users and chats used by the screens.
- `lib/core/constants/` contains shared colors and asset paths.
- `assets/images/` contains the bundled screen icons and illustrations.

## Assignment scope

The app uses local sample data and does not include authentication, a backend, or real messaging. Profile photos and post images use remote URLs and need an internet connection. Some design controls, such as search and action buttons, are visual placeholders and do not have behavior yet.

The `test/widget_test.dart` file is currently empty, so project-specific automated tests have not been added yet.
