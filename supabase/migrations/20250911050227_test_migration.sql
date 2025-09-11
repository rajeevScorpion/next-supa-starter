-- Test migration for creating a simple table
CREATE TABLE test_users (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  username TEXT NOT NULL UNIQUE,
  email TEXT NOT NULL UNIQUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Add some comments
COMMENT ON TABLE test_users IS 'A test table for migration testing';
COMMENT ON COLUMN test_users.username IS 'Unique username';
COMMENT ON COLUMN test_users.email IS 'Unique email address';