# NK Smart Restaurant — Starter Project

A mobile-friendly QR restaurant ordering prototype for **NK Restaurant**.

## What is included
- Customer menu with categories and search
- Cart and order placement (demo/local browser storage)
- Table number read from URL, e.g. `?table=03`
- Call waiter, water, bill and manager service requests
- Admin dashboard with order status workflow
- Menu item creation and sold-out toggle
- Table link generation/copy helper
- Supabase production database schema in `supabase/schema.sql`

## Run the prototype
1. Extract this ZIP.
2. Open `index.html` in Chrome, Edge or Firefox.
3. Add `?table=01` to the URL to simulate a table QR link.
4. Open the ⚙ icon to access the demo admin dashboard.

This prototype stores data in the current browser using localStorage. It is suitable for UI demonstration and early college-project evaluation, **not** for live multi-device restaurant operations.

## Make table QR codes
After deploying the site to a public HTTPS domain, make a unique URL for each table:
- `https://YOUR-DOMAIN/?table=01`
- `https://YOUR-DOMAIN/?table=02`
- `https://YOUR-DOMAIN/?table=03`

Generate a QR image for each URL using a trusted QR generator, print it, label it with the table number, and test it on another phone.

## Recommended production architecture
- Frontend: React + TypeScript (or Next.js)
- Database, auth and realtime: Supabase (PostgreSQL + Auth + Realtime)
- Server-side order creation: Supabase Edge Functions / secure backend
- Payments: Razorpay Checkout with server-side signature verification and webhooks
- Hosting: Vercel / Netlify with HTTPS
- Kitchen display: staff-only dashboard on a tablet/desktop

## Production checklist before taking real orders
- Replace localStorage with a shared database.
- Add staff login and role-based access (owner, manager, waiter, kitchen).
- Validate prices, item availability, table QR token and quantities on the server.
- Add tax/service-charge settings and GST invoice rules as applicable.
- Integrate payment provider in test mode, then complete merchant KYC and go live.
- Add order cancellation/refund policy, privacy notice and terms.
- Configure backups, error logging and rate limiting.
- Test network failure, duplicate taps, multiple customers at one table and peak traffic.

## Important
The included prototype does not process real payments, send kitchen notifications across devices, or provide secure staff authentication. Do not use the demo admin toggle as a real security boundary. Use the SQL schema and production checklist for the next implementation stage.
