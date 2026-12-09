const User = require('../auth/user.model');
const { AppError } = require('../../shared/error');
const District = require('../catalog/district.model');
const Category = require('../catalog/category.model');
const City = require('../catalog/city.model');

const validateDistrict = async (districtId) => {
  const district = await District.findById(districtId);

  if (!district || !district.isActive) {
    throw new AppError(
      'District not found or inactive',
      404,
      'NOT_FOUND'
    );
  }

  const city = await City.findById(district.cityId);

  if (!city || !city.isActive) {
    throw new AppError(
      'City not found or inactive',
      404,
      'NOT_FOUND'
    );
  }

  return district;
};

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

const addAddress = async (userId, { label, districtId, details }) => {
  await validateDistrict(districtId);

  const user = await User.findById(userId);

  if (!user) {
    throw new AppError('User not found', 404, 'NOT_FOUND');
  }

  if (user.savedAddresses.length >= 10) {
    throw new AppError('Address limit reached', 409, 'ADDRESS_LIMIT');
  }

  user.savedAddresses.push({ label, district: districtId, details });

  await user.save();

  return user;
};

const updateAddress = async (userId, addressId, { label, districtId, details }) => {
  const user = await User.findById(userId);

  if (!user) {
    throw new AppError('User not found', 404, 'NOT_FOUND');
  }

  const address = user.savedAddresses.id(addressId);

  if (!address) {
    throw new AppError('Address not found', 404, 'NOT_FOUND');
  }

  if (districtId !== undefined) {
    await validateDistrict(districtId);
    address.district = districtId;
  }

  if (label !== undefined) address.label = label;
  if (details !== undefined) address.details = details;

  await user.save();

  return user;
};

const deleteAddress = async (userId, addressId) => {
  const user = await User.findById(userId);
  if (!user) {
    throw new AppError('User not found', 404, 'NOT_FOUND');
  }

  const address = user.savedAddresses.id(addressId);
  if (!address) {
    throw new AppError('Address not found', 404, 'NOT_FOUND');
  }

  user.savedAddresses.pull(addressId);
  await user.save();
  return user;
};

const setupTechnicianProfile = async (userId, { categoryIds, districtIds }) => {
  const user = await User.findById(userId);
  if (!user) {
    throw new AppError('User not found', 404, 'NOT_FOUND');
  }

  // Validate categories exist and are active
  const categories = await Category.find({ _id: { $in: categoryIds }, isActive: true });
  if (categories.length !== categoryIds.length) {
    throw new AppError('One or more categories not found or inactive', 400, 'VALIDATION_ERROR');
  }

  // Validate districts exist and are active
  const districts = await District.find({ _id: { $in: districtIds }, isActive: true });
  if (districts.length !== districtIds.length) {
    throw new AppError('One or more districts not found or inactive', 400, 'VALIDATION_ERROR');
  }

  // Each district must belong to an active city
  const cityIds = [...new Set(districts.map((d) => d.cityId.toString()))];
  const cities = await City.find({ _id: { $in: cityIds }, isActive: true });
  if (cities.length !== cityIds.length) {
    throw new AppError('One or more districts belong to an inactive city', 400, 'VALIDATION_ERROR');
  }

  user.technicianProfile = {
    categoryIds,
    districtIds,
    isAvailable: true,
  };

  await user.save();
  return user;
};

const updateTechnicianAvailability = async (userId, isAvailable) => {
  const user = await User.findById(userId);
  if (!user) {
    throw new AppError('User not found', 404, 'NOT_FOUND');
  }

  const profile = user.technicianProfile;
  if (!profile || !profile.categoryIds || !profile.districtIds) {
    throw new AppError('Technician profile not set up', 400, 'VALIDATION_ERROR');
  }

  if (isAvailable) {
    if (!profile.categoryIds.length || !profile.districtIds.length) {
      throw new AppError(
        'Technician must have at least one category and district to become available',
        403,
        'TECHNICIAN_UNAVAILABLE'
      );
    }
  }

  user.technicianProfile.isAvailable = isAvailable;
  await user.save();
  return user;
};

module.exports = {
  createUser,
  getUserById,
  getUserByPhone,
  updateUser,
  addAddress,
  updateAddress,
  deleteAddress,
  setupTechnicianProfile,
  updateTechnicianAvailability,
};
