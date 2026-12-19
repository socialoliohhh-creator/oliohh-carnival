-- Oli Ohh POS: storage for WhatsApp PDF invoices. Run once in Supabase > SQL Editor (project Carnival).
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('bill-pdfs', 'bill-pdfs', true, 2097152, array['application/pdf'])
on conflict (id) do nothing;

drop policy if exists "anon upload bill pdfs" on storage.objects;
create policy "anon upload bill pdfs" on storage.objects
  for insert to anon, authenticated with check (bucket_id = 'bill-pdfs');

alter table public.bills add column if not exists pdf_url text;
