import pool from "../db.js";

// Ambil semua genres
const findAll = async () => {
  const result = await pool.query("SELECT * FROM genres ORDER BY genre_id ASC");
  return result.rows;
};

export { findAll };
