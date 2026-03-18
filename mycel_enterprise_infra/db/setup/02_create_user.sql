-- Create mycel_enterprise login user
-- Runs as: mycel_app_db_admin
-- Phase 1, Step 2

-- Module login user
DO $$ BEGIN
  IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'mycel_enterprise_db_user') THEN
    CREATE ROLE mycel_enterprise_db_user LOGIN PASSWORD 'enterprise_dev_password';
  END IF;
END $$;

-- Ensure password is always up-to-date (handles pre-existing user with stale password)
ALTER ROLE mycel_enterprise_db_user WITH PASSWORD 'enterprise_dev_password';

-- Grant owner role (full access to own schema)
GRANT mycel_enterprise_role TO mycel_enterprise_db_user;
