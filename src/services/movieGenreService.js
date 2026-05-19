import * as movieGenreRepo from "../repositories/movieGenreRepository.js";

// GET ALL JOIN details
const getMovieGenres = async () => {
  return await movieGenreRepo.getMovieGenreDetails();
};

// POST new movie genre
const makeMovieGenre = async (data) => {
  const { movie_id, genre_id } = data;
  if (!movie_id || !genre_id) {
    throw new Error(
      "Mohon berikan ID Movie dan ID Genre untuk menambahkan Movie Genre .",
    );
  }
  const existingGenre = await movieGenreRepo.findMovieAndGenre(
    movie_id,
    genre_id,
  );
  if (existingGenre) {
    throw new Error("Genre ini sudah ada di Movie ini.");
  }
  return await movieGenreRepo.create(movie_id, genre_id);
};

export { getMovieGenres, makeMovieGenre };
