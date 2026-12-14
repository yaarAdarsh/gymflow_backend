import "dotenv/config";
import pg from "pg";
if (!process.env.DATABASE_URL) throw new Error("Configure DATABASE_URL");
export const db = new pg.Pool({ connectionString: process.env.DATABASE_URL });
export const q = async (sql: string, args: unknown[] = []) =>
  (await db.query(sql, args)).rows;
export default db;
  