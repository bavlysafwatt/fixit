const catchAsync = require('../../shared/catchAsync');
const catalogService = require('./catalog.service');

const getCities = catchAsync(async (_req, res) => {
  const cities = await catalogService.getCities();
  res.json({ data: { cities: cities.map((c) => c.toJSON()) } });
});

const getCategories = catchAsync(async (_req, res) => {
  const categories = await catalogService.getCategories();
  res.json({ data: { categories: categories.map((c) => c.toJSON()) } });
});

const getDistricts = catchAsync(async (req, res) => {
  const districts = await catalogService.getDistrictsByCity(req.params.id);
  res.json({ data: { districts: districts.map((d) => d.toJSON()) } });
});

module.exports = {
  getCities,
  getCategories,
  getDistricts,
};
