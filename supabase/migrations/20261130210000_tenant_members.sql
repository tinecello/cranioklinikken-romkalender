-- Leietakere med egen innlogging: rollen 'tenant' er koblet til nøyaktig én leietaker i room_tenants.
-- En leietaker kan bare reservere, endre og frigi sine egne romtider. Romleie speiles aldri i Wix.
alter table public.calendar_members
  add column tenant_id uuid references public.room_tenants(id);

alter table public.calendar_members drop constraint calendar_members_role_check;
alter table public.calendar_members
  add constraint calendar_members_role_check check (role in ('therapist', 'rental-manager', 'tenant')),
  add constraint calendar_members_tenant_link check ((role = 'tenant') = (tenant_id is not null));
