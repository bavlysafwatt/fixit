const City = require('./city.model');
const District = require('./district.model');
const Category = require('./category.model');

const getCities = async () => {
  return City.find({ isActive: true }).sort({ name: 1 });
};

const getCategories = async () => {
  return Category.find({ isActive: true }).sort({ name: 1 });
};

const getDistrictsByCity = async (cityId) => {
  const city = await City.findById(cityId);
  if (!city || !city.isActive) {
    const { AppError } = require('../../shared/error');
    throw new AppError('City not found', 404, 'NOT_FOUND');
  }
  return District.find({ cityId, isActive: true }).sort({ name: 1 });
};

module.exports = {
  getCities,
  getCategories,
  getDistrictsByCity,
};
