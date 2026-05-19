import pool from "../db.js";

const create = async (movie_id, genre_id) => {
  const query =
    "INSERT INTO movie_genres (movie_id, genre_id) VALUES ($1, $2) RETURNING *";
  const result = await pool.query(query, [movie_id, genre_id]);
  return result.rows[0];
};

// Membaca data relasi (banyak ke banyak)
const getMovieGenreDetails = async () => {
  const query = `
    SELECT 
      genres.genre_id,
      movies.movie_name,
      genres.genre_name
    FROM movie_genres
    JOIN movies ON movie_genres.movie_id = movies.movie_id
    JOIN genres ON movie_genres.genre_id = genres.genre_id
    ORDER BY genre_id ASC
  `;
  const result = await pool.query(query);
  return result.rows;
};

const findMovieAndGenre = async (movie_id, genre_id) => {
  const query =
    "SELECT * FROM movie_genres WHERE movie_id = $1 AND genre_id = $2";
  const result = await pool.query(query, [movie_id, genre_id]);
  return result.rows[0] || null;
};

export { create, getMovieGenreDetails, findMovieAndGenre };
