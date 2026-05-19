import pool from "../db.js";

// GET ALL
const findAll = async () => {
  const result = await pool.query("SELECT * FROM movies ORDER BY movie_id ASC");
  console.log(result);
  return result.rows;
};

// GET BY ID
const findById = async (id) => {
  const result = await pool.query("SELECT * FROM movies WHERE movie_id = $1", [
    id,
  ]);
  console.log(result);
  return result.rows[0];
};

// INSERT (POST)
const create = async (
  movie_name,
  movie_detail,
  rating,
  duration_minutes,
  total_episodes,
  image_potrait,
  image_landscape,
  short_video_url,
  full_video_url,
  is_new_episode,
  is_top_10,
) => {
  const query =
    "INSERT INTO movies (movie_name, movie_detail, rating, duration_minutes, total_episodes, image_potrait, image_landscape, short_video_url, full_video_url, is_new_episode, is_top_10 ) VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11 ) RETURNING *";
  console.log(query);
  const result = await pool.query(query, [
    movie_name,
    movie_detail,
    rating,
    duration_minutes,
    total_episodes,
    image_potrait,
    image_landscape,
    short_video_url,
    full_video_url,
    is_new_episode,
    is_top_10,
  ]);
  console.log(result);
  return result.rows[0];
};

// UPDATE (PATCH)
const update = async (
  id,
  movie_name,
  movie_detail,
  rating,
  is_new_episode,
  is_top_10,
) => {
  const query =
    "UPDATE movies SET movie_name = COALESCE($1, movie_name), movie_detail = COALESCE($2, movie_detail), rating = COALESCE($3, rating), is_new_episode = COALESCE($4, is_new_episode), is_top_10 = COALESCE($5, is_top_10) WHERE movie_id = $6 RETURNING *";
  console.log(query);
  const result = await pool.query(query, [
    movie_name,
    movie_detail,
    rating,
    is_new_episode,
    is_top_10,
    id,
  ]);
  console.log(result);
  return result.rows[0];
};

// DELETE
const deleteById = async (id) => {
  const query = "DELETE FROM movies WHERE movie_id = $1 RETURNING *";
  console.log(query);
  const result = await pool.query(query, [id]);
  console.log(result);
  return result.rows[0];
};

export { findAll, findById, create, update, deleteById };
