import * as movieRepo from "../repositories/movieRepository.js";

// GET ALL
const getAllMovies = async () => {
  return await movieRepo.findAll();
};

// GET BY ID
const getMovieById = async (id) => {
  if (!id) throw new Error("ID Movie harus diisi!");
  const movie = await movieRepo.findById(id);
  if (!movie) throw new Error("Movie tidak ditemukan");
  return movie;
};

// INSERT
const addMovie = async (data) => {
  const {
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
  } = data;
  if (!movie_name || movie_name.trim() === "") {
    throw new Error("Nama film tidak boleh kosong!");
  }

  if (!movie_detail || movie_detail.trim() === "") {
    throw new Error("Detail film tidak boleh kosong!");
  }

  if (rating && (rating < 0 || rating > 5)) {
    throw new Error("Rating harus berada di antara 0 sampai 5!");
  }
  if (duration_minutes && duration_minutes <= 0) {
    throw new Error("Durasi film harus lebih dari 0 menit!");
  }
  if (total_episodes && total_episodes < 0) {
    throw new Error("Jumlah episode harus lebih dari 0!");
  }
  if (!image_potrait || image_potrait.trim() === "") {
    throw new Error("Gambar Portrait tidak boleh kosong!");
  }
  if (!image_landscape || image_landscape.trim() === "") {
    throw new Error("Gambar Landscape tidak boleh kosong!");
  }
  if (!short_video_url || short_video_url.trim() === "") {
    throw new Error("Short Video URL tidak boleh kosong!");
  }
  if (!full_video_url || full_video_url.trim() === "") {
    throw new Error("Full Video URL tidak boleh kosong!");
  }
  if (typeof is_new_episode !== "boolean") {
    throw new Error("is_new_episode harus bernilai true atau false!");
  }
  if (typeof is_top_10 !== "boolean") {
    throw new Error("is_top_10 harus bernilai true atau false!");
  }

  return await movieRepo.create(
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
  );
};

// UPDATE (Menangani edit data parsial)
const updateMovie = async (id, data) => {
  await getMovieById(id); // Cek dulu supaya tidak error silence
  const { movie_name, movie_detail, rating, is_new_episode, is_top_10 } = data;
  return await movieRepo.update(
    id,
    movie_name,
    movie_detail,
    rating,
    is_new_episode,
    is_top_10,
  );
};

// DELETE
const deleteMovie = async (id) => {
  await getMovieById(id); // Bisa melempar error kalau ternyata id tsb sudah dihapus
  return await movieRepo.deleteById(id);
};

export { getAllMovies, getMovieById, addMovie, updateMovie, deleteMovie };
