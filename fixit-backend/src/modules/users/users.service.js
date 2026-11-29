const User = require('../auth/user.model');

const createUser = async (data) => {
  const user = new User(data);
  await user.save();
  return user;
};

const getUserById = async (userId) => {
  return User.findById(userId);
};

const getUserByPhone = async (phone) => {
  return User.findOne({ phone });
};

const updateUser = async (userId, data) => {
  return User.findByIdAndUpdate(userId, data, { new: true, runValidators: true });
};

module.exports = {
  createUser,
  getUserById,
  getUserByPhone,
  updateUser,
};
