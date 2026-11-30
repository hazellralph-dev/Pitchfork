-- Save the mobile number and postcode people enter when they sign up.
-- Paste into Supabase > SQL Editor > New query, then Run. Safe to run more than once.
create or replace function public.handle_new_user() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, email, full_name, phone, postcode, role)
  values (
    new.id,
    coalesce(new.email, ''),
    coalesce(new.raw_user_meta_data->>'full_name', ''),
    left(coalesce(new.raw_user_meta_data->>'phone', ''), 30),
    upper(left(coalesce(new.raw_user_meta_data->>'postcode', ''), 10)),
    case when coalesce((new.raw_user_meta_data->>'wants_to_sell')::boolean, false) then 'seller' else 'buyer' end
  );
  return new;
end $$;
