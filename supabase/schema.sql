
create table users (
  id uuid primary key,
  username text,
  level int default 1,
  total_xp int default 0,
  hp int default 100
);

create table habits (
  id uuid primary key,
  user_id uuid references users(id),
  title text,
  attribute_type text,
  base_xp int,
  hp_penalty int
);

create table habit_logs (
  id uuid primary key,
  user_id uuid references users(id),
  habit_id uuid references habits(id),
  completed boolean,
  xp_gained int,
  created_at timestamp default now()
);
