# Project memory

## Product intent & audience

- "Old-Time Vibes" music store website; small inventory-driven shop page.
- Audience: customers browsing/buying music gear (strings, tuners, pedals, guitars).

## Brand personality & voice

- Vintage/retro "old-time" character implied by the name; friendly, straightforward small-business tone.

## Visual design & UX direction

- Currently a plain HTML page (no Node/build setup); simple storefront listing products.

## Decisions, constraints & rationale

- Created Supabase `products` table with: name, price, category, photo, stock status, optional Stripe buy-button link.
- Seeded with the four existing hardcoded items: Ernie Ball strings, Snark tuner, Boss SD-1 pedal, 1970 Vintage Acoustic guitar (with its Stripe checkout link); seed only runs when table is empty.
- Open read/write access chosen because site has no authentication/sign-in.
- Store products are still hardcoded in the page; DB not yet wired to the frontend.
- Project has no Node setup — package.json errors are expected/benign; it's plain HTML.

## Open questions & assumptions

- Assumed no auth needed for DB access; may need RLS tightening if accounts are added later.
- Pending: connect Music Store page to the products table so items load dynamically and can be edited without code changes.
- Payment flow exists via Stripe buy-button links; deeper Stripe integration unexplored.