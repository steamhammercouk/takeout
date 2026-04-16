# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Supabase local development project named "takeout". It manages a PostgreSQL 17 backend with REST API, Auth, Realtime, Storage, and Edge Functions (Deno v2).

## Common Commands

```bash
supabase start          # Start local Supabase stack
supabase stop           # Stop local stack
supabase status         # Show service URLs and status
supabase db reset       # Reset DB (runs migrations + seed.sql)
supabase db push        # Push local migrations to remote
supabase migration new <name>   # Create a new migration file
supabase functions serve        # Serve Edge Functions locally
supabase gen types typescript --local  # Generate TypeScript types from schema
```

## Architecture

All backend configuration lives in `supabase/config.toml`.

**Local service ports:**
- Studio (web UI): 54323
- REST API (PostgREST): 54321
- Database (PostgreSQL): 54322
- Auth: served via API on 54321
- Email testing (Inbucket): 54324
- Realtime: 54327

**Key config defaults:**
- JWT expiry: 1 hour
- Storage file limit: 50 MiB
- PostgREST max rows: 1000
- Site URL: `http://127.0.0.1:3000` (expected frontend dev server)
- Edge functions use Deno v2

**Migrations** go in `supabase/migrations/` (currently empty). **Seed data** should go in `supabase/seed.sql` (referenced in config but not yet created).
