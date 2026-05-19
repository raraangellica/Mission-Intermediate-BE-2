import "dotenv/config";
import pg from "pg";

const { Pool } = pg;

const pool = new Pool({
  host: process.env.DB_HOST,
  port: process.env.DB_PORT,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
});

pool.connect((err, _, release) => {
  if (err) {
    return console.error("❌ Gagal konek ke database:", err.message);
  }
  console.log("✅ Berhasil konek ke PostgreSQL!");
  release(); // kembalikan koneksi ke pool
});

export default pool;
