# SyncDate - Low-Data Real-Time Movie Watching App

A Flutter mobile application for long-distance couples and friends to watch movies together in perfect sync, using only local video files and lightweight real-time synchronization.

## 🎬 Features

- **Local Video Playback** - Both users watch their own copy of the movie file
- **Hash Verification** - SHA-256 verification ensures both users have identical files
- **Real-Time Sync** - Play/pause/seek synchronized within ~200ms via Supabase Realtime
- **Live Chat** - Floating chat panel with real-time messages
- **Emoji Reactions** - Floating reaction animations (❤️ 😂 😱 😭 🔥 😍)
- **Glassmorphism UI** - Dark cinematic theme with beautiful blur effects
- **Guest Mode** - Watch without creating an account
- **Room Codes** - 6-character codes + QR code sharing

## 🛠 Tech Stack

- **Framework:** Flutter 3.2+ / Dart
- **Video Player:** media_kit (FFmpeg-based, hardware accelerated)
- **Backend:** Supabase (PostgreSQL + Auth + Realtime)
- **State Management:** Riverpod
- **DI:** get_it
- **Local Storage:** Hive
- **Animations:** flutter_animate

## 📱 Screenshots

*Coming soon*

## 🚀 Quick Start

### Prerequisites

- Flutter SDK 3.2+
- Android Studio / Xcode (for device testing)
- Supabase account

### 1. Clone & Setup

```bash
cd syncdate
flutter pub get
```

### 2. Supabase Setup

1. Create a new project at [supabase.com](https://supabase.com)
2. Go to **SQL Editor** and run the migration in `supabase/migrations/001_initial_schema.sql`
3. Go to **Settings → API** and copy your Project URL and anon key
4. Enable **Realtime** for tables: `messages`, `reactions`, `playback_state`, `room_members`

### 3. Configure Environment

Create a `.env` file or use `--dart-define`:

```bash
flutter run --dart-define=SUPABASE_URL=https://your-project.supabase.co \
           --dart-define=SUPABASE_ANON_KEY=your-anon-key
```

Or add to `android/app/src/main/AndroidManifest.xml`:

```xml
<meta-data android:name="SUPABASE_URL" android:value="https://your-project.supabase.co"/>
<meta-data android:name="SUPABASE_ANON_KEY" android:value="your-anon-key"/>
```

### 4. Run

```bash
# Android
flutter run

# iOS (requires Xcode)
flutter run -d ios
```

## 📁 Project Structure

```
lib/
├── core/
│   ├── constants/          # App constants
│   ├── di/                 # Dependency injection (get_it)
│   ├── errors/             # Custom exceptions
│   ├── theme/              # AppTheme (glassmorphism, cinematic dark)
│   └── utils/              # Helpers (hash, formatting)
├── data/
│   ├── datasources/
│   │   ├── local/          # VideoDataSource (file picker, hash, metadata)
│   │   └── remote/         # Supabase datasources (Auth, Room, Sync, Chat, Reaction)
│   ├── models/             # DTOs (future)
│   └── repositories/       # Repository implementations
├── domain/
│   ├── entities/           # Core models (User, Room, Message, etc.)
│   ├── repositories/       # Repository interfaces
│   └── usecases/           # Business logic (single-responsibility)
├── presentation/
│   ├── providers/          # Riverpod providers
│   ├── screens/
│   │   ├── auth/           # Login, Signup
│   │   ├── home/           # Home, CreateRoom, JoinRoom
│   │   └── room/           # WatchRoom (video + chat + reactions)
│   ├── widgets/            # Reusable UI (GlassCard, CinematicButton, etc.)
│   └── themes/             # Screen-specific themes
└── main.dart               # App entry point
```

## 🔐 Database Schema

See `supabase/migrations/001_initial_schema.sql` for complete schema with:
- `profiles` - User profiles (extends auth.users)
- `rooms` - Watch rooms with movie metadata
- `room_members` - Room membership
- `messages` - Chat messages
- `reactions` - Emoji reactions with timestamps
- `playback_state` - Real-time sync state
- `watch_history` - Viewing history

Row Level Security policies ensure users only access their rooms.

## 🎯 Sync Algorithm

```
Controller (User A)                    Supabase                    Follower (User B)
     |                                     |                             |
     |--- {action, position, client_ts} -->|                             |
     |                                     |--- broadcast (server_ts) -->|
     |                                     |                             |
     |                                     |                             | delay = (now - server_ts)/2
     |                                     |                             | target = position + delay
     |                                     |                             | seek(target), play/pause
```

**Drift Prevention:** Heartbeat every 5s corrects position if drift > 500ms.

## 📦 Building Release

```bash
# Android APK
flutter build apk --release

# Android App Bundle (Play Store)
flutter build appbundle --release

# iOS
flutter build ios --release
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests: `flutter test`
5. Submit a PR

## 📄 License

MIT License - see LICENSE file for details

## 🙏 Acknowledgments

- [media_kit](https://github.com/media-kit/media-kit) for excellent video playback
- [Supabase](https://supabase.com) for backend infrastructure
- [flutter_animate](https://github.com/grpc/grpc-flutter) for beautiful animations