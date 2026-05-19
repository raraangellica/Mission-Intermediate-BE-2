import * as movieGenreService from "../services/movieGenreService.js";

const create = async (req, res) => {
  try {
    const data = await movieGenreService.makeMovieGenre(req.body);
    res.status(201).json({ success: true, data });
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
};

const getMovieGenreDetails = async (req, res) => {
  try {
    const data = await movieGenreService.getMovieGenres();
    res.status(200).json({ success: true, data });
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
};
export { create, getMovieGenreDetails };
