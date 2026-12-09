-- Sri Sriyadev Fancy Store: admin access and customer catalogue policies
-- Run once in Supabase Dashboard > SQL Editor.
-- Admin account is restricted to the authorised email below.
alter table public.store_products enable row level security;
alter table public.customer_enquiries enable row level security;

drop policy if exists "Public can view active store products" on public.store_products;
create policy "Public can view active store products"
on public.store_products for select to anon, authenticated
using (is_active = true);

drop policy if exists "Store admin can manage products" on public.store_products;
create policy "Store admin can manage products"
on public.store_products for all to authenticated
using ((auth.jwt() ->> 'email') = 'kirankp02589@gmail.com')
with check ((auth.jwt() ->> 'email') = 'kirankp02589@gmail.com');

drop policy if exists "Customers can submit enquiries" on public.customer_enquiries;
create policy "Customers can submit enquiries"
on public.customer_enquiries for insert to anon, authenticated
with check (true);

drop policy if exists "Store admin can read enquiries" on public.customer_enquiries;
create policy "Store admin can read enquiries"
on public.customer_enquiries for select to authenticated
using ((auth.jwt() ->> 'email') = 'kirankp02589@gmail.com');

drop policy if exists "Store admin can delete enquiries" on public.customer_enquiries;
create policy "Store admin can delete enquiries"
on public.customer_enquiries for delete to authenticated
using ((auth.jwt() ->> 'email') = 'kirankp02589@gmail.com');
