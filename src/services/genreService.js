import * as genreRepo from "../repositories/genreRepository.js";

// GET ALL
const getAllGenres = async () => {
  return await genreRepo.findAll();
};

export { getAllGenres };
