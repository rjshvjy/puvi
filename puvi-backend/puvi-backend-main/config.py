import os

# PUVI_DATABASE_URL (a Render env var, or the local test harness) overrides the built-in value.
DB_URL = os.environ.get("PUVI_DATABASE_URL") or "postgresql://postgres.jkhyjizbfxhmhopqweat:Puvi1570dbUfc@aws-0-ap-south-1.pooler.supabase.com:6543/postgres"
# Replace [YOUR_PASSWORD] and [YOUR_PROJECT_REF] with your Supabase details from Settings > Database









