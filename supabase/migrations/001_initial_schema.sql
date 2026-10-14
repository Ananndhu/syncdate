-- 1. Users (extends auth.users)
create table public.profiles (
  id uuid references auth.users on delete cascade primary key,
  username text unique not null,
  avatar_url text,
  status text default 'offline',
  created_at timestamp with time zone default timezone('utc'::text, now())
);

-- 2. Rooms
create table public.rooms (
  id uuid default gen_random_uuid() primary key,
  room_code text unique not null,
  creator_id uuid references public.profiles(id) on delete cascade,
  movie_hash text not null,
  movie_name text not null,
  movie_duration integer,
  movie_size bigint,
  created_at timestamp with time zone default timezone('utc'::text, now()),
  is_active boolean default true
);

-- 3. Room Members
create table public.room_members (
  id uuid default gen_random_uuid() primary key,
  room_id uuid references public.rooms(id) on delete cascade,
  user_id uuid references public.profiles(id) on delete cascade,
  joined_at timestamp with time zone default timezone('utc'::text, now()),
  unique(room_id, user_id)
);

-- 4. Messages
create table public.messages (
  id uuid default gen_random_uuid() primary key,
  room_id uuid references public.rooms(id) on delete cascade,
  user_id uuid references public.profiles(id) on delete cascade,
  content text not null,
  created_at timestamp with time zone default timezone('utc'::text, now())
);

-- 5. Reactions
create table public.reactions (
  id uuid default gen_random_uuid() primary key,
  room_id uuid references public.rooms(id) on delete cascade,
  user_id uuid references public.profiles(id) on delete cascade,
  emoji text not null,
  movie_timestamp integer not null,
  created_at timestamp with time zone default timezone('utc'::text, now())
);

-- 6. Playback State (single row per room)
create table public.playback_state (
  room_id uuid references public.rooms(id) on delete cascade primary key,
  current_position integer not null default 0,
  playing_status text not null default 'paused',
  last_updated timestamp with time zone default timezone('utc'::text, now()),
  updated_by uuid references public.profiles(id)
);

-- 7. Watch History
create table public.watch_history (
  id uuid default gen_random_uuid() primary key,
  room_id uuid references public.rooms(id) on delete cascade,
  user_id uuid references public.profiles(id) on delete cascade,
  movie_name text not null,
  movie_hash text not null,
  watched_duration integer,
  completed boolean default false,
  created_at timestamp with time zone default timezone('utc'::text, now())
);

-- Enable Realtime
alter publication supabase_realtime add table messages;
alter publication supabase_realtime add table reactions;
alter publication supabase_realtime add table playback_state;
alter publication supabase_realtime add table room_members;

-- RLS Policies
alter table profiles enable row level security;
alter table rooms enable row level security;
alter table room_members enable row level security;
alter table messages enable row level security;
alter table reactions enable row level security;
alter table playback_state enable row level security;
alter table watch_history enable row level security;

-- Profiles policies
create policy "Users can view own profile" on profiles for select using (auth.uid() = id);
create policy "Users can update own profile" on profiles for update using (auth.uid() = id);
create policy "Users can insert own profile" on profiles for insert with check (auth.uid() = id);

-- Rooms policies
create policy "Room members can view room" on rooms for select using (
  exists (select 1 from room_members where room_id = rooms.id and user_id = auth.uid())
);
create policy "Creator can update room" on rooms for update using (creator_id = auth.uid());
create policy "Authenticated users can create rooms" on rooms for insert with check (auth.uid() = creator_id);

-- Room Members policies
create policy "Room members can view members" on room_members for select using (
  exists (select 1 from room_members rm where rm.room_id = room_members.room_id and rm.user_id = auth.uid())
);
create policy "Users can join rooms" on room_members for insert with check (auth.uid() = user_id);
create policy "Users can leave rooms" on room_members for delete using (auth.uid() = user_id);

-- Messages policies
create policy "Room members can view messages" on messages for select using (
  exists (select 1 from room_members where room_id = messages.room_id and user_id = auth.uid())
);
create policy "Room members can insert messages" on messages for insert with check (
  exists (select 1 from room_members where room_id = messages.room_id and user_id = auth.uid())
);

-- Reactions policies
create policy "Room members can view reactions" on reactions for select using (
  exists (select 1 from room_members where room_id = reactions.room_id and user_id = auth.uid())
);
create policy "Room members can insert reactions" on reactions for insert with check (
  exists (select 1 from room_members where room_id = reactions.room_id and user_id = auth.uid())
);

-- Playback State policies
create policy "Room members can view playback state" on playback_state for select using (
  exists (select 1 from room_members where room_id = playback_state.room_id and user_id = auth.uid())
);
create policy "Room members can update playback state" on playback_state for update using (
  exists (select 1 from room_members where room_id = playback_state.room_id and user_id = auth.uid())
);
create policy "Room members can insert playback state" on playback_state for insert with check (
  exists (select 1 from room_members where room_id = playback_state.room_id and user_id = auth.uid())
);

-- Watch History policies
create policy "Users can view own watch history" on watch_history for select using (auth.uid() = user_id);
create policy "Users can insert own watch history" on watch_history for insert with check (auth.uid() = user_id);