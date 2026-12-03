/*
# Create products table (single-tenant, no auth)

1. Plain-English summary
- Creates the first database table for the Old-Time Vibes store: a `products` table
  that will hold the items shown in the Music Store section of the site.
- Seeds it with the four products currently hardcoded in the site's page code so
  the store can switch to database-driven listings without losing anything.

2. New Tables
- `products`
  - `id` (uuid, primary key, auto-generated)
  - `name` (text, not null) — display name of the item
  - `price` (numeric, not null) — price in USD
  - `category` (text, default 'music') — department/grouping
  - `image_url` (text) — product photo
  - `stripe_buy_id` (text) — optional Stripe buy button id for direct checkout
  - `in_stock` (boolean, default true)
  - `created_at` (timestamp, default now)

3. Security
- Row Level Security enabled on `products`.
- Grants SELECT, INSERT, UPDATE, DELETE to `anon` + `authenticated` because this
  site has no sign-in and the catalog data is intentionally shared/public.
- Four separate policies (select/insert/update/delete) scoped to
  `anon, authenticated` with `USING (true)` / `WITH CHECK (true)`, documented as
  intentional for this single-tenant, no-auth catalog.

4. Notes
- Idempotent: safe to re-run (IF NOT EXISTS / DROP POLICY IF EXISTS).
*/

CREATE TABLE IF NOT EXISTS products (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  price numeric(10, 2) NOT NULL CHECK (price >= 0),
  category text NOT NULL DEFAULT 'music',
  image_url text,
  stripe_buy_id text,
  in_stock boolean NOT NULL DEFAULT true,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_products_category ON products (category);

ALTER TABLE products ENABLE ROW LEVEL SECURITY;

GRANT SELECT, INSERT, UPDATE, DELETE ON products TO anon, authenticated;

DROP POLICY IF EXISTS "anon_select_products" ON products;
CREATE POLICY "anon_select_products" ON products FOR SELECT
TO anon, authenticated USING (true);

DROP POLICY IF EXISTS "anon_insert_products" ON products;
CREATE POLICY "anon_insert_products" ON products FOR INSERT
TO anon, authenticated WITH CHECK (true);

DROP POLICY IF EXISTS "anon_update_products" ON products;
CREATE POLICY "anon_update_products" ON products FOR UPDATE
TO anon, authenticated USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "anon_delete_products" ON products;
CREATE POLICY "anon_delete_products" ON products FOR DELETE
TO anon, authenticated USING (true);

-- Seed the four products currently hardcoded in the site page.
INSERT INTO products (name, price, category, image_url, stripe_buy_id)
SELECT * FROM (VALUES
  ('Ernie Ball Slinky Strings', 7.99, 'music', 'https://uploads.onecompiler.io/444vq9uft/445yt2ydr/1763835000076.jpg', NULL),
  ('Snark Clip-on Tuner', 19.99, 'music', 'https://uploads.onecompiler.io/444vq9uft/445yt2ydr/1763833120649.jpg', NULL),
  ('Boss SD-1 Overdrive', 64.99, 'music', 'https://uploads.onecompiler.io/444vq9uft/445yt2ydr/1763831585495.jpg', NULL),
  ('Vintage Acoustic 1970', 450.00, 'music', 'https://uploads.onecompiler.io/444vq9uft/445yt2ydr/1763833868666.jpg', 'buy_btn_1SZZVkIBMzln5OyFQRCqV3vc')
) AS seed(name, price, category, image_url, stripe_buy_id)
WHERE NOT EXISTS (SELECT 1 FROM products);
