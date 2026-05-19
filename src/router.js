import express from "express";

const router = express.Router();

import * as userController from "./controllers/userController.js";
import * as movieController from "./controllers/movieController.js";
import * as genreController from "./controllers/genreController.js";
import * as movieGenreController from "./controllers/movieGenreController.js";
// import * as courseController from "./controllers/courseController.js";
// import * as enrollmentController from "./controllers/enrollmentController.js";

// -- USERS ENDPOINTS --
router.get("/users", userController.getAll);
router.get("/users/:id", userController.getById);
router.post("/users", userController.create);
router.patch("/users/:id", userController.update);
router.delete("/users/:id", userController.remove);

// Movies Endpoints
router.get("/movies", movieController.getAll);
router.get("/movie/:id", movieController.getById);
router.post("/movie", movieController.create);
router.patch("/movie/:id", movieController.update);
router.delete("/movie/:id", movieController.remove);

// Genre Endpoint
router.get("/genres", genreController.getAll);

// Movie Genre Endpoint
router.post("/moviegenres", movieGenreController.create);
router.get("/moviegenres", movieGenreController.getMovieGenreDetails);

// -- ENROLLMENTS ENDPOINTS --
//

router.get("/", (_, res) => {
  return res.json("Hallo Bro");
});

export default router;
