import pool from "../db.js";

// GET ALL
const findAll = async () => {
  const result = await pool.query("SELECT * FROM users ORDER BY user_id ASC");
  console.log(result);
  return result.rows;
};

// GET BY ID
const findById = async (id) => {
  const result = await pool.query("SELECT * FROM users WHERE user_id = $1", [
    id,
  ]);
  console.log(result);
  return result.rows[0];
};

// INSERT (POST)
const create = async (username, password) => {
  const query =
    "INSERT INTO users (username, password) VALUES ($1, $2) RETURNING *";
  console.log(query);
  const result = await pool.query(query, [username, password]);
  console.log(result);
  return result.rows[0];
};

// UPDATE (PATCH)
const update = async (id, username, password) => {
  const query =
    "UPDATE users SET username = COALESCE($1, username), password = COALESCE($2, password) WHERE user_id = $3 RETURNING *";
  console.log(query);
  const result = await pool.query(query, [username, password, id]);
  console.log(result);
  return result.rows[0];
};

// DELETE
const deleteById = async (id) => {
  const query = "DELETE FROM users WHERE user_id = $1 RETURNING *";
  console.log(query);
  const result = await pool.query(query, [id]);
  console.log(result);
  return result.rows[0];
};

export { findAll, findById, create, update, deleteById };
