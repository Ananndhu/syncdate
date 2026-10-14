# Supabase Setup Guide for SyncDate

## 1. Create Supabase Project

1. Go to [supabase.com](https://supabase.com) and sign up/login
2. Click "New Project"
3. Choose organization, enter project name (e.g., "syncdate")
4. Set a strong database password
5. Choose region closest to your users
6. Wait for project to be created (~2 minutes)

## 2. Get API Credentials

1. In your project dashboard, go to **Settings** → **API**
2. Copy:
   - **Project URL** (e.g., `https://abcdefghijklmnop.supabase.co`)
   - **anon/public key** (starts with `eyJ...`)

## 3. Run Database Migration

1. Go to **SQL Editor** in left sidebar
2. Click "New Query"
3. Copy and paste the entire contents of `supabase/migrations/001_initial_schema.sql`
4. Click "Run" (or press Ctrl/Cmd + Enter)
5. Verify tables created in **Table Editor**

## 4. Enable Realtime

1. Go to **Database** → **Replication** in left sidebar
2. Enable replication for these tables:
   - `messages`
   - `reactions`
   - `playback_state`
   - `room_members`
3. Click "Save"

## 5. Configure Authentication

1. Go to **Authentication** → **Providers**
2. Enable **Email** provider (default)
3. Enable **Anonymous** sign-ins for guest mode
4. Optional: Configure email templates

## 6. Configure Flutter App

### Option A: Command Line (Development)
```bash
flutter run --dart-define=SUPABASE_URL=https://your-project.supabase.co \
           --dart-define=SUPABASE_ANON_KEY=your-anon-key
```

### Option B: Android Manifest (Production)
Edit `android/app/src/main/AndroidManifest.xml`:
```xml
<manifest ...>
    <application ...>
        <meta-data android:name="SUPABASE_URL" android:value="https://your-project.supabase.co"/>
        <meta-data android:name="SUPABASE_ANON_KEY" android:value="your-anon-key"/>
        ...
    </application>
</manifest>
```

### Option C: iOS Info.plist (Production)
Edit `ios/Runner/Info.plist`:
```xml
<key>SUPABASE_URL</key>
<string>https://your-project.supabase.co</string>
<key>SUPABASE_ANON_KEY</key>
<string>your-anon-key</string>
```

## 7. Verify Setup

Run the app:
```bash
flutter pub get
flutter run --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...
```

Test flow:
1. App launches → Login screen
2. Tap "Continue as Guest" or create account
3. Home screen shows "Create Room" and "Join Room"
4. Create Room → Select video file → Room code generated
5. Join Room on another device with same code
6. Both devices should be in the watch room

## 8. Troubleshooting

### "Supabase not initialized" error
- Ensure `Supabase.initialize()` is called before `runApp()`
- Check that URL and key are correctly passed via `--dart-define`

### "Realtime not working"
- Verify Replication is enabled for all 4 tables
- Check that RLS policies allow SELECT for room members
- Test in Supabase Dashboard → Realtime → Test subscription

### "Video not playing"
- Ensure media_kit dependencies are installed: `flutter pub get`
- On Android: check `android/app/src/main/AndroidManifest.xml` has internet permission
- Video file must be accessible (check file picker permissions)

### "Hash verification failed"
- Both users must have EXACTLY the same file
- Even 1 byte difference = different hash
- Re-download or re-encode the file together

## 9. Production Checklist

- [ ] Use service role key only on backend (never in app)
- [ ] Enable RLS on all tables (done in migration)
- [ ] Set up Supabase Auth providers (Google, Apple, etc.)
- [ ] Configure custom SMTP for email auth
- [ ] Set up database backups
- [ ] Monitor usage in Supabase Dashboard
- [ ] Configure rate limiting
- [ ] Set up custom domain (optional)

## 10. Useful Links

- [Supabase Flutter Docs](https://supabase.com/docs/guides/getting-started/tutorials/with-flutter)
- [media_kit Documentation](https://media-kit.github.io/docs/)
- [Riverpod Docs](https://riverpod.dev/)
- [Flutter Deployment](https://docs.flutter.dev/deployment)