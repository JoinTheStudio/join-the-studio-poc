# Join The Studio Website Proof of Concept v0.1

A responsive Next.js App Router proof of concept for the Join The Studio public website, artist portal, company portal and administration portal.

## Included routes

- `/` public homepage
- `/how-it-works`
- `/disciplines` and sample discipline detail pages
- `/workshops` and sample workshop detail pages
- `/artists` and sample artist profile pages
- `/for-companies`
- `/for-artists`
- `/about`, `/faq`, `/contact`
- `/login`, `/register`
- `/artist-portal`, `/customer-portal`, `/admin`

## Run locally

```bash
npm install
npm run dev
```

Open `http://localhost:3000`.

## Supabase readiness

Copy `.env.example` to `.env.local` and add the existing Supabase project URL and anonymous key. A starter database design is in `supabase/schema.sql`. The current screens use sample data and do not write to Supabase yet.

## Mobile app compatibility

The project separates reusable content/data concepts from page layout. The intended next step is a shared workspace containing:

- `apps/web` – this Next.js website
- `apps/mobile` – Expo React Native app
- `packages/types` – shared TypeScript domain types
- `packages/api` – shared Supabase queries and validation
- `packages/tokens` – shared colours, spacing and typography values

Do not attempt to share web HTML components directly with React Native. Share types, validation, database access patterns, content and design tokens instead.

## Deploy to Vercel

1. Put the extracted project in a GitHub repository.
2. In Vercel select **Add New → Project** and import the repository.
3. Vercel detects Next.js automatically. Leave the build command as `next build` and output settings unchanged.
4. Add `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY` under Project Settings → Environment Variables when database integration begins.
5. Deploy and test the temporary `vercel.app` address.
6. Open Project Settings → Domains and add `jointhestudio.co.uk` and `www.jointhestudio.co.uk`.
7. Follow the exact DNS records Vercel displays. Change them at the company currently managing the domain's DNS.
8. Set the preferred domain as primary and redirect the other version to it.

## Important production work still required

This is a visual and architectural proof of concept. Before accepting real users or bookings, implement Supabase authentication, role-based row-level security, form validation, email verification, privacy/terms pages, consent handling, accessibility testing, image moderation, audit logging, backups, analytics and legal review of artist/customer agreements.
