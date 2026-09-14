# StudentOS
**Plan Better. Study Smarter. Stress Less.**

An all-in-one student productivity + academic planner + stress-management app, built in Flutter with a Firebase backend.

This repo is a **working starter build**: it runs out of the box, uses a real MVVM-ready folder structure, and implements the core design system plus 7 fully built screens. The remaining features from the full spec (AI planner, gamification, games, cloud sync, etc.) are scaffolded as clear extension points below — a full "millions of users" production app is a multi-month build with a real team, but this gives you a solid, good-looking foundation to grow from.

## What's implemented
- Design system: `AppTheme`, `AppColors`, `GlassCard`, `PriorityChip` (light/dark, glassmorphism, gradients)
- Splash screen with logo animation
- Login screen (email, Google, Apple, OTP entry points wired for `firebase_auth`)
- Home dashboard: greeting, stats grid, quick actions, due-soon preview, bottom nav
- Smart Deadline Manager: color-coded priority, countdown, type icons
- **The Calmer** module: emotion pie chart, 6 stress-detection test tiles, personalized recommendations
- Focus Mode: working 25-minute Pomodoro timer with gradient full-screen UI
- Profile: stats, settings list, dark-mode toggle

## Run it
```bash
flutter pub get
flutter run
```
(No Firebase project is wired yet — see below — so auth buttons are currently UI-only stubs that navigate straight to the dashboard for demo purposes.)

## Folder structure
```
lib/
  core/
    theme/app_theme.dart        # colors, gradients, typography, both themes
    widgets/glass_card.dart     # shared glass card + priority chip
  features/
    splash/
    auth/screens/               # login, signup
    dashboard/screens/
    deadlines/
      models/deadline_item.dart
      screens/
    calendar/screens/           # next: monthly/weekly calendar + drag-drop
    calmer/screens/             # stress management module
    focus/screens/
    profile/screens/
  main.dart                     # MaterialApp + routes
```
Recommended as you grow this: add `data/` (Firestore repositories), `viewmodels/` (Riverpod `Notifier`s) inside each feature folder to complete the MVVM + Clean Architecture split, and a top-level `services/ai_service.dart` for the AI assistant/planner calls.

## Firebase setup (when you're ready)
1. `flutterfire configure` → generates `firebase_options.dart`
2. Uncomment the two Firebase lines in `main.dart`
3. Enable in Firebase console: Authentication (Email, Google, Apple, Phone/OTP), Cloud Firestore, Storage, Cloud Messaging

### Firestore schema (starting point)
```
users/{uid}
  fullName, college, branch, semester, email, phone
  streak, xp, coins, moodLevel, stressLevel
  createdAt

users/{uid}/deadlines/{deadlineId}
  title, subject, type (assignment|exam|project|lab|attendance|fee|event)
  priority (high|medium|low), dueDate, completed, reminderOffsets[]

users/{uid}/studySessions/{sessionId}
  subject, startTime, endTime, focusMinutes, completed

users/{uid}/emotionLogs/{logId}
  timestamp, stress, happiness, anger, sadness, calmness  // 0-100 each

users/{uid}/stressTests/{testId}
  type (typingSpeed|reactionTime|decisionMaking|memory|patternRecognition|questionnaire)
  score, timestamp

users/{uid}/badges/{badgeId}
  name, iconUrl, unlockedAt

leaderboards/{scope}/entries/{uid}
  displayName, xp, rank
```

## Roadmap / extension points (from the full spec)
| Feature | Where to build it |
|---|---|
| AI Study Planner + AI Assistant chat | `services/ai_service.dart` calling Claude/OpenAI API; render in a new `features/ai_assistant/` |
| Smart Calendar (drag-drop, Google Calendar sync) | `features/calendar/` using `table_calendar`, `google_apis` for sync |
| Mood Booster games (bubble pop, memory cards, color match) | `features/calmer/games/` — small self-contained widgets, same pattern as stress tests |
| Gamification (XP, missions, leaderboard, themes) | `features/gamification/` + `users/{uid}` fields above |
| Notifications (deadline reminders, water/break/sleep) | `firebase_messaging` + local scheduled notifications (`flutter_local_notifications`) |
| Weekly/monthly analytics charts | `fl_chart` line/bar charts fed from `studySessions` and `emotionLogs` |
| Signup flow (full form) | Extend `features/auth/screens/` with a dedicated `SignupScreen` matching the fields in the Firestore schema |

## Design tokens
- Primary: `#6C63FF` (indigo/violet, "focus")
- Calmer accent: `#2BD4C4` (teal, used only in the stress-management module)
- Priority colors: High `#FF5C7A`, Medium `#FFB020`, Low `#3DDC97`
- Radius: cards `24px`, chips `100px` (pill), sheets `32px`
- All cards use `BackdropFilter` blur 18 for the glassmorphism effect
