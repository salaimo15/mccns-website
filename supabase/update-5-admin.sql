-- MCCNS website update 5: a second admin account.
-- Run once in Supabase: SQL Editor > New query > paste all of this > Run.
-- Admins can edit the fleet, crew and catalog, and read quotation requests and t-shirt orders.
-- To add another admin later, add their email to the list below (lower case, in quotes, separated by commas) and run it again.

create or replace function public.is_admin()
returns boolean language sql stable as $$
  select lower(coalesce(auth.jwt() ->> 'email', '')) in ('stefano.alaimo@outlook.com', 'br1yacht@gmail.com')
$$;
