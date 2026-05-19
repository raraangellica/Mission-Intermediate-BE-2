import * as movieService from "../services/movieService.js";

// GET /movies
const getAll = async (_, res) => {
  try {
    const data = await movieService.getAllMovies();
    res.status(200).json({ success: true, data });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

// GET /movies/:id
const getById = async (req, res) => {
  try {
    const data = await movieService.getMovieById(req.params.id);
    res.status(200).json({ success: true, data });
  } catch (err) {
    res.status(404).json({ error: err.message });
  }
};

// POST /movie
const create = async (req, res) => {
  try {
    const data = await movieService.addMovie(req.body);
    res.status(201).json({ success: true, data });
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
};

// PATCH /movie/:id
const update = async (req, res) => {
  try {
    const data = await movieService.updateMovie(req.params.id, req.body);
    res.status(200).json({ success: true, data });
  } catch (err) {
    res.status(404).json({ error: err.message });
  }
};

// DELETE /movie/:id
const remove = async (req, res) => {
  try {
    const data = await movieService.deleteMovie(req.params.id);
    res.status(200).json({ success: true, message: "Berhasil Dihapus" });
  } catch (err) {
    res.status(404).json({ error: err.message });
  }
};

export { getAll, getById, create, update, remove };
