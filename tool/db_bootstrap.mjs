import fs from 'node:fs';
import path from 'node:path';
import process from 'node:process';

import pg from 'pg';

const { Client } = pg;

const root = process.cwd();

const loadEnvFile = () => {
  const envPath = path.join(root, '.env');
  if (!fs.existsSync(envPath)) {
    return;
  }

  const lines = fs.readFileSync(envPath, 'utf8').split(/\r?\n/);
  for (const rawLine of lines) {
    const line = rawLine.trim();
    if (!line || line.startsWith('#')) {
      continue;
    }
    const separator = line.indexOf('=');
    if (separator <= 0) {
      continue;
    }
    const key = line.slice(0, separator).trim();
    const value = line.slice(separator + 1).trim().replace(/^['"]|['"]$/g, '');
    if (!(key in process.env)) {
      process.env[key] = value;
    }
  }
};

const readSql = (relativePath) =>
  fs.readFileSync(path.join(root, relativePath), 'utf8').replace(/^\uFEFF/, '');

const main = async () => {
  loadEnvFile();

  const connectionString =
      process.env.SUPABASE_DB_URL ??
      process.env.DATABASE_URL ??
      process.env.SUPABASE_DATABASE_URL;

  if (!connectionString) {
    throw new Error(
      'Missing SUPABASE_DB_URL. Add your direct Postgres connection string to .env.',
    );
  }

  const files = [
    'supabase/migrations/202603260001_initial_schema.sql',
    'supabase/bootstrap.sql',
  ];

  const client = new Client({
    connectionString,
    ssl: connectionString.includes('supabase.co')
        ? { rejectUnauthorized: false }
        : undefined,
  });

  await client.connect();

  try {
    for (const file of files) {
      const sql = readSql(file);
      process.stdout.write(`Running ${file}...\n`);
      await client.query(sql);
      process.stdout.write(`Finished ${file}\n`);
    }
    process.stdout.write('Database bootstrap complete.\n');
  } finally {
    await client.end();
  }
};

main().catch((error) => {
  console.error(error instanceof Error ? error.message : error);
  process.exitCode = 1;
});
