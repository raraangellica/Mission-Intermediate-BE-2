import * as userRepo from "../repositories/userRepository.js";

// GET ALL
const getAllUsers = async () => {
  return await userRepo.findAll();
};

// GET BY ID
const getUserById = async (id) => {
  if (!id) throw new Error("ID User harus diisi!");
  const user = await userRepo.findById(id);
  if (!user) throw new Error("User tidak ditemukan");
  return user;
};

// INSERT
const addUser = async (data) => {
  const { username, password } = data;
  if (!username || username.trim() === "") {
    throw new Error("Username tidak boleh kosong!");
  }
  if (!password || password.trim() === "") {
    throw new Error("Password tidak boleh kosong!");
  }
  return await userRepo.create(username, password);
};

// UPDATE (Menangani edit data parsial)
const updateUser = async (id, data) => {
  await getUserById(id); // Cek dulu supaya tidak error silence
  const { username, password } = data;
  return await userRepo.update(id, username, password);
};

// DELETE
const deleteUser = async (id) => {
  await getUserById(id); // Bisa melempar error kalau ternyata id tsb sudah dihapus
  return await userRepo.deleteById(id);
};

export { getAllUsers, getUserById, addUser, updateUser, deleteUser };
