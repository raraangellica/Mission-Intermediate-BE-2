import * as userService from "../services/userService.js";

// GET /users
const getAll = async (_, res) => {
  try {
    const data = await userService.getAllUsers();
    res.status(200).json({ success: true, data });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

// GET /users/:id
const getById = async (req, res) => {
  try {
    const data = await userService.getUserById(req.params.id);
    res.status(200).json({ success: true, data });
  } catch (err) {
    res.status(404).json({ error: err.message });
  }
};

// POST /users
const create = async (req, res) => {
  try {
    const data = await userService.addUser(req.body);
    res.status(201).json({ success: true, data });
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
};

// PATCH /users/:id
const update = async (req, res) => {
  try {
    const data = await userService.updateUser(req.params.id, req.body);
    res.status(200).json({ success: true, data });
  } catch (err) {
    res.status(404).json({ error: err.message });
  }
};

// DELETE /users/:id
const remove = async (req, res) => {
  try {
    const data = await userService.deleteUser(req.params.id);
    res.status(200).json({ success: true, message: "Berhasil Dihapus" });
  } catch (err) {
    res.status(404).json({ error: err.message });
  }
};

export { getAll, getById, create, update, remove };
