-- Navigate to the "SQL Editor" in your Supabase dashboard and run this to create your database!

create table public.commitments (
  id uuid default gen_random_uuid() primary key,
  brand text not null,
  type text not null,
  amount text not null,
  icon text not null,
  color text not null,
  "daysLeft" numeric not null,
  status text not null,
  urgent boolean not null,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Insert dummy data so your dashboard isn't completely empty at first
insert into public.commitments (brand, type, amount, icon, color, "daysLeft", status, urgent)
values 
('Fitness Galaxy', 'Gym Contract', '$65.00', '🏋️', '#8B5CF6', -2, 'Missed Notice', true),
('Linear Pro', 'Software Subscription', '$29.99', '💻', '#06B6D4', 9, 'Active', false);

-- Turn off Row Level Security (RLS) purely for prototyping purposes
alter table public.commitments disable row level security;
