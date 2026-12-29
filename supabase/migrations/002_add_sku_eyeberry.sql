alter table public.products add column if not exists sku text;
alter table public.products add column if not exists slug text;
alter table public.products add column if not exists compare_price numeric;
alter table public.products add column if not exists capsules int;
alter table public.products add column if not exists image_url text;
alter table public.products add column if not exists description text;

create unique index if not exists products_sku_unique on public.products(sku) where sku is not null;
create unique index if not exists products_slug_unique on public.products(slug) where slug is not null;

do $$
declare v_owner uuid := 'REPLACE_WITH_YOUR_USER_ID';
begin
  insert into public.products (owner_id, name, slug, sku, price, compare_price, capsules, stock, image_url, description)
  values
  (v_owner,'Eyeberry Food Supplement 100 Capsules','eyeberry-100-capsules','EB-REG-100',1200,1400,100,100,'https://radyonatincoron.com/wp-content/uploads/2021/06/eyeberry.jpg','Eyeberry food supplement capsules by Uniherb. 100 capsules per box. No approved therapeutic claims.'),
  (v_owner,'Eyeberry Gold with Lutein 100 Capsules','eyeberry-gold-100-capsules','EB-GLD-100',1400,1650,100,100,'https://down-ph.img.susercontent.com/file/sg-11134202-825ac-mroba1jgpm2pa5@resize_w1920_nl.webp','Eyeberry Gold with Lutein food supplement by Uniherb. 100 capsules per box. No approved therapeutic claims.')
  on conflict (sku) where sku is not null do update set name=excluded.name,slug=excluded.slug,price=excluded.price,compare_price=excluded.compare_price,capsules=excluded.capsules,image_url=excluded.image_url,description=excluded.description;
end $$;
