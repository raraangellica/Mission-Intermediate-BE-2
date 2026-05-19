import * as genreService from "../services/genreService.js";

const getAll = async (req, res) => {
  try {
    const data = await genreService.getAllGenres();
    res.status(200).json({ success: true, data });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};
export { getAll };
